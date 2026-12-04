// Translated from upstream Formal_ineqs/informal/informal_asn_acs.hl; edit this file directly.

///|
/// neg_one
fn step_1() -> Unit raise {
  neg_one_c.set(@informal_float.mk_float((-1L), 0L))
}

///|
let neg_one_c : @lib.Cell[@informal_float.Ifloat] = @lib.Cell::new("neg_one")

///|
/// `neg_one` (not in the signature of its module)
pub fn neg_one() -> @informal_float.Ifloat {
  neg_one_c.get()
}

///|
/// `asn_float_hi`
pub fn asn_float_hi(x1 : Int64, x2 : @informal_float.Ifloat) -> @informal_float.Ifloat raise {
  let pp = x1
  let x = x2
  if !@informal_float.sign_float(x.0, x.1, x.2) {
    let b = @informal_float.pow_float_hi(pp, 2L, x)
    let c = @informal_float.sub_float_lo(pp, @informal_float.float1(), b)
    let r = @informal_float.sqrt_float_lo(pp, c)
    let t = @informal_float.div_float_hi(pp, x, r)
    let hi = @informal_atn.atn_float_hi(pp, t)
    if !@informal_float.gt0_float(r.0, r.1, r.2) {
      raise Failure("asn_float_hi: r <= 0")
    } else {
      hi
    }
  } else {
    let b_1 = @informal_float.pow_float_lo(pp, 2L, x)
    let c_1 = @informal_float.sub_float_hi(pp, @informal_float.float1(), b_1)
    let r_1 = @informal_float.sqrt_float_hi(pp, c_1)
    let t_1 = @informal_float.div_float_hi(pp, x, r_1)
    let hi_1 = @informal_atn.atn_float_hi(pp, t_1)
    if !@informal_float.lt_float(neg_one(), x) {
      raise Failure("asn_float_hi: x <= -1")
    } else {
      hi_1
    }
  }
}

///|
/// `asn_float_lo`
pub fn asn_float_lo(x3 : Int64, x4 : @informal_float.Ifloat) -> @informal_float.Ifloat raise {
  let pp = x3
  let x = x4
  if @informal_float.sign_float(x.0, x.1, x.2) {
    let b = @informal_float.pow_float_hi(pp, 2L, x)
    let c = @informal_float.sub_float_lo(pp, @informal_float.float1(), b)
    let r = @informal_float.sqrt_float_lo(pp, c)
    let t = @informal_float.div_float_lo(pp, x, r)
    let lo = @informal_atn.atn_float_lo(pp, t)
    if !@informal_float.gt0_float(r.0, r.1, r.2) {
      raise Failure("asn_float_lo: r <= 0")
    } else {
      lo
    }
  } else {
    let b_1 = @informal_float.pow_float_lo(pp, 2L, x)
    let c_1 = @informal_float.sub_float_hi(pp, @informal_float.float1(), b_1)
    let r_1 = @informal_float.sqrt_float_hi(pp, c_1)
    let t_1 = @informal_float.div_float_lo(pp, x, r_1)
    let lo_1 = @informal_atn.atn_float_lo(pp, t_1)
    if !@informal_float.lt_float(x, @informal_float.float1()) {
      raise Failure("asn_float_lo: 1 <= x")
    } else {
      lo_1
    }
  }
}

///|
/// `acs_float_hi`
pub fn acs_float_hi(x5 : Int64, x6 : @informal_float.Ifloat) -> @informal_float.Ifloat raise {
  let pp = x5
  let x = x6
  let flag1 = @informal_float.le_float(x, @informal_float.float1())
  let flag2 = @informal_float.le_float(neg_one(), x)
  if (flag1 && flag2) {
    let t7 = @lib.array_get(@informal_atn.pi2_approx_array(), @lib.int64_to_int(pp))
    let (_, b) = @informal_interval.dest_interval(t7.0, t7.1)
    let c = asn_float_lo(pp, x)
    let hi = @informal_float.sub_float_hi(pp, b, c)
    hi
  } else {
    raise Failure("acs_float_hi: x < -1 || x > 1")
  }
}

///|
/// `acs_float_lo`
pub fn acs_float_lo(x8 : Int64, x9 : @informal_float.Ifloat) -> @informal_float.Ifloat raise {
  let pp = x8
  let x = x9
  let flag1 = @informal_float.le_float(x, @informal_float.float1())
  let flag2 = @informal_float.le_float(neg_one(), x)
  if (flag1 && flag2) {
    let t10 = @lib.array_get(@informal_atn.pi2_approx_array(), @lib.int64_to_int(pp))
    let (a, _) = @informal_interval.dest_interval(t10.0, t10.1)
    let c = asn_float_hi(pp, x)
    let lo = @informal_float.sub_float_lo(pp, a, c)
    lo
  } else {
    raise Failure("acs_float_lo: x < -1 || x > 1")
  }
}

///|
/// `asn_interval`
pub fn asn_interval(x11 : Int64, x12 : @informal_interval.Interval) -> @informal_interval.Interval raise {
  let pp = x11
  let i = x12
  let (a, b) = @informal_interval.dest_interval(i.0, i.1)
  let flag1 = @informal_float.le_float(neg_one(), a)
  let flag2 = @informal_float.le_float(b, @informal_float.float1())
  if (flag1 && flag2) {
    let lo = asn_float_lo(pp, a)
    let hi = asn_float_hi(pp, b)
    @informal_interval.mk_interval(lo, hi)
  } else {
    raise Failure("asn_interval: x < -1 || x > 1")
  }
}

///|
/// `acs_interval`
pub fn acs_interval(x13 : Int64, x14 : @informal_interval.Interval) -> @informal_interval.Interval raise {
  let pp = x13
  let i = x14
  let (a, b) = @informal_interval.dest_interval(i.0, i.1)
  let flag1 = @informal_float.le_float(neg_one(), a)
  let flag2 = @informal_float.le_float(b, @informal_float.float1())
  if (flag1 && flag2) {
    let lo = acs_float_lo(pp, b)
    let hi = acs_float_hi(pp, a)
    @informal_interval.mk_interval(lo, hi)
  } else {
    raise Failure("acs_interval: x < -1 || x > 1")
  }
}

///|
fn load_steps() -> Unit raise {
  step_1()
}
