///|
// Both atoms and definitions are collected by prepending in a left fold,
// so they appear in reverse Patricia traversal order.
fn[A] by_term(
  items : @list.List[A],
  key : (A) -> @kernel.Term,
) -> @list.List[A] {
  let entries = items.to_array().map(x => (ocaml_hash(Term(key(x))), x))
  entries.sort_by((a, b) => compare_keys(b.0, key(b.1), a.0, key(a.1)))
  @list.List(entries.map(p => p.1))
}

///|
// DIMACS numbering and the LRAT reader must use the same atom order.
pub fn atoms(tm : @kernel.Term) -> @list.List[@kernel.Term] raise {
  by_term(@basics.atoms(tm), x => x)
}

///|
pub fn definitions(
  defs : @lib.Func[@kernel.Term, @kernel.Term],
) -> @list.List[(@kernel.Term, @kernel.Term)] {
  let entries = @lib.foldl(
    (acc, k, v) => @list.cons((k, v), acc),
    @list.List([]),
    defs,
  )
  by_term(entries, p => p.0)
}
