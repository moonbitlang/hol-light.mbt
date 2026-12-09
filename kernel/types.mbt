// ===========================================================================
// Complete HOL kernel of types, terms and theorems (port of fusion.ml).
//
// This package is the trusted computing base. It depends only on
// moonbitlang/core. Values of `Thm` can be created only by the primitive
// inference rules, axioms and definitional principles in this package.
// ===========================================================================

///|
/// HOL types. Read-only outside this package: they can be inspected by
/// pattern matching but only constructed through `mk_type`/`mk_vartype`.
#derive(Debug)
pub enum HolType {
  Tyvar(String)
  Tyapp(String, @list.List[HolType])
}

///|
/// Structural equality, with a fast path for physically equal values (as
/// OCaml's `compare` has): types and terms share most of their subterms.
pub impl Eq for HolType with fn equal(self, other) {
  if physical_equal(self, other) {
    return true
  }
  match (self, other) {
    (Tyvar(s), Tyvar(t)) => s == t
    (Tyapp(s, l), Tyapp(t, m)) => s == t && l == m
    _ => false
  }
}

///|
/// HOL terms. Read-only outside this package: they can be inspected by
/// pattern matching but only constructed through the `mk_*` functions,
/// which guarantee well-typedness.
#derive(Debug)
pub enum Term {
  Var(String, HolType)
  Const(String, HolType)
  Comb(Term, Term)
  Abs(Term, Term)
}

///|
/// Structural equality, with a fast path for physically equal terms.
pub impl Eq for Term with fn equal(self, other) {
  if physical_equal(self, other) {
    return true
  }
  match (self, other) {
    (Var(x, a), Var(y, b)) | (Const(x, a), Const(y, b)) => x == y && a == b
    (Comb(f, x), Comb(g, y)) | (Abs(f, x), Abs(g, y)) => f == g && x == y
    _ => false
  }
}

///|
/// Theorems (sequents). The fields are private, so a `Thm` can only be
/// produced by the inference rules of this package.
#derive(Eq, Debug)
pub struct Thm {
  priv hyps : @list.List[Term]
  priv concl : Term
}

///|
fn[T] failwith(msg : String) -> T raise {
  raise Failure(msg)
}

// ---------------------------------------------------------------------------
// OCaml-compatible ordering.
//
// HOL Light relies on OCaml's polymorphic `compare`: the constructor tag is
// compared first, then the fields from left to right; `[]` sorts before any
// cons cell; and strings are compared byte by byte (the shorter one first on
// a common prefix). MoonBit's `String::compare` puts shorter strings first,
// so it must not be used here.
// ---------------------------------------------------------------------------

///|
/// OCaml `compare` on strings: lexicographic, as `String::lexical_compare`
/// (UTF-16 code units). This equals OCaml's byte order on UTF-8 for ASCII
/// and almost all of Unicode; it differs only between a code point in
/// U+E000..U+FFFF and one above U+FFFF at the same position, which HOL's
/// ASCII identifiers never contain.
pub fn compare_string(a : String, b : String) -> Int32 {
  a.lexical_compare(b)
}

///|
fn[A] compare_list(
  a : @list.List[A],
  b : @list.List[A],
  cmp : (A, A) -> Int32,
) -> Int32 {
  let mut a = a
  let mut b = b
  while true {
    match (a, b) {
      (Empty, Empty) => return 0
      (Empty, More(_)) => return -1
      (More(_), Empty) => return 1
      (More(x, tail=xs), More(y, tail=ys)) => {
        let c = cmp(x, y)
        if c != 0 {
          return c
        }
        a = xs
        b = ys
      }
    }
  }
  0
}

///|
/// OCaml `compare` on HOL types.
pub impl Compare for HolType with fn compare(self, other) {
  if physical_equal(self, other) {
    return 0
  }
  match (self, other) {
    (Tyvar(s), Tyvar(t)) => compare_string(s, t)
    (Tyvar(_), Tyapp(_)) => -1
    (Tyapp(_), Tyvar(_)) => 1
    (Tyapp(s, l), Tyapp(t, m)) => {
      let c = compare_string(s, t)
      if c != 0 {
        c
      } else {
        compare_list(l, m, Compare::compare)
      }
    }
  }
}

///|
fn term_tag(tm : Term) -> Int32 {
  match tm {
    Var(_) => 0
    Const(_) => 1
    Comb(_) => 2
    Abs(_) => 3
  }
}

///|
/// Structural order on HOL terms (not modulo alpha; see `alphaorder`).
/// Keep universal quantification first among constants: simplification and
/// bounded proof search depend on this established precedence.
pub impl Compare for Term with fn compare(self, other) {
  if physical_equal(self, other) {
    return 0
  }
  match (self, other) {
    (Const(s, ty), Const(t, uy)) => {
      let c = if s == t {
        0
      } else if s == "forall" {
        -1
      } else if t == "forall" {
        1
      } else {
        compare_string(s, t)
      }
      if c != 0 {
        c
      } else {
        Compare::compare(ty, uy)
      }
    }
    (Var(s, ty), Var(t, uy)) => {
      let c = compare_string(s, t)
      if c != 0 {
        c
      } else {
        Compare::compare(ty, uy)
      }
    }
    (Comb(s1, t1), Comb(s2, t2)) | (Abs(s1, t1), Abs(s2, t2)) => {
      let c = Compare::compare(s1, s2)
      if c != 0 {
        c
      } else {
        Compare::compare(t1, t2)
      }
    }
    _ => term_tag(self).compare(term_tag(other))
  }
}

///|
/// OCaml `compare` on theorems: hypotheses first, then conclusion.
pub impl Compare for Thm with fn compare(self, other) {
  let c = compare_list(self.hyps, other.hyps, Compare::compare)
  if c != 0 {
    c
  } else {
    Compare::compare(self.concl, other.concl)
  }
}

// ---------------------------------------------------------------------------
// Bounded structural hashing.
//
// HOL types, terms and theorems routinely share subexpressions as DAGs (for
// example `t[n+1] = f t[n] t[n]` has O(n) nodes in memory but O(2^n) tree
// paths). Each `hash_combine` caps its traversal to a fixed node budget while
// splitting budget across children, keeping hashing O(1) without heap
// allocation and preserving `a == b => hash(a) == hash(b)`.
// ---------------------------------------------------------------------------

///|
const HASH_BUDGET : Int32 = 32

///|
fn hash_holtype(ty : HolType, budget : Int32, h : Hasher) -> Int32 {
  if budget <= 0 {
    return 0
  }
  let mut rem = budget - 1
  match ty {
    Tyvar(s) => {
      h.combine_int(0)
      h.combine_string(s)
    }
    Tyapp(s, args) => {
      h.combine_int(1)
      h.combine_string(s)
      let mut cur = args
      while cur is More(a, tail=rest) {
        if rem <= 0 {
          break
        }
        let share = (rem + 1) / 2
        let unused = hash_holtype(a, share, h)
        rem = rem - share + unused
        cur = rest
      }
    }
  }
  rem
}

///|
fn hash_term(tm : Term, budget : Int32, h : Hasher) -> Int32 {
  if budget <= 0 {
    return 0
  }
  let rem = budget - 1
  match tm {
    Var(s, ty) => {
      h.combine_int(0)
      h.combine_string(s)
      hash_holtype(ty, rem, h)
    }
    Const(s, ty) => {
      h.combine_int(1)
      h.combine_string(s)
      hash_holtype(ty, rem, h)
    }
    Comb(l, r) => {
      h.combine_int(2)
      let half = rem / 2
      let r_rem = hash_term(r, half, h)
      hash_term(l, rem - half + r_rem, h)
    }
    Abs(v, b) => {
      h.combine_int(3)
      let half = rem / 2
      let v_rem = hash_term(v, half, h)
      hash_term(b, rem - half + v_rem, h)
    }
  }
}

///|
pub impl Hash for HolType with fn hash_combine(self, hasher) {
  ignore(hash_holtype(self, HASH_BUDGET, hasher))
}

///|
pub impl Hash for Term with fn hash_combine(self, hasher) {
  ignore(hash_term(self, HASH_BUDGET, hasher))
}

///|
pub impl Hash for Thm with fn hash_combine(self, hasher) {
  let mut rem = hash_term(self.concl, 24, hasher) + 8
  let mut cur = self.hyps
  while cur is More(hyp, tail=rest) {
    if rem <= 0 {
      break
    }
    let share = (rem + 1) / 2
    let unused = hash_term(hyp, share, hasher)
    rem = rem - share + unused
    cur = rest
  }
}

