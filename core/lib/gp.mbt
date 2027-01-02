// Pure integer factorization (Baillie-PSW probable-prime test + Pollard rho,
// Brent's variant with batched gcds), used by `library/pocklington` and
// `library/pratt` to guide construction of primality certificates that the
// kernel checks.

///|
let big0 : @bigint.BigInt = @bigint.BigInt::from_int(0)

///|
let big1 : @bigint.BigInt = @bigint.BigInt::from_int(1)

///|
let big2 : @bigint.BigInt = @bigint.BigInt::from_int(2)

///|
/// `a mod n` in [0, n) for n > 0.
fn big_modp(a : @bigint.BigInt, n : @bigint.BigInt) -> @bigint.BigInt {
  let r = a % n
  if r < big0 {
    r + n
  } else {
    r
  }
}

///|
/// floor(sqrt(n)) for n >= 0 (Newton's method).
fn big_isqrt(n : @bigint.BigInt) -> @bigint.BigInt {
  if n < big2 {
    return n
  }
  for x = big1.shl((n.bit_length() + 1) / 2) {
    let y = (x + n / x).shr(1)
    if y >= x {
      break x
    }
    continue y
  }
}

///|
/// The Jacobi symbol (a/n) for odd n > 0.
fn big_jacobi(a : @bigint.BigInt, n : @bigint.BigInt) -> Int32 {
  let big3 = @bigint.BigInt::from_int(3)
  let big4 = @bigint.BigInt::from_int(4)
  let big5 = @bigint.BigInt::from_int(5)
  let big8 = @bigint.BigInt::from_int(8)
  for a = big_modp(a, n), n = n, t = 1; !a.is_zero(); {
    if (a % big2).is_zero() {
      let r = n % big8
      continue a.shr(1), n, if r == big3 || r == big5 { -t } else { t }
    }
    // Quadratic reciprocity for odd a and n.
    let flip = n % big4 == big3 && a % big4 == big3
    continue n % a, a, if flip { -t } else { t }
  } nobreak {
    if n == big1 {
      t
    } else {
      0
    }
  }
}

///|
/// Strong Fermat test to base `a` for odd n > 2.
fn strong_fermat(n : @bigint.BigInt, a : @bigint.BigInt) -> Bool {
  let nm1 = n - big1
  let s = nm1.ctz()
  let d = nm1.shr(s)
  let mut x = a.pow(d, modulus=n)
  if x == big1 || x == nm1 {
    return true
  }
  for _ in 1..<s {
    x = x * x % n
    if x == nm1 {
      return true
    }
  }
  false
}

///|
/// Strong Lucas probable-prime test with Selfridge's parameters (D the
/// first of 5, -7, 9, -11, ... with (D/n) = -1; P = 1, Q = (1 - D) / 4), for
/// odd n > 47 that is not a perfect square.
fn strong_lucas(n : @bigint.BigInt) -> Bool {
  let dd = for dd = 5 {
    let j = big_jacobi(@bigint.BigInt::from_int(dd), n)
    if j == -1 {
      break dd
    }
    if j == 0 {
      return false
    }
    continue if dd > 0 { -(dd + 2) } else { -dd + 2 }
  }
  let d = @bigint.BigInt::from_int(dd)
  let q = big_modp(@bigint.BigInt::from_int((1 - dd) / 4), n)
  let np1 = n + big1
  let s = np1.ctz()
  let k = np1.shr(s)
  // x / 2 mod n
  let half = (x : @bigint.BigInt) => {
    let x = if (x % big2).is_zero() { x } else { x + n }
    big_modp(x.shr(1), n)
  }
  // U_k, V_k and Q^k, from the top bit of k down (P = 1)
  let mut u = big1
  let mut v = big1
  let mut qk = q
  for i = k.bit_length() - 2; i >= 0; i = i - 1 {
    u = u * v % n
    v = big_modp(v * v - qk - qk, n)
    qk = qk * qk % n
    if !(k.shr(i) % big2).is_zero() {
      let u1 = half(u + v)
      let v1 = half(big_modp(d * u, n) + v)
      u = u1
      v = v1
      qk = qk * q % n
    }
  }
  if u.is_zero() || v.is_zero() {
    return true
  }
  for _ in 1..<s {
    v = big_modp(v * v - qk - qk, n)
    qk = qk * qk % n
    if v.is_zero() {
      return true
    }
  }
  false
}

///|
/// Baillie-PSW probable-prime test, as PARI's (no BPSW pseudoprime is
/// known), so the factors agree with gp's.
fn is_probable_prime(n : @bigint.BigInt) -> Bool {
  if n < big2 {
    return false
  }
  for p in [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47] {
    let bp = @bigint.BigInt::from_int(p)
    if n == bp {
      return true
    }
    if (n % bp).is_zero() {
      return false
    }
  }
  if !strong_fermat(n, big2) {
    return false
  }
  let r = big_isqrt(n)
  if r * r == n {
    return false
  }
  strong_lucas(n)
}

///|
fn big_gcd_(a : @bigint.BigInt, b : @bigint.BigInt) -> @bigint.BigInt {
  for a = a, b = b; !b.is_zero(); {
    continue b, a % b
  } nobreak {
    a
  }
}

///|
/// floor(n^(1/k)) for n >= 0, k >= 1 (Newton's method).
fn big_iroot(n : @bigint.BigInt, k : Int32) -> @bigint.BigInt {
  if n < big2 || k == 1 {
    return n
  }
  let bk = @bigint.BigInt::from_int(k)
  let bk1 = @bigint.BigInt::from_int(k - 1)
  for x = big1.shl(n.bit_length() / k + 1) {
    let y = (bk1 * x + n / x.pow(bk1)) / bk
    if y >= x {
      break x
    }
    continue y
  }
}

///|
/// `Some((r, k))` with n = r^k, k >= 2 maximal-first, for n >= 2.
fn perfect_power(n : @bigint.BigInt) -> (@bigint.BigInt, Int32)? {
  for k = n.bit_length(); k >= 2; k = k - 1 {
    let r = big_iroot(n, k)
    if r >= big2 && r.pow(@bigint.BigInt::from_int(k)) == n {
      return Some((r, k))
    }
  }
  None
}

///|
/// A nontrivial factor of odd composite `n` that is not a perfect power
/// (Pollard rho, Brent's variant with batched gcds).
fn rho_factor(n : @bigint.BigInt) -> @bigint.BigInt {
  fn attempt(c : @bigint.BigInt) -> @bigint.BigInt {
    let f = (x : @bigint.BigInt) => (x * x + c) % n
    let batch_size = 128
    for r = 1, y = big2, q = big1 {
      let x = y
      let advanced = for _ in 0..<r; y = y {
        continue f(y)
      } nobreak {
        y
      }
      let (y, q) = for k = 0, start = advanced, q = q; k < r; {
        let count = @cmp.minimum(batch_size, r - k)
        let (y, q) = for _ in 0..<count; y = start, q = q {
          let next = f(y)
          let diff = if x > next { x - next } else { next - x }
          continue next, q * diff % n
        } nobreak {
          (y, q)
        }
        let g = big_gcd_(q, n)
        if g == big1 {
          continue k + count, y, q
        }
        if g != n {
          return g
        }
        // Backtrack one step at a time from the last batch.
        for ys = start {
          let next = f(ys)
          let diff = if x > next { x - next } else { next - x }
          let g = big_gcd_(diff, n)
          if g != big1 {
            return g
          }
          continue next
        }
      } nobreak {
        (start, q)
      }
      continue r * 2, y, q
    }
  }

  for c = big1 {
    let g = attempt(c)
    if g != n {
      break g
    }
    continue c + big1
  }
}

///|
/// The prime factors of `n` (with repetition).
fn prime_factors(n : @bigint.BigInt, acc : Array[@bigint.BigInt]) -> Unit {
  if n == big1 {
    return
  }
  if is_probable_prime(n) {
    acc.push(n)
    return
  }
  // small factors by trial division first
  for p in [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47] {
    let bp = @bigint.BigInt::from_int(p)
    if (n % bp).is_zero() {
      acc.push(bp)
      prime_factors(n / bp, acc)
      return
    }
  }
  match perfect_power(n) {
    Some((r, k)) =>
      for _ in 0..<k {
        prime_factors(r, acc)
      }
    None => {
      let d = rho_factor(n)
      prime_factors(d, acc)
      prime_factors(n / d, acc)
    }
  }
}

///|
/// Prime factorization of a non-negative integer `n` as sorted `(prime, exponent)`
/// pairs (`0` -> `[(0, 1)]`, `1` -> `[]`). Raises `Failure` if `n < 0`.
pub fn factorint(n : @bigint.BigInt) -> Array[(@bigint.BigInt, Int32)] raise {
  if n < big0 {
    raise Failure("factorint: negative integer")
  }
  if n.is_zero() {
    return [(big0, 1)]
  }
  if n == big1 {
    return []
  }
  let fs = []
  prime_factors(n, fs)
  fs.sort_by((a, b) => a.compare(b))
  let rows : Array[(@bigint.BigInt, Int32)] = []
  for p in fs {
    if rows.length() > 0 && rows[rows.length() - 1].0 == p {
      rows[rows.length() - 1] = (p, rows[rows.length() - 1].1 + 1)
    } else {
      rows.push((p, 1))
    }
  }
  rows
}
