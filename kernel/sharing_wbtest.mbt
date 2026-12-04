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
