// Pure, executable MoonBit specification primitives with 1-to-1 HOL Light
// semantics, recognized explicitly by `tools/lift.mbtx` via qualified
// `@hol_model.<name>` bindings (so unqualified user functions are never
// silently overridden).

///|
/// Mathematical natural number corresponding to HOL Light `num`
/// (with saturating subtraction and total division/modulo by 0 matching HOL's
/// `DIV`/`MOD` conventions on non-zero divisors).
#derive(Eq, Compare, Debug)
pub struct Nat(BigInt)

///|
pub fn Nat::to_bigint(self : Nat) -> BigInt {
  self.0
}

///|
pub fn Nat::from_int(n : Int32) -> Nat {
  Nat(if n < 0 { 0N } else { BigInt::from_int(n) })
}

///|
pub fn nat(n : Int32) -> Nat {
  Nat::from_int(n)
}

///|
pub fn nat_succ(n : Nat) -> Nat {
  Nat(n.0 + 1N)
}

///|
pub fn nat_pow(base : Nat, exp : Nat) -> Nat {
  let mut acc = 1N
  let mut b = base.0
  let mut e = exp.0
  while e > 0N {
    if e % 2N == 1N {
      acc = acc * b
    }
    b = b * b
    e = e / 2N
  }
  Nat(acc)
}

///|
pub impl Add for Nat with fn add(self, other) {
  Nat(self.0 + other.0)
}

///|
pub impl Sub for Nat with fn sub(self, other) {
  Nat(if self.0 <= other.0 { 0N } else { self.0 - other.0 })
}

///|
pub impl Mul for Nat with fn mul(self, other) {
  Nat(self.0 * other.0)
}

///|
pub impl Div for Nat with fn div(self, other) {
  Nat(if other.0 == 0N { 0N } else { self.0 / other.0 })
}

///|
pub impl Mod for Nat with fn mod(self, other) {
  Nat(if other.0 == 0N { self.0 } else { self.0 % other.0 })
}

///|
pub fn byte_val(b : Byte) -> Nat {
  Nat(BigInt::from_int(b.to_int()))
}

///|
pub fn u32_val(w : UInt32) -> Nat {
  Nat(BigInt::from_uint(w))
}

///|
pub fn u64_val(w : UInt64) -> Nat {
  Nat(BigInt::from_uint64(w))
}

///|
pub fn word8(n : Nat) -> Byte {
  (n.0 % 256N).to_int().to_byte()
}

///|
pub fn word32(n : Nat) -> UInt32 {
  (n.0 % 4294967296N).to_uint()
}

///|
pub fn[T] list_length(xs : @list.List[T]) -> Nat {
  Nat(BigInt::from_int(xs.length()))
}

///|
pub fn[T] list_append(xs : @list.List[T], ys : @list.List[T]) -> @list.List[T] {
  xs.concat(ys)
}

///|
pub fn[T] list_reverse(xs : @list.List[T]) -> @list.List[T] {
  xs.rev()
}
