// ===========================================================================
// Deterministic hashing via MoonBit's `Hash` trait.
// ===========================================================================

///|
/// Deterministic nonnegative 30-bit hash (`Hash::hash_combine` with fixed
/// `seed=0`), masked so Patricia-tree branch bitmasks (`b - 1`, `b1 < b2`) in
/// `Func` stay within signed 32-bit range across all backends.
pub fn[T : Hash] hash(x : T) -> Int32 {
  let h = Hasher(seed=0)
  x.hash_combine(h)
  h.finalize() & 0x3FFFFFFF
}
