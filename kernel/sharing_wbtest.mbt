// Sharing behaviour of the lib.ml helpers copied into the kernel.

///|
test "qmap keeps the unchanged suffix" {
  let a = Tyvar("A")
  let b = Tyvar("B")
  let c = Tyvar("C")
  let l = @list.List([a, b, c])
  let suf = suffixes(l)
  let l1 = qmap(t => if t == a { bool_ty } else { t }, l)
  @test.assert_eq(physical_equal(suf[1], suffixes(l1)[1]), true)
  @test.assert_eq(physical_equal(qmap(t => t, l), l), true)
}

///|
test "filter_share returns the original list when nothing is removed" {
  let l = @list.List([1, 2, 3, 4])
  @test.assert_eq(filter_share(x => x != 2, l).to_array(), [1, 3, 4])
  @test.assert_eq(physical_equal(filter_share(_ => true, l), l), true)
}

///|
test "term_image keeps the unchanged tail" {
  let p = Var("p", bool_ty)
  let q = Var("q", bool_ty)
  let r = Var("r", bool_ty)
  let hyps = @list.List([p, q, r])
  let out = term_image(t => if t == p { Var("a", bool_ty) } else { t }, hyps)
  @test.assert_eq(out.to_array(), [Var("a", bool_ty), q, r])
  @test.assert_eq(physical_equal(suffixes(out)[1], suffixes(hyps)[1]), true)
}

///|
test "bounded hash stays O(1) on exponentially shared DAGs" {
  let mut ty = bool_ty
  for _ in 0..<100 {
    ty = Tyapp("fun", @list.List([ty, ty]))
  }
  let ty_h = Hash::hash(ty)
  @test.assert_eq(ty_h, Hash::hash(ty))

  let f_ty = Tyapp(
    "fun",
    @list.List([bool_ty, Tyapp("fun", @list.List([bool_ty, bool_ty]))]),
  )
  let f = Var("f", f_ty)
  let mut t1 = Var("p", bool_ty)
  let mut t2 = Var("p", bool_ty)
  for _ in 0..<100 {
    t1 = Comb(Comb(f, t1), t1)
    t2 = Comb(Comb(f, t2), t2)
  }
  @test.assert_eq(Hash::hash(t1), Hash::hash(t2))
  let th = refl(t1)
  @test.assert_eq(Hash::hash(th), Hash::hash(refl(t2)))
}

///|
test "frees, freesl, alphaorder, and iterative type_of preserve exact semantics" {
  let a = Tyvar("A")
  let f2_ty = fun_ty(a, fun_ty(a, a))
  let f = Var("f", f2_ty)
  let x = Var("x", a)
  let y = Var("y", a)
  let z = Var("z", a)
  // Order check: Comb(Comb(f, x), y) then repeated x on right keeps last-occurrence order
  let t1 = Comb(Comb(f, Comb(Comb(f, x), y)), x)
  @test.assert_eq(frees(t1).to_array(), [f, y, x])
  // Binder shadowing: (\x. f x y) applied to x keeps outer free x, drops bound x
  let t2 = Comb(Abs(x, Comb(Comb(f, x), y)), x)
  @test.assert_eq(frees(t2).to_array(), [f, y, x])
  let t3 = Comb(Comb(f, x), Abs(x, y))
  @test.assert_eq(frees(t3).to_array(), [f, x, y])
  // freesl preserves right-to-left union order across list elements
  @test.assert_eq(
    freesl(@list.List([Comb(Comb(f, x), y), Comb(Comb(f, z), x)])).to_array(),
    [y, f, z, x],
  )
  // alphaorder matches orda(Empty, ...) across free, bound, and shadowed terms
  let pairs : Array[(Term, Term)] = [
    (t1, t1),
    (t1, t2),
    (t2, t3),
    (Abs(x, Comb(Comb(f, x), y)), Abs(z, Comb(Comb(f, z), y))),
    (Abs(x, Abs(x, x)), Abs(y, Abs(z, z))),
    (Abs(x, Abs(y, x)), Abs(y, Abs(z, z))),
  ]
  for pair in pairs {
    @test.assert_eq(
      alphaorder(pair.0, pair.1),
      orda(Default::default(), pair.0, pair.1),
    )
    @test.assert_eq(
      alphaorder(pair.1, pair.0),
      orda(Default::default(), pair.1, pair.0),
    )
  }
  // Iterative type_of handles a deep left-nested Comb spine without overflowing stack
  let mut cur_ty = a
  for _ in 0..<2000 {
    cur_ty = fun_ty(a, cur_ty)
  }
  let mut deep_app = Var("g", cur_ty)
  for _ in 0..<2000 {
    deep_app = Comb(deep_app, x)
  }
  @test.assert_eq(type_of(deep_app), a)
}
