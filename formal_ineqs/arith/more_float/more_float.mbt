// Translated from upstream Formal_ineqs/arith/more_float.hl; edit this file directly.

///|
/// Formal_ineqs/arith/more_float.hl:24
fn step_1() -> Unit raise {
  @realax.prioritize_real(())
}

///|
/// RULE
fn step_2() -> Unit raise {
  let t2 = @simp.rewrite_rule(@list.List([@float_theory.float_of_num(), @float_theory.min_exp_def(), @equal.gsym(@theorems.imp_imp())]))
  rule_c.set(fn(x4 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x3 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x1 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.undisch_all(@arith_nat.numerals_to_num(x1))
      })(t2(x3))
    })(@bool.spec_all(x4))
  })
}

///|
let rule_c : @lib.Cell[(@kernel.Thm) -> @kernel.Thm raise] = @lib.Cell::new("RULE")

///|
/// `RULE`
pub fn rule(x : @kernel.Thm) -> @kernel.Thm raise {
  (rule_c.get())(x)
}

///|
/// `num_of_float_tm`
pub fn num_of_float_tm(x5 : @kernel.Term) -> @num.Num raise {
  let tm = x5
  let (s, n_tm, e_tm) = @arith_float.dest_float(tm)
  let b = @num.num_of_int64(@arith_num.arith_base())
  let m = @num.num_of_int64(@float_theory.min_exp())
  let (op_star, op_caret, op_minus, op_bang) = (fn(x6 : @num.Num) -> ((@num.Num) -> @num.Num raise) raise {
    fn(x7 : @num.Num) -> @num.Num raise {
      @num.mult_num(x6, x7)
    }
  }, fn(x8 : @num.Num) -> ((@num.Num) -> @num.Num raise) raise {
    fn(x9 : @num.Num) -> @num.Num raise {
      @num.power_num(x8, x9)
    }
  }, fn(x10 : @num.Num) -> ((@num.Num) -> @num.Num raise) raise {
    fn(x11 : @num.Num) -> @num.Num raise {
      @num.sub_num(x10, x11)
    }
  }, @arith_nat.raw_dest_hash)
  let t12 = op_minus(op_bang(e_tm))(m)
  let t13 = op_caret(b)(t12)
  let r = op_star(op_bang(n_tm))(t13)
  if (s == "T") {
    @num.minus_num(r)
  } else {
    r
  }
}

///|
/// `float_of_float_tm`
pub fn float_of_float_tm(x14 : @kernel.Term) -> Double raise {
  let tm = x14
  (fn(x15 : @num.Num) -> Double raise {
    @num.float_of_num(x15)
  })(num_of_float_tm(tm))
}

///|
/// float_tm_of_float
fn step_3() -> Unit raise {
  let b = Int64::to_double(@arith_num.arith_base())
  let log_b = @lib.float_log(b)
  fn fix(x16 : Double, x17 : Int64) -> ((Double, Int64)) raise {
    let t = x16
    let k = x17
    if ((t == 0.0) || ((t == @double.infinity) || (t == @double.not_a_number))) {
      (t, k)
    } else {
      if (@lib.compare(t, 1.0) < 0) {
        let t18 = (k - 1L)
        fix((t * b), t18)
      } else {
        if (@lib.compare(t, b) >= 0) {
          let t19 = (k + 1L)
          fix((t / b), t19)
        } else {
          (t, k)
        }
      }
    }
  }
  let split : (Double) -> (Bool, Double, Int64) raise = fn(x20 : Double) -> (Bool, Double, Int64) raise {
    let f = x20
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
  let b_1 = Int64::to_double(@arith_num.arith_base())
  let nb = @num.num_of_int64(@arith_num.arith_base())
  fn step(x21 : Int64, x22 : Double, x23 : @num.Num) -> @num.Num raise {
    let k_2 = x21
    let f_1 = x22
    let acc = x23
    if (k_2 <= 0L) {
      acc
    } else {
      let d = (Double::to_int64(f_1))
      let t24 = @num.mult_num(nb, acc)
      let t25 = @num.add_num(@num.num_of_int64(d), t24)
      let t26 = ((f_1 - Int64::to_double(d)) * b_1)
      step((k_2 - 1L), t26, t25)
    }
  }
  let extract : (Int64) -> ((Double) -> @num.Num raise) raise = fn(x27 : Int64) -> ((Double) -> @num.Num raise) raise {
    let pp = x27
    fn(x28 : Double) -> @num.Num raise {
      let f_2 = x28
      step(pp, f_2, @num.num_of_int64(0L))
    }
  }
  float_tm_of_float_c.set(fn(x29 : Int64) -> ((Double) -> @kernel.Term raise) raise {
    let pp_1 = x29
    fn(x30 : Double) -> @kernel.Term raise {
      let f_3 = x30
      let (s_1, x_1, k_3) = split(f_3)
      let n_1 = extract(pp_1)(x_1)
      let n_tm = @kernel.rand(@arith_num.mk_numeral_array(n_1))
      let e_tm = @kernel.rand(@arith_num.mk_small_numeral_array((((@float_theory.min_exp() + k_3) - pp_1) + 1L)))
      let sign = if s_1 {
        "T"
      } else {
        "F"
      }
      @arith_float.make_float(sign)(n_tm)(e_tm)
    }
  })
}

///|
let float_tm_of_float_c : @lib.Cell[(Int64) -> ((Double) -> @kernel.Term raise) raise] = @lib.Cell::new("float_tm_of_float")

///|
/// `float_tm_of_float`
pub fn float_tm_of_float(x : Int64) -> ((Double) -> @kernel.Term raise) raise {
  (float_tm_of_float_c.get())(x)
}

///|
/// float_eq_th_of_num
fn step_4() -> Unit raise {
  let t31 = @simp.rewrite_rule(@list.List([@float_theory.min_exp_def()]))
  let conv_th = (fn(x32 : @kernel.Thm) -> @kernel.Thm raise {
    @arith_nat.numerals_to_num(t31(x32))
  })(@bool.spec_all(@float_theory.float_of_num()))
  float_eq_th_of_num_c.set(fn(x33 : @num.Num) -> (@kernel.Thm, @kernel.Term) raise {
    let n = x33
    let _ = if (Int::to_int64(@num.sign_num(n)) < 0L) {
      raise Failure("float_eq_th_of_num: negative number")
    } else {
      ()
    }
    let n_tm = @kernel.rand(@arith_nat.mk_numeral_array(n))
    (@kernel.inst_rule(@list.List([(n_tm, @misc_vars.n_var_num())]), conv_th), n_tm)
  })
}

///|
let float_eq_th_of_num_c : @lib.Cell[(@num.Num) -> (@kernel.Thm, @kernel.Term) raise] = @lib.Cell::new("float_eq_th_of_num")

///|
/// `float_eq_th_of_num`
pub fn float_eq_th_of_num(x : @num.Num) -> ((@kernel.Thm, @kernel.Term)) raise {
  (float_eq_th_of_num_c.get())(x)
}

///|
/// float0_eq
fn step_5() -> Unit raise {
  float0_eq_c.set(@arith_float.float_to_num_conv(@arith_float.mk_float(0L)(0L)))
}

///|
let float0_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("float0_eq")

///|
/// `More_float.float0_eq`
pub fn float0_eq() -> @kernel.Thm {
  float0_eq_c.get()
}

///|
/// float1_eq
fn step_6() -> Unit raise {
  float1_eq_c.set(@arith_float.float_to_num_conv(@arith_float.mk_float(1L)(0L)))
}

///|
let float1_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("float1_eq")

///|
/// `More_float.float1_eq`
pub fn float1_eq() -> @kernel.Thm {
  float1_eq_c.get()
}

///|
/// float2_eq
fn step_7() -> Unit raise {
  float2_eq_c.set(@arith_float.float_to_num_conv(@arith_float.mk_float(2L)(0L)))
}

///|
let float2_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("float2_eq")

///|
/// `More_float.float2_eq`
pub fn float2_eq() -> @kernel.Thm {
  float2_eq_c.get()
}

///|
/// float3_eq
fn step_8() -> Unit raise {
  float3_eq_c.set(@arith_float.float_to_num_conv(@arith_float.mk_float(3L)(0L)))
}

///|
let float3_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("float3_eq")

///|
/// `More_float.float3_eq`
pub fn float3_eq() -> @kernel.Thm {
  float3_eq_c.get()
}

///|
/// float4_eq
fn step_9() -> Unit raise {
  float4_eq_c.set(@arith_float.float_to_num_conv(@arith_float.mk_float(4L)(0L)))
}

///|
let float4_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("float4_eq")

///|
/// `More_float.float4_eq`
pub fn float4_eq() -> @kernel.Thm {
  float4_eq_c.get()
}

///|
let num1_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("num1_eq")

///|
/// `More_float.num1_eq`
pub fn num1_eq() -> @kernel.Thm {
  num1_eq_c.get()
}

///|
let num2_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("num2_eq")

///|
/// `More_float.num2_eq`
pub fn num2_eq() -> @kernel.Thm {
  num2_eq_c.get()
}

///|
let num3_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("num3_eq")

///|
/// `More_float.num3_eq`
pub fn num3_eq() -> @kernel.Thm {
  num3_eq_c.get()
}

///|
/// num1_eq, num2_eq, num3_eq
fn step_10() -> Unit raise {
  let t34 = @simp.rewrite_rule(@list.List([@arith_num.num_thm()]))
  let conv : (@kernel.Term) -> @kernel.Thm raise = fn(x36 : @kernel.Term) -> @kernel.Thm raise {
    (fn(x35 : @kernel.Thm) -> @kernel.Thm raise {
      @equal.sym(t34(x35))
    })(@arith_nat.numeral_to_num_conv(x36))
  }
  let t37 = conv(@term_syntax.parse_term("3"))
  let t38 = conv(@term_syntax.parse_term("2"))
  let (num1_eq, num2_eq, num3_eq) = (conv(@term_syntax.parse_term("1")), t38, t37)
  num1_eq_c.set(num1_eq)
  num2_eq_c.set(num2_eq)
  num3_eq_c.set(num3_eq)
}

///|
/// float_F_const
fn step_11() -> Unit raise {
  float_f_const_c.set(@term_syntax.parse_term("float_num(false)"))
}

///|
let float_f_const_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("float_F_const")

///|
/// `More_float.float_F_const`
pub fn float_f_const() -> @kernel.Term {
  float_f_const_c.get()
}

///|
/// `mk_float_small`
pub fn mk_float_small(x39 : Int64) -> @kernel.Term raise {
  let n = x39
  let n_tm0 = @nums.mk_small_numeral(n)
  let n_th = @arith_nat.numeral_to_num_conv(n_tm0)
  let n_tm = @kernel.rand(@kernel.rand(@kernel.concl(n_th)))
  @kernel.mk_comb(@kernel.mk_comb(float_f_const(), n_tm), @float_theory.min_exp_num_const())
}

///|
/// one_float
fn step_12() -> Unit raise {
  one_float_c.set(mk_float_small(1L))
}

///|
let one_float_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("one_float")

///|
/// `More_float.one_float`
pub fn one_float() -> @kernel.Term {
  one_float_c.get()
}

///|
/// two_float
fn step_13() -> Unit raise {
  two_float_c.set(mk_float_small(2L))
}

///|
let two_float_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("two_float")

///|
/// `More_float.two_float`
pub fn two_float() -> @kernel.Term {
  two_float_c.get()
}

///|
/// one_interval
fn step_14() -> Unit raise {
  one_interval_c.set(@arith_float.mk_float_interval_small_num(1L))
}

///|
let one_interval_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("one_interval")

///|
/// `More_float.one_interval`
pub fn one_interval() -> @kernel.Thm {
  one_interval_c.get()
}

///|
/// two_interval
fn step_15() -> Unit raise {
  two_interval_c.set(@arith_float.mk_float_interval_small_num(2L))
}

///|
let two_interval_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("two_interval")

///|
/// `More_float.two_interval`
pub fn two_interval() -> @kernel.Thm {
  two_interval_c.get()
}

///|
/// neg_two_interval
fn step_16() -> Unit raise {
  neg_two_interval_c.set(@arith_float.float_interval_neg_v1(two_interval()))
}

///|
let neg_two_interval_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("neg_two_interval")

///|
/// `More_float.neg_two_interval`
pub fn neg_two_interval() -> @kernel.Thm {
  neg_two_interval_c.get()
}

///|
/// FLOAT_EQ_0'
fn step_17() -> Unit raise {
  let t47 = @simp.gen_rewrite_rule(fn(x46 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x40 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s41 = @equal.rand_conv(x40)
      fn(x42 : @kernel.Term) -> @kernel.Thm raise {
        s41(x42)
      }
    })((fn(x43 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s44 = @equal.rand_conv(x43)
      fn(x45 : @kernel.Term) -> @kernel.Thm raise {
        s44(x45)
      }
    })(x46))
  }, @list.List([@nums.numeral()]))
  float_eq_0_p_c.set(t47(@bool.spec_all(@float_theory.float_eq_0())))
}

///|
let float_eq_0_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_EQ_0'")

///|
/// `More_float.FLOAT_EQ_0'`
pub fn float_eq_0_p() -> @kernel.Thm {
  float_eq_0_p_c.get()
}

///|
/// `float_eq0`
pub fn float_eq0(x48 : @kernel.Term) -> @kernel.Thm raise {
  let f_tm = x48
  let (lhs, e_tm) = @kernel.dest_comb(f_tm)
  let (lhs2, n_tm) = @kernel.dest_comb(lhs)
  let th0 = @kernel.inst_rule(@list.List([(@kernel.rand(lhs2), @misc_vars.s_var_bool()), (n_tm, @misc_vars.n_var_num()), (e_tm, @misc_vars.e_var_num())]), float_eq_0_p())
  let eq_th = @arith_nat.raw_eq0_hash_conv(n_tm)
  @kernel.trans(th0, eq_th)
}

///|
/// `float_interval_scale`
pub fn float_interval_scale(x49 : Int64, x50 : @kernel.Term, x51 : @kernel.Thm) -> @kernel.Thm raise {
  let pp = x49
  let c_tm = x50
  let th = x51
  let c_th = @interval_arith.mk_const_interval(c_tm)
  @arith_float.float_interval_mul(pp)(c_th)(th)
}

///|
/// FLOAT_INTERVAL_LT0'
fn step_18() -> Unit raise {
  let t53 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), @calc_rat.real_arith_tac)
  let t54 = (@term_syntax.parse_term("interval_arith((x : Real), ((lo : Real), (hi : Real))) → (hi < real_of_num(0)) == true → x < real_of_num(0)"), t53)
  float_interval_lt0_p_c.set(@bool.undisch_all((fn(x52 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x52.0, x52.1)
  })(t54)))
}

///|
let float_interval_lt0_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_INTERVAL_LT0'")

///|
/// `More_float.FLOAT_INTERVAL_LT0'`
pub fn float_interval_lt0_p() -> @kernel.Thm {
  float_interval_lt0_p_c.get()
}

///|
/// `float_interval_lt0`
pub fn float_interval_lt0(x55 : @kernel.Thm) -> @kernel.Thm raise {
  let th = x55
  let (x_tm, bounds) = @interval_arith.dest_interval_arith(@kernel.concl(th))
  let (lo_tm, hi_tm) = @pair.dest_pair(bounds)
  let lt0_th = @arith_float.float_lt0_v1(hi_tm)
  let _ = ((@kernel.rand((fn(x56 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x56)
  })(lt0_th)) == @misc_vars.t_const()) || @lib.raise_error(Failure("float_interval_lt0: &0 <= hi")))
  let th0 = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (lo_tm, @misc_vars.lo_var_real()), (hi_tm, @misc_vars.hi_var_real())]), float_interval_lt0_p())
  ((x57 : @kernel.Thm) => @misc_functions.my_prove_hyp(th, x57))(((x58 : @kernel.Thm) => @misc_functions.my_prove_hyp(lt0_th, x58))(th0))
}

///|
/// FLOAT_F_POS'
fn step_19() -> Unit raise {
  float_f_pos_p_c.set(@bool.spec_all(@float_theory.float_f_pos()))
}

///|
let float_f_pos_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_F_POS'")

///|
/// `More_float.FLOAT_F_POS'`
pub fn float_f_pos_p() -> @kernel.Thm {
  float_f_pos_p_c.get()
}

///|
/// `float_pos`
pub fn float_pos(x59 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x59
  let (_, n_tm, e_tm) = @arith_float.dest_float(tm)
  @kernel.inst_rule(@list.List([(n_tm, @misc_vars.n_var_num()), (e_tm, @misc_vars.e_var_num())]), float_f_pos_p())
}

///|
/// FLOAT_NEG_F'
fn step_20() -> Unit raise {
  float_neg_f_p_c.set(rule(@float_theory.float_neg_t()))
}

///|
let float_neg_f_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_NEG_F'")

///|
/// `More_float.FLOAT_NEG_F'`
pub fn float_neg_f_p() -> @kernel.Thm {
  float_neg_f_p_c.get()
}

///|
/// FLOAT_NEG_T'
fn step_21() -> Unit raise {
  float_neg_t_p_c.set(rule(@float_theory.float_neg_f()))
}

///|
let float_neg_t_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_NEG_T'")

///|
/// `More_float.FLOAT_NEG_T'`
pub fn float_neg_t_p() -> @kernel.Thm {
  float_neg_t_p_c.get()
}

///|
/// `float_neg`
pub fn float_neg(x60 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x60
  let (sign, n_tm, e_tm) = @arith_float.dest_float(tm)
  if (sign == "T") {
    @kernel.inst_rule(@list.List([(n_tm, @misc_vars.n_var_num()), (e_tm, @misc_vars.e_var_num())]), float_neg_t_p())
  } else {
    @kernel.inst_rule(@list.List([(n_tm, @misc_vars.n_var_num()), (e_tm, @misc_vars.e_var_num())]), float_neg_f_p())
  }
}

///|
/// IABS'
fn step_22() -> Unit raise {
  iabs_p_c.set(rule(@interval_arith.iabs()))
}

///|
let iabs_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IABS'")

///|
/// `More_float.IABS'`
pub fn iabs_p() -> @kernel.Thm {
  iabs_p_c.get()
}

///|
/// `float_iabs`
pub fn float_iabs(x61 : @kernel.Term) -> @kernel.Thm raise {
  let int_tm = x61
  let (lo_tm, hi_tm) = @pair.dest_pair(int_tm)
  let neg_lo_th = float_neg(lo_tm)
  let t64 = (fn(x62 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rator(x62))
  })((fn(x63 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x63)
  })(neg_lo_th))
  let max_th = @equal.sym(@arith_float.float_max_v1(hi_tm)(t64))
  let (lhs, rhs) = @kernel.dest_comb(@kernel.concl(max_th))
  let th0 = @equal.sym(@kernel.eq_mp(@equal.ap_term(lhs, @equal.ap_term(@kernel.rator(rhs), neg_lo_th)), max_th))
  let th1 = @kernel.inst_rule(@list.List([(lo_tm, @misc_vars.x_lo_var()), (hi_tm, @misc_vars.x_hi_var())]), iabs_p())
  @kernel.trans(th1, th0)
}

///|
/// FLOAT_IABS_FF
fn step_23() -> Unit raise {
  let t67 = @term_syntax.parse_term("(e2 : Num)")
  let t68 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n2 : Num)"), t67]), @float_theory.float_f_pos()))
  let t65 = @term_syntax.parse_term("(e1 : Num)")
  let t66 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n1 : Num)"), t65]), @float_theory.float_f_pos()))
  let t69 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.iabs()])), t66), t68), @calc_rat.real_arith_tac)
  float_iabs_ff_c.set(@tactics.prove(@term_syntax.parse_term("iabs((float_num(false, (n1 : Num), (e1 : Num)), float_num(false, (n2 : Num), (e2 : Num)))) == float_num(false, n2, e2)"), t69))
}

///|
let float_iabs_ff_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_IABS_FF")

///|
/// `More_float.FLOAT_IABS_FF`
pub fn float_iabs_ff() -> @kernel.Thm {
  float_iabs_ff_c.get()
}

///|
/// FLOAT_IABS_TT
fn step_24() -> Unit raise {
  let t72 = @term_syntax.parse_term("(e2 : Num)")
  let t73 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n2 : Num)"), t72]), @float_theory.float_t_neg()))
  let t70 = @term_syntax.parse_term("(e1 : Num)")
  let t71 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n1 : Num)"), t70]), @float_theory.float_f_pos()))
  let t74 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.iabs(), @equal.gsym(@float_theory.float_neg_f())])), t71), t73), @calc_rat.real_arith_tac)
  float_iabs_tt_c.set(@tactics.prove(@term_syntax.parse_term("iabs((float_num(true, (n1 : Num), (e1 : Num)), float_num(true, (n2 : Num), (e2 : Num)))) == float_num(false, n1, e1)"), t74))
}

///|
let float_iabs_tt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_IABS_TT")

///|
/// `More_float.FLOAT_IABS_TT`
pub fn float_iabs_tt() -> @kernel.Thm {
  float_iabs_tt_c.get()
}

///|
/// INTERVAL_NOT_ZERO1'
fn step_25() -> Unit raise {
  let t76 = @simp.simp_tac(@list.List([@interval_arith.interval_not_zero()]))
  let t77 = (@term_syntax.parse_term("(real_of_num(0) < (lo : Real)) == true → interval_not_zero((lo, (hi : Real)))"), t76)
  interval_not_zero1_p_c.set(@bool.undisch_all((fn(x75 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x75.0, x75.1)
  })(t77)))
}

///|
let interval_not_zero1_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("INTERVAL_NOT_ZERO1'")

///|
/// `More_float.INTERVAL_NOT_ZERO1'`
pub fn interval_not_zero1_p() -> @kernel.Thm {
  interval_not_zero1_p_c.get()
}

///|
/// INTERVAL_NOT_ZERO2'
fn step_26() -> Unit raise {
  let t79 = @simp.simp_tac(@list.List([@interval_arith.interval_not_zero()]))
  let t80 = (@term_syntax.parse_term("((hi : Real) < real_of_num(0)) == true → interval_not_zero(((lo : Real), hi))"), t79)
  interval_not_zero2_p_c.set(@bool.undisch_all((fn(x78 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x78.0, x78.1)
  })(t80)))
}

///|
let interval_not_zero2_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("INTERVAL_NOT_ZERO2'")

///|
/// `More_float.INTERVAL_NOT_ZERO2'`
pub fn interval_not_zero2_p() -> @kernel.Thm {
  interval_not_zero2_p_c.get()
}

///|
/// `check_interval_not_zero`
pub fn check_interval_not_zero(x81 : @kernel.Term) -> @kernel.Thm raise {
  let int_tm = x81
  let (lo, hi) = @pair.dest_pair(int_tm)
  let inst : (@kernel.Thm) -> @kernel.Thm raise = (x82 : @kernel.Thm) => @kernel.inst_rule(@list.List([(lo, @misc_vars.lo_var_real()), (hi, @misc_vars.hi_var_real())]), x82)
  let (s1, _, _) = @arith_float.dest_float(lo)
  if (s1 == "F") {
    let gt_th = @arith_float.float_gt0_v1(lo)
    if ((fn(x85 : @kernel.Term) -> String raise {
      (fn(x84 : @kernel.Term) -> String raise {
        (fn(x83 : (String, @kernel.HolType)) -> String raise {
          x83.0
        })(@kernel.dest_const(x84))
      })(@kernel.rand(x85))
    })((fn(x86 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x86)
    })(gt_th)) != "T") {
      raise Failure("check_interval_not_zero: &0 < lo <=> F")
    } else {
      ((x87 : @kernel.Thm) => @misc_functions.my_prove_hyp(gt_th, x87))(inst(interval_not_zero1_p()))
    }
  } else {
    let lt_th = @arith_float.float_lt0_v1(hi)
    if ((fn(x90 : @kernel.Term) -> String raise {
      (fn(x89 : @kernel.Term) -> String raise {
        (fn(x88 : (String, @kernel.HolType)) -> String raise {
          x88.0
        })(@kernel.dest_const(x89))
      })(@kernel.rand(x90))
    })((fn(x91 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x91)
    })(lt_th)) != "T") {
      raise Failure("check_interval_not_zero: hi < &0 <=> F")
    } else {
      ((x92 : @kernel.Thm) => @misc_functions.my_prove_hyp(lt_th, x92))(inst(interval_not_zero2_p()))
    }
  }
}

///|
/// INTERVAL_POS'
fn step_27() -> Unit raise {
  let t94 = @simp.simp_tac(@list.List([@interval_arith.interval_pos()]))
  let t95 = (@term_syntax.parse_term("(real_of_num(0) < (lo : Real)) == true → interval_pos((lo, (hi : Real)))"), t94)
  interval_pos_p_c.set(@bool.undisch_all((fn(x93 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x93.0, x93.1)
  })(t95)))
}

///|
let interval_pos_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("INTERVAL_POS'")

///|
/// `More_float.INTERVAL_POS'`
pub fn interval_pos_p() -> @kernel.Thm {
  interval_pos_p_c.get()
}

///|
/// `check_interval_pos`
pub fn check_interval_pos(x96 : @kernel.Term) -> @kernel.Thm raise {
  let int_tm = x96
  let (lo, hi) = @pair.dest_pair(int_tm)
  let gt_th = @arith_float.float_gt0_v1(lo)
  if ((fn(x99 : @kernel.Term) -> String raise {
    (fn(x98 : @kernel.Term) -> String raise {
      (fn(x97 : (String, @kernel.HolType)) -> String raise {
        x97.0
      })(@kernel.dest_const(x98))
    })(@kernel.rand(x99))
  })((fn(x100 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x100)
  })(gt_th)) != "T") {
    raise Failure("check_interval_pos: &0 < lo <=> F")
  } else {
    ((x101 : @kernel.Thm) => @misc_functions.my_prove_hyp(gt_th, x101))(((x102 : @kernel.Thm) => @kernel.inst_rule(@list.List([(lo, @misc_vars.lo_var_real()), (hi, @misc_vars.hi_var_real())]), x102))(interval_pos_p()))
  }
}

///|
/// INTERVAL_NEG'
fn step_28() -> Unit raise {
  let t104 = @simp.simp_tac(@list.List([@interval_arith.interval_neg()]))
  let t105 = (@term_syntax.parse_term("((hi : Real) < real_of_num(0)) == true → interval_neg(((lo : Real), hi))"), t104)
  interval_neg_p_c.set(@bool.undisch_all((fn(x103 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x103.0, x103.1)
  })(t105)))
}

///|
let interval_neg_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("INTERVAL_NEG'")

///|
/// `More_float.INTERVAL_NEG'`
pub fn interval_neg_p() -> @kernel.Thm {
  interval_neg_p_c.get()
}

///|
/// `check_interval_neg`
pub fn check_interval_neg(x106 : @kernel.Term) -> @kernel.Thm raise {
  let int_tm = x106
  let (lo, hi) = @pair.dest_pair(int_tm)
  let cmp_th = @arith_float.float_lt0_v1(hi)
  if ((fn(x109 : @kernel.Term) -> String raise {
    (fn(x108 : @kernel.Term) -> String raise {
      (fn(x107 : (String, @kernel.HolType)) -> String raise {
        x107.0
      })(@kernel.dest_const(x108))
    })(@kernel.rand(x109))
  })((fn(x110 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x110)
  })(cmp_th)) != "T") {
    raise Failure("check_interval_neg: hi < &0 <=> F")
  } else {
    ((x111 : @kernel.Thm) => @misc_functions.my_prove_hyp(cmp_th, x111))(((x112 : @kernel.Thm) => @kernel.inst_rule(@list.List([(lo, @misc_vars.lo_var_real()), (hi, @misc_vars.hi_var_real())]), x112))(interval_neg_p()))
  }
}

///|
/// check_interval_gt
fn step_29() -> Unit raise {
  let t114 = @simp.rewrite_tac(@list.List([@interval_arith.interval_gt()]))
  let t115 = (@term_syntax.parse_term("((y : Real) < (lo : Real)) == true → interval_gt(y, (lo, (hi : Real)))"), t114)
  let gt_th0 = @bool.undisch_all((fn(x113 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x113.0, x113.1)
  })(t115))
  check_interval_gt_c.set(fn(x116 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let y_tm = x116
    fn(x117 : @kernel.Term) -> @kernel.Thm raise {
      let int_tm = x117
      let (lo, hi) = @pair.dest_pair(int_tm)
      let lt_th = @arith_float.float_lt_v1(y_tm)(lo)
      if ((fn(x120 : @kernel.Term) -> String raise {
        (fn(x119 : @kernel.Term) -> String raise {
          (fn(x118 : (String, @kernel.HolType)) -> String raise {
            x118.0
          })(@kernel.dest_const(x119))
        })(@kernel.rand(x120))
      })((fn(x121 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x121)
      })(lt_th)) != "T") {
        raise Failure("check_interval_gt: y < lo <=> F")
      } else {
        ((x122 : @kernel.Thm) => @misc_functions.my_prove_hyp(lt_th, x122))(((x123 : @kernel.Thm) => @kernel.inst_rule(@list.List([(lo, @misc_vars.lo_var_real()), (hi, @misc_vars.hi_var_real()), (y_tm, @misc_vars.y_var_real())]), x123))(gt_th0))
      }
    }
  })
}

///|
let check_interval_gt_c : @lib.Cell[(@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise] = @lib.Cell::new("check_interval_gt")

///|
/// `check_interval_gt`
pub fn check_interval_gt(x : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
  (check_interval_gt_c.get())(x)
}

///|
/// `check_interval_iabs`
pub fn check_interval_iabs(x124 : @kernel.Term, x125 : @kernel.Term) -> @kernel.Thm raise {
  let int_tm = x124
  let rhs_tm = x125
  let iabs_eq = float_iabs(int_tm)
  let lt_th = @arith_float.float_lt_v1(@kernel.rand(@kernel.concl(iabs_eq)))(rhs_tm)
  if ((fn(x128 : @kernel.Term) -> String raise {
    (fn(x127 : @kernel.Term) -> String raise {
      (fn(x126 : (String, @kernel.HolType)) -> String raise {
        x126.0
      })(@kernel.dest_const(x127))
    })(@kernel.rand(x128))
  })((fn(x129 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x129)
  })(lt_th)) != "T") {
    raise Failure("check_interval_iabs: iabs < rhs <=> F")
  } else {
    let th0 = @equal.ap_thm(@equal.ap_term(@misc_vars.lt_op_real(), iabs_eq), rhs_tm)
    @kernel.trans(th0, lt_th)
  }
}

///|
/// float_inv_hi
fn step_30() -> Unit raise {
  let t131 = @simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_lid()]))
  let t132 = (@term_syntax.parse_term("real_of_num(1) / (x : Real) <= (hi : Real) → inv(x) <= hi"), t131)
  let div_lemma = rule((fn(x130 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x130.0, x130.1)
  })(t132))
  float_inv_hi_c.set(fn(x133 : Int64) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let pp = x133
    fn(x134 : @kernel.Term) -> @kernel.Thm raise {
      let tm = x134
      let div_th = @arith_float.float_div_hi_v1(pp)(one_float())(tm)
      let hi_tm = @kernel.rand(@kernel.concl(div_th))
      let th0 = @kernel.inst_rule(@list.List([(tm, @misc_vars.x_var_real()), (hi_tm, @misc_vars.hi_var_real())]), div_lemma)
      @misc_functions.my_prove_hyp(div_th, th0)
    }
  })
}

///|
let float_inv_hi_c : @lib.Cell[(Int64) -> ((@kernel.Term) -> @kernel.Thm raise) raise] = @lib.Cell::new("float_inv_hi")

///|
/// `float_inv_hi`
pub fn float_inv_hi(x : Int64) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
  (float_inv_hi_c.get())(x)
}

///|
/// float_inv_lo
fn step_31() -> Unit raise {
  let t136 = @simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_lid()]))
  let t137 = (@term_syntax.parse_term("(lo : Real) <= real_of_num(1) / (x : Real) → lo <= inv(x)"), t136)
  let div_lemma = rule((fn(x135 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x135.0, x135.1)
  })(t137))
  float_inv_lo_c.set(fn(x138 : Int64) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let pp = x138
    fn(x139 : @kernel.Term) -> @kernel.Thm raise {
      let tm = x139
      let div_th = @arith_float.float_div_lo_v1(pp)(one_float())(tm)
      let lo_tm = @kernel.rand(@kernel.rator(@kernel.concl(div_th)))
      let th0 = @kernel.inst_rule(@list.List([(tm, @misc_vars.x_var_real()), (lo_tm, @misc_vars.lo_var_real())]), div_lemma)
      @misc_functions.my_prove_hyp(div_th, th0)
    }
  })
}

///|
let float_inv_lo_c : @lib.Cell[(Int64) -> ((@kernel.Term) -> @kernel.Thm raise) raise] = @lib.Cell::new("float_inv_lo")

///|
/// `float_inv_lo`
pub fn float_inv_lo(x : Int64) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
  (float_inv_lo_c.get())(x)
}

///|
/// float_interval_inv
fn step_32() -> Unit raise {
  let t140 = @simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_lid()]))
  let inv_eq_div_lemma = @tactics.prove(@term_syntax.parse_term("real_of_num(1) / (x : Real) == inv(x)"), t140)
  float_interval_inv_c.set(fn(x141 : Int64) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
    let pp = x141
    fn(x142 : @kernel.Thm) -> @kernel.Thm raise {
      let th = x142
      let x_tm = (fn(x143 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rand(@kernel.rator(x143))
      })((fn(x144 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x144)
      })(th))
      let div_th = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real())]), inv_eq_div_lemma)
      let th0 = @arith_float.float_interval_div(pp, one_interval(), th)
      let (lhs, rhs) = @kernel.dest_comb(@kernel.concl(th0))
      let (lhs2, rhs2) = @kernel.dest_comb(lhs)
      @kernel.eq_mp(@equal.ap_thm(@equal.ap_term(lhs2, div_th), rhs), th0)
    }
  })
}

///|
let float_interval_inv_c : @lib.Cell[(Int64) -> ((@kernel.Thm) -> @kernel.Thm raise) raise] = @lib.Cell::new("float_interval_inv")

///|
/// `float_interval_inv`
pub fn float_interval_inv(x : Int64) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
  (float_interval_inv_c.get())(x)
}

///|
/// float_inv2_th
fn step_33() -> Unit raise {
  let one_float_eq_one = @arith_float.float_to_num_conv(one_float())
  let t145 = @tactics.conv_tac(@calc_rat.real_field)
  let t146 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), t145)
  let inv2_eq_lemma = @tactics.prove(@term_syntax.parse_term("interval_arith(real_of_num(2) * (x : Real), (real_of_num(1), real_of_num(1))) → inv(real_of_num(2)) == x"), t146)
  let t151 = float_interval_inv(1L)(two_interval())
  let half_tm = (fn(x149 : @kernel.Term) -> @kernel.Term raise {
    (fn(x148 : @kernel.Term) -> @kernel.Term raise {
      (fn(x147 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
        x147.0
      })(@pair.dest_pair(x148))
    })(@kernel.rand(x149))
  })((fn(x150 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x150)
  })(t151))
  let half_interval = @interval_arith.mk_const_interval(half_tm)
  let t152 = @arith_float.float_interval_mul(2L)(two_interval())(half_interval)
  let mul_th = @simp.rewrite_rule(@list.List([one_float_eq_one]))(t152)
  float_inv2_th_c.set(@drule.match_mp(inv2_eq_lemma)(mul_th))
}

///|
let float_inv2_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("float_inv2_th")

///|
/// `More_float.float_inv2_th`
pub fn float_inv2_th() -> @kernel.Thm {
  float_inv2_th_c.get()
}

///|
/// float_inv2
fn step_34() -> Unit raise {
  float_inv2_c.set(@kernel.rand(@kernel.concl(float_inv2_th())))
}

///|
let float_inv2_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("float_inv2")

///|
/// `More_float.float_inv2`
pub fn float_inv2() -> @kernel.Term {
  float_inv2_c.get()
}

///|
/// inv2_interval
fn step_35() -> Unit raise {
  inv2_interval_c.set(@interval_arith.mk_const_interval(float_inv2()))
}

///|
let inv2_interval_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("inv2_interval")

///|
/// `More_float.inv2_interval`
pub fn inv2_interval() -> @kernel.Thm {
  inv2_interval_c.get()
}

///|
/// `norm_derivative`
pub fn norm_derivative(x153 : @kernel.Thm, x154 : @kernel.Thm) -> @kernel.Thm raise {
  let d_th = x153
  let eq_th = x154
  let (lhs, rhs) = @kernel.dest_eq((fn(x155 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x155)
  })(d_th))
  let (lhs2, rhs2) = @kernel.dest_comb(lhs)
  let th0 = @equal.ap_thm(@equal.ap_term(@kernel.rator(lhs2), eq_th), rhs2)
  @kernel.trans(@equal.sym(th0), d_th)
}

///|
/// `norm_diff`
pub fn norm_diff(x156 : @kernel.Thm, x157 : @kernel.Thm) -> @kernel.Thm raise {
  let d_th = x156
  let eq_th = x157
  let (lhs, rhs) = @kernel.dest_comb((fn(x158 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x158)
  })(d_th))
  let th0 = @equal.ap_thm(@equal.ap_term(@kernel.rator(lhs), eq_th), rhs)
  @kernel.eq_mp(th0, d_th)
}

///|
/// `norm_interval`
pub fn norm_interval(x159 : @kernel.Thm, x160 : @kernel.Thm) -> @kernel.Thm raise {
  let int_th = x159
  let eq_th = x160
  let (lhs, rhs) = @kernel.dest_comb((fn(x161 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x161)
  })(int_th))
  let th0 = @equal.ap_thm(@equal.ap_term(@kernel.rator(lhs), eq_th), rhs)
  @kernel.eq_mp(@equal.sym(th0), int_th)
}

///|
/// `norm_second_derivative`
pub fn norm_second_derivative(x162 : @kernel.Thm, x163 : @kernel.Thm) -> @kernel.Thm raise {
  let th = x162
  let eq_th = x163
  let (lhs, dd_bounds) = @kernel.dest_comb(@kernel.concl(th))
  let (lhs2, int_tm) = @kernel.dest_comb(lhs)
  let th0 = @equal.ap_thm(@equal.ap_thm(@equal.ap_term(@kernel.rator(lhs2), eq_th), int_tm), dd_bounds)
  @kernel.eq_mp(th0, th)
}

///|
/// `norm_lin_approx`
pub fn norm_lin_approx(x164 : @kernel.Thm, x165 : @kernel.Thm) -> @kernel.Thm raise {
  let th = x164
  let eq_th = x165
  let (lhs, df_bounds) = @kernel.dest_comb(@kernel.concl(th))
  let (lhs2, f_bounds) = @kernel.dest_comb(lhs)
  let (lhs3, x_tm) = @kernel.dest_comb(lhs2)
  let th0 = @equal.ap_thm(@equal.ap_thm(@equal.ap_thm(@equal.ap_term(@kernel.rator(lhs3), eq_th), x_tm), f_bounds), df_bounds)
  @kernel.eq_mp(th0, th)
}

///|
/// BOUNDED_ON_INT
fn step_36() -> Unit raise {
  let t167 = @simp.rewrite_tac(@list.List([@interval_arith.bounded_on_int(), @interval_arith.interval_arith()]))
  let t168 = (@term_syntax.parse_term("(∀ x : Real, interval_arith(x, (int : (Real, Real))) → interval_arith((f : (Real) -> Real)(x), (f_bounds : (Real, Real)))) → bounded_on_int(f, int, f_bounds)"), t167)
  bounded_on_int_c.set(@bool.undisch_all((fn(x166 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x166.0, x166.1)
  })(t168)))
}

///|
let bounded_on_int_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("BOUNDED_ON_INT")

///|
/// `More_float.BOUNDED_ON_INT`
pub fn bounded_on_int() -> @kernel.Thm {
  bounded_on_int_c.get()
}

///|
/// BOUNDED_ON_INT_DEST
fn step_37() -> Unit raise {
  let t170 = @simp.rewrite_tac(@list.List([@interval_arith.bounded_on_int(), @interval_arith.interval_arith()]))
  let t171 = (@term_syntax.parse_term("bounded_on_int((f : (Real) -> Real), (int : (Real, Real)), (f_bounds : (Real, Real))) → (∀ x : Real, interval_arith(x, int) → interval_arith(f(x), f_bounds))"), t170)
  bounded_on_int_dest_c.set(@bool.undisch_all((fn(x169 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x169.0, x169.1)
  })(t171)))
}

///|
let bounded_on_int_dest_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("BOUNDED_ON_INT_DEST")

///|
/// `More_float.BOUNDED_ON_INT_DEST`
pub fn bounded_on_int_dest() -> @kernel.Thm {
  bounded_on_int_dest_c.get()
}

///|
/// `mk_bounded_on_int`
pub fn mk_bounded_on_int(x172 : @kernel.Thm) -> @kernel.Thm raise {
  let th = x172
  let int_tm = (fn(x173 : @list.List[@kernel.Term]) -> @kernel.Term raise {
    @kernel.rand(@lib.hd(x173))
  })((fn(x174 : @kernel.Thm) -> @list.List[@kernel.Term] raise {
    @kernel.hyp(x174)
  })(th))
  let (lhs, f_bounds_tm) = @kernel.dest_comb(@kernel.concl(th))
  let (lhs2, rhs2) = @kernel.dest_comb(lhs)
  let f_tm = @kernel.mk_abs(@misc_vars.x_var_real(), rhs2)
  let t175 = @kernel.mk_comb(f_tm, @misc_vars.x_var_real())
  let b_th0 = @equal.sym(@equal.beta_conv(t175))
  let b_th1 = @equal.ap_thm(@equal.ap_term(lhs2, b_th0), f_bounds_tm)
  let th2 = @kernel.eq_mp(b_th1, th)
  let th3 = @bool.disch_all(th2)
  let th4 = @bool.gen(@misc_vars.x_var_real(), th3)
  let th_int = @kernel.inst_rule(@list.List([(int_tm, @misc_vars.int_var()), (f_bounds_tm, @misc_vars.f_bounds_var()), (f_tm, @misc_vars.f_var_fun())]), bounded_on_int())
  @misc_functions.my_prove_hyp(th4, th_int)
}

///|
/// `dest_bounded_on_int`
pub fn dest_bounded_on_int(x176 : @kernel.Thm) -> @kernel.Thm raise {
  let th = x176
  let (lhs, f_bounds) = @kernel.dest_comb(@kernel.concl(th))
  let (lhs2, int_tm) = @kernel.dest_comb(lhs)
  let f_tm = @kernel.rand(lhs2)
  let th0 = @kernel.inst_rule(@list.List([(f_tm, @misc_vars.f_var_fun()), (int_tm, @misc_vars.int_var()), (f_bounds, @misc_vars.f_bounds_var())]), bounded_on_int_dest())
  let th1 = @bool.undisch_all(@bool.spec(@misc_vars.x_var_real(), @misc_functions.my_prove_hyp(th, th0)))
  if @kernel.is_abs(f_tm) {
    let f_tm_1 = (fn(x177 : @kernel.Term) -> @kernel.Term raise {
      @kernel.rand(@kernel.rator(x177))
    })((fn(x178 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x178)
    })(th1))
    let eq_th = @equal.beta_conv(f_tm_1)
    norm_interval(th1, @equal.sym(eq_th))
  } else {
    th1
  }
}

///|
/// `dest_bounded_on_int_raw`
pub fn dest_bounded_on_int_raw(x179 : @kernel.Thm) -> @kernel.Thm raise {
  let th = x179
  let (lhs, f_bounds) = @kernel.dest_comb(@kernel.concl(th))
  let (lhs2, int_tm) = @kernel.dest_comb(lhs)
  let f_tm = @kernel.rand(lhs2)
  let th0 = @kernel.inst_rule(@list.List([(f_tm, @misc_vars.f_var_fun()), (int_tm, @misc_vars.int_var()), (f_bounds, @misc_vars.f_bounds_var())]), bounded_on_int_dest())
  @bool.undisch_all(@bool.spec(@misc_vars.x_var_real(), @misc_functions.my_prove_hyp(th, th0)))
}

///|
/// `bounded_on_int_scale`
pub fn bounded_on_int_scale(x180 : Int64, x181 : @kernel.Term, x182 : @kernel.Thm) -> @kernel.Thm raise {
  let pp = x180
  let c_tm = x181
  let th = x182
  let i_th = dest_bounded_on_int(th)
  let th0 = float_interval_scale(pp, c_tm, i_th)
  mk_bounded_on_int(th0)
}

///|
/// `bounded_on_int_mul_int`
pub fn bounded_on_int_mul_int(x183 : Int64, x184 : @kernel.Thm, x185 : @kernel.Thm) -> @kernel.Thm raise {
  let pp = x183
  let int_th = x184
  let th = x185
  let i_th = dest_bounded_on_int(th)
  let th0 = @arith_float.float_interval_mul(pp)(int_th)(i_th)
  mk_bounded_on_int(th0)
}

///|
/// `bounded_on_int_neg`
pub fn bounded_on_int_neg(x186 : @kernel.Thm) -> @kernel.Thm raise {
  let th1 = x186
  let i_th = dest_bounded_on_int(th1)
  let th0 = @arith_float.float_interval_neg_v1(i_th)
  mk_bounded_on_int(th0)
}

///|
/// `bounded_on_int_add`
pub fn bounded_on_int_add(x187 : Int64, x188 : @kernel.Thm, x189 : @kernel.Thm) -> @kernel.Thm raise {
  let pp = x187
  let th1 = x188
  let th2 = x189
  let t190 = dest_bounded_on_int(th2)
  let (i_th1, i_th2) = (dest_bounded_on_int(th1), t190)
  let th0 = @arith_float.float_interval_add(pp, i_th1, i_th2)
  mk_bounded_on_int(th0)
}

///|
/// `bounded_on_int_sub`
pub fn bounded_on_int_sub(x191 : Int64, x192 : @kernel.Thm, x193 : @kernel.Thm) -> @kernel.Thm raise {
  let pp = x191
  let th1 = x192
  let th2 = x193
  let t194 = dest_bounded_on_int(th2)
  let (i_th1, i_th2) = (dest_bounded_on_int(th1), t194)
  let th0 = @arith_float.float_interval_sub(pp, i_th1, i_th2)
  mk_bounded_on_int(th0)
}

///|
/// `bounded_on_int_mul`
pub fn bounded_on_int_mul(x195 : Int64, x196 : @kernel.Thm, x197 : @kernel.Thm) -> @kernel.Thm raise {
  let pp = x195
  let th1 = x196
  let th2 = x197
  let t198 = dest_bounded_on_int(th2)
  let (i_th1, i_th2) = (dest_bounded_on_int(th1), t198)
  let th0 = @arith_float.float_interval_mul(pp)(i_th1)(i_th2)
  mk_bounded_on_int(th0)
}

///|
/// `bounded_on_int_mul_raw`
pub fn bounded_on_int_mul_raw(x199 : Int64, x200 : @kernel.Thm, x201 : @kernel.Thm) -> @kernel.Thm raise {
  let pp = x199
  let th1 = x200
  let th2 = x201
  let t202 = dest_bounded_on_int_raw(th2)
  let (i_th1, i_th2) = (dest_bounded_on_int_raw(th1), t202)
  let th0 = @arith_float.float_interval_mul(pp)(i_th1)(i_th2)
  mk_bounded_on_int(th0)
}

///|
/// `bounded_on_int_div`
pub fn bounded_on_int_div(x203 : Int64, x204 : @kernel.Thm, x205 : @kernel.Thm) -> @kernel.Thm raise {
  let pp = x203
  let th1 = x204
  let th2 = x205
  let t206 = dest_bounded_on_int(th2)
  let (i_th1, i_th2) = (dest_bounded_on_int(th1), t206)
  let th0 = @arith_float.float_interval_div(pp, i_th1, i_th2)
  mk_bounded_on_int(th0)
}

///|
/// ADD_INEQ_HI
fn step_38() -> Unit raise {
  let t207 = @term_syntax.parse_term("(x1 : Real) <= (y1 : Real) && (x2 : Real) <= (y2 : Real) && y1 + y2 <= (y : Real) → x1 + x2 <= y")
  add_ineq_hi_c.set(rule(@calc_rat.real_arith(t207)))
}

///|
let add_ineq_hi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ADD_INEQ_HI")

///|
/// `More_float.ADD_INEQ_HI`
pub fn add_ineq_hi() -> @kernel.Thm {
  add_ineq_hi_c.get()
}

///|
/// ADD_INEQ_LO
fn step_39() -> Unit raise {
  let t208 = @term_syntax.parse_term("(x1 : Real) <= (y1 : Real) && (x2 : Real) <= (y2 : Real) && (x : Real) <= x1 + x2 → x <= y1 + y2")
  add_ineq_lo_c.set(rule(@calc_rat.real_arith(t208)))
}

///|
let add_ineq_lo_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ADD_INEQ_LO")

///|
/// `More_float.ADD_INEQ_LO`
pub fn add_ineq_lo() -> @kernel.Thm {
  add_ineq_lo_c.get()
}

///|
/// SUB_INEQ_HI
fn step_40() -> Unit raise {
  let t209 = @term_syntax.parse_term("(x1 : Real) <= (y1 : Real) && (y2 : Real) <= (x2 : Real) && y1 - y2 <= (y : Real) → x1 - x2 <= y")
  sub_ineq_hi_c.set(rule(@calc_rat.real_arith(t209)))
}

///|
let sub_ineq_hi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SUB_INEQ_HI")

///|
/// `More_float.SUB_INEQ_HI`
pub fn sub_ineq_hi() -> @kernel.Thm {
  sub_ineq_hi_c.get()
}

///|
/// SUB_INEQ_LO
fn step_41() -> Unit raise {
  let t210 = @term_syntax.parse_term("(x1 : Real) <= (y1 : Real) && (y2 : Real) <= (x2 : Real) && (x : Real) <= x1 - x2 → x <= y1 - y2")
  sub_ineq_lo_c.set(rule(@calc_rat.real_arith(t210)))
}

///|
let sub_ineq_lo_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SUB_INEQ_LO")

///|
/// `More_float.SUB_INEQ_LO`
pub fn sub_ineq_lo() -> @kernel.Thm {
  sub_ineq_lo_c.get()
}

///|
/// MUL_INEQ_HI
fn step_42() -> Unit raise {
  let t217 = @simp.asm_rewrite_tac(@list.List([]))
  let t216 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t215 = @simp.asm_rewrite_tac(@list.List([]))
  let t214 = @tactics.exists_tac(@term_syntax.parse_term("(y1 : Real) * (y2 : Real)"))
  let t218 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.match_mp_tac(@realax.real_le_trans())), t214), t215), t216), t217)
  let t219 = (@term_syntax.parse_term("real_of_num(0) <= (x1 : Real) && real_of_num(0) <= (x2 : Real) && x1 <= (y1 : Real) && x2 <= (y2 : Real) && y1 * y2 <= (y : Real) → x1 * x2 <= y"), t218)
  let t211 = @simp.rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp())]))
  mul_ineq_hi_c.set((fn(x212 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch_all(t211(x212))
  })((fn(x213 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x213.0, x213.1)
  })(t219)))
}

///|
let mul_ineq_hi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MUL_INEQ_HI")

///|
/// `More_float.MUL_INEQ_HI`
pub fn mul_ineq_hi() -> @kernel.Thm {
  mul_ineq_hi_c.get()
}

///|
/// MUL_INEQ_POS_CONST_HI
fn step_43() -> Unit raise {
  let t225 = @simp.asm_rewrite_tac(@list.List([]))
  let t224 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t223 = @simp.asm_rewrite_tac(@list.List([]))
  let t222 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real) * (y2 : Real)"))
  let t221 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t226 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t221), t222), t223), t224), t225)
  let t227 = (@term_syntax.parse_term("(real_of_num(0) <= (x : Real)) == true → (y1 : Real) <= (y2 : Real) → x * y2 <= (z : Real) → x * y1 <= z"), t226)
  mul_ineq_pos_const_hi_c.set(@bool.undisch_all((fn(x220 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x220.0, x220.1)
  })(t227)))
}

///|
let mul_ineq_pos_const_hi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MUL_INEQ_POS_CONST_HI")

///|
/// `More_float.MUL_INEQ_POS_CONST_HI`
pub fn mul_ineq_pos_const_hi() -> @kernel.Thm {
  mul_ineq_pos_const_hi_c.get()
}

///|
/// mk_refl_ineq
fn step_44() -> Unit raise {
  let real_le_refl_p = rule(@realax.real_le_refl())
  mk_refl_ineq_c.set(fn(x228 : @kernel.Term) -> @kernel.Thm raise {
    let tm = x228
    @kernel.inst_rule(@list.List([(tm, @misc_vars.x_var_real())]), real_le_refl_p)
  })
}

///|
let mk_refl_ineq_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("mk_refl_ineq")

///|
/// `mk_refl_ineq`
pub fn mk_refl_ineq(x : @kernel.Term) -> @kernel.Thm raise {
  (mk_refl_ineq_c.get())(x)
}

///|
/// `dest_le_op`
pub fn dest_le_op(x229 : @kernel.Term) -> ((@kernel.Term, @kernel.Term)) raise {
  let ineq = x229
  let (lhs, y_tm) = @kernel.dest_comb(ineq)
  (@kernel.rand(lhs), y_tm)
}

///|
/// `mul_ineq_pos_const_hi`
pub fn mul_ineq_pos_const_hi_v1(x230 : Int64, x231 : @kernel.Term, x232 : @kernel.Thm) -> @kernel.Thm raise {
  let pp = x230
  let c_tm = x231
  let ineq = x232
  let (y1_tm, y2_tm) = dest_le_op(@kernel.concl(ineq))
  let ge0_th = @arith_float.float_ge0_v1(c_tm)
  let mul_hi_th = @arith_float.float_mul_hi_v1(pp)(c_tm)(y2_tm)
  let z_tm = @kernel.rand((fn(x233 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x233)
  })(mul_hi_th))
  (fn(x238 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x236 : @kernel.Thm) -> @kernel.Thm raise {
      ((x234 : @kernel.Thm) => @misc_functions.my_prove_hyp(ge0_th, x234))(((x235 : @kernel.Thm) => @misc_functions.my_prove_hyp(ineq, x235))(x236))
    })(((x237 : @kernel.Thm) => @misc_functions.my_prove_hyp(mul_hi_th, x237))(x238))
  })(((x239 : @kernel.Thm) => @kernel.inst_rule(@list.List([(c_tm, @misc_vars.x_var_real()), (y1_tm, @misc_vars.y1_var_real()), (y2_tm, @misc_vars.y2_var_real()), (z_tm, @misc_vars.z_var_real())]), x239))(mul_ineq_pos_const_hi()))
}

///|
/// `mul_ineq_hi`
pub fn mul_ineq_hi_v1(x240 : Int64, x241 : @kernel.Thm, x242 : @kernel.Thm) -> @kernel.Thm raise {
  let pp = x240
  let ineq1 = x241
  let ineq2 = x242
  let (x1_tm, y1_tm) = dest_le_op(@kernel.concl(ineq1))
  let (x2_tm, y2_tm) = dest_le_op(@kernel.concl(ineq2))
  let t243 = float_pos(x2_tm)
  let (x1_pos, x2_pos) = (float_pos(x1_tm), t243)
  let rhs_mul = @arith_float.float_mul_hi_v1(pp)(y1_tm)(y2_tm)
  let y_tm = @kernel.rand((fn(x244 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x244)
  })(rhs_mul))
  let th0 = @kernel.inst_rule(@list.List([(x1_tm, @misc_vars.x1_var_real()), (y1_tm, @misc_vars.y1_var_real()), (x2_tm, @misc_vars.x2_var_real()), (y2_tm, @misc_vars.y2_var_real()), (y_tm, @misc_vars.y_var_real())]), mul_ineq_hi())
  (fn(x251 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x249 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x247 : @kernel.Thm) -> @kernel.Thm raise {
        ((x245 : @kernel.Thm) => @misc_functions.my_prove_hyp(x1_pos, x245))(((x246 : @kernel.Thm) => @misc_functions.my_prove_hyp(x2_pos, x246))(x247))
      })(((x248 : @kernel.Thm) => @misc_functions.my_prove_hyp(ineq1, x248))(x249))
    })(((x250 : @kernel.Thm) => @misc_functions.my_prove_hyp(ineq2, x250))(x251))
  })(((x252 : @kernel.Thm) => @misc_functions.my_prove_hyp(rhs_mul, x252))(th0))
}

///|
/// `sub_ineq_hi`
pub fn sub_ineq_hi_v1(x253 : Int64, x254 : @kernel.Thm, x255 : @kernel.Thm) -> @kernel.Thm raise {
  let pp = x253
  let ineq1 = x254
  let ineq2 = x255
  let (x1_tm, y1_tm) = dest_le_op(@kernel.concl(ineq1))
  let (y2_tm, x2_tm) = dest_le_op(@kernel.concl(ineq2))
  let rhs_sub = @arith_float.float_sub_hi_v1(pp)(y1_tm)(y2_tm)
  let y_tm = @kernel.rand((fn(x256 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x256)
  })(rhs_sub))
  let th0 = @kernel.inst_rule(@list.List([(x1_tm, @misc_vars.x1_var_real()), (y1_tm, @misc_vars.y1_var_real()), (x2_tm, @misc_vars.x2_var_real()), (y2_tm, @misc_vars.y2_var_real()), (y_tm, @misc_vars.y_var_real())]), sub_ineq_hi())
  @misc_functions.my_prove_hyp(ineq1, @misc_functions.my_prove_hyp(ineq2, @misc_functions.my_prove_hyp(rhs_sub, th0)))
}

///|
/// `sub_ineq_lo`
pub fn sub_ineq_lo_v1(x257 : Int64, x258 : @kernel.Thm, x259 : @kernel.Thm) -> @kernel.Thm raise {
  let pp = x257
  let ineq1 = x258
  let ineq2 = x259
  let (x1_tm, y1_tm) = dest_le_op(@kernel.concl(ineq1))
  let (y2_tm, x2_tm) = dest_le_op(@kernel.concl(ineq2))
  let lhs_sub = @arith_float.float_sub_lo_v1(pp)(x1_tm)(x2_tm)
  let x_tm = @equal.lhand((fn(x260 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x260)
  })(lhs_sub))
  let th0 = @kernel.inst_rule(@list.List([(x1_tm, @misc_vars.x1_var_real()), (y1_tm, @misc_vars.y1_var_real()), (x2_tm, @misc_vars.x2_var_real()), (y2_tm, @misc_vars.y2_var_real()), (x_tm, @misc_vars.x_var_real())]), sub_ineq_lo())
  @misc_functions.my_prove_hyp(ineq1, @misc_functions.my_prove_hyp(ineq2, @misc_functions.my_prove_hyp(lhs_sub, th0)))
}

///|
/// `add_ineq_hi`
pub fn add_ineq_hi_v1(x261 : Int64, x262 : @kernel.Thm, x263 : @kernel.Thm) -> @kernel.Thm raise {
  let pp = x261
  let ineq1 = x262
  let ineq2 = x263
  let (x1_tm, y1_tm) = dest_le_op(@kernel.concl(ineq1))
  let (x2_tm, y2_tm) = dest_le_op(@kernel.concl(ineq2))
  let rhs_sum = @arith_float.float_add_hi_v1(pp)(y1_tm)(y2_tm)
  let y_tm = @kernel.rand((fn(x264 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x264)
  })(rhs_sum))
  let th0 = @kernel.inst_rule(@list.List([(x1_tm, @misc_vars.x1_var_real()), (y1_tm, @misc_vars.y1_var_real()), (x2_tm, @misc_vars.x2_var_real()), (y2_tm, @misc_vars.y2_var_real()), (y_tm, @misc_vars.y_var_real())]), add_ineq_hi())
  @misc_functions.my_prove_hyp(ineq1, @misc_functions.my_prove_hyp(ineq2, @misc_functions.my_prove_hyp(rhs_sum, th0)))
}

///|
/// `add_ineq_lo`
pub fn add_ineq_lo_v1(x265 : Int64, x266 : @kernel.Thm, x267 : @kernel.Thm) -> @kernel.Thm raise {
  let pp = x265
  let ineq1 = x266
  let ineq2 = x267
  let (x1_tm, y1_tm) = dest_le_op(@kernel.concl(ineq1))
  let (x2_tm, y2_tm) = dest_le_op(@kernel.concl(ineq2))
  let lhs_sum = @arith_float.float_add_lo_v1(pp)(x1_tm)(x2_tm)
  let x_tm = @equal.lhand((fn(x268 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x268)
  })(lhs_sum))
  let th0 = @kernel.inst_rule(@list.List([(x1_tm, @misc_vars.x1_var_real()), (y1_tm, @misc_vars.y1_var_real()), (x2_tm, @misc_vars.x2_var_real()), (y2_tm, @misc_vars.y2_var_real()), (x_tm, @misc_vars.x_var_real())]), add_ineq_lo())
  @misc_functions.my_prove_hyp(ineq1, @misc_functions.my_prove_hyp(ineq2, @misc_functions.my_prove_hyp(lhs_sum, th0)))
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
  step_14()
  step_15()
  step_16()
  step_17()
  step_18()
  step_19()
  step_20()
  step_21()
  step_22()
  step_23()
  step_24()
  step_25()
  step_26()
  step_27()
  step_28()
  step_29()
  step_30()
  step_31()
  step_32()
  step_33()
  step_34()
  step_35()
  step_36()
  step_37()
  step_38()
  step_39()
  step_40()
  step_41()
  step_42()
  step_43()
  step_44()
}
