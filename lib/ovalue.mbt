// ===========================================================================
// Polymorphic comparison and hashing, delegating to MoonBit's `Compare` and
// `Hash` traits.
// ===========================================================================

///|
/// Structural comparison (`Compare::compare`).
pub fn[T : Compare] compare(x : T, y : T) -> Int32 {
  x.compare(y)
}

///|
/// Deterministic nonnegative 30-bit hash (`Hash::hash_combine` with fixed
/// `seed=0`), masked so Patricia-tree branch bitmasks (`b - 1`, `b1 < b2`) in
/// `Func` stay within signed 32-bit range across all backends.
pub fn[T : Hash] hash(x : T) -> Int32 {
  let h = Hasher(seed=0)
  x.hash_combine(h)
  h.finalize() & 0x3FFFFFFF
}
