// Ordinary, executable MoonBit definitions lifted directly into HOL Light
// definitions by `tools/lift` (with zero HOL string parsing).
//
// `EncodeMode`, `stream_encode_state_bytes`, and `cl_order` are taken verbatim
// from `certimoon/zlib.wasm`.

///|
#derive(Eq, Debug)
enum EncodeMode {
  Store
  Fast
  Standard
}

///|
const STREAM_ENCODE_STORE_STATE_BYTES : Int32 = 98656

///|
const STREAM_ENCODE_FAST_STATE_BYTES : Int32 = 295264

///|
const STREAM_ENCODE_STANDARD_STATE_BYTES : Int32 = 459104

///|
#hol.spec
fn stream_encode_state_bytes(mode : EncodeMode) -> Int32 {
  match mode {
    Store => STREAM_ENCODE_STORE_STATE_BYTES
    Fast => STREAM_ENCODE_FAST_STATE_BYTES
    Standard => STREAM_ENCODE_STANDARD_STATE_BYTES
  }
}

///|
#hol.spec
fn cl_order(i : Int32) -> Int32 {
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
#hol.spec
fn ashr1(x : Int32) -> Int32 {
  x >> 1
}

///|
#hol.spec
fn ucmp_max_lt_one() -> Bool {
  0xFFFF_FFFFU < 1U
}

///|
#hol.spec
fn byte_shr8() -> Byte {
  b'\xFF' >> 8
}

///|
#hol.spec
fn byte_shl4(b : Byte) -> Byte {
  b << 4
}

///|
fn inc_int(x : Int32) -> Int32 {
  x + 1
}

///|
#hol.spec
let answer_inc : Int32 = inc_int(41)

///|
#derive(Eq, Debug)
enum Tree {
  Leaf(Int32)
  Node(Tree, Tree)
}

///|
#hol.spec
fn mirror(t : Tree) -> Tree {
  match t {
    Leaf(n) => Leaf(n)
    Node(l, r) => Node(mirror(r), mirror(l))
  }
}

///|
#derive(Eq, Debug)
struct Pair {
  a : Int32
  b : Int32
}

///|
#hol.spec
fn diff_pair(p : Pair) -> Int32 {
  p.a - p.b
}

///|
#hol.spec
fn adler_chunk(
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
