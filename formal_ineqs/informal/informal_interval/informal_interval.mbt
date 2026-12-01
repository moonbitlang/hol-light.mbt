// Translated from upstream Formal_ineqs/informal/informal_interval.hl; edit this file directly.

///|
/// `interval`
pub type Interval = (@informal_float.Ifloat, @informal_float.Ifloat)

///|
/// `print_interval_fmt`
pub fn print_interval_fmt(x1 : @pp.Formatter, x2 : (@informal_float.Ifloat, @informal_float.Ifloat)) -> Unit raise {
  let fmt = x1
  let (lo, hi) = x2
  @pp.Formatter::print_string(fmt, "(")
  @informal_float.print_ifloat_fmt(fmt, lo)
  @pp.Formatter::print_string(fmt, ",")
  @informal_float.print_ifloat_fmt(fmt, hi)
  @pp.Formatter::print_string(fmt, ")")
}

///|
/// print_interval
fn step_1() -> Unit raise {
  print_interval_c.set((x3 : (@informal_float.Ifloat, @informal_float.Ifloat)) => print_interval_fmt(@pp.std_formatter, x3))
}

///|
let print_interval_c : @lib.Cell[(Interval) -> Unit raise] = @lib.Cell::new("print_interval")

///|
/// `print_interval`
pub fn print_interval(x : Interval) -> Unit raise {
  (print_interval_c.get())(x)
}

///|
/// `mk_interval`
pub fn mk_interval(x4 : @informal_float.Ifloat, x5 : @informal_float.Ifloat) -> ((@informal_float.Ifloat, @informal_float.Ifloat)) raise {
  let (lo, hi) = (x4, x5)
  if @informal_float.lt_float(hi, lo) {
    raise Failure("mk_interval: hi < lo")
  } else {
    (lo, hi)
  }
}

///|
/// `mk_num_interval`
pub fn mk_num_interval(x6 : @num.Num) -> ((@informal_float.Ifloat, @informal_float.Ifloat)) raise {
  let n = x6
  let f = @informal_float.mk_num_float(n)
  (f, f)
}

///|
/// `mk_small_num_interval`
pub fn mk_small_num_interval(x7 : Int64) -> ((@informal_float.Ifloat, @informal_float.Ifloat)) raise {
  let n = x7
  let f = @informal_float.mk_small_num_float(n)
  (f, f)
}

///|
/// zero_float
fn step_2() -> Unit raise {
  zero_float_c.set(@informal_float.mk_small_num_float(0L))
}

///|
let zero_float_c : @lib.Cell[@informal_float.Ifloat] = @lib.Cell::new("zero_float")

///|
/// `zero_float` (not in the signature of its module)
pub fn zero_float() -> @informal_float.Ifloat {
  zero_float_c.get()
}

///|
/// zero_interval
fn step_3() -> Unit raise {
  zero_interval_c.set(mk_small_num_interval(0L))
}

///|
let zero_interval_c : @lib.Cell[Interval] = @lib.Cell::new("zero_interval")

///|
/// `Informal_interval.zero_interval`
pub fn zero_interval() -> Interval {
  zero_interval_c.get()
}

///|
/// one_interval
fn step_4() -> Unit raise {
  one_interval_c.set(mk_small_num_interval(1L))
}

///|
let one_interval_c : @lib.Cell[Interval] = @lib.Cell::new("one_interval")

///|
/// `Informal_interval.one_interval`
pub fn one_interval() -> Interval {
  one_interval_c.get()
}

///|
/// two_interval
fn step_5() -> Unit raise {
  two_interval_c.set(mk_small_num_interval(2L))
}

///|
let two_interval_c : @lib.Cell[Interval] = @lib.Cell::new("two_interval")

///|
/// `Informal_interval.two_interval`
pub fn two_interval() -> Interval {
  two_interval_c.get()
}

///|
/// `dest_interval`
pub fn dest_interval(x8 : @informal_float.Ifloat, x9 : @informal_float.Ifloat) -> ((@informal_float.Ifloat, @informal_float.Ifloat)) raise {
  let (lo, hi) = (x8, x9)
  (lo, hi)
}

///|
/// `round_interval`
pub fn round_interval(x10 : Int64, x11 : (@informal_float.Ifloat, @informal_float.Ifloat)) -> ((@informal_float.Ifloat, @informal_float.Ifloat)) raise {
  let pp = x10
  let (lo, hi) = x11
  let t12 = @informal_float.hi_float(pp, hi)
  (@informal_float.lo_float(pp, lo), t12)
}

///|
/// `abs_interval`
pub fn abs_interval(x13 : @informal_float.Ifloat, x14 : @informal_float.Ifloat) -> ((@informal_float.Ifloat, @informal_float.Ifloat)) raise {
  let (lo, hi) = (x13, x14)
  let s1 = @informal_float.sign_float(lo.0, lo.1, lo.2)
  let s2 = @informal_float.sign_float(hi.0, hi.1, hi.2)
  if (s1 == s2) {
    if !s1 {
      (lo, hi)
    } else {
      let t15 = @informal_float.neg_float(lo.0, lo.1, lo.2)
      (@informal_float.neg_float(hi.0, hi.1, hi.2), t15)
    }
  } else {
    if !s1 {
      zero_interval()
    } else {
      (zero_float(), @informal_float.max_float(@informal_float.neg_float(lo.0, lo.1, lo.2), hi))
    }
  }
}

///|
/// `neg_interval`
pub fn neg_interval(x16 : @informal_float.Ifloat, x17 : @informal_float.Ifloat) -> ((@informal_float.Ifloat, @informal_float.Ifloat)) raise {
  let (lo, hi) = (x16, x17)
  let t18 = @informal_float.neg_float(lo.0, lo.1, lo.2)
  (@informal_float.neg_float(hi.0, hi.1, hi.2), t18)
}

///|
/// `iabs_interval`
pub fn iabs_interval(x19 : @informal_float.Ifloat, x20 : @informal_float.Ifloat) -> @informal_float.Ifloat raise {
  let (lo, hi) = (x19, x20)
  @informal_float.max_float(hi, @informal_float.neg_float(lo.0, lo.1, lo.2))
}

///|
/// `add_interval`
pub fn add_interval(x21 : Int64, x22 : (@informal_float.Ifloat, @informal_float.Ifloat), x23 : (@informal_float.Ifloat, @informal_float.Ifloat)) -> ((@informal_float.Ifloat, @informal_float.Ifloat)) raise {
  let pp = x21
  let (lo1, hi1) = x22
  let (lo2, hi2) = x23
  let t24 = @informal_float.add_float_hi(pp, hi1, hi2)
  (@informal_float.add_float_lo(pp, lo1, lo2), t24)
}

///|
/// `sub_interval`
pub fn sub_interval(x25 : Int64, x26 : (@informal_float.Ifloat, @informal_float.Ifloat), x27 : (@informal_float.Ifloat, @informal_float.Ifloat)) -> ((@informal_float.Ifloat, @informal_float.Ifloat)) raise {
  let pp = x25
  let (lo1, hi1) = x26
  let (lo2, hi2) = x27
  let t28 = @informal_float.sub_float_hi(pp, hi1, lo2)
  (@informal_float.sub_float_lo(pp, lo1, hi2), t28)
}

///|
/// `sqrt_interval`
pub fn sqrt_interval(x29 : Int64, x30 : (@informal_float.Ifloat, @informal_float.Ifloat)) -> ((@informal_float.Ifloat, @informal_float.Ifloat)) raise {
  let pp = x29
  let (lo, hi) = x30
  if @informal_float.sign_float(lo.0, lo.1, lo.2) {
    raise Failure("sqrt_interval: negative lower bound")
  } else {
    let t31 = @informal_float.sqrt_float_hi(pp, hi)
    (@informal_float.sqrt_float_lo(pp, lo), t31)
  }
}

///|
/// `mul_interval`
pub fn mul_interval(x32 : Int64, x33 : (@informal_float.Ifloat, @informal_float.Ifloat), x34 : (@informal_float.Ifloat, @informal_float.Ifloat)) -> ((@informal_float.Ifloat, @informal_float.Ifloat)) raise {
  let pp = x32
  let (l_lo, l_hi) = x33
  let (r_lo, r_hi) = x34
  let s1 = @informal_float.sign_float(l_lo.0, l_lo.1, l_lo.2)
  let s2 = @informal_float.sign_float(l_hi.0, l_hi.1, l_hi.2)
  let s3 = @informal_float.sign_float(r_lo.0, r_lo.1, r_lo.2)
  let s4 = @informal_float.sign_float(r_hi.0, r_hi.1, r_hi.2)
  if ((s1 != s2) && !s1) {
    zero_interval()
  } else {
    if ((s3 != s4) && !s3) {
      zero_interval()
    } else {
      if ((s1 != s2) && (s3 != s4)) {
        let t35 = @informal_float.mul_float_lo(pp, l_hi, r_lo)
        let (lo1, lo2) = (@informal_float.mul_float_lo(pp, l_lo, r_hi), t35)
        let t36 = @informal_float.mul_float_hi(pp, l_hi, r_hi)
        let (hi1, hi2) = (@informal_float.mul_float_hi(pp, l_lo, r_lo), t36)
        let t37 = @informal_float.max_float(hi1, hi2)
        (@informal_float.min_float(lo1, lo2), t37)
      } else {
        let (lo1_1, lo2_1, hi1_1, hi2_1) = if (s1 != s2) {
          if !s3 {
            (l_lo, r_hi, l_hi, r_hi)
          } else {
            (l_hi, r_lo, l_lo, r_lo)
          }
        } else {
          if (s3 != s4) {
            if !s1 {
              (l_hi, r_lo, l_hi, r_hi)
            } else {
              (l_lo, r_hi, l_lo, r_lo)
            }
          } else {
            if !s1 {
              if !s3 {
                (l_lo, r_lo, l_hi, r_hi)
              } else {
                (l_hi, r_lo, l_lo, r_hi)
              }
            } else {
              if !s3 {
                (l_lo, r_hi, l_hi, r_lo)
              } else {
                (l_hi, r_hi, l_lo, r_lo)
              }
            }
          }
        }
        let t38 = @informal_float.mul_float_hi(pp, hi1_1, hi2_1)
        (@informal_float.mul_float_lo(pp, lo1_1, lo2_1), t38)
      }
    }
  }
}

///|
/// `div_interval`
pub fn div_interval(x39 : Int64, x40 : (@informal_float.Ifloat, @informal_float.Ifloat), x41 : (@informal_float.Ifloat, @informal_float.Ifloat)) -> ((@informal_float.Ifloat, @informal_float.Ifloat)) raise {
  let pp = x39
  let (l_lo, l_hi) = x40
  let (r_lo, r_hi) = x41
  let s1 = @informal_float.sign_float(l_lo.0, l_lo.1, l_lo.2)
  let s2 = @informal_float.sign_float(l_hi.0, l_hi.1, l_hi.2)
  let s3 = @informal_float.sign_float(r_lo.0, r_lo.1, r_lo.2)
  let s4 = @informal_float.sign_float(r_hi.0, r_hi.1, r_hi.2)
  if ((s1 != s2) && !s1) {
    zero_interval()
  } else {
    if (s3 != s4) {
      raise Failure("div_interval: division by an interval containing 0")
    } else {
      let (lo1, lo2, hi1, hi2) = if (s1 == s2) {
        if !s1 {
          if !s3 {
            (l_lo, r_hi, l_hi, r_lo)
          } else {
            (l_hi, r_hi, l_lo, r_lo)
          }
        } else {
          if !s3 {
            (l_lo, r_lo, l_hi, r_hi)
          } else {
            (l_hi, r_lo, l_lo, r_hi)
          }
        }
      } else {
        if !s3 {
          (l_lo, r_lo, l_hi, r_lo)
        } else {
          (l_hi, r_hi, l_lo, r_hi)
        }
      }
      let t42 = @informal_float.div_float_hi(pp, hi1, hi2)
      (@informal_float.div_float_lo(pp, lo1, lo2), t42)
    }
  }
}

///|
/// `inv_interval`
pub fn inv_interval(x43 : Int64, x44 : (@informal_float.Ifloat, @informal_float.Ifloat)) -> ((@informal_float.Ifloat, @informal_float.Ifloat)) raise {
  let pp = x43
  let int = x44
  div_interval(pp, one_interval(), int)
}

///|
/// `pow_interval`
pub fn pow_interval(x45 : Int64, x46 : Int64, x47 : (@informal_float.Ifloat, @informal_float.Ifloat)) -> ((@informal_float.Ifloat, @informal_float.Ifloat)) raise {
  let pp = x45
  let n = x46
  let (lo, hi) = x47
  match n {
    0L => one_interval()
    1L => (lo, hi)
    _ => {
      let _ = if (n > 1L) {
        ()
      } else {
        raise @lib.AssertFailure("tscript.ml:196:9")
      }
      if ((n & 1L) == 1L) {
        let t48 = @informal_float.pow_float_hi(pp, n, hi)
        (@informal_float.pow_float_lo(pp, n, lo), t48)
      } else {
        let s1 = @informal_float.sign_float(lo.0, lo.1, lo.2)
        let s2 = @informal_float.sign_float(hi.0, hi.1, hi.2)
        if (s1 == s2) {
          if !s1 {
            let t49 = @informal_float.pow_float_hi(pp, n, hi)
            (@informal_float.pow_float_lo(pp, n, lo), t49)
          } else {
            let t50 = @informal_float.pow_float_hi(pp, n, @informal_float.abs_float(lo.0, lo.1, lo.2))
            (@informal_float.pow_float_lo(pp, n, @informal_float.abs_float(hi.0, hi.1, hi.2)), t50)
          }
        } else {
          if !s1 {
            zero_interval()
          } else {
            let m = @informal_float.max_float(@informal_float.abs_float(lo.0, lo.1, lo.2), hi)
            (@informal_float.float0(), @informal_float.pow_float_hi(pp, n, m))
          }
        }
      }
    }
  }
}

///|
/// `le_interval`
pub fn[TA] le_interval(x51 : @informal_float.Ifloat, x52 : (@informal_float.Ifloat, TA)) -> Bool raise {
  let x = x51
  let (lo, _) = x52
  @informal_float.le_float(x, lo)
}

///|
/// `ge_interval`
pub fn[TA] ge_interval(x53 : @informal_float.Ifloat, x54 : (TA, @informal_float.Ifloat)) -> Bool raise {
  let x = x53
  let (_, hi) = x54
  @informal_float.le_float(hi, x)
}

///|
/// `compare_interval`
pub fn compare_interval(x55 : @informal_float.Ifloat, x56 : (@informal_float.Ifloat, @informal_float.Ifloat)) -> Int64 raise {
  let x = x55
  let (lo, hi) = x56
  if @informal_float.le_float(x, lo) {
    (-1L)
  } else {
    if @informal_float.le_float(hi, x) {
      1L
    } else {
      0L
    }
  }
}

///|
/// `compare0_interval`
pub fn compare0_interval(x57 : @informal_float.Ifloat, x58 : @informal_float.Ifloat) -> Int64 raise {
  let (lo, hi) = (x57, x58)
  if @informal_float.gt0_float(lo.0, lo.1, lo.2) {
    1L
  } else {
    if @informal_float.lt0_float(hi.0, hi.1, hi.2) {
      (-1L)
    } else {
      0L
    }
  }
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
  step_3()
  step_4()
  step_5()
}
