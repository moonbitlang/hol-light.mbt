// Translated from upstream Formal_ineqs/informal/informal_exp.hl; edit this file directly.

///|
/// exp_max_x
fn step_1() -> Unit raise {
  exp_max_x_c.set(1.0)
}

///|
let exp_max_x_c : @lib.Cell[Double] = @lib.Cell::new("exp_max_x")

///|
/// `exp_max_x` (not in the signature of its module)
pub fn exp_max_x() -> Double {
  exp_max_x_c.get()
}

///|
/// num_1
fn step_2() -> Unit raise {
  num_1_c.set(@num.num_of_int64(1L))
}

///|
let num_1_c : @lib.Cell[@num.Num] = @lib.Cell::new("num_1")

///|
/// `num_1` (not in the signature of its module)
pub fn num_1() -> @num.Num {
  num_1_c.get()
}

///|
/// `fact`
pub fn fact(x1 : @num.Num) -> @num.Num raise {
  let n = x1
  if (Int::to_int64(@num.sign_num(n)) <= 0L) {
    @num.num_of_int64(1L)
  } else {
    @num.mult_num(n, fact(@num.sub_num(n, num_1())))
  }
}

///|
/// `exp_pos_tables`
pub fn exp_pos_tables(x2 : Int64, x3 : Int64) -> @list.List[@informal_interval.Interval] raise {
  let pp = x2
  let n = x3
  let t1 = @lib.map(fn(x4 : Int64) -> @num.Num raise {
    let i = x4
    fact(@num.num_of_int64(i))
  }, @lib.range(0L, n))
  let f : (@num.Num) -> @informal_interval.Interval raise = fn(x5 : @num.Num) -> @informal_interval.Interval raise {
    let n_1 = x5
    @informal_interval.inv_interval(pp, @informal_interval.mk_num_interval(n_1))
  }
  @lib.map(f, t1)
}

///|
/// `exp_neg_tables`
pub fn exp_neg_tables(x6 : Int64, x7 : Int64) -> ((@list.List[@informal_interval.Interval], @list.List[@informal_interval.Interval])) raise {
  let pp = x6
  let n = x7
  let t1 = @lib.map(fn(x8 : Int64) -> @num.Num raise {
    let i = x8
    fact(@num.num_of_int64((2L * i)))
  }, @lib.range(0L, @lib.div_int64(n, 2L)))
  let t2 = @lib.map(fn(x9 : Int64) -> @num.Num raise {
    let i_1 = x9
    fact(@num.num_of_int64(((2L * i_1) + 1L)))
  }, @lib.range(0L, (@lib.div_int64((n + 1L), 2L) - 1L)))
  let f : (@num.Num) -> @informal_interval.Interval raise = fn(x10 : @num.Num) -> @informal_interval.Interval raise {
    let n_1 = x10
    @informal_interval.inv_interval(pp, @informal_interval.mk_num_interval(n_1))
  }
  let t11 = @lib.map(f, t2)
  (@lib.map(f, t1), t11)
}

///|
/// `x_pow_over_fact`
pub fn x_pow_over_fact(x12 : Double, x13 : Int64) -> Double raise {
  let x = x12
  let k = x13
  if (k <= 0L) {
    1.0
  } else {
    let t14 = x_pow_over_fact(x, (k - 1L))
    ((x / Int64::to_double(k)) * t14)
  }
}

///|
/// `n_of_p_exp`
pub fn n_of_p_exp(x15 : Double, x16 : Int64, x17 : (Int64) -> Bool raise) -> Int64 raise {
  let x = x15
  let pp = x16
  let cond = x17
  let t18 = Int64::to_double(((-(pp)) - 1L))
  let t = @lib.float_pow(Int64::to_double(@informal_nat.arith_base()), t18)
  fn try_i(x19 : Int64) -> Int64 raise {
    let i = x19
    let _ = if (i > 50L) {
      raise Failure("n_of_p_exp: cannot find i")
    } else {
      ()
    }
    if cond(i) {
      let r = x_pow_over_fact(x, i)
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
/// `mk_exp_pos_lower`
pub fn mk_exp_pos_lower(x20 : Int64) -> @list.List[@informal_interval.Interval] raise {
  let pp = x20
  let n = n_of_p_exp(exp_max_x(), pp, fn(x21 : Int64) -> Bool raise {
    let i = x21
    true
  })
  exp_pos_tables((pp + 1L), n)
}

///|
/// `mk_exp_neg_lower`
pub fn mk_exp_neg_lower(x22 : Int64) -> ((@list.List[@informal_interval.Interval], @list.List[@informal_interval.Interval])) raise {
  let pp = x22
  let n = n_of_p_exp(exp_max_x(), pp, fn(x23 : Int64) -> Bool raise {
    let i = x23
    ((i & 1L) == 1L)
  })
  exp_neg_tables((pp + 1L), n)
}

///|
/// `mk_exp_neg_upper`
pub fn mk_exp_neg_upper(x24 : Int64) -> ((@list.List[@informal_interval.Interval], @list.List[@informal_interval.Interval])) raise {
  let pp = x24
  let n = n_of_p_exp(exp_max_x(), pp, fn(x25 : Int64) -> Bool raise {
    let i = x25
    ((i & 1L) == 0L)
  })
  exp_neg_tables((pp + 1L), n)
}

///|
/// exp_pos_low_raw
fn step_3() -> Unit raise {
  let table = @lib.array_init(21L, mk_exp_pos_lower)
  exp_pos_low_raw_c.set(fn(x26 : Int64) -> ((@informal_float.Ifloat) -> @informal_float.Ifloat raise) raise {
    let pp = x26
    fn(x27 : @informal_float.Ifloat) -> @informal_float.Ifloat raise {
      let x = x27
      let cs1 = @lib.array_get(table, @lib.int64_to_int(pp))
      let pp_1 = (pp + 1L)
      if !@informal_float.ge0_float(x.0, x.1, x.2) {
        raise Failure("Informal.exp_pos_low_raw: x < 0")
      } else {
        let r = @informal_poly.eval_low_poly_f_pos_pos(pp_1)(cs1)(x)
        r
      }
    }
  })
}

///|
let exp_pos_low_raw_c : @lib.Cell[(Int64) -> ((@informal_float.Ifloat) -> @informal_float.Ifloat raise) raise] = @lib.Cell::new("exp_pos_low_raw")

///|
/// `exp_pos_low_raw`
pub fn exp_pos_low_raw(x : Int64) -> ((@informal_float.Ifloat) -> @informal_float.Ifloat raise) raise {
  (exp_pos_low_raw_c.get())(x)
}

///|
/// exp_neg_low_raw
fn step_4() -> Unit raise {
  let table = @lib.array_init(21L, mk_exp_neg_lower)
  exp_neg_low_raw_c.set(fn(x28 : Int64) -> ((@informal_float.Ifloat) -> @informal_float.Ifloat raise) raise {
    let pp = x28
    fn(x29 : @informal_float.Ifloat) -> @informal_float.Ifloat raise {
      let x = x29
      let (cs1, cs2) = @lib.array_get(table, @lib.int64_to_int(pp))
      let pp_1 = (pp + 1L)
      let x2_high = @informal_poly.eval_pow2_high(pp_1, x)
      let x2_low = @informal_poly.eval_pow2_low(pp_1, x)
      let a = @informal_poly.eval_low_poly_f_pos_pos(pp_1)(cs1)(x2_low)
      let b = @informal_poly.eval_high_poly_f_pos_pos(pp_1)(cs2)(x2_high)
      let n = @informal_float.mul_float_hi(pp_1, x, b)
      let r = @informal_float.sub_float_lo(pp_1, a, n)
      if (@informal_float.le_float(x, @informal_float.float1()) && @informal_float.ge0_float(x.0, x.1, x.2)) {
        r
      } else {
        raise Failure("Informal.exp_neg_low_raw: bad x")
      }
    }
  })
}

///|
let exp_neg_low_raw_c : @lib.Cell[(Int64) -> ((@informal_float.Ifloat) -> @informal_float.Ifloat raise) raise] = @lib.Cell::new("exp_neg_low_raw")

///|
/// `exp_neg_low_raw`
pub fn exp_neg_low_raw(x : Int64) -> ((@informal_float.Ifloat) -> @informal_float.Ifloat raise) raise {
  (exp_neg_low_raw_c.get())(x)
}

///|
/// exp_neg_high_raw
fn step_5() -> Unit raise {
  let table = @lib.array_init(21L, mk_exp_neg_upper)
  exp_neg_high_raw_c.set(fn(x30 : Int64) -> ((@informal_float.Ifloat) -> @informal_float.Ifloat raise) raise {
    let pp = x30
    fn(x31 : @informal_float.Ifloat) -> @informal_float.Ifloat raise {
      let x = x31
      let (cs1, cs2) = @lib.array_get(table, @lib.int64_to_int(pp))
      let pp_1 = (pp + 1L)
      let x2_high = @informal_poly.eval_pow2_high(pp_1, x)
      let x2_low = @informal_poly.eval_pow2_low(pp_1, x)
      let a = @informal_poly.eval_high_poly_f_pos_pos(pp_1)(cs1)(x2_high)
      let b = @informal_poly.eval_low_poly_f_pos_pos(pp_1)(cs2)(x2_low)
      let n = @informal_float.mul_float_lo(pp_1, x, b)
      let r = @informal_float.sub_float_hi(pp_1, a, n)
      if (@informal_float.le_float(x, @informal_float.float1()) && @informal_float.ge0_float(x.0, x.1, x.2)) {
        r
      } else {
        raise Failure("Informal.exp_neg_high_raw: bad x")
      }
    }
  })
}

///|
let exp_neg_high_raw_c : @lib.Cell[(Int64) -> ((@informal_float.Ifloat) -> @informal_float.Ifloat raise) raise] = @lib.Cell::new("exp_neg_high_raw")

///|
/// `exp_neg_high_raw`
pub fn exp_neg_high_raw(x : Int64) -> ((@informal_float.Ifloat) -> @informal_float.Ifloat raise) raise {
  (exp_neg_high_raw_c.get())(x)
}

///|
/// `exp_low_raw`
pub fn exp_low_raw(x32 : Int64, x33 : @informal_float.Ifloat) -> @informal_float.Ifloat raise {
  let pp = x32
  let x = x33
  let s = @informal_float.sign_float(x.0, x.1, x.2)
  if !s {
    exp_pos_low_raw(pp)(x)
  } else {
    let t34 = @informal_float.abs_float(x.0, x.1, x.2)
    exp_neg_low_raw(pp)(t34)
  }
}

///|
/// `exp_high_raw`
pub fn exp_high_raw(x35 : Int64, x36 : @informal_float.Ifloat) -> @informal_float.Ifloat raise {
  let pp = x35
  let x = x36
  let s = @informal_float.sign_float(x.0, x.1, x.2)
  if !s {
    let t = exp_neg_low_raw(pp)(x)
    @informal_float.inv_float_hi(pp, t)
  } else {
    let t37 = @informal_float.abs_float(x.0, x.1, x.2)
    exp_neg_high_raw(pp)(t37)
  }
}

///|
/// `reduce_float`
pub fn reduce_float(x38 : @informal_float.Ifloat) -> ((Bool, Int64)) raise {
  let x = x38
  let f = Double::abs(@informal_float.float_of_ifloat(x))
  if (@lib.compare(f, exp_max_x()) <= 0) {
    (false, 0L)
  } else {
    let k = ((Double::to_int64(Double::floor((f / exp_max_x())))) + 1L)
    (true, k)
  }
}

///|
/// `exp_float_hi`
pub fn exp_float_hi(x39 : Int64, x40 : @informal_float.Ifloat) -> @informal_float.Ifloat raise {
  let pp = x39
  let x = x40
  let (flag, k) = reduce_float(x)
  if !flag {
    exp_high_raw(pp, x)
  } else {
    let t = @informal_float.mk_float(k, 0L)
    let y = @informal_float.div_float_hi((pp + 1L), x, t)
    let hi = exp_high_raw((pp + 1L), y)
    @informal_float.pow_float_hi(pp, k, hi)
  }
}

///|
/// `exp_float_lo`
pub fn exp_float_lo(x41 : Int64, x42 : @informal_float.Ifloat) -> @informal_float.Ifloat raise {
  let pp = x41
  let x = x42
  let (flag, k) = reduce_float(x)
  if !flag {
    exp_low_raw(pp, x)
  } else {
    let t = @informal_float.mk_float(k, 0L)
    let y = @informal_float.div_float_lo((pp + 1L), x, t)
    let lo = exp_low_raw((pp + 1L), y)
    if @informal_float.ge0_float(lo.0, lo.1, lo.2) {
      @informal_float.pow_float_lo(pp, k, lo)
    } else {
      raise Failure("Informal.exp_float_lo: lo < 0")
    }
  }
}

///|
/// `exp_interval`
pub fn exp_interval(x43 : Int64, x44 : @informal_interval.Interval) -> @informal_interval.Interval raise {
  let pp = x43
  let i = x44
  let (a, b) = @informal_interval.dest_interval(i.0, i.1)
  let lo = exp_float_lo(pp, a)
  let hi = exp_float_hi(pp, b)
  @informal_interval.mk_interval(lo, hi)
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
  step_3()
  step_4()
  step_5()
}
