// Solver recordings were made by OCaml HOL Light. Its Patricia maps branch
// on the low bits of Hashtbl.hash first. Reproduce that order only where it
// determines the solver input, independently of MoonBit's map representation.

///|
fn mix(h : UInt32, word : UInt32) -> UInt32 {
  let k = word * 0xcc9e2d51U
  let k = ((k << 15) | (k >> 17)) * 0x1b873593U
  let h = h ^ k
  ((h << 13) | (h >> 19)) * 5U + 0xe6546b64U
}

///|
fn mix_int(h : UInt32, n : Int64) -> UInt32 {
  // caml_hash_mix_intnat on a tagged OCaml integer.
  let d = n * 2L + 1L
  mix(h, ((d >> 32) ^ (d >> 63) ^ d).to_int().reinterpret_as_uint())
}

///|
fn finish(h : UInt32) -> Int32 {
  let h = (h ^ (h >> 16)) * 0x85ebca6bU
  let h = (h ^ (h >> 13)) * 0xc2b2ae35U
  ((h ^ (h >> 16)) & 0x3fffffffU).reinterpret_as_int()
}

///|
// Compare the first differing branch. A leaf holds colliding keys in
// ascending structural order.
fn[K : Compare] compare_keys(h : Int32, k : K, h2 : Int32, k2 : K) -> Int32 {
  let diff = h ^ h2
  if diff == 0 {
    k.compare(k2)
  } else {
    let bit = diff & -diff
    (h & bit).compare(h2 & bit)
  }
}

///|
// The fields reachable from HOL terms and monomials in OCaml.
priv enum Field {
  Term(@kernel.Term)
  Type(@kernel.HolType)
  Types(@list.List[@kernel.HolType])
  Name(String)
  Tree(MonomialTree)
  Bindings(@list.List[(@kernel.Term, Int64)])
  Binding(@kernel.Term, Int64)
  Number(Int64)
}

///|
fn mix_string(h : UInt32, s : String) -> UInt32 {
  let bytes = @utf8.encode(s)
  let mut h = h
  for i = 0; i < bytes.length(); i = i + 4 {
    let mut word = 0U
    for j in 0..<4 {
      if i + j >= bytes.length() {
        break
      }
      word = word | (bytes[i + j].to_uint() << (8 * j))
    }
    h = mix(h, word)
  }
  h ^ bytes.length().reinterpret_as_uint()
}

///|
// caml_hash(10, 100, 0, value) visits at most 100 fields breadth first,
// counting only strings and immediate integers towards the limit of 10.
fn ocaml_hash(value : Field) -> Int32 {
  let queue = [value]
  let mut h = 0U
  let mut remaining = 10
  fn block(tag : UInt32, a : Field, b : Field) {
    h = mix(h, (2U << 10) | tag)
    queue.push(a)
    queue.push(b)
  }
  for i = 0; i < queue.length() && i < 100 && remaining > 0; i = i + 1 {
    match queue[i] {
      Term(Var(name, ty)) => block(0U, Name(name), Type(ty))
      Term(Const(name, ty)) => block(1U, Name(name), Type(ty))
      Term(Comb(f, x)) => block(2U, Term(f), Term(x))
      Term(Abs(v, body)) => block(3U, Term(v), Term(body))
      Type(Tyvar(name)) => {
        h = mix(h, 1U << 10)
        queue.push(Name(name))
      }
      Type(Tyapp(name, args)) => block(1U, Name(name), Types(args))
      Types(More(ty, tail=rest)) => block(0U, Type(ty), Types(rest))
      Tree(Leaf(k, entries)) =>
        block(0U, Number(k.to_int64()), Bindings(entries))
      Tree(Branch(prefix, bit, left, right)) => {
        h = mix(h, (4U << 10) | 1U)
        queue.push(Number(prefix.to_int64()))
        queue.push(Number(bit.to_int64()))
        queue.push(Tree(left))
        queue.push(Tree(right))
      }
      Bindings(More((tm, n), tail=rest)) =>
        block(0U, Binding(tm, n), Bindings(rest))
      Binding(tm, n) => block(0U, Term(tm), Number(n))
      Tree(Empty) | Types(Empty) | Bindings(Empty) => {
        h = mix_int(h, 0L)
        remaining -= 1
      }
      Number(n) => {
        h = mix_int(h, n)
        remaining -= 1
      }
      Name(s) => {
        h = mix_string(h, s)
        remaining -= 1
      }
    }
  }
  finish(h)
}
