// Translated from upstream Formal_ineqs/informal/informal_atn.hl; edit this file directly.

///|
/// `halfatn_pos_hi`
pub fn halfatn_pos_hi(x1 : Int64, x2 : @informal_float.Ifloat) -> @informal_float.Ifloat raise {
  let pp = x1
  let t = x2
  let a = @informal_float.mul_float_lo(pp, t, t)
  let b = @informal_float.add_float_lo(pp, @informal_float.float1(), a)
  let c = @informal_float.sqrt_float_lo(pp, b)
  let x1_1 = @informal_float.add_float_lo(pp, c, @informal_float.float1())
  let _ = if (@informal_float.sign_float(x1_1.0, x1_1.1, x1_1.2) == false) {
    ()
  } else {
    raise @lib.AssertFailure("tscript.ml:39:10")
  }
  let hi = @informal_float.div_float_hi(pp, t, x1_1)
  hi
}

///|
/// `halfatn_pos_lo`
pub fn halfatn_pos_lo(x3 : Int64, x4 : @informal_float.Ifloat) -> @informal_float.Ifloat raise {
  let pp = x3
  let t = x4
  let a = @informal_float.mul_float_hi(pp, t, t)
  let b = @informal_float.add_float_hi(pp, @informal_float.float1(), a)
  let c = @informal_float.sqrt_float_hi(pp, b)
  let r = @informal_float.add_float_hi(pp, c, @informal_float.float1())
  let lo = @informal_float.div_float_lo(pp, t, r)
  let _ = if (@informal_float.sign_float(lo.0, lo.1, lo.2) == false) {
    ()
  } else {
    raise @lib.AssertFailure("tscript.ml:49:10")
  }
  lo
}

///|
/// `halfatn4_pos_hi`
pub fn halfatn4_pos_hi(x5 : Int64, x6 : @informal_float.Ifloat) -> @informal_float.Ifloat raise {
  let pp = x5
  let t = x6
  let _ = if (@informal_float.sign_float(t.0, t.1, t.2) == false) {
    ()
  } else {
    raise @lib.AssertFailure("tscript.ml:53:10")
  }
  let f : (@informal_float.Ifloat) -> @informal_float.Ifloat raise = (x7 : @informal_float.Ifloat) => halfatn_pos_hi(pp, x7)
  f(f(f(f(t))))
}

///|
/// `halfatn4_pos_lo`
pub fn halfatn4_pos_lo(x8 : Int64, x9 : @informal_float.Ifloat) -> @informal_float.Ifloat raise {
  let pp = x8
  let t = x9
  let _ = if (@informal_float.sign_float(t.0, t.1, t.2) == false) {
    ()
  } else {
    raise @lib.AssertFailure("tscript.ml:58:10")
  }
  let f : (@informal_float.Ifloat) -> @informal_float.Ifloat raise = (x10 : @informal_float.Ifloat) => halfatn_pos_lo(pp, x10)
  f(f(f(f(t))))
}

///|
/// `fact`
pub fn fact(x11 : @num.Num) -> @num.Num raise {
  let n = x11
  if (Int::to_int64(@num.sign_num(n)) <= 0L) {
    @num.num_of_int64(1L)
  } else {
    @num.mult_num(n, fact(@num.sub_num(n, @num.num_1)))
  }
}

///|
/// `atn_tables`
pub fn atn_tables(x12 : Int64, x13 : Int64) -> ((@list.List[@informal_interval.Interval], @list.List[@informal_interval.Interval])) raise {
  let pp = x12
  let n = x13
  let t1 = @lib.map(fn(x14 : Int64) -> Int64 raise {
    let i = x14
    ((4L * i) + 1L)
  }, @lib.range(0L, @lib.div_int64(n, 2L)))
  let t2 = @lib.map(fn(x15 : Int64) -> Int64 raise {
    let i_1 = x15
    ((4L * i_1) + 3L)
  }, @lib.range(0L, (@lib.div_int64((n + 1L), 2L) - 1L)))
  let f : (Int64) -> @informal_interval.Interval raise = fn(x16 : Int64) -> @informal_interval.Interval raise {
    let n_1 = x16
    if (n_1 == 1L) {
      @informal_interval.mk_num_interval(@num.num_of_int64(n_1))
    } else {
      @informal_interval.inv_interval(pp, @informal_interval.mk_num_interval(@num.num_of_int64(n_1)))
    }
  }
  let t17 = @lib.map(f, t2)
  (@lib.map(f, t1), t17)
}

///|
/// `x_pow_over_fact`
pub fn x_pow_over_fact(x18 : Double, x19 : Int64) -> Double raise {
  let x = x18
  let k = x19
  if (k <= 0L) {
    1.0
  } else {
    let t20 = x_pow_over_fact(x, (k - 1L))
    ((x / Int64::to_double(k)) * t20)
  }
}

///|
/// `n_of_p_atn`
pub fn n_of_p_atn(x21 : Double, x22 : Int64, x23 : (Int64) -> Bool raise) -> Int64 raise {
  let x = x21
  let pp = x22
  let cond = x23
  let t24 = Int64::to_double(((-(pp)) - 1L))
  let t = @lib.float_pow(Int64::to_double(@informal_nat.arith_base()), t24)
  fn try_i(x25 : Int64) -> Int64 raise {
    let i = x25
    let _ = if (i > 50L) {
      raise Failure("n_of_p_atn: cannot find i")
    } else {
      ()
    }
    if cond(i) {
      let d = Int64::to_double(((2L * i) + 1L))
      let r = (@lib.float_pow(x, d) / d)
      if (@lib.compare(r, t) <= 0) {
        i
      } else {
        try_i((i + 1L))
      }
    } else {
      try_i((i + 1L))
    }
  }
  try_i(0L)
}

///|
/// `mk_atn_upper`
pub fn mk_atn_upper(x26 : Int64) -> ((@list.List[@informal_interval.Interval], @list.List[@informal_interval.Interval])) raise {
  let pp = x26
  let n = n_of_p_atn(0.125, pp, fn(x27 : Int64) -> Bool raise {
    let i = x27
    ((i & 1L) == 0L)
  })
  atn_tables((pp + 1L), n)
}

///|
/// `mk_atn_lower`
pub fn mk_atn_lower(x28 : Int64) -> ((@list.List[@informal_interval.Interval], @list.List[@informal_interval.Interval])) raise {
  let pp = x28
  let n = n_of_p_atn(0.125, pp, fn(x29 : Int64) -> Bool raise {
    let i = x29
    ((i & 1L) == 1L)
  })
  atn_tables((pp + 1L), n)
}

///|
/// atn_float_pos_high
fn step_1() -> Unit raise {
  let tables = @lib.array_init(21L, mk_atn_upper)
  let float16 = @informal_float.mk_float(16L, 0L)
  atn_float_pos_high_c.set(fn(x30 : Int64) -> ((@informal_float.Ifloat) -> @informal_float.Ifloat raise) raise {
    let pp = x30
    fn(x31 : @informal_float.Ifloat) -> @informal_float.Ifloat raise {
      let x = x31
      let (cs1, cs2) = @lib.array_get(tables, @lib.int64_to_int(pp))
      let pp_1 = (pp + 1L)
      let t = halfatn4_pos_hi(pp_1, x)
      let t4_high = @informal_poly.eval_pow4_high(pp_1, t)
      let (m, t4_low) = @informal_poly.eval_pow2_pow4_low(pp_1, t)
      let a = @informal_poly.eval_high_poly_f_pos_pos(pp_1)(cs1)(t4_high)
      let b = @informal_poly.eval_low_poly_f_pos_pos(pp_1)(cs2)(t4_low)
      let n = @informal_float.mul_float_lo(pp_1, m, b)
      let c = @informal_float.sub_float_hi(pp_1, a, n)
      let r = @informal_float.mul_float_hi(pp_1, t, c)
      let hi = @informal_float.mul_float_hi(pp_1, float16, r)
      if !@informal_float.lt_float(t, @informal_float.float1()) {
        raise Failure("Informal.atn_float_pos_high: t >= 1")
      } else {
        hi
      }
    }
  })
}

///|
let atn_float_pos_high_c : @lib.Cell[(Int64) -> ((@informal_float.Ifloat) -> @informal_float.Ifloat raise) raise] = @lib.Cell::new("atn_float_pos_high")

///|
/// `atn_float_pos_high`
pub fn atn_float_pos_high(x : Int64) -> ((@informal_float.Ifloat) -> @informal_float.Ifloat raise) raise {
  (atn_float_pos_high_c.get())(x)
}

///|
/// atn_float_pos_low
fn step_2() -> Unit raise {
  let tables = @lib.array_init(21L, mk_atn_lower)
  let float16 = @informal_float.mk_float(16L, 0L)
  atn_float_pos_low_c.set(fn(x32 : Int64) -> ((@informal_float.Ifloat) -> @informal_float.Ifloat raise) raise {
    let pp = x32
    fn(x33 : @informal_float.Ifloat) -> @informal_float.Ifloat raise {
      let x = x33
      let (cs1, cs2) = @lib.array_get(tables, @lib.int64_to_int(pp))
      let pp_1 = (pp + 1L)
      let t = halfatn4_pos_lo(pp_1, x)
      let t4_low = @informal_poly.eval_pow4_low(pp_1, t)
      let (m, t4_high) = @informal_poly.eval_pow2_pow4_high(pp_1, t)
      let a = @informal_poly.eval_low_poly_f_pos_pos(pp_1)(cs1)(t4_low)
      let b = @informal_poly.eval_high_poly_f_pos_pos(pp_1)(cs2)(t4_high)
      let n = @informal_float.mul_float_hi(pp_1, m, b)
      let c = @informal_float.sub_float_lo(pp_1, a, n)
      let r = @informal_float.mul_float_lo(pp_1, t, c)
      let lo = @informal_float.mul_float_lo(pp_1, float16, r)
      if @informal_float.sign_float(lo.0, lo.1, lo.2) {
        @informal_float.float0()
      } else {
        if !@informal_float.lt_float(t, @informal_float.float1()) {
          raise Failure("Informal.atn_float_pos_low: t >= 1")
        } else {
          lo
        }
      }
    }
  })
}

///|
let atn_float_pos_low_c : @lib.Cell[(Int64) -> ((@informal_float.Ifloat) -> @informal_float.Ifloat raise) raise] = @lib.Cell::new("atn_float_pos_low")

///|
/// `atn_float_pos_low`
pub fn atn_float_pos_low(x : Int64) -> ((@informal_float.Ifloat) -> @informal_float.Ifloat raise) raise {
  (atn_float_pos_low_c.get())(x)
}

///|
/// `atn_float_hi`
pub fn atn_float_hi(x34 : Int64, x35 : @informal_float.Ifloat) -> @informal_float.Ifloat raise {
  let pp = x34
  let x = x35
  if !@informal_float.sign_float(x.0, x.1, x.2) {
    atn_float_pos_high(pp)(x)
  } else {
    let t36 = @informal_float.abs_float(x.0, x.1, x.2)
    let lo = atn_float_pos_low(pp)(t36)
    @informal_float.neg_float(lo.0, lo.1, lo.2)
  }
}

///|
/// `atn_float_lo`
pub fn atn_float_lo(x37 : Int64, x38 : @informal_float.Ifloat) -> @informal_float.Ifloat raise {
  let pp = x37
  let x = x38
  if !@informal_float.sign_float(x.0, x.1, x.2) {
    atn_float_pos_low(pp)(x)
  } else {
    let t39 = @informal_float.abs_float(x.0, x.1, x.2)
    let hi = atn_float_pos_high(pp)(t39)
    @informal_float.neg_float(hi.0, hi.1, hi.2)
  }
}

///|
/// `atn_interval`
pub fn atn_interval(x40 : Int64, x41 : @informal_interval.Interval) -> @informal_interval.Interval raise {
  let pp = x40
  let i = x41
  let (a, b) = @informal_interval.dest_interval(i.0, i.1)
  let lo = atn_float_lo(pp, a)
  let hi = atn_float_hi(pp, b)
  @informal_interval.mk_interval(lo, hi)
}

///|
let pi_approx_array_c : @lib.Cell[FixedArray[@informal_interval.Interval]] = @lib.Cell::new("pi_approx_array")

///|
/// `Informal_atn.pi_approx_array`
pub fn pi_approx_array() -> FixedArray[@informal_interval.Interval] {
  pi_approx_array_c.get()
}

///|
let pi2_approx_array_c : @lib.Cell[FixedArray[@informal_interval.Interval]] = @lib.Cell::new("pi2_approx_array")

///|
/// `Informal_atn.pi2_approx_array`
pub fn pi2_approx_array() -> FixedArray[@informal_interval.Interval] {
  pi2_approx_array_c.get()
}

///|
/// pi_approx_array, pi2_approx_array
fn step_3() -> Unit raise {
  let pp = 20L
  let x = @informal_interval.one_interval()
  let r1 = atn_interval(pp, x)
  let r2 = @informal_interval.mul_interval(pp, @informal_interval.mk_small_num_interval(4L), r1)
  let float_pi = r2
  let float_pi2 = @informal_interval.div_interval(pp, float_pi, @informal_interval.two_interval())
  let pi_int0 = @informal_interval.mk_small_num_interval(0L)
  let pi2_int0 = pi_int0
  let pi = @lib.array_init(19L, fn(x42 : Int64) -> @informal_interval.Interval raise {
    let i = x42
    if (i == 0L) {
      pi_int0
    } else {
      @informal_interval.round_interval(i, float_pi)
    }
  })
  let pi2 = @lib.array_init(19L, fn(x43 : Int64) -> @informal_interval.Interval raise {
    let i_1 = x43
    if (i_1 == 0L) {
      pi2_int0
    } else {
      @informal_interval.round_interval(i_1, float_pi2)
    }
  })
  let (pi_approx_array, pi2_approx_array) = (pi, pi2)
  pi_approx_array_c.set(pi_approx_array)
  pi2_approx_array_c.set(pi2_approx_array)
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
  step_3()
}
