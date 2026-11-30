// Translated from upstream Formal_ineqs/informal/informal_matan.hl; edit this file directly.

///|
/// `mk_float_interval_decimal`
pub fn mk_float_interval_decimal(x1 : Int64, x2 : @kernel.Term) -> @informal_interval.Interval raise {
  let pp = x1
  let decimal_tm = x2
  let (n_tm, d_tm) = @basics.dest_binary("DECIMAL", decimal_tm)
  let t3 = @basics.dest_numeral(d_tm)
  let (n, d) = (@basics.dest_numeral(n_tm), t3)
  let t4 = @informal_interval.mk_num_interval(d)
  let (n_int, d_int) = (@informal_interval.mk_num_interval(n), t4)
  @informal_interval.div_interval(pp, n_int, d_int)
}

///|
/// interval_neg_02
fn step_1() -> Unit raise {
  let t5 = mk_float_interval_decimal(10L, @term_syntax.parse_term("DECIMAL(2, 10)"))
  interval_neg_02_c.set(@informal_interval.neg_interval(t5.0, t5.1))
}

///|
let interval_neg_02_c : @lib.Cell[@informal_interval.Interval] = @lib.Cell::new("interval_neg_02")

///|
/// `interval_neg_02` (not in the signature of its module)
pub fn interval_neg_02() -> @informal_interval.Interval {
  interval_neg_02_c.get()
}

///|
/// interval_09
fn step_2() -> Unit raise {
  interval_09_c.set(mk_float_interval_decimal(10L, @term_syntax.parse_term("DECIMAL(9, 10)")))
}

///|
let interval_09_c : @lib.Cell[@informal_interval.Interval] = @lib.Cell::new("interval_09")

///|
/// `interval_09` (not in the signature of its module)
pub fn interval_09() -> @informal_interval.Interval {
  interval_09_c.get()
}

///|
/// interval_1e8
fn step_3() -> Unit raise {
  interval_1e8_c.set(mk_float_interval_decimal(10L, @term_syntax.parse_term("DECIMAL(1, 100000000)")))
}

///|
let interval_1e8_c : @lib.Cell[@informal_interval.Interval] = @lib.Cell::new("interval_1e8")

///|
/// `interval_1e8` (not in the signature of its module)
pub fn interval_1e8() -> @informal_interval.Interval {
  interval_1e8_c.get()
}

///|
/// float_1e8
fn step_4() -> Unit raise {
  float_1e8_c.set(@informal_interval.dest_interval(interval_1e8().0, interval_1e8().1).0)
}

///|
let float_1e8_c : @lib.Cell[@informal_float.Ifloat] = @lib.Cell::new("float_1e8")

///|
/// `float_1e8` (not in the signature of its module)
pub fn float_1e8() -> @informal_float.Ifloat {
  float_1e8_c.get()
}

///|
/// matan_interval
fn step_5() -> Unit raise {
  let one = @informal_interval.mk_small_num_interval(1L)
  let three = @informal_interval.mk_small_num_interval(3L)
  let five = @informal_interval.mk_small_num_interval(5L)
  let fseven = @informal_float.mk_small_num_float(7L)
  let fone = @informal_float.mk_small_num_float(1L)
  matan_interval_c.set(fn(x6 : Int64) -> ((@informal_interval.Interval) -> @informal_interval.Interval raise) raise {
    let pp = x6
    fn(x7 : @informal_interval.Interval) -> @informal_interval.Interval raise {
      let x = x7
      let op_star : (@informal_interval.Interval) -> ((@informal_interval.Interval) -> @informal_interval.Interval raise) raise = fn(x10 : @informal_interval.Interval) -> ((@informal_interval.Interval) -> @informal_interval.Interval raise) raise {
        fn(x11 : @informal_interval.Interval) -> @informal_interval.Interval raise {
          ((x8 : ((Bool, @bigint.BigInt, Int64), (Bool, @bigint.BigInt, Int64)), x9 : ((Bool, @bigint.BigInt, Int64), (Bool, @bigint.BigInt, Int64))) => @informal_interval.mul_interval(pp, x8, x9))(x10, x11)
        }
      }
      let op_slash : (@informal_interval.Interval) -> ((@informal_interval.Interval) -> @informal_interval.Interval raise) raise = fn(x14 : @informal_interval.Interval) -> ((@informal_interval.Interval) -> @informal_interval.Interval raise) raise {
        fn(x15 : @informal_interval.Interval) -> @informal_interval.Interval raise {
          ((x12 : ((Bool, @bigint.BigInt, Int64), (Bool, @bigint.BigInt, Int64)), x13 : ((Bool, @bigint.BigInt, Int64), (Bool, @bigint.BigInt, Int64))) => @informal_interval.div_interval(pp, x12, x13))(x14, x15)
        }
      }
      let op_plus : (@informal_interval.Interval) -> ((@informal_interval.Interval) -> @informal_interval.Interval raise) raise = fn(x18 : @informal_interval.Interval) -> ((@informal_interval.Interval) -> @informal_interval.Interval raise) raise {
        fn(x19 : @informal_interval.Interval) -> @informal_interval.Interval raise {
          ((x16 : ((Bool, @bigint.BigInt, Int64), (Bool, @bigint.BigInt, Int64)), x17 : ((Bool, @bigint.BigInt, Int64), (Bool, @bigint.BigInt, Int64))) => @informal_interval.add_interval(pp, x16, x17))(x18, x19)
        }
      }
      let op_minus : (@informal_interval.Interval) -> ((@informal_interval.Interval) -> @informal_interval.Interval raise) raise = fn(x22 : @informal_interval.Interval) -> ((@informal_interval.Interval) -> @informal_interval.Interval raise) raise {
        fn(x23 : @informal_interval.Interval) -> @informal_interval.Interval raise {
          ((x20 : ((Bool, @bigint.BigInt, Int64), (Bool, @bigint.BigInt, Int64)), x21 : ((Bool, @bigint.BigInt, Int64), (Bool, @bigint.BigInt, Int64))) => @informal_interval.sub_interval(pp, x20, x21))(x22, x23)
        }
      }
      let (lo, hi) = @informal_interval.dest_interval(x.0, x.1)
      let flag = @informal_float.le_float(lo, float_1e8())
      if flag {
        let u = @informal_interval.iabs_interval(x.0, x.1)
        let flag_1 = @informal_interval.le_interval(u, interval_09())
        if !flag_1 {
          raise Failure("matan_interval: the argument is out of range")
        } else {
          let t25 = op_slash(op_star(x)(x))(five)
          let t24 = op_slash(x)(three)
          let s = op_plus(op_minus(one)(t24))(t25)
          let u3 = @informal_float.mul_float_hi(pp, u, @informal_float.mul_float_hi(pp, u, u))
          let r1 = @informal_float.sub_float_lo(pp, fone, u)
          let r2 = @informal_float.mul_float_lo(pp, fseven, r1)
          let err = @informal_float.div_float_hi(pp, u3, r2)
          let (a, b) = @informal_interval.dest_interval(s.0, s.1)
          let low = @informal_float.sub_float_lo(pp, a, err)
          let high = @informal_float.add_float_hi(pp, b, err)
          @informal_interval.mk_interval(low, high)
        }
      } else {
        let r = @informal_interval.sqrt_interval(pp, x)
        let r2_1 = @informal_atn.atn_interval(pp, r)
        op_slash(r2_1)(r)
      }
    }
  })
}

///|
let matan_interval_c : @lib.Cell[(Int64) -> ((@informal_interval.Interval) -> @informal_interval.Interval raise) raise] = @lib.Cell::new("matan_interval")

///|
/// `matan_interval`
pub fn matan_interval(x : Int64) -> ((@informal_interval.Interval) -> @informal_interval.Interval raise) raise {
  (matan_interval_c.get())(x)
}

///|
/// dmatan_interval
fn step_6() -> Unit raise {
  let one = @informal_interval.mk_small_num_interval(1L)
  let two = @informal_interval.mk_small_num_interval(2L)
  let three = @informal_interval.mk_small_num_interval(3L)
  let five = @informal_interval.mk_small_num_interval(5L)
  let ftwo = @informal_float.mk_small_num_float(2L)
  let fone = @informal_float.mk_small_num_float(1L)
  dmatan_interval_c.set(fn(x26 : Int64) -> ((@informal_interval.Interval) -> @informal_interval.Interval raise) raise {
    let pp = x26
    fn(x27 : @informal_interval.Interval) -> @informal_interval.Interval raise {
      let x = x27
      let op_star : (@informal_interval.Interval) -> ((@informal_interval.Interval) -> @informal_interval.Interval raise) raise = fn(x30 : @informal_interval.Interval) -> ((@informal_interval.Interval) -> @informal_interval.Interval raise) raise {
        fn(x31 : @informal_interval.Interval) -> @informal_interval.Interval raise {
          ((x28 : ((Bool, @bigint.BigInt, Int64), (Bool, @bigint.BigInt, Int64)), x29 : ((Bool, @bigint.BigInt, Int64), (Bool, @bigint.BigInt, Int64))) => @informal_interval.mul_interval(pp, x28, x29))(x30, x31)
        }
      }
      let op_slash : (@informal_interval.Interval) -> ((@informal_interval.Interval) -> @informal_interval.Interval raise) raise = fn(x34 : @informal_interval.Interval) -> ((@informal_interval.Interval) -> @informal_interval.Interval raise) raise {
        fn(x35 : @informal_interval.Interval) -> @informal_interval.Interval raise {
          ((x32 : ((Bool, @bigint.BigInt, Int64), (Bool, @bigint.BigInt, Int64)), x33 : ((Bool, @bigint.BigInt, Int64), (Bool, @bigint.BigInt, Int64))) => @informal_interval.div_interval(pp, x32, x33))(x34, x35)
        }
      }
      let op_plus : (@informal_interval.Interval) -> ((@informal_interval.Interval) -> @informal_interval.Interval raise) raise = fn(x38 : @informal_interval.Interval) -> ((@informal_interval.Interval) -> @informal_interval.Interval raise) raise {
        fn(x39 : @informal_interval.Interval) -> @informal_interval.Interval raise {
          ((x36 : ((Bool, @bigint.BigInt, Int64), (Bool, @bigint.BigInt, Int64)), x37 : ((Bool, @bigint.BigInt, Int64), (Bool, @bigint.BigInt, Int64))) => @informal_interval.add_interval(pp, x36, x37))(x38, x39)
        }
      }
      let op_minus : (@informal_interval.Interval) -> ((@informal_interval.Interval) -> @informal_interval.Interval raise) raise = fn(x42 : @informal_interval.Interval) -> ((@informal_interval.Interval) -> @informal_interval.Interval raise) raise {
        fn(x43 : @informal_interval.Interval) -> @informal_interval.Interval raise {
          ((x40 : ((Bool, @bigint.BigInt, Int64), (Bool, @bigint.BigInt, Int64)), x41 : ((Bool, @bigint.BigInt, Int64), (Bool, @bigint.BigInt, Int64))) => @informal_interval.sub_interval(pp, x40, x41))(x42, x43)
        }
      }
      let (lo, hi) = @informal_interval.dest_interval(x.0, x.1)
      let flag = @informal_float.le_float(lo, float_1e8())
      if flag {
        let u = @informal_interval.iabs_interval(x.0, x.1)
        let flag_1 = @informal_interval.le_interval(u, interval_09())
        if !flag_1 {
          raise Failure("dmatan_interval: the argument is out of range")
        } else {
          let t45 = op_slash(one)(three)
          let t44 = op_slash(x)(five)
          let s = op_minus(op_star(two)(t44))(t45)
          let u2 = @informal_float.mul_float_hi(pp, u, u)
          let r1 = @informal_float.sub_float_lo(pp, fone, u)
          let r2 = @informal_float.mul_float_lo(pp, ftwo, r1)
          let err = @informal_float.div_float_hi(pp, u2, r2)
          let (a, b) = @informal_interval.dest_interval(s.0, s.1)
          let low = @informal_float.sub_float_lo(pp, a, err)
          let high = @informal_float.add_float_hi(pp, b, err)
          @informal_interval.mk_interval(low, high)
        }
      } else {
        let r = @informal_interval.sqrt_interval(pp, x)
        let two_x = op_star(two)(x)
        let t46 = op_plus(x)(one)
        let s1 = @informal_interval.inv_interval(pp, op_star(two_x)(t46))
        let t47 = op_star(two_x)(r)
        let s2 = op_slash(@informal_atn.atn_interval(pp, r))(t47)
        op_minus(s1)(s2)
      }
    }
  })
}

///|
let dmatan_interval_c : @lib.Cell[(Int64) -> ((@informal_interval.Interval) -> @informal_interval.Interval raise) raise] = @lib.Cell::new("dmatan_interval")

///|
/// `dmatan_interval`
pub fn dmatan_interval(x : Int64) -> ((@informal_interval.Interval) -> @informal_interval.Interval raise) raise {
  (dmatan_interval_c.get())(x)
}

///|
/// ddmatan_interval
fn step_7() -> Unit raise {
  let v = mk_float_interval_decimal(20L, @term_syntax.parse_term("DECIMAL(65, 100)"))
  let v0 = @informal_interval.mk_small_num_interval(1L)
  let vs = @lib.array_init(20L, fn(x48 : Int64) -> @informal_interval.Interval raise {
    let i = x48
    if (i == 0L) {
      v0
    } else {
      @informal_interval.round_interval(i, v)
    }
  })
  ddmatan_interval_c.set(fn(x49 : Int64) -> ((@informal_interval.Interval) -> @informal_interval.Interval raise) raise {
    let pp = x49
    fn(x50 : @informal_interval.Interval) -> @informal_interval.Interval raise {
      let x = x50
      let (lo, _) = @informal_interval.dest_interval(x.0, x.1)
      let flag = @informal_interval.ge_interval(lo, interval_neg_02())
      if !flag {
        raise Failure("ddmatan_interval: the argument is out of range")
      } else {
        let v_1 = @lib.array_get(vs, @lib.int64_to_int(pp))
        let (_, b) = @informal_interval.dest_interval(v_1.0, v_1.1)
        @informal_interval.mk_interval(@informal_float.neg_float(b.0, b.1, b.2), b)
      }
    }
  })
}

///|
let ddmatan_interval_c : @lib.Cell[(Int64) -> ((@informal_interval.Interval) -> @informal_interval.Interval raise) raise] = @lib.Cell::new("ddmatan_interval")

///|
/// `ddmatan_interval`
pub fn ddmatan_interval(x : Int64) -> ((@informal_interval.Interval) -> @informal_interval.Interval raise) raise {
  (ddmatan_interval_c.get())(x)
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
}
