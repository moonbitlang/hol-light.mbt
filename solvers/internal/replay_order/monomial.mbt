///|
// A polynomial is keyed by monomials, which are themselves maps. Its fold
// order depends on the hashes stored *inside* each OCaml monomial as well
// as the hash of the whole tree.
#derive(Eq, Compare)
priv enum MonomialTree {
  Empty
  Leaf(Int32, @list.List[(@kernel.Term, Int64)])
  Branch(Int32, Int32, MonomialTree, MonomialTree)
}

///|
fn monomial_tree(m : @lib.Func[@kernel.Term, Int64]) -> MonomialTree {
  let entries : Array[(Int32, @kernel.Term, Int64)] = []
  @lib.foldl((_, x, n) => entries.push((ocaml_hash(Term(x)), x, n)), (), m)
  entries.sort_by((a, b) => compare_keys(a.0, a.1, b.0, b.1))
  // In traversal order the two endpoints differ at the split bit, and
  // entries with equal hashes form one contiguous, key-sorted leaf.
  fn build(start : Int32, end : Int32) -> MonomialTree {
    let first = entries[start].0
    let diff = first ^ entries[end - 1].0
    if diff == 0 {
      let pairs = [ for i in start..<end => (entries[i].1, entries[i].2) ]
      return Leaf(first, @list.List(pairs))
    }
    let bit = diff & -diff
    let mut mid = start + 1
    while (entries[mid].0 & bit) == 0 {
      mid += 1
    }
    Branch(first & (bit - 1), bit, build(start, mid), build(mid, end))
  }
  if entries.is_empty() {
    Empty
  } else {
    build(0, entries.length())
  }
}

///|
// SOS enumerates its basis in the order obtained by folding the polynomial
// from the right. Keep the actual monomials for all algebraic operations.
pub fn[V] monomials(
  p : @lib.Func[@lib.Func[@kernel.Term, Int64], V],
) -> @list.List[@lib.Func[@kernel.Term, Int64]] {
  let entries : Array[(Int32, MonomialTree, @lib.Func[@kernel.Term, Int64])] = []
  @lib.foldl(
    (_, m, _) => {
      let tree = monomial_tree(m)
      entries.push((ocaml_hash(Tree(tree)), tree, m))
    },
    (),
    p,
  )
  entries.sort_by((a, b) => compare_keys(a.0, a.1, b.0, b.1))
  @list.List(entries.map(p => p.2))
}
