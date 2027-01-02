///|
fn hex(b : Bytes) -> String {
  let digits = "0123456789abcdef"
  let sb = StringBuilder()
  for x in b {
    sb.write_char(digits[x.to_int() >> 4].unsafe_to_char())
    sb.write_char(digits[x.to_int() & 15].unsafe_to_char())
  }
  sb.to_string()
}

///|
/// Values from OCaml 4.14 (Digest.string, Random.bits/int/init/full_init).
test "md5 and Random match OCaml 4.14" {
  inspect(hex(md5(b"")), content="d41d8cd98f00b204e9800998ecf8427e")
  inspect(hex(md5(b"x0")), content="e50eb7598b580311bab8f39bb8f4815b")
  let show = (xs : Array[Int64]) => xs.map(x => x.to_string()).join(" ")
  inspect(
    show(Array::makei(5, _ => random_bits())),
    content="89809344 994326685 290180182 366831641 332180439",
  )
  random_init(0)
  inspect(
    show(Array::makei(5, _ => random_bits())),
    content="218040752 178628190 911923154 33712936 1041571162",
  )
  let ints = []
  for i in 0..<8 {
    ints.push(random_int((i * 7 + 3).to_int64()))
  }
  inspect(show(ints), content="1 8 5 2 8 14 43 18")
  random_init(123456)
  inspect(random_int(0x3FFFFFFFL), content="353840024")
}

///|
test "range includes the minimum Int64 without wrapping" {
  let low = -9223372036854775808L
  assert_eq(range(low, low + 1L).to_array(), [low, low + 1L])
  assert_true(range(low + 1L, low).is_empty())
}

///|
/// OCaml 4.14's List.sort calls `cmp 1 2` first on [1; 2].
test "list_sort compares like OCaml" {
  let calls = []
  let r = list_sort(
    (x : Int32, y : Int32) => {
      calls.push("\{x},\{y}")
      x.compare(y)
    },
    @list.List([5, 3, 8, 1, 9, 2, 7]),
  )
  @debug.debug_inspect(r.to_array(), content="[1, 2, 3, 5, 7, 8, 9]")
  inspect(
    calls.join(" "),
    content="5,3 3,8 5,8 1,9 2,7 1,2 9,2 9,7 8,9 8,7 5,7 5,2 3,2",
  )
}

///|
/// Hash and compare on floats via MoonBit's `Hash` and `Compare`.
test "floats hash and compare" {
  inspect(hash(1.5) >= 0, content="true")
  inspect(hash(1.5) == hash(1.5), content="true")
  inspect(hash((2.0, 3)) >= 0, content="true")
  inspect(Compare::compare(2.0, 1.5), content="1")
  inspect(Compare::compare(1.5, 2.0), content="-1")
  inspect(Compare::compare(1.5, 1.5), content="0")
}

///|
/// Hash and compare on `Num` via MoonBit's `Hash` and `Compare`.
test "num hash and compare" {
  let two = @num.num_of_int(2)
  inspect(hash(@num.num_of_int(5)) >= 0, content="true")
  inspect(
    hash(@num.num_of_int(5)) == hash(@num.div_num(@num.num_of_int(10), two)),
    content="true",
  )
  inspect(hash(@num.power_num(two, @num.num_of_int(100))) >= 0, content="true")
  inspect(
    Compare::compare(@num.num_of_int(0), @num.div_num(@num.num_of_int(-1), two)),
    content="1",
  )
}

///|
/// Prime factorization (checked against PARI/GP 2.x `factorint`).
test "factorint" {
  let f = (s : String) => {
    let rows = factorint(try! @string.parse_bigint(s))
    rows.map(r => r.0.to_string() + "^" + r.1.to_string()).join("*")
  }
  inspect(f("12000000084"), content="2^2*3^1*1000000007^1")
  inspect(f("65535"), content="3^1*5^1*17^1*257^1")
  inspect(f("2"), content="2^1")
  // 0, 1, strong pseudoprimes to many bases, squares, large primes
  inspect(f("0"), content="0^1")
  inspect(f("1"), content="")
  inspect(f("65537"), content="65537^1")
  inspect(
    f("3317044064679887385961981"),
    content="1287836182261^1*2575672364521^1",
  )
  inspect(f("3215031751"), content="151^1*751^1*28351^1")
  inspect(f("3825123056546413051"), content="149491^1*747451^1*34233211^1")
  inspect(
    f("318665857834031151167461"),
    content="399165290221^1*798330580441^1",
  )
  inspect(
    f("5316911983139663487003542222693990401"),
    content="2305843009213693951^2",
  )
  inspect(
    f("618970019642690137449562111"),
    content="618970019642690137449562111^1",
  )
  inspect(
    f("4951760154835678088235319297"),
    content="2147483647^1*2305843009213693951^1",
  )
  inspect(
    f("1000000000000000000000000000057"),
    content="1000000000000000000000000000057^1",
  )
  inspect(
    f("1180591620717411303423"),
    content="3^1*11^1*31^1*43^1*71^1*127^1*281^1*86171^1*122921^1",
  )
  let neg_res = try {
    ignore(factorint(@bigint.BigInt::from_int(-5)))
    "ok"
  } catch {
    Failure(msg) => msg
    _ => "other"
  }
  inspect(neg_res, content="factorint: negative integer")
}

///|
/// Expected values for `int_of_string` (64-bit parse narrowed to 32-bit Int;
/// failures as "!").
test "int_of_string" {
  let cases = [
    "0", "12", "-12", "+7", "1_000", "_1", "0x1f", "0X1F", "0o17", "0b101", "0u42",
    "-0xffffffffffffffff", "-0u18446744073709551615", "2147483647", "2147483648",
    "-2147483648", "0x", "12a", "", "-", "0xffffffff", "9223372036854775808",
  ]
  inspect(
    cases
    .map(c => {
      let r = int_of_string(c).to_string() catch { _ => "!" }
      c + "=" + r
    })
    .join(" "),
    content="0=0 12=12 -12=-12 +7=7 1_000=1000 _1=! 0x1f=31 0X1F=31 0o17=15 0b101=5 0u42=42 -0xffffffffffffffff=1 -0u18446744073709551615=1 2147483647=2147483647 2147483648=! -2147483648=-2147483648 0x=! 12a=! =! -=! 0xffffffff=! 9223372036854775808=!",
  )
}

///|
/// `frexp` against OCaml 4.14 (mantissa bits, exponent).
test "float_frexp matches OCaml" {
  let check = (x : Double, mbits : UInt64, e : Int64) => {
    let (m, e1) = float_frexp(x)
    assert_eq(m.reinterpret_as_uint64(), mbits)
    assert_eq(e1, e)
  }
  check(0.0, 0UL, 0L)
  check(1.0, 4602678819172646912UL, 1L)
  check(-3.5, 13829428555747950592UL, 2L)
  check(1.0e-310, 4603356717229943552UL, -1029L)
  check(5.0e-324, 4602678819172646912UL, -1073L)
  check(1.7976931348623157e308, 4607182418800017407UL, 1024L)
  check(0.1, 4605380978949069210UL, -3L)
  check(1024.0, 4602678819172646912UL, 11L)
}

///|
test "float_ldexp gives the bits of OCaml 4.14's ldexp" {
  let cases : Array[(Double, Int64)] = [
    (0.5, 1L),
    (0.75, 25L),
    (0.6180339887, 53L),
    (-0.5, -3L),
    (1.0, 1023L),
    (1.0, 1024L),
    (1.0, -1022L),
    (1.0, -1074L),
    (1.0, -1075L),
    (0.0, 5000L),
    (3.0, 2000L),
    (3.0, -3000L),
    (0.3, -1070L),
    (1.7976931348623157e308, -2098L),
  ]
  inspect(
    cases
    .map(c => float_ldexp(c.0, c.1).reinterpret_as_int64().to_string())
    .join(" "),
    // Int64.bits_of_float (ldexp x n) in OCaml 4.14.1, in the same order
    content="4607182418800017408 4717520609670594560 4842432755078335947 -4634204016564240384 9214364837600034816 9218868437227405312 4503599627370496 1 0 0 9218868437227405312 0 5 1",
  )
}
