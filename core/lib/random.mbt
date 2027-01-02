// Deterministic seeded PRNG (SplitMix64) backing `random_init`, `random_bits`,
// and `random_int`.

///|
priv struct RandomState {
  mut state : UInt64
}

///|
/// Fixed non-zero default state before any `random_init` call (first 64
/// fractional bits of pi, distinct from `random_init(0L)`).
let random_default : RandomState = { state: 0x243f6a8885a308d3UL, }

///|
/// One SplitMix64 step (Steele, Lea, Flood 2014).
fn RandomState::next_u64(self : RandomState) -> UInt64 {
  self.state += 0x9e3779b97f4a7c15UL
  let mut z = self.state
  z = (z ^ (z >> 30)) * 0xbf58476d1ce4e5b9UL
  z = (z ^ (z >> 27)) * 0x94d049bb133111ebUL
  z ^ (z >> 31)
}

///|
/// `Random.init seed`: deterministically resets the default PRNG state.
pub fn random_init(seed : Int64) -> Unit {
  random_default.state = seed.reinterpret_as_uint64()
}

///|
/// `Random.bits ()`: 30 nonnegative random bits in `[0, 2^30 - 1]`.
pub fn random_bits() -> Int64 {
  (random_default.next_u64() >> 34).reinterpret_as_int64()
}

///|
/// `Random.int bound`: uniform random integer in `[0, bound - 1]`; raises
/// `@num.InvalidArgument("Random.int")` unless `0 < bound <= 2^30 - 1`.
pub fn random_int(bound : Int64) -> Int64 raise {
  if bound <= 0L || bound > 0x3FFFFFFFL {
    raise @num.InvalidArgument("Random.int")
  }
  let limit = 0x40000000L - 0x40000000L % bound
  for r = random_bits() {
    if r < limit {
      break r % bound
    }
    continue random_bits()
  }
}
