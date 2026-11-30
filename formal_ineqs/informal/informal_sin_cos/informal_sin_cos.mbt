// Translated from upstream Formal_ineqs/informal/informal_sin_cos.hl; edit this file directly.

///|
/// `fact`
pub fn fact(x1 : @num.Num) -> @num.Num raise {
  let n = x1
  if (Int::to_int64(@num.sign_num(n)) <= 0L) {
    @num.num_of_int64(1L)
  } else {
    @num.mult_num(n, fact(@num.sub_num(n, @num.num_1)))
  }
}

///|
/// one
fn step_1() -> Unit raise {
  one_c.set(@informal_float.mk_small_num_float(1L))
}

///|
let one_c : @lib.Cell[@informal_float.Ifloat] = @lib.Cell::new("one")

///|
/// `one` (not in the signature of its module)
pub fn one() -> @informal_float.Ifloat {
  one_c.get()
}

///|
/// neg_one
fn step_2() -> Unit raise {
  let t2 = @informal_float.mk_small_num_float(1L)
  neg_one_c.set(@informal_float.neg_float(t2.0, t2.1, t2.2))
}

///|
let neg_one_c : @lib.Cell[@informal_float.Ifloat] = @lib.Cell::new("neg_one")

///|
/// `neg_one` (not in the signature of its module)
pub fn neg_one() -> @informal_float.Ifloat {
  neg_one_c.get()
}

///|
/// `cos_tables`
pub fn cos_tables(x3 : Int64, x4 : Int64) -> ((@list.List[@informal_interval.Interval], @list.List[@informal_interval.Interval])) raise {
  let pp = x3
  let n = x4
  let t1 = @lib.map(fn(x5 : Int64) -> @num.Num raise {
    let i = x5
    fact(@num.num_of_int64((4L * i)))
  }, @lib.range(0L, @lib.div_int64(n, 2L)))
  let t2 = @lib.map(fn(x6 : Int64) -> @num.Num raise {
    let i_1 = x6
    fact(@num.num_of_int64(((4L * i_1) + 2L)))
  }, @lib.range(0L, (@lib.div_int64((n + 1L), 2L) - 1L)))
  let f : (@num.Num) -> @informal_interval.Interval raise = fn(x7 : @num.Num) -> @informal_interval.Interval raise {
    let n_1 = x7
    @informal_interval.inv_interval(pp, @informal_interval.mk_num_interval(n_1))
  }
  let t8 = @lib.map(f, t2)
  (@lib.map(f, t1), t8)
}

///|
/// `x_pow_over_fact`
pub fn x_pow_over_fact(x9 : Double, x10 : Int64) -> Double raise {
  let x = x9
  let k = x10
  if (k <= 0L) {
    1.0
  } else {
    let t11 = x_pow_over_fact(x, (k - 1L))
    ((x / Int64::to_double(k)) * t11)
  }
}

///|
/// `n_of_p_cos`
pub fn n_of_p_cos(x12 : Double, x13 : Int64, x14 : (Int64) -> Bool raise) -> Int64 raise {
  let x = x12
  let pp = x13
  let cond = x14
  let t15 = Int64::to_double(((-(pp)) - 1L))
  let t = @lib.float_pow(Int64::to_double(@informal_nat.arith_base()), t15)
  fn try_i(x16 : Int64) -> Int64 raise {
    let i = x16
    let _ = if (i > 50L) {
      raise Failure("n_of_p_cos: cannot find i")
    } else {
      ()
    }
    if cond(i) {
      let r = x_pow_over_fact(x, (2L * (i + 1L)))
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
/// `mk_cos_upper`
pub fn mk_cos_upper(x17 : Int64) -> ((@list.List[@informal_interval.Interval], @list.List[@informal_interval.Interval])) raise {
  let pp = x17
  let n = n_of_p_cos((2.0 * @lib.float_atan(1.0)), pp, fn(x18 : Int64) -> Bool raise {
    let i = x18
    ((i & 1L) == 0L)
  })
  cos_tables((pp + 1L), n)
}

///|
/// `mk_cos_lower`
pub fn mk_cos_lower(x19 : Int64) -> ((@list.List[@informal_interval.Interval], @list.List[@informal_interval.Interval])) raise {
  let pp = x19
  let n = n_of_p_cos((2.0 * @lib.float_atan(1.0)), pp, fn(x20 : Int64) -> Bool raise {
    let i = x20
    ((i & 1L) == 1L)
  })
  cos_tables((pp + 1L), n)
}

///|
/// cos_high_raw
fn step_3() -> Unit raise {
  let tables = @lib.array_init(21L, mk_cos_upper)
  let one_1 = @informal_float.mk_small_num_float(1L)
  cos_high_raw_c.set(fn(x21 : Int64) -> ((@informal_float.Ifloat) -> @informal_float.Ifloat raise) raise {
    let pp = x21
    fn(x22 : @informal_float.Ifloat) -> @informal_float.Ifloat raise {
      let x = x22
      let (cs1, cs2) = @lib.array_get(tables, @lib.int64_to_int(pp))
      let pp_1 = (pp + 1L)
      let x4_high = @informal_poly.eval_pow4_high(pp_1, x)
      let (m, x4_low) = @informal_poly.eval_pow2_pow4_low(pp_1, x)
      let a = @informal_poly.eval_high_poly_f_pos_pos(pp_1)(cs1)(x4_high)
      let b = @informal_poly.eval_low_poly_f_pos_pos(pp_1)(cs2)(x4_low)
      let n = @informal_float.mul_float_lo(pp_1, m, b)
      let r = @informal_float.sub_float_hi(pp_1, a, n)
      if @informal_float.le_float(r, one_1) {
        r
      } else {
        one_1
      }
    }
  })
}

///|
let cos_high_raw_c : @lib.Cell[(Int64) -> ((@informal_float.Ifloat) -> @informal_float.Ifloat raise) raise] = @lib.Cell::new("cos_high_raw")

///|
/// `cos_high_raw`
pub fn cos_high_raw(x : Int64) -> ((@informal_float.Ifloat) -> @informal_float.Ifloat raise) raise {
  (cos_high_raw_c.get())(x)
}

///|
/// cos_low_raw
fn step_4() -> Unit raise {
  let tables = @lib.array_init(21L, mk_cos_lower)
  let t23 = @informal_float.mk_small_num_float(1L)
  let neg_one_1 = @informal_float.neg_float(t23.0, t23.1, t23.2)
  cos_low_raw_c.set(fn(x24 : Int64) -> ((@informal_float.Ifloat) -> @informal_float.Ifloat raise) raise {
    let pp = x24
    fn(x25 : @informal_float.Ifloat) -> @informal_float.Ifloat raise {
      let x = x25
      let (cs1, cs2) = @lib.array_get(tables, @lib.int64_to_int(pp))
      let pp_1 = (pp + 1L)
      let (m, x4_high) = @informal_poly.eval_pow2_pow4_high(pp_1, x)
      let x4_low = @informal_poly.eval_pow4_low(pp_1, x)
      let a = @informal_poly.eval_low_poly_f_pos_pos(pp_1)(cs1)(x4_low)
      let b = @informal_poly.eval_high_poly_f_pos_pos(pp_1)(cs2)(x4_high)
      let n = @informal_float.mul_float_hi(pp_1, m, b)
      let r = @informal_float.sub_float_lo(pp_1, a, n)
      if @informal_float.le_float(neg_one_1, r) {
        r
      } else {
        neg_one_1
      }
    }
  })
}

///|
let cos_low_raw_c : @lib.Cell[(Int64) -> ((@informal_float.Ifloat) -> @informal_float.Ifloat raise) raise] = @lib.Cell::new("cos_low_raw")

///|
/// `cos_low_raw`
pub fn cos_low_raw(x : Int64) -> ((@informal_float.Ifloat) -> @informal_float.Ifloat raise) raise {
  (cos_low_raw_c.get())(x)
}

///|
/// two_pi_array
fn step_5() -> Unit raise {
  let n = Int::to_int64(@lib.array_length(@informal_atn.pi_approx_array()))
  let pi = @lib.array_get(@informal_atn.pi_approx_array(), @lib.int64_to_int((n - 1L)))
  let two_pi = @informal_interval.mul_interval(n, @informal_interval.mk_small_num_interval(2L), pi)
  two_pi_array_c.set(@lib.array_init((n - 1L), fn(x26 : Int64) -> @informal_interval.Interval raise {
    let i = x26
    if (i == 0L) {
      @informal_interval.zero_interval()
    } else {
      @informal_interval.round_interval(i, two_pi)
    }
  }))
}

///|
let two_pi_array_c : @lib.Cell[FixedArray[@informal_interval.Interval]] = @lib.Cell::new("two_pi_array")

///|
/// `two_pi_array` (not in the signature of its module)
pub fn two_pi_array() -> FixedArray[@informal_interval.Interval] {
  two_pi_array_c.get()
}

///|
/// pi32_array
fn step_6() -> Unit raise {
  let n = Int::to_int64(@lib.array_length(@informal_atn.pi_approx_array()))
  let pi = @lib.array_get(@informal_atn.pi_approx_array(), @lib.int64_to_int((n - 1L)))
  let three = @informal_interval.mk_small_num_interval(3L)
  let two = @informal_interval.mk_small_num_interval(2L)
  let pi32 = @informal_interval.div_interval(n, @informal_interval.mul_interval(n, three, pi), two)
  pi32_array_c.set(@lib.array_init((n - 1L), fn(x27 : Int64) -> @informal_interval.Interval raise {
    let i = x27
    if (i == 0L) {
      @informal_interval.zero_interval()
    } else {
      @informal_interval.round_interval(i, pi32)
    }
  }))
}

///|
let pi32_array_c : @lib.Cell[FixedArray[@informal_interval.Interval]] = @lib.Cell::new("pi32_array")

///|
/// `pi32_array` (not in the signature of its module)
pub fn pi32_array() -> FixedArray[@informal_interval.Interval] {
  pi32_array_c.get()
}

///|
/// neg_pi_array
fn step_7() -> Unit raise {
  let n = Int::to_int64(@lib.array_length(@informal_atn.pi_approx_array()))
  neg_pi_array_c.set(@lib.array_init(n, fn(x28 : Int64) -> @informal_interval.Interval raise {
    let i = x28
    let t29 = @lib.array_get(@informal_atn.pi_approx_array(), @lib.int64_to_int(i))
    @informal_interval.neg_interval(t29.0, t29.1)
  }))
}

///|
let neg_pi_array_c : @lib.Cell[FixedArray[@informal_interval.Interval]] = @lib.Cell::new("neg_pi_array")

///|
/// `neg_pi_array` (not in the signature of its module)
pub fn neg_pi_array() -> FixedArray[@informal_interval.Interval] {
  neg_pi_array_c.get()
}

///|
/// `eval_high_0_pi`
pub fn eval_high_0_pi(x30 : Int64, x31 : @informal_float.Ifloat) -> @informal_float.Ifloat raise {
  let pp = x30
  let x = x31
  let pi2 = @lib.array_get(@informal_atn.pi2_approx_array(), @lib.int64_to_int(pp))
  if !@informal_interval.ge_interval(x, pi2) {
    cos_high_raw(pp)(x)
  } else {
    let pi = @lib.array_get(@informal_atn.pi_approx_array(), @lib.int64_to_int(pp))
    let hi = @informal_interval.dest_interval(pi.0, pi.1).1
    let t = @informal_float.sub_float_hi(pp, hi, x)
    if !@informal_interval.le_interval(t, pi) {
      one()
    } else {
      let r = cos_low_raw(pp)(t)
      @informal_float.neg_float(r.0, r.1, r.2)
    }
  }
}

///|
/// `eval_low_0_pi`
pub fn eval_low_0_pi(x32 : Int64, x33 : @informal_float.Ifloat) -> @informal_float.Ifloat raise {
  let pp = x32
  let x = x33
  let pi2 = @lib.array_get(@informal_atn.pi2_approx_array(), @lib.int64_to_int(pp))
  if !@informal_interval.ge_interval(x, pi2) {
    cos_low_raw(pp)(x)
  } else {
    let pi = @lib.array_get(@informal_atn.pi_approx_array(), @lib.int64_to_int(pp))
    let lo = @informal_interval.dest_interval(pi.0, pi.1).0
    let t = @informal_float.sub_float_lo(pp, lo, x)
    if !@informal_float.ge0_float(t.0, t.1, t.2) {
      neg_one()
    } else {
      let r = cos_high_raw(pp)(t)
      @informal_float.neg_float(r.0, r.1, r.2)
    }
  }
}

///|
/// `eval_high_neg_pi_0`
pub fn eval_high_neg_pi_0(x34 : Int64, x35 : @informal_float.Ifloat) -> @informal_float.Ifloat raise {
  let pp = x34
  let x = x35
  let y = @informal_float.neg_float(x.0, x.1, x.2)
  eval_high_0_pi(pp, y)
}

///|
/// `eval_low_neg_pi_0`
pub fn eval_low_neg_pi_0(x36 : Int64, x37 : @informal_float.Ifloat) -> @informal_float.Ifloat raise {
  let pp = x36
  let x = x37
  let y = @informal_float.neg_float(x.0, x.1, x.2)
  eval_low_0_pi(pp, y)
}

///|
/// `eval_high_pi_2pi`
pub fn eval_high_pi_2pi(x38 : Int64, x39 : @informal_float.Ifloat) -> @informal_float.Ifloat raise {
  let pp = x38
  let x = x39
  let t40 = @lib.array_get(pi32_array(), @lib.int64_to_int(pp))
  let pi32_lo = @informal_interval.dest_interval(t40.0, t40.1).0
  if @informal_float.le_float(x, pi32_lo) {
    let pi = @lib.array_get(@informal_atn.pi_approx_array(), @lib.int64_to_int(pp))
    let lo = @informal_interval.dest_interval(pi.0, pi.1).0
    let t = @informal_float.sub_float_hi(pp, x, lo)
    if !@informal_interval.le_interval(t, pi) {
      one()
    } else {
      let r = cos_low_raw(pp)(t)
      @informal_float.neg_float(r.0, r.1, r.2)
    }
  } else {
    let two_pi = @lib.array_get(two_pi_array(), @lib.int64_to_int(pp))
    let lo_1 = @informal_interval.dest_interval(two_pi.0, two_pi.1).0
    let t_1 = @informal_float.sub_float_hi(pp, lo_1, x)
    if !@informal_float.ge0_float(t_1.0, t_1.1, t_1.2) {
      one()
    } else {
      cos_high_raw(pp)(t_1)
    }
  }
}

///|
/// `eval_low_pi_2pi`
pub fn eval_low_pi_2pi(x41 : Int64, x42 : @informal_float.Ifloat) -> @informal_float.Ifloat raise {
  let pp = x41
  let x = x42
  let pi = @lib.array_get(@informal_atn.pi_approx_array(), @lib.int64_to_int(pp))
  let t43 = @lib.array_get(pi32_array(), @lib.int64_to_int(pp))
  let pi32_lo = @informal_interval.dest_interval(t43.0, t43.1).0
  if @informal_float.le_float(x, pi32_lo) {
    let hi = @informal_interval.dest_interval(pi.0, pi.1).1
    let t = @informal_float.sub_float_lo(pp, x, hi)
    if !@informal_float.ge0_float(t.0, t.1, t.2) {
      neg_one()
    } else {
      let r = cos_high_raw(pp)(t)
      @informal_float.neg_float(r.0, r.1, r.2)
    }
  } else {
    let two_pi = @lib.array_get(two_pi_array(), @lib.int64_to_int(pp))
    let hi_1 = @informal_interval.dest_interval(two_pi.0, two_pi.1).1
    let t_1 = @informal_float.sub_float_hi(pp, hi_1, x)
    if !@informal_interval.le_interval(t_1, pi) {
      neg_one()
    } else {
      cos_low_raw(pp)(t_1)
    }
  }
}

///|
/// `exception Correction_failed`
pub(all) suberror Correction_failed {
  Correction_failed
}

///|
/// get_i
fn step_8() -> Unit raise {
  let f_pi = 3.14159265358979323846
  let f_2_pi = 6.28318530717958647693
  get_i_c.set(fn(x44 : @informal_float.Ifloat) -> Int64 raise {
    let f = x44
    let x = @informal_float.float_of_ifloat(f)
    let k0 = (-((Double::to_int64((x / f_2_pi)))))
    let y = (x + (Int64::to_double(k0) * f_2_pi))
    if (@lib.compare(y, @lib.float_neg(f_pi)) < 0) {
      (k0 + 1L)
    } else {
      if (@lib.compare(y, f_pi) > 0) {
        (k0 - 1L)
      } else {
        k0
      }
    }
  })
}

///|
let get_i_c : @lib.Cell[(@informal_float.Ifloat) -> Int64 raise] = @lib.Cell::new("get_i")

///|
/// `get_i`
pub fn get_i(x : @informal_float.Ifloat) -> Int64 raise {
  (get_i_c.get())(x)
}

///|
/// `reduction_zero`
pub fn[TA, TB] reduction_zero(x45 : TA, x46 : TB) -> ((TA, TB)) raise {
  let a = x45
  let b = x46
  (a, b)
}

///|
/// `reduction_neg`
pub fn reduction_neg(x47 : Int64, x48 : Int64, x49 : @informal_float.Ifloat, x50 : @informal_float.Ifloat) -> ((@informal_float.Ifloat, @informal_float.Ifloat)) raise {
  let pp = x47
  let i = x48
  let a = x49
  let b = x50
  let _ = if (i < 0L) {
    ()
  } else {
    raise @lib.AssertFailure("tscript.ml:222:10")
  }
  let z = @informal_float.mk_small_num_float((-(i)))
  let t51 = @lib.array_get(two_pi_array(), @lib.int64_to_int(pp))
  let (lo, hi) = @informal_interval.dest_interval(t51.0, t51.1)
  let m = @informal_float.mul_float_hi(pp, z, hi)
  let n = @informal_float.mul_float_lo(pp, z, lo)
  let a1 = @informal_float.sub_float_lo(pp, a, m)
  let b1 = @informal_float.sub_float_hi(pp, b, n)
  (a1, b1)
}

///|
/// `reduction_pos`
pub fn reduction_pos(x52 : Int64, x53 : Int64, x54 : @informal_float.Ifloat, x55 : @informal_float.Ifloat) -> ((@informal_float.Ifloat, @informal_float.Ifloat)) raise {
  let pp = x52
  let i = x53
  let a = x54
  let b = x55
  let _ = if (i >= 0L) {
    ()
  } else {
    raise @lib.AssertFailure("tscript.ml:232:10")
  }
  let z = @informal_float.mk_small_num_float(i)
  let t56 = @lib.array_get(two_pi_array(), @lib.int64_to_int(pp))
  let (lo, hi) = @informal_interval.dest_interval(t56.0, t56.1)
  let m = @informal_float.mul_float_lo(pp, z, lo)
  let n = @informal_float.mul_float_hi(pp, z, hi)
  let a1 = @informal_float.add_float_lo(pp, a, m)
  let b1 = @informal_float.add_float_hi(pp, b, n)
  (a1, b1)
}

///|
/// `correct_neg_pi`
pub fn correct_neg_pi(x57 : Int64, x58 : @informal_float.Ifloat, x59 : @informal_float.Ifloat) -> ((@informal_float.Ifloat, @informal_float.Ifloat)) raise {
  let pp = x57
  let a1 = x58
  let b1 = x59
  let t60 = @lib.array_get(two_pi_array(), @lib.int64_to_int(pp))
  let (lo, hi) = @informal_interval.dest_interval(t60.0, t60.1)
  let a2 = @informal_float.add_float_lo(pp, a1, lo)
  let b2 = @informal_float.add_float_hi(pp, b1, hi)
  (a2, b2)
}

///|
/// `correct_pi`
pub fn correct_pi(x61 : Int64, x62 : @informal_float.Ifloat) -> @informal_float.Ifloat raise {
  let pp = x61
  let a1 = x62
  let pi = @lib.array_get(@informal_atn.pi_approx_array(), @lib.int64_to_int(pp))
  if @informal_interval.le_interval(a1, pi) {
    a1
  } else {
    @informal_interval.dest_interval(pi.0, pi.1).0
  }
}

///|
/// `correct_ab_sum`
pub fn correct_ab_sum(x63 : Int64, x64 : @informal_float.Ifloat, x65 : @informal_float.Ifloat) -> ((Int64, @informal_float.Ifloat)) raise {
  let pp = x63
  let a1 = x64
  let b1 = x65
  let t66 = @lib.array_get(two_pi_array(), @lib.int64_to_int(pp))
  let (lo, hi) = @informal_interval.dest_interval(t66.0, t66.1)
  let n = @informal_float.add_float_hi(pp, a1, b1)
  if @informal_float.le_float(n, lo) {
    ((-1L), b1)
  } else {
    let m = @informal_float.add_float_lo(pp, a1, b1)
    if @informal_float.le_float(hi, m) {
      (1L, b1)
    } else {
      let t = @informal_float.sub_float_hi(pp, hi, lo)
      let r = @informal_float.sub_float_hi(pp, n, m)
      let z = @informal_float.add_float_hi(pp, r, t)
      (1L, @informal_float.add_float_hi(pp, b1, z))
    }
  }
}

///|
/// `cos_interval`
pub fn cos_interval(x67 : Int64, x68 : @informal_interval.Interval) -> @informal_interval.Interval raise {
  let pp = x67
  let x_int = x68
  let (a, b) = @informal_interval.dest_interval(x_int.0, x_int.1)
  try {
    let i = get_i(a)
    let (a1, b1) = if (i == 0L) {
      reduction_zero(a, b)
    } else {
      if (i < 0L) {
        reduction_neg(pp, i, a, b)
      } else {
        reduction_pos(pp, i, a, b)
      }
    }
    let neg_pi = @lib.array_get(neg_pi_array(), @lib.int64_to_int(pp))
    let (a1_1, b1_1) = if @informal_interval.ge_interval(a1, neg_pi) {
      (a1, b1)
    } else {
      let (a1_p, b1_p) = correct_neg_pi(pp, a1, b1)
      if !@informal_interval.ge_interval(a1_p, neg_pi) {
        raise Correction_failed::Correction_failed
      } else {
        (a1_p, b1_p)
      }
    }
    let a1_2 = correct_pi(pp, a1_1)
    let a1_case = if @informal_float.ge0_float(a1_2.0, a1_2.1, a1_2.2) {
      1L
    } else {
      (-1L)
    }
    if (a1_case > 0L) {
      let (ab_sum_case, b1_2) = correct_ab_sum(pp, a1_2, b1_1)
      let flag_b_pi = @informal_interval.le_interval(b1_2, @lib.array_get(@informal_atn.pi_approx_array(), @lib.int64_to_int(pp)))
      let flag_b_2pi = @informal_interval.le_interval(b1_2, @lib.array_get(two_pi_array(), @lib.int64_to_int(pp)))
      if flag_b_pi {
        let low = eval_low_0_pi(pp, b1_2)
        let high = eval_high_0_pi(pp, a1_2)
        @informal_interval.mk_interval(low, high)
      } else {
        if (ab_sum_case < 0L) {
          let high_1 = eval_high_0_pi(pp, a1_2)
          @informal_interval.mk_interval(neg_one(), high_1)
        } else {
          if ((ab_sum_case > 0L) && flag_b_2pi) {
            let high_2 = eval_high_pi_2pi(pp, b1_2)
            @informal_interval.mk_interval(neg_one(), high_2)
          } else {
            @informal_interval.mk_interval(neg_one(), one())
          }
        }
      }
    } else {
      if @informal_float.le0_float(b1_1.0, b1_1.1, b1_1.2) {
        let low_1 = eval_low_neg_pi_0(pp, a1_2)
        let high_3 = eval_high_neg_pi_0(pp, b1_1)
        @informal_interval.mk_interval(low_1, high_3)
      } else {
        let b2 = @informal_float.neg_float(b1_1.0, b1_1.1, b1_1.2)
        if @informal_float.le_float(a1_2, b2) {
          let low_2 = eval_low_neg_pi_0(pp, a1_2)
          @informal_interval.mk_interval(low_2, one())
        } else {
          if @informal_interval.le_interval(b1_1, @lib.array_get(@informal_atn.pi_approx_array(), @lib.int64_to_int(pp))) {
            let low_3 = eval_low_0_pi(pp, b1_1)
            @informal_interval.mk_interval(low_3, one())
          } else {
            @informal_interval.mk_interval(neg_one(), one())
          }
        }
      }
    }
  } catch {
    Correction_failed::Correction_failed => {
      let _ = @lib.warn(true, "cos_interval: reduction failed")
      @informal_interval.mk_interval(neg_one(), one())
    }
    e => raise e
  }
}

///|
/// `translate_pi2`
pub fn translate_pi2(x69 : Int64, x70 : @informal_interval.Interval) -> @informal_interval.Interval raise {
  let pp = x69
  let x_int = x70
  let (a, b) = @informal_interval.dest_interval(x_int.0, x_int.1)
  let t71 = @lib.array_get(@informal_atn.pi2_approx_array(), @lib.int64_to_int(pp))
  let (lo, hi) = @informal_interval.dest_interval(t71.0, t71.1)
  let a1 = @informal_float.sub_float_lo(pp, a, hi)
  let b1 = @informal_float.sub_float_hi(pp, b, lo)
  @informal_interval.mk_interval(a1, b1)
}

///|
/// `sin_interval`
pub fn sin_interval(x72 : Int64, x73 : @informal_interval.Interval) -> @informal_interval.Interval raise {
  let pp = x72
  let x_int = x73
  let x_pi2 = translate_pi2(pp, x_int)
  cos_interval(pp, x_pi2)
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
  step_3()
  step_4()
  step_5()
  step_6()
  step_7()
  step_8()
}
