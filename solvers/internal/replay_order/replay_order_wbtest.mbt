///|
test "OCaml term hashes and structural ordering on collisions" {
  // Reference values from OCaml's Hashtbl.hash on HOL Light terms.
  let a = @kernel.mk_vartype("A")
  let f = @kernel.mk_var("f", @kernel.mk_type("fun", @list.List([a, a])))
  let x = @kernel.mk_var("x", a)
  let y = @kernel.mk_var("y", a)
  let fx = @kernel.mk_comb(f, x)
  assert_eq(ocaml_hash(Term(x)), 702023771)
  assert_eq(ocaml_hash(Term(fx)), 461630587)
  assert_eq(ocaml_hash(Term(@kernel.mk_abs(x, fx))), 624427801)
  fn deep(t : @kernel.Term) -> @kernel.Term raise {
    let mut t = t
    for _ in 0..<50 {
      t = @kernel.mk_comb(f, t)
    }
    t
  }
  let u = deep(x)
  let v = deep(y)
  assert_eq(ocaml_hash(Term(u)), 135278289)
  assert_eq(ocaml_hash(Term(v)), ocaml_hash(Term(u)))
  let defs = @lib.update(u, x, @lib.single(v, y))
  assert_true(definitions(defs) == @list.List([(v, y), (u, x)]))
}

///|
test "OCaml monomial keys include the inner Patricia tree" {
  let a = @kernel.mk_vartype("A")
  let x = @kernel.mk_var("x", a)
  let y = @kernel.mk_var("y", a)
  let xx = @lib.single(x, 2L)
  let xyy = @lib.update(x, 1L, @lib.single(y, 2L))
  // Hashtbl.hash on the corresponding HOL Light Leaf and Branch values.
  assert_eq(ocaml_hash(Tree(monomial_tree(xx))), 1026259035)
  assert_eq(ocaml_hash(Tree(monomial_tree(xyy))), 757722096)
  let p = @lib.update(xx, 1, @lib.single(xyy, 2))
  assert_true(monomials(p) == @list.List([xyy, xx]))
}

///|
test "SDP elimination uses OCaml tuple order and excludes the constant" {
  assert_eq(Index::index_hash((1L, 2L)), 1014741498)
  assert_eq(Index::index_hash((-2L, -3L, 3L)), 391396059)
  let one = (0L, 0L, 0L)
  let a = (1L, 1L, 1L)
  let b = (3L, 1L, 1L)
  let eq = @lib.update(one, 1, @lib.update(a, 1, @lib.single(b, -1)))
  assert_eq(pivot(one, eq), b)
  assert_eq(pivot(one, @lib.undefine(b, eq)), a)
  try pivot(one, @lib.single(one, 1)) catch {
    Failure(msg) => assert_eq(msg, "choose_variable")
    e => raise e
  } noraise {
    _ => fail("A constant equation has no pivot")
  }
}
