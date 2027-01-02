///|
/// Deterministic SplitMix64 PRNG (`random_init`, `random_bits`, `random_int`).
test "random PRNG determinism, bounds, and errors" {
  // Initial default state before any `random_init` call is non-degenerate and
  // yields 30-bit nonnegative values.
  let init_seq = Array::makei(8, _ => random_bits())
  for v in init_seq {
    assert_true(v >= 0L && v <= 0x3FFFFFFFL)
  }
  assert_true(init_seq[0] != init_seq[1] || init_seq[1] != init_seq[2])
  // Determinism: re-seeding reproduces the exact same sequence.
  random_init(0L)
  let seq0_a = Array::makei(8, _ => random_bits())
  random_init(0L)
  let seq0_b = Array::makei(8, _ => random_bits())
  assert_eq(seq0_a, seq0_b)
  assert_true(init_seq != seq0_a)
  // Distinct seeds produce distinct sequences.
  random_init(1L)
  let seq1 = Array::makei(8, _ => random_bits())
  random_init(-1L)
  let seq_neg = Array::makei(8, _ => random_bits())
  random_init(123456L)
  let seq_big = Array::makei(8, _ => random_bits())
  assert_true(seq0_a != seq1)
  assert_true(seq0_a != seq_neg)
  assert_true(seq1 != seq_neg)
  assert_true(seq1 != seq_big)
  // `random_bits` stays within `[0, 2^30 - 1]` over many draws.
  random_init(42L)
  for _ in 0..<128 {
    let v = random_bits()
    assert_true(v >= 0L && v <= 0x3FFFFFFFL)
  }
  // `random_int(bound)` stays within `[0, bound - 1]` and is deterministic.
  let bounds : Array[Int64] = [1L, 2L, 3L, 7L, 100L, 1000003L, 0x3FFFFFFFL]
  random_init(777L)
  let ints_a : Array[Int64] = []
  for b in bounds {
    for _ in 0..<16 {
      let v = random_int(b)
      assert_true(v >= 0L && v < b)
      ints_a.push(v)
    }
  }
  random_init(777L)
  let ints_b : Array[Int64] = []
  for b in bounds {
    for _ in 0..<16 {
      ints_b.push(random_int(b))
    }
  }
  assert_eq(ints_a, ints_b)
  // Invalid bounds (`<= 0` or `> 2^30 - 1`) raise `@num.InvalidArgument`.
  let invalid_bounds : Array[Int64] = [
    0L, -1L, -9223372036854775808L, 0x40000000L, 9223372036854775807L,
  ]
  for b in invalid_bounds {
    let raised = try {
      ignore(random_int(b))
      false
    } catch {
      @num.InvalidArgument(msg) => msg == "Random.int"
      _ => false
    }
    assert_true(raised)
  }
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
/// gp's factorint output (values from PARI/GP 2.x).
test "gp factorint emulation" {
  let f = (s : String) => gp_factorint(try! @string.parse_bigint(s))
  inspect(f("12000000084"), content="[2, 2; 3, 1; 1000000007, 1]")
  inspect(f("65535"), content="[3, 1; 5, 1; 17, 1; 257, 1]")
  inspect(f("2"), content="Mat([2, 1])")
  // 0, 1, strong pseudoprimes to many bases, squares, large primes
  inspect(f("0"), content="Mat([0, 1])")
  inspect(f("1"), content="matrix(0,2)")
  inspect(
    f("3317044064679887385961981"),
    content="[1287836182261, 1; 2575672364521, 1]",
  )
  inspect(f("3215031751"), content="[151, 1; 751, 1; 28351, 1]")
  inspect(
    f("3825123056546413051"),
    content="[149491, 1; 747451, 1; 34233211, 1]",
  )
  inspect(
    f("318665857834031151167461"),
    content="[399165290221, 1; 798330580441, 1]",
  )
  inspect(
    f("5316911983139663487003542222693990401"),
    content="Mat([2305843009213693951, 2])",
  )
  inspect(
    f("618970019642690137449562111"),
    content="Mat([618970019642690137449562111, 1])",
  )
  inspect(
    f("4951760154835678088235319297"),
    content="[2147483647, 1; 2305843009213693951, 1]",
  )
  inspect(
    f("1000000000000000000000000000057"),
    content="Mat([1000000000000000000000000000057, 1])",
  )
  inspect(
    f("1180591620717411303423"),
    content="[3, 1; 11, 1; 31, 1; 43, 1; 71, 1; 127, 1; 281, 1; 86171, 1; 122921, 1]",
  )
  inspect(
    sys_command(
      "echo 'print(factorint(65537))  \n quit' | gp >/tmp/x.out 2>/dev/null",
    ),
    content="0",
  )
  // the lines joined: no final newline, as lib.ml's
  inspect(string_of_file("/tmp/x.out"), content="Mat([65537, 1])")
  sys_remove("/tmp/x.out") catch {
    _ => ()
  }
  inspect(sys_file_exists("/tmp/x.out"), content="false")
  inspect(sys_command("ls"), content="127")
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
