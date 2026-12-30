// Ordinary, executable MoonBit definitions lifted directly into HOL Light
// definitions by `tools/lift.mbtx` (with zero HOL string parsing).
//
// `EncodeMode`, `stream_encode_state_bytes`, and `cl_order` are taken verbatim
// from `certimoon/zlib.wasm`.

///|
#derive(Eq, Debug)
pub(all) enum EncodeMode {
  Store
  Fast
  Standard
}

///|
pub const STREAM_ENCODE_STORE_STATE_BYTES : Int32 = 98656

///|
pub const STREAM_ENCODE_FAST_STATE_BYTES : Int32 = 295264

///|
pub const STREAM_ENCODE_STANDARD_STATE_BYTES : Int32 = 459104

///|
pub fn stream_encode_state_bytes(mode : EncodeMode) -> Int32 {
  match mode {
    Store => STREAM_ENCODE_STORE_STATE_BYTES
    Fast => STREAM_ENCODE_FAST_STATE_BYTES
    Standard => STREAM_ENCODE_STANDARD_STATE_BYTES
  }
}

///|
pub fn cl_order(i : Int32) -> Int32 {
  if i < 3 {
    16 + i
  } else if i == 3 {
    0
  } else if (i & 1) == 0 {
    6 + (i >> 1)
  } else {
    9 - (i >> 1)
  }
}

///|
pub fn ashr1(x : Int32) -> Int32 {
  x >> 1
}

///|
pub fn ucmp_max_lt_one() -> Bool {
  0xFFFF_FFFFU < 1U
}

///|
pub fn byte_shr8() -> Byte {
  b'\xFF' >> 8
}

///|
pub fn byte_shl4(b : Byte) -> Byte {
  b << 4
}

///|
pub fn inc_int(x : Int32) -> Int32 {
  x + 1
}

///|
pub let answer_inc : Int32 = inc_int(41)

///|
#derive(Eq, Debug)
pub(all) enum Tree {
  Leaf(Int32)
  Node(Tree, Tree)
}

///|
pub fn mirror(t : Tree) -> Tree {
  match t {
    Leaf(n) => Leaf(n)
    Node(l, r) => Node(mirror(r), mirror(l))
  }
}

///|
#derive(Eq, Debug)
pub(all) struct Pair {
  a : Int32
  b : Int32
}

///|
pub fn diff_pair(p : Pair) -> Int32 {
  p.a - p.b
}

///|
pub fn adler_chunk(
  xs : @list.List[Byte],
  a : @hol_model.Nat,
  b : @hol_model.Nat,
) -> (@hol_model.Nat, @hol_model.Nat) {
  match xs {
    Empty => (a, b)
    More(x, tail=rest) => {
      let a1 = (a + @hol_model.byte_val(x)) % @hol_model.nat(65521)
      let b1 = (b + a1) % @hol_model.nat(65521)
      adler_chunk(rest, a1, b1)
    }
  }
}
