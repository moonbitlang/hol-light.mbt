// Non-trivial OCaml `Big_int` operations used by `formal_ineqs/`
// (Euclidean division, integer square root, sign, and integer power).

///|
/// `Big_int.quomod_big_int`: Euclidean division (the remainder is not
/// negative); `Division_by_zero` for a zero divisor.
pub fn quomod_big_int(
  a : @bigint.BigInt,
  b : @bigint.BigInt,
) -> (@bigint.BigInt, @bigint.BigInt) raise {
  if b.is_zero() {
    raise DivisionByZero
  }
  let q = a / b
  let r = a % b
  if r < big_zero {
    if b > big_zero {
      (q - 1N, r + b)
    } else {
      (q + 1N, r - b)
    }
  } else {
    (q, r)
  }
}

///|
/// `Big_int.div_big_int`: the quotient of `quomod_big_int`.
pub fn div_big_int(
  a : @bigint.BigInt,
  b : @bigint.BigInt,
) -> @bigint.BigInt raise {
  quomod_big_int(a, b).0
}

///|
/// `Big_int.mod_big_int`: the remainder of `quomod_big_int` (not negative).
pub fn mod_big_int(
  a : @bigint.BigInt,
  b : @bigint.BigInt,
) -> @bigint.BigInt raise {
  quomod_big_int(a, b).1
}

///|
/// `Big_int.sign_big_int`: -1, 0 or 1.
pub fn sign_big_int(a : @bigint.BigInt) -> Int64 {
  if a < big_zero {
    -1L
  } else if a > big_zero {
    1L
  } else {
    0L
  }
}

///|
/// `Big_int.sqrt_big_int`: the integer square root, rounded down;
/// `Invalid_argument` for a negative number.
pub fn sqrt_big_int(a : @bigint.BigInt) -> @bigint.BigInt raise {
  if a < big_zero {
    raise InvalidArgument("sqrt_big_int: negative argument")
  }
  if a.is_zero() {
    return big_zero
  }
  // Newton's iteration from above
  for x = a, y = (a + 1N) / 2N; y < x; {
    continue y, (y + a / y) / 2N
  } nobreak {
    x
  }
}

///|
/// `Big_int.power_int_positive_int a n`: `a` to the `n`, `n >= 0`.
pub fn power_int_positive_int(a : Int64, n : Int64) -> @bigint.BigInt raise {
  if n < 0L {
    raise InvalidArgument("power_int_positive_int")
  }
  for e = n, b = @bigint.BigInt::from_int64(a), r = 1N; e > 0L; {
    let r = if e % 2L == 1L { r * b } else { r }
    continue e / 2L, b * b, r
  } nobreak {
    r
  }
}
