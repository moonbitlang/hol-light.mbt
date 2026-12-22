///|
// SDP variables are pairs (row, column) or triples (block, row, column).
// Their OCaml tuple header has tag 0 and size 2 or 3.
pub trait Index {
  fn index_hash(Self) -> Int32
}

///|
pub impl Index for (Int64, Int64) with fn index_hash(self) {
  let h = mix(0U, 2U << 10)
  finish(mix_int(mix_int(h, self.0), self.1))
}

///|
pub impl Index for (Int64, Int64, Int64) with fn index_hash(self) {
  let h = mix(0U, 3U << 10)
  finish(mix_int(mix_int(mix_int(h, self.0), self.1), self.2))
}

///|
// HOL Light chooses the first nonconstant variable in the equation.
// A different pivot changes the free variables and hence the SDPA matrices.
pub fn[K : Index + Compare, V] pivot(one : K, eq : @lib.Func[K, V]) -> K raise {
  let first : (Int32, K)? = @lib.foldl(
    (best, k, _) => {
      if k == one {
        return best
      }
      let h = Index::index_hash(k)
      match best {
        Some((h2, k2)) if compare_keys(h, k, h2, k2) >= 0 => best
        _ => Some((h, k))
      }
    },
    None,
    eq,
  )
  match first {
    None => raise Failure("choose_variable")
    Some((_, k)) => k
  }
}
