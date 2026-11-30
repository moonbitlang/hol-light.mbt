// Translated from upstream Formal_ineqs/informal/informal_log.hl; edit this file directly.

///|
/// `log_float_hi`
pub fn log_float_hi(x1 : Int64, x2 : @informal_float.Ifloat) -> @informal_float.Ifloat raise {
  let pp = x1
  let x = x2
  let pp_1 = (pp + 1L)
  let _ = @misc_functions.assert_msg(@informal_float.gt0_float(x.0, x.1, x.2), "Informal.log_float_hi: x <= 0")
  let f = @lib.float_log(@informal_float.float_of_ifloat(x))
  let b = @informal_float.ifloat_of_float(pp_1)(f)
  let t = @informal_exp.exp_float_lo(pp_1, b)
  let _ = @misc_functions.assert_msg(@informal_float.gt0_float(t.0, t.1, t.2), "Informal.log_float_hi: t <= 0")
  let r = @informal_float.div_float_hi(pp_1, x, t)
  let a = @informal_float.sub_float_hi(pp_1, r, @informal_float.float1())
  let high = @informal_float.add_float_hi(pp_1, a, b)
  high
}

///|
/// `log_float_lo`
pub fn log_float_lo(x3 : Int64, x4 : @informal_float.Ifloat) -> @informal_float.Ifloat raise {
  let pp = x3
  let x = x4
  let _ = @misc_functions.assert_msg(@informal_float.gt0_float(x.0, x.1, x.2), "Informal.log_float_lo: x <= 0")
  let t = @informal_float.inv_float_hi((pp + 1L), x)
  let r = log_float_hi(pp, t)
  let low = @informal_float.neg_float(r.0, r.1, r.2)
  low
}

///|
/// `log_interval`
pub fn log_interval(x5 : Int64, x6 : @informal_interval.Interval) -> @informal_interval.Interval raise {
  let pp = x5
  let i = x6
  let (a, b) = @informal_interval.dest_interval(i.0, i.1)
  let _ = @misc_functions.assert_msg(@informal_float.gt0_float(a.0, a.1, a.2), "Informal.log_interval: a <= 0")
  let lo = log_float_lo(pp, a)
  let hi = log_float_hi(pp, b)
  @informal_interval.mk_interval(lo, hi)
}

///|
fn load_steps() -> Unit raise {
  ()
}
