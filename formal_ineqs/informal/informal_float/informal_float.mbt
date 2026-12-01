// Translated from upstream Formal_ineqs/informal/informal_float.hl; edit this file directly.

///|
/// `ifloat`
pub type Ifloat = (Bool, @informal_nat.Nat, Int64)

///|
/// min_exp
fn step_1() -> Unit raise {
  min_exp_c.set(@arith_options.min_exp().val)
}

///|
let min_exp_c : @lib.Cell[Int64] = @lib.Cell::new("min_exp")

///|
/// `Informal_float.min_exp`
pub fn min_exp() -> Int64 {
  min_exp_c.get()
}

///|
/// `print_ifloat_fmt`
pub fn print_ifloat_fmt(x1 : @pp.Formatter, x2 : (Bool, @informal_nat.Nat, Int64)) -> Unit raise {
  let fmt = x1
  let (s, n, e) = x2
  let k = (e - min_exp())
  let n_str = @num.string_of_num(@informal_nat.dest_nat(n))
  let s_str = if s {
    "-"
  } else {
    ""
  }
  let str = if (k == 0L) {
    (s_str + n_str)
  } else {
    (((((s_str + n_str) + "*") + Int64::to_string(@informal_nat.arith_base())) + "^") + Int64::to_string(k))
  }
  @pp.Formatter::print_string(fmt, str)
}

///|
/// print_ifloat
fn step_2() -> Unit raise {
  print_ifloat_c.set((x3 : (Bool, @informal_nat.Nat, Int64)) => print_ifloat_fmt(@pp.std_formatter, x3))
}

///|
let print_ifloat_c : @lib.Cell[(Ifloat) -> Unit raise] = @lib.Cell::new("print_ifloat")

///|
/// `print_ifloat`
pub fn print_ifloat(x : Ifloat) -> Unit raise {
  (print_ifloat_c.get())(x)
}

///|
/// `mk_float`
pub fn mk_float(x4 : Int64, x5 : Int64) -> Ifloat raise {
  let n = x4
  let e = x5
  if (n < 0L) {
    let t6 = (e + min_exp())
    (true, @informal_nat.mk_nat(@num.minus_num(@num.num_of_int64(n))), t6)
  } else {
    let t7 = (e + min_exp())
    (false, @informal_nat.mk_nat(@num.num_of_int64(n)), t7)
  }
}

///|
/// `mk_num_float`
pub fn mk_num_float(x8 : @num.Num) -> ((Bool, @informal_nat.Nat, Int64)) raise {
  let n = x8
  (false, @informal_nat.mk_nat(n), min_exp())
}

///|
/// `mk_small_num_float`
pub fn mk_small_num_float(x9 : Int64) -> ((Bool, @informal_nat.Nat, Int64)) raise {
  let n = x9
  (false, @informal_nat.mk_small_nat(n), min_exp())
}

///|
/// float0
fn step_3() -> Unit raise {
  float0_c.set(mk_small_num_float(0L))
}

///|
let float0_c : @lib.Cell[Ifloat] = @lib.Cell::new("float0")

///|
/// `Informal_float.float0`
pub fn float0() -> Ifloat {
  float0_c.get()
}

///|
/// float1
fn step_4() -> Unit raise {
  float1_c.set(mk_small_num_float(1L))
}

///|
let float1_c : @lib.Cell[Ifloat] = @lib.Cell::new("float1")

///|
/// `Informal_float.float1`
pub fn float1() -> Ifloat {
  float1_c.get()
}

///|
/// float2
fn step_5() -> Unit raise {
  float2_c.set(mk_small_num_float(2L))
}

///|
let float2_c : @lib.Cell[Ifloat] = @lib.Cell::new("float2")

///|
/// `Informal_float.float2`
pub fn float2() -> Ifloat {
  float2_c.get()
}

///|
/// float3
fn step_6() -> Unit raise {
  float3_c.set(mk_small_num_float(3L))
}

///|
let float3_c : @lib.Cell[Ifloat] = @lib.Cell::new("float3")

///|
/// `Informal_float.float3`
pub fn float3() -> Ifloat {
  float3_c.get()
}

///|
/// float4
fn step_7() -> Unit raise {
  float4_c.set(mk_small_num_float(4L))
}

///|
let float4_c : @lib.Cell[Ifloat] = @lib.Cell::new("float4")

///|
/// `Informal_float.float4`
pub fn float4() -> Ifloat {
  float4_c.get()
}

///|
/// `dest_float`
pub fn dest_float(x10 : Bool, x11 : @informal_nat.Nat, x12 : Int64) -> ((Bool, @num.Num, Int64)) raise {
  let (s, n, e) = (x10, x11, x12)
  (s, @informal_nat.dest_nat(n), e)
}

///|
/// `make_float`
pub fn make_float(x13 : Bool, x14 : @num.Num, x15 : Int64) -> Ifloat raise {
  let s = x13
  let n = x14
  let e = x15
  (s, @informal_nat.mk_nat(n), e)
}

///|
/// num_of_ifloat
fn step_8() -> Unit raise {
  let b = @num.num_of_int64(@informal_nat.arith_base())
  num_of_ifloat_c.set(fn(x16 : (Bool, @informal_nat.Nat, Int64)) -> @num.Num raise {
    let (s, n, e) = x16
    let t17 = @num.power_num(b, @num.num_of_int64((e - min_exp())))
    let r = @num.mult_num(@informal_nat.dest_nat(n), t17)
    if s {
      @num.minus_num(r)
    } else {
      r
    }
  })
}

///|
let num_of_ifloat_c : @lib.Cell[(Ifloat) -> @num.Num raise] = @lib.Cell::new("num_of_ifloat")

///|
/// `num_of_ifloat`
pub fn num_of_ifloat(x : Ifloat) -> @num.Num raise {
  (num_of_ifloat_c.get())(x)
}

///|
/// `float_of_ifloat`
pub fn float_of_ifloat(x18 : (Bool, @informal_nat.Nat, Int64)) -> Double raise {
  let f = x18
  let n = num_of_ifloat(f)
  @num.float_of_num(n)
}

///|
/// ifloat_of_float
fn step_9() -> Unit raise {
  let b = Int64::to_double(@informal_nat.arith_base())
  let log_b = @lib.float_log(b)
  fn fix(x19 : Double, x20 : Int64) -> ((Double, Int64)) raise {
    let t = x19
    let k = x20
    if ((t == 0.0) || ((t == @double.infinity) || (t == @double.not_a_number))) {
      (t, k)
    } else {
      if (@lib.compare(t, 1.0) < 0) {
        let t21 = (k - 1L)
        fix((t * b), t21)
      } else {
        if (@lib.compare(t, b) >= 0) {
          let t22 = (k + 1L)
          fix((t / b), t22)
        } else {
          (t, k)
        }
      }
    }
  }
  let split : (Double) -> (Bool, Double, Int64) raise = fn(x23 : Double) -> (Bool, Double, Int64) raise {
    let f = x23
    if (f == 0.0) {
      (false, f, 0L)
    } else {
      let (s, x) = if (@lib.compare(f, 0.0) < 0) {
        (true, @lib.float_neg(f))
      } else {
        (false, f)
      }
      let e = @lib.float_neg(Double::floor((@lib.float_log(x) / log_b)))
      let k_1 = (-((Double::to_int64(e))))
      let (t_1, n) = fix((x * @lib.float_pow(b, e)), k_1)
      (s, t_1, n)
    }
  }
  let b_1 = Int64::to_double(@informal_nat.arith_base())
  let nb = @num.num_of_int64(@informal_nat.arith_base())
  fn step(x24 : Int64, x25 : Double, x26 : @num.Num) -> @num.Num raise {
    let k_2 = x24
    let f_1 = x25
    let acc = x26
    if (k_2 <= 0L) {
      acc
    } else {
      let d = (Double::to_int64(f_1))
      let t27 = @num.mult_num(nb, acc)
      let t28 = @num.add_num(@num.num_of_int64(d), t27)
      let t29 = ((f_1 - Int64::to_double(d)) * b_1)
      step((k_2 - 1L), t29, t28)
    }
  }
  let extract : (Int64) -> ((Double) -> @num.Num raise) raise = fn(x30 : Int64) -> ((Double) -> @num.Num raise) raise {
    let pp = x30
    fn(x31 : Double) -> @num.Num raise {
      let f_2 = x31
      step(pp, f_2, @num.num_of_int64(0L))
    }
  }
  ifloat_of_float_c.set(fn(x32 : Int64) -> ((Double) -> (Bool, @informal_nat.Nat, Int64) raise) raise {
    let pp_1 = x32
    fn(x33 : Double) -> (Bool, @informal_nat.Nat, Int64) raise {
      let f_3 = x33
      let (s_1, x_1, k_3) = split(f_3)
      let n_1 = extract(pp_1)(x_1)
      make_float(s_1, n_1, (((min_exp() + k_3) - pp_1) + 1L))
    }
  })
}

///|
let ifloat_of_float_c : @lib.Cell[(Int64) -> ((Double) -> Ifloat raise) raise] = @lib.Cell::new("ifloat_of_float")

///|
/// `ifloat_of_float`
pub fn ifloat_of_float(x : Int64) -> ((Double) -> Ifloat raise) raise {
  (ifloat_of_float_c.get())(x)
}

///|
/// `sign_float`
pub fn sign_float(x34 : Bool, x35 : @informal_nat.Nat, x36 : Int64) -> Bool raise {
  let (s, _, _) = (x34, x35, x36)
  s
}

///|
/// `eq_float`
pub fn[TA : Eq + @lib.OCompare + @lib.OHash, TB : Eq + @lib.OCompare + @lib.OHash] eq_float(x37 : (TA, @informal_nat.Nat, TB), x38 : (TA, @informal_nat.Nat, TB)) -> Bool raise {
  let (s1, n1, e1) = x37
  let (s2, n2, e2) = x38
  ((s1 == s2) && (@informal_nat.eq_nat(n1)(n2) && (e1 == e2)))
}

///|
/// `lo_float`
pub fn lo_float(x39 : Int64, x40 : (Bool, @informal_nat.Nat, Int64)) -> ((Bool, @informal_nat.Nat, Int64)) raise {
  let pp = x39
  let (s, n, e) = x40
  let (n1, e1) = if s {
    @informal_nat.hi_nat(pp)(n)
  } else {
    @informal_nat.lo_nat(pp)(n)
  }
  (s, n1, (e + e1))
}

///|
/// `hi_float`
pub fn hi_float(x41 : Int64, x42 : (Bool, @informal_nat.Nat, Int64)) -> ((Bool, @informal_nat.Nat, Int64)) raise {
  let pp = x41
  let (s, n, e) = x42
  let (n1, e1) = if s {
    @informal_nat.lo_nat(pp)(n)
  } else {
    @informal_nat.hi_nat(pp)(n)
  }
  (s, n1, (e + e1))
}

///|
/// num_exp_add
fn step_10() -> Unit raise {
  let op_plus : (@informal_nat.Nat) -> ((@informal_nat.Nat) -> @informal_nat.Nat raise) raise = @informal_nat.add_nat
  num_exp_add_c.set(fn(x43 : (@informal_nat.Nat, Int64)) -> (((@informal_nat.Nat, Int64)) -> (@informal_nat.Nat, Int64) raise) raise {
    let (n1, e1) = x43
    fn(x44 : (@informal_nat.Nat, Int64)) -> (@informal_nat.Nat, Int64) raise {
      let (n2, e2) = x44
      if (e1 <= e2) {
        let t45 = @informal_nat.denormalize_nat(n2, (e2 - e1))
        (op_plus(n1)(t45), e1)
      } else {
        let t46 = @informal_nat.denormalize_nat(n1, (e1 - e2))
        (op_plus(n2)(t46), e2)
      }
    }
  })
}

///|
let num_exp_add_c : @lib.Cell[((@informal_nat.Nat, Int64)) -> (((@informal_nat.Nat, Int64)) -> (@informal_nat.Nat, Int64) raise) raise] = @lib.Cell::new("num_exp_add")

///|
/// `num_exp_add`
pub fn num_exp_add(x : (@informal_nat.Nat, Int64)) -> (((@informal_nat.Nat, Int64)) -> (@informal_nat.Nat, Int64) raise) raise {
  (num_exp_add_c.get())(x)
}

///|
/// num_exp_sub
fn step_11() -> Unit raise {
  let op_minus_minus : (@informal_nat.Nat) -> ((@informal_nat.Nat) -> (@informal_nat.Nat, Bool) raise) raise = fn(x47 : @informal_nat.Nat) -> ((@informal_nat.Nat) -> (@informal_nat.Nat, Bool) raise) raise {
    fn(x48 : @informal_nat.Nat) -> (@informal_nat.Nat, Bool) raise {
      @informal_nat.sub_and_le_nat(x47, x48)
    }
  }
  num_exp_sub_c.set(fn(x49 : (@informal_nat.Nat, Int64)) -> (((@informal_nat.Nat, Int64)) -> ((@informal_nat.Nat, Int64), Bool) raise) raise {
    let (n1, e1) = x49
    fn(x50 : (@informal_nat.Nat, Int64)) -> ((@informal_nat.Nat, Int64), Bool) raise {
      let (n2, e2) = x50
      if (e2 <= e1) {
        let a = @informal_nat.denormalize_nat(n1, (e1 - e2))
        let b = n2
        let (sub, flag) = op_minus_minus(a)(b)
        ((sub, e2), flag)
      } else {
        let a_1 = n1
        let b_1 = @informal_nat.denormalize_nat(n2, (e2 - e1))
        let (sub_1, flag_1) = op_minus_minus(a_1)(b_1)
        ((sub_1, e1), flag_1)
      }
    }
  })
}

///|
let num_exp_sub_c : @lib.Cell[((@informal_nat.Nat, Int64)) -> (((@informal_nat.Nat, Int64)) -> ((@informal_nat.Nat, Int64), Bool) raise) raise] = @lib.Cell::new("num_exp_sub")

///|
/// `num_exp_sub`
pub fn num_exp_sub(x : (@informal_nat.Nat, Int64)) -> (((@informal_nat.Nat, Int64)) -> ((@informal_nat.Nat, Int64), Bool) raise) raise {
  (num_exp_sub_c.get())(x)
}

///|
/// num_exp_le
fn step_12() -> Unit raise {
  let op_lt_eq_slash : (@informal_nat.Nat) -> ((@informal_nat.Nat) -> Bool raise) raise = @informal_nat.le_nat
  num_exp_le_c.set(fn(x51 : (@informal_nat.Nat, Int64)) -> (((@informal_nat.Nat, Int64)) -> Bool raise) raise {
    let (n1, e1) = x51
    fn(x52 : (@informal_nat.Nat, Int64)) -> Bool raise {
      let (n2, e2) = x52
      if (e1 <= e2) {
        let t53 = @informal_nat.denormalize_nat(n2, (e2 - e1))
        op_lt_eq_slash(n1)(t53)
      } else {
        op_lt_eq_slash(@informal_nat.denormalize_nat(n1, (e1 - e2)))(n2)
      }
    }
  })
}

///|
let num_exp_le_c : @lib.Cell[((@informal_nat.Nat, Int64)) -> (((@informal_nat.Nat, Int64)) -> Bool raise) raise] = @lib.Cell::new("num_exp_le")

///|
/// `num_exp_le`
pub fn num_exp_le(x : (@informal_nat.Nat, Int64)) -> (((@informal_nat.Nat, Int64)) -> Bool raise) raise {
  (num_exp_le_c.get())(x)
}

///|
/// num_exp_lt
fn step_13() -> Unit raise {
  let op_lt_slash : (@informal_nat.Nat) -> ((@informal_nat.Nat) -> Bool raise) raise = @informal_nat.lt_nat
  num_exp_lt_c.set(fn(x54 : (@informal_nat.Nat, Int64)) -> (((@informal_nat.Nat, Int64)) -> Bool raise) raise {
    let (n1, e1) = x54
    fn(x55 : (@informal_nat.Nat, Int64)) -> Bool raise {
      let (n2, e2) = x55
      if (e1 <= e2) {
        let t56 = @informal_nat.denormalize_nat(n2, (e2 - e1))
        op_lt_slash(n1)(t56)
      } else {
        op_lt_slash(@informal_nat.denormalize_nat(n1, (e1 - e2)))(n2)
      }
    }
  })
}

///|
let num_exp_lt_c : @lib.Cell[((@informal_nat.Nat, Int64)) -> (((@informal_nat.Nat, Int64)) -> Bool raise) raise] = @lib.Cell::new("num_exp_lt")

///|
/// `num_exp_lt`
pub fn num_exp_lt(x : (@informal_nat.Nat, Int64)) -> (((@informal_nat.Nat, Int64)) -> Bool raise) raise {
  (num_exp_lt_c.get())(x)
}

///|
/// `neg_float`
pub fn[TA, TB] neg_float(x57 : Bool, x58 : TA, x59 : TB) -> ((Bool, TA, TB)) raise {
  let (s, n, e) = (x57, x58, x59)
  (!s, n, e)
}

///|
/// `abs_float`
pub fn[TA, TB, TC] abs_float(x60 : TC, x61 : TA, x62 : TB) -> ((Bool, TA, TB)) raise {
  let (_, n, e) = (x60, x61, x62)
  (false, n, e)
}

///|
/// `lt0_float`
pub fn[TA] lt0_float(x63 : Bool, x64 : @informal_nat.Nat, x65 : TA) -> Bool raise {
  let (s, n, _) = (x63, x64, x65)
  if !s {
    false
  } else {
    @informal_nat.gt0_nat(n)
  }
}

///|
/// `gt0_float`
pub fn[TA] gt0_float(x66 : Bool, x67 : @informal_nat.Nat, x68 : TA) -> Bool raise {
  let (s, n, _) = (x66, x67, x68)
  if s {
    false
  } else {
    @informal_nat.gt0_nat(n)
  }
}

///|
/// `le0_float`
pub fn[TA] le0_float(x69 : Bool, x70 : @informal_nat.Nat, x71 : TA) -> Bool raise {
  let (s, n, _) = (x69, x70, x71)
  if s {
    true
  } else {
    @informal_nat.eq0_nat(n)
  }
}

///|
/// `ge0_float`
pub fn[TA] ge0_float(x72 : Bool, x73 : @informal_nat.Nat, x74 : TA) -> Bool raise {
  let (s, n, _) = (x72, x73, x74)
  if s {
    @informal_nat.eq0_nat(n)
  } else {
    true
  }
}

///|
/// `lt_float`
pub fn lt_float(x75 : (Bool, @informal_nat.Nat, Int64), x76 : (Bool, @informal_nat.Nat, Int64)) -> Bool raise {
  let (s1, n1, e1) = x75
  let (s2, n2, e2) = x76
  if !s1 {
    if s2 {
      false
    } else {
      num_exp_lt((n1, e1))((n2, e2))
    }
  } else {
    if s2 {
      num_exp_lt((n2, e2))((n1, e1))
    } else {
      if @informal_nat.eq0_nat(n1) {
        @informal_nat.gt0_nat(n2)
      } else {
        true
      }
    }
  }
}

///|
/// `le_float`
pub fn le_float(x77 : (Bool, @informal_nat.Nat, Int64), x78 : (Bool, @informal_nat.Nat, Int64)) -> Bool raise {
  let (s1, n1, e1) = x77
  let (s2, n2, e2) = x78
  if s1 {
    if s2 {
      num_exp_le((n2, e2))((n1, e1))
    } else {
      true
    }
  } else {
    if !s2 {
      num_exp_le((n1, e1))((n2, e2))
    } else {
      if @informal_nat.eq0_nat(n2) {
        @informal_nat.eq0_nat(n1)
      } else {
        false
      }
    }
  }
}

///|
/// `min_float`
pub fn min_float(x79 : (Bool, @informal_nat.Nat, Int64), x80 : (Bool, @informal_nat.Nat, Int64)) -> ((Bool, @informal_nat.Nat, Int64)) raise {
  let f1 = x79
  let f2 = x80
  if le_float(f1, f2) {
    f1
  } else {
    f2
  }
}

///|
/// `max_float`
pub fn max_float(x81 : (Bool, @informal_nat.Nat, Int64), x82 : (Bool, @informal_nat.Nat, Int64)) -> ((Bool, @informal_nat.Nat, Int64)) raise {
  let f1 = x81
  let f2 = x82
  if le_float(f1, f2) {
    f2
  } else {
    f1
  }
}

///|
/// `badd`
pub fn badd(x83 : Bool, x84 : Bool) -> Bool raise {
  let b1 = x83
  let b2 = x84
  if b1 {
    !b2
  } else {
    b2
  }
}

///|
/// `mul_float_eq`
pub fn mul_float_eq(x85 : (Bool, @informal_nat.Nat, Int64), x86 : (Bool, @informal_nat.Nat, Int64)) -> ((Bool, @informal_nat.Nat, Int64)) raise {
  let (s1, n1, e1) = x85
  let (s2, n2, e2) = x86
  let s = badd(s1, s2)
  let n = @informal_nat.mul_nat(n1)(n2)
  let e = ((e1 + e2) - min_exp())
  if (e < 0L) {
    raise Failure("mul_float_eq: underflow")
  } else {
    (s, n, e)
  }
}

///|
/// `mul_float_lo`
pub fn mul_float_lo(x87 : Int64, x88 : (Bool, @informal_nat.Nat, Int64), x89 : (Bool, @informal_nat.Nat, Int64)) -> ((Bool, @informal_nat.Nat, Int64)) raise {
  let pp = x87
  let (s1, n1, e1) = x88
  let (s2, n2, e2) = x89
  if (@informal_nat.eq0_nat(n1) || @informal_nat.eq0_nat(n2)) {
    float0()
  } else {
    let s = badd(s1, s2)
    let n_p = @informal_nat.mul_nat(n1)(n2)
    let (n, e_p) = if (s1 == s2) {
      @informal_nat.lo_nat(pp)(n_p)
    } else {
      @informal_nat.hi_nat(pp)(n_p)
    }
    let e = (((e1 + e2) + e_p) - min_exp())
    if (e < 0L) {
      raise Failure("mul_float_lo: underflow")
    } else {
      (s, n, e)
    }
  }
}

///|
/// `mul_float_hi`
pub fn mul_float_hi(x90 : Int64, x91 : (Bool, @informal_nat.Nat, Int64), x92 : (Bool, @informal_nat.Nat, Int64)) -> ((Bool, @informal_nat.Nat, Int64)) raise {
  let pp = x90
  let (s1, n1, e1) = x91
  let (s2, n2, e2) = x92
  if (@informal_nat.eq0_nat(n1) || @informal_nat.eq0_nat(n2)) {
    float0()
  } else {
    let s = badd(s1, s2)
    let n_p = @informal_nat.mul_nat(n1)(n2)
    let (n, e_p) = if (s1 == s2) {
      @informal_nat.hi_nat(pp)(n_p)
    } else {
      @informal_nat.lo_nat(pp)(n_p)
    }
    let e = (((e1 + e2) + e_p) - min_exp())
    if (e < 0L) {
      raise Failure("mul_float_hi: underflow")
    } else {
      (s, n, e)
    }
  }
}

///|
/// `div_float_lo`
pub fn div_float_lo(x93 : Int64, x94 : (Bool, @informal_nat.Nat, Int64), x95 : (Bool, @informal_nat.Nat, Int64)) -> ((Bool, @informal_nat.Nat, Int64)) raise {
  let pp = x93
  let (s1, n1, e1) = x94
  let (s2, n2, e2) = x95
  if @informal_nat.eq0_nat(n1) {
    float0()
  } else {
    let s = badd(s1, s2)
    let k = (2L * pp)
    let nn1 = @informal_nat.denormalize_nat(n1, k)
    let n_p = @informal_nat.div_nat(nn1)(n2)
    let (n, e_p) = if (s1 == s2) {
      @informal_nat.lo_nat(pp)(n_p)
    } else {
      @informal_nat.hi_lt_nat(pp, n_p)
    }
    let e = ((((min_exp() + e_p) + e1) - e2) - k)
    if (e < 0L) {
      raise Failure("div_float_lo: underflow")
    } else {
      (s, n, e)
    }
  }
}

///|
/// `div_float_hi`
pub fn div_float_hi(x96 : Int64, x97 : (Bool, @informal_nat.Nat, Int64), x98 : (Bool, @informal_nat.Nat, Int64)) -> ((Bool, @informal_nat.Nat, Int64)) raise {
  let pp = x96
  let (s1, n1, e1) = x97
  let (s2, n2, e2) = x98
  if @informal_nat.eq0_nat(n1) {
    float0()
  } else {
    let s = badd(s1, s2)
    let k = (2L * pp)
    let nn1 = @informal_nat.denormalize_nat(n1, k)
    let n_p = @informal_nat.div_nat(nn1)(n2)
    let (n, e_p) = if (s1 == s2) {
      @informal_nat.hi_lt_nat(pp, n_p)
    } else {
      @informal_nat.lo_nat(pp)(n_p)
    }
    let e = ((((min_exp() + e_p) + e1) - e2) - k)
    if (e < 0L) {
      raise Failure("div_float_hi: underflow")
    } else {
      (s, n, e)
    }
  }
}

///|
/// `inv_float_lo`
pub fn inv_float_lo(x99 : Int64, x100 : (Bool, @informal_nat.Nat, Int64)) -> ((Bool, @informal_nat.Nat, Int64)) raise {
  let pp = x99
  let x = x100
  div_float_lo(pp, float1(), x)
}

///|
/// `inv_float_hi`
pub fn inv_float_hi(x101 : Int64, x102 : (Bool, @informal_nat.Nat, Int64)) -> ((Bool, @informal_nat.Nat, Int64)) raise {
  let pp = x101
  let x = x102
  div_float_hi(pp, float1(), x)
}

///|
/// `add_float_lo`
pub fn add_float_lo(x103 : Int64, x104 : (Bool, @informal_nat.Nat, Int64), x105 : (Bool, @informal_nat.Nat, Int64)) -> ((Bool, @informal_nat.Nat, Int64)) raise {
  let pp = x103
  let (s1, n1, e1) = x104
  let (s2, n2, e2) = x105
  if (s1 == s2) {
    let (n_p, e_p) = num_exp_add((n1, e1))((n2, e2))
    let (n, e_p_p) = if s1 {
      @informal_nat.hi_nat(pp)(n_p)
    } else {
      @informal_nat.lo_nat(pp)(n_p)
    }
    (s1, n, (e_p + e_p_p))
  } else {
    if s1 {
      let ((n_p_1, e_p_1), flag) = num_exp_sub((n2, e2))((n1, e1))
      if flag {
        let (n_1, e_p_p_1) = @informal_nat.lo_nat(pp)(n_p_1)
        (false, n_1, (e_p_1 + e_p_p_1))
      } else {
        let (n_2, e_p_p_2) = @informal_nat.hi_nat(pp)(n_p_1)
        (true, n_2, (e_p_1 + e_p_p_2))
      }
    } else {
      let ((n_p_2, e_p_2), flag_1) = num_exp_sub((n1, e1))((n2, e2))
      if flag_1 {
        let (n_3, e_p_p_3) = @informal_nat.lo_nat(pp)(n_p_2)
        (false, n_3, (e_p_2 + e_p_p_3))
      } else {
        let (n_4, e_p_p_4) = @informal_nat.hi_nat(pp)(n_p_2)
        (true, n_4, (e_p_2 + e_p_p_4))
      }
    }
  }
}

///|
/// `add_float_hi`
pub fn add_float_hi(x106 : Int64, x107 : (Bool, @informal_nat.Nat, Int64), x108 : (Bool, @informal_nat.Nat, Int64)) -> ((Bool, @informal_nat.Nat, Int64)) raise {
  let pp = x106
  let (s1, n1, e1) = x107
  let (s2, n2, e2) = x108
  if (s1 == s2) {
    let (n_p, e_p) = num_exp_add((n1, e1))((n2, e2))
    let (n, e_p_p) = if s1 {
      @informal_nat.lo_nat(pp)(n_p)
    } else {
      @informal_nat.hi_nat(pp)(n_p)
    }
    (s1, n, (e_p + e_p_p))
  } else {
    if s1 {
      let ((n_p_1, e_p_1), flag) = num_exp_sub((n2, e2))((n1, e1))
      if flag {
        let (n_1, e_p_p_1) = @informal_nat.hi_nat(pp)(n_p_1)
        (false, n_1, (e_p_1 + e_p_p_1))
      } else {
        let (n_2, e_p_p_2) = @informal_nat.lo_nat(pp)(n_p_1)
        (true, n_2, (e_p_1 + e_p_p_2))
      }
    } else {
      let ((n_p_2, e_p_2), flag_1) = num_exp_sub((n1, e1))((n2, e2))
      if flag_1 {
        let (n_3, e_p_p_3) = @informal_nat.hi_nat(pp)(n_p_2)
        (false, n_3, (e_p_2 + e_p_p_3))
      } else {
        let (n_4, e_p_p_4) = @informal_nat.lo_nat(pp)(n_p_2)
        (true, n_4, (e_p_2 + e_p_p_4))
      }
    }
  }
}

///|
/// `sub_float_lo`
pub fn sub_float_lo(x109 : Int64, x110 : (Bool, @informal_nat.Nat, Int64), x111 : (Bool, @informal_nat.Nat, Int64)) -> ((Bool, @informal_nat.Nat, Int64)) raise {
  let pp = x109
  let f1 = x110
  let f2 = x111
  add_float_lo(pp, f1, neg_float(f2.0, f2.1, f2.2))
}

///|
/// `sub_float_hi`
pub fn sub_float_hi(x112 : Int64, x113 : (Bool, @informal_nat.Nat, Int64), x114 : (Bool, @informal_nat.Nat, Int64)) -> ((Bool, @informal_nat.Nat, Int64)) raise {
  let pp = x112
  let f1 = x113
  let f2 = x114
  add_float_hi(pp, f1, neg_float(f2.0, f2.1, f2.2))
}

///|
/// `sqrt_float_lo`
pub fn sqrt_float_lo(x115 : Int64, x116 : (Bool, @informal_nat.Nat, Int64)) -> ((Bool, @informal_nat.Nat, Int64)) raise {
  let pp = x115
  let (s, n1, e1) = x116
  if s {
    raise Failure("sqrt_float_lo: negative argument")
  } else {
    if ((e1 & 1L) == 1L) {
      let t117 = (e1 - 1L)
      sqrt_float_lo(pp, (s, @informal_nat.denormalize_nat(n1, 1L), t117))
    } else {
      let p2 = (pp * 2L)
      let f1_p = @informal_nat.denormalize_nat(n1, p2)
      let f1 = @num.sqrt_big_int(@num.big_int_of_num(@informal_nat.dest_nat(f1_p)))
      let t118 = @informal_nat.mk_nat(@num.num_of_big_int(f1))
      let (n, e_p) = @informal_nat.lo_nat(pp)(t118)
      let e = ((@lib.lsr_int64((e1 + min_exp()), 1L) + e_p) - pp)
      if (e < 0L) {
        raise Failure("sqrt_float_lo: underflow")
      } else {
        (s, n, e)
      }
    }
  }
}

///|
/// `sqrt_float_hi`
pub fn sqrt_float_hi(x119 : Int64, x120 : (Bool, @informal_nat.Nat, Int64)) -> ((Bool, @informal_nat.Nat, Int64)) raise {
  let pp = x119
  let (s, n1, e1) = x120
  if s {
    raise Failure("sqrt_float_hi: negative argument")
  } else {
    if ((e1 & 1L) == 1L) {
      let t121 = (e1 - 1L)
      sqrt_float_hi(pp, (s, @informal_nat.denormalize_nat(n1, 1L), t121))
    } else {
      let p2 = (pp * 2L)
      let x = (fn(x122 : @informal_nat.Nat) -> @bigint.BigInt raise {
        @num.big_int_of_num(@informal_nat.dest_nat(x122))
      })((fn(x123 : (@informal_nat.Nat, Int64)) -> @informal_nat.Nat raise {
        @informal_nat.denormalize_nat(x123.0, x123.1)
      })((n1, p2)))
      let f1_p = @num.sqrt_big_int(x)
      let f1 = @informal_nat.mk_nat((fn(x124 : @bigint.BigInt) -> @num.Num raise {
        @num.num_of_big_int(x124)
      })(f1_p))
      let op_star : (@bigint.BigInt) -> ((@bigint.BigInt) -> @bigint.BigInt raise) raise = fn(x125 : @bigint.BigInt) -> ((@bigint.BigInt) -> @bigint.BigInt raise) raise {
        fn(x126 : @bigint.BigInt) -> @bigint.BigInt raise {
          @num.mult_big_int(x125, x126)
        }
      }
      let op_eq_eq : (@bigint.BigInt) -> ((@bigint.BigInt) -> Bool raise) raise = fn(x127 : @bigint.BigInt) -> ((@bigint.BigInt) -> Bool raise) raise {
        fn(x128 : @bigint.BigInt) -> Bool raise {
          @num.eq_big_int(x127, x128)
        }
      }
      let t129 = if op_eq_eq(op_star(f1_p)(f1_p))(x) {
        f1
      } else {
        @informal_nat.suc_nat(f1)
      }
      let (n, e_p) = @informal_nat.hi_nat(pp)(t129)
      let e = ((@lib.lsr_int64((e1 + min_exp()), 1L) + e_p) - pp)
      if (e < 0L) {
        raise Failure("sqrt_float_hi: underflow")
      } else {
        (s, n, e)
      }
    }
  }
}

///|
/// `pow_float_pos_hi`
pub fn pow_float_pos_hi(x130 : Int64, x131 : Int64, x132 : (Bool, @informal_nat.Nat, Int64)) -> Ifloat raise {
  let pp = x130
  let n = x131
  let _ as x = x132
  fn pow(x133 : Int64) -> Ifloat raise {
    let n_1 = x133
    match n_1 {
      0L => float1()
      1L => x
      2L => mul_float_hi(pp, x, x)
      _ => {
        if ((n_1 & 1L) == 0L) {
          let t = pow(@lib.lsr_int64(n_1, 1L))
          mul_float_hi(pp, t, t)
        } else {
          let t_1 = pow((n_1 - 1L))
          mul_float_hi(pp, x, t_1)
        }
      }
    }
  }
  let _ = if (n >= 0L) {
    ()
  } else {
    raise @lib.AssertFailure("tscript.ml:478:10")
  }
  pow(n)
}

///|
/// `pow_float_pos_lo`
pub fn pow_float_pos_lo(x134 : Int64, x135 : Int64, x136 : (Bool, @informal_nat.Nat, Int64)) -> Ifloat raise {
  let pp = x134
  let n = x135
  let _ as x = x136
  fn pow(x137 : Int64) -> Ifloat raise {
    let n_1 = x137
    match n_1 {
      0L => float1()
      1L => x
      2L => mul_float_lo(pp, x, x)
      _ => {
        if ((n_1 & 1L) == 0L) {
          let t = pow(@lib.lsr_int64(n_1, 1L))
          mul_float_lo(pp, t, t)
        } else {
          let t_1 = pow((n_1 - 1L))
          mul_float_lo(pp, x, t_1)
        }
      }
    }
  }
  let _ = if (n >= 0L) {
    ()
  } else {
    raise @lib.AssertFailure("tscript.ml:494:10")
  }
  pow(n)
}

///|
/// `pow_float_hi`
pub fn pow_float_hi(x138 : Int64, x139 : Int64, x140 : (Bool, @informal_nat.Nat, Int64)) -> Ifloat raise {
  let pp = x138
  let n = x139
  let x = x140
  match n {
    0L => float1()
    1L => x
    2L => mul_float_hi(pp, x, x)
    _ => {
      let _ = if (n > 2L) {
        ()
      } else {
        raise @lib.AssertFailure("tscript.ml:503:9")
      }
      if !sign_float(x.0, x.1, x.2) {
        pow_float_pos_hi(pp, n, x)
      } else {
        let x_pos = abs_float(x.0, x.1, x.2)
        if ((n & 1L) == 0L) {
          pow_float_pos_hi(pp, n, x_pos)
        } else {
          let t141 = pow_float_pos_lo(pp, n, x_pos)
          neg_float(t141.0, t141.1, t141.2)
        }
      }
    }
  }
}

///|
/// `pow_float_lo`
pub fn pow_float_lo(x142 : Int64, x143 : Int64, x144 : (Bool, @informal_nat.Nat, Int64)) -> Ifloat raise {
  let pp = x142
  let n = x143
  let x = x144
  match n {
    0L => float1()
    1L => x
    2L => mul_float_lo(pp, x, x)
    _ => {
      let _ = if (n > 2L) {
        ()
      } else {
        raise @lib.AssertFailure("tscript.ml:519:9")
      }
      if !sign_float(x.0, x.1, x.2) {
        pow_float_pos_lo(pp, n, x)
      } else {
        let x_pos = abs_float(x.0, x.1, x.2)
        if ((n & 1L) == 0L) {
          pow_float_pos_lo(pp, n, x_pos)
        } else {
          let t145 = pow_float_pos_hi(pp, n, x_pos)
          neg_float(t145.0, t145.1, t145.2)
        }
      }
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
  step_6()
  step_7()
  step_8()
  step_9()
  step_10()
  step_11()
  step_12()
  step_13()
}
