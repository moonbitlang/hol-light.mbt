// Translated from upstream Formal_ineqs/arith/arith_float.hl; edit this file directly.

///|
/// Formal_ineqs/arith/arith_float.hl:108
fn step_1() -> Unit raise {
  @realax.prioritize_real(())
}

///|
/// APPROX_INTERVAL'
fn step_2() -> Unit raise {
  let t1 = @simp.rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp())]))
  approx_interval_p_c.set((fn(x2 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch_all(t1(x2))
  })(@bool.spec_all(@interval_arith.approx_interval())))
}

///|
let approx_interval_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("APPROX_INTERVAL'")

///|
/// `APPROX_INTERVAL'` (not in the signature of its module)
pub fn approx_interval_p() -> @kernel.Thm {
  approx_interval_p_c.get()
}

///|
/// interval_const
fn step_3() -> Unit raise {
  interval_const_c.set(@term_syntax.parse_term("interval_arith"))
}

///|
let interval_const_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("interval_const")

///|
/// `interval_const` (not in the signature of its module)
pub fn interval_const() -> @kernel.Term {
  interval_const_c.get()
}

///|
/// num_exp_const
fn step_4() -> Unit raise {
  num_exp_const_c.set(@term_syntax.parse_term("num_exp"))
}

///|
let num_exp_const_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("num_exp_const")

///|
/// `num_exp_const` (not in the signature of its module)
pub fn num_exp_const() -> @kernel.Term {
  num_exp_const_c.get()
}

///|
/// b0_const
fn step_5() -> Unit raise {
  let t7 = @lib.array_get(@arith_num.def_array(), 0)
  b0_const_c.set((fn(x5 : @kernel.Term) -> @kernel.Term raise {
    (fn(x4 : @kernel.Term) -> @kernel.Term raise {
      (fn(x3 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
        x3.0
      })(@kernel.dest_comb(x4))
    })(@equal.lhand(x5))
  })((fn(x6 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x6)
  })(t7)))
}

///|
let b0_const_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("b0_const")

///|
/// `b0_const` (not in the signature of its module)
pub fn b0_const() -> @kernel.Term {
  b0_const_c.get()
}

///|
/// b0_name
fn step_6() -> Unit raise {
  b0_name_c.set((fn(x8 : (String, @kernel.HolType)) -> String raise {
    x8.0
  })(@kernel.dest_const(b0_const())))
}

///|
let b0_name_c : @lib.Cell[String] = @lib.Cell::new("b0_name")

///|
/// `b0_name` (not in the signature of its module)
pub fn b0_name() -> String {
  b0_name_c.get()
}

///|
/// base_const
fn step_7() -> Unit raise {
  base_const_c.set(@nums.mk_small_numeral(@arith_num.arith_base()))
}

///|
let base_const_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("base_const")

///|
/// `base_const` (not in the signature of its module)
pub fn base_const() -> @kernel.Term {
  base_const_c.get()
}

///|
/// NUM_REMOVE
fn step_8() -> Unit raise {
  let t9 = @simp.rewrite_tac(@list.List([@arith_num.num_def(), @nums.numeral()]))
  num_remove_c.set(@tactics.prove(@basics.mk_eq(@kernel.mk_comb(@arith_num.num_const(), @misc_vars.n_var_num()), @misc_vars.n_var_num()), t9))
}

///|
let num_remove_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_REMOVE")

///|
/// `NUM_REMOVE` (not in the signature of its module)
pub fn num_remove() -> @kernel.Thm {
  num_remove_c.get()
}

///|
/// b0_thm
fn step_9() -> Unit raise {
  let t19 = @simp.gen_rewrite_tac(fn(x18 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x12 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s13 = @equal.land_conv(x12)
      fn(x14 : @kernel.Term) -> @kernel.Thm raise {
        s13(x14)
      }
    })((fn(x15 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s16 = @equal.depth_conv(x15)
      fn(x17 : @kernel.Term) -> @kernel.Thm raise {
        s16(x17)
      }
    })(x18))
  }, @list.List([@arith.bit0()]))
  let t11 = @tactics.try_tac(@int.arith_tac)
  let t20 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@lib.array_get(@arith_num.def_array(), 0)])), t11), t19), @int.arith_tac)
  let t10 = @basics.mk_binop(@misc_vars.mul_op_num(), base_const(), @misc_vars.n_var_num())
  b0_thm_c.set(@tactics.prove(@basics.mk_eq(@kernel.mk_comb(b0_const(), @misc_vars.n_var_num()), t10), t20))
}

///|
let b0_thm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("b0_thm")

///|
/// `b0_thm` (not in the signature of its module)
pub fn b0_thm() -> @kernel.Thm {
  b0_thm_c.get()
}

///|
/// `dest_num_exp`
pub fn dest_num_exp(x21 : @kernel.Term) -> ((@kernel.Term, @kernel.Term)) raise {
  let tm = x21
  let (ltm, e_tm) = @kernel.dest_comb(tm)
  (@kernel.rand(ltm), e_tm)
}

///|
/// num_exp_const
fn step_10() -> Unit raise {
  num_exp_const_v1_c.set(@term_syntax.parse_term("num_exp"))
}

///|
let num_exp_const_v1_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("num_exp_const")

///|
/// `num_exp_const` (not in the signature of its module)
pub fn num_exp_const_v1() -> @kernel.Term {
  num_exp_const_v1_c.get()
}

///|
/// `mk_num_exp`
pub fn mk_num_exp(x22 : @kernel.Term, x23 : @kernel.Term) -> @kernel.Term raise {
  let n_tm = x22
  let e_tm = x23
  @basics.mk_binop(num_exp_const_v1(), n_tm, e_tm)
}

///|
/// `dest_float`
pub fn dest_float(x24 : @kernel.Term) -> ((String, @kernel.Term, @kernel.Term)) raise {
  let tm = x24
  let (ltm, e_tm) = @kernel.dest_comb(tm)
  let (ltm_1, n_tm) = @kernel.dest_comb(ltm)
  let (float_tm, s_tm) = @kernel.dest_comb(ltm_1)
  if ((fn(x25 : (String, @kernel.HolType)) -> String raise {
    x25.0
  })(@kernel.dest_const(float_tm)) != "float_num") {
    raise Failure("dest_float: not float")
  } else {
    ((fn(x26 : (String, @kernel.HolType)) -> String raise {
      x26.0
    })(@kernel.dest_const(s_tm)), n_tm, e_tm)
  }
}

///|
/// make_float
fn step_11() -> Unit raise {
  let float_const = @term_syntax.parse_term("float_num")
  make_float_c.set(fn(x27 : String) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Term raise) raise) raise {
    let s = x27
    fn(x28 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Term raise) raise {
      let n_tm = x28
      fn(x29 : @kernel.Term) -> @kernel.Term raise {
        let e_tm = x29
        let s_tm = if (s == "T") {
          @misc_vars.t_const()
        } else {
          @misc_vars.f_const()
        }
        @kernel.mk_comb(@kernel.mk_comb(@kernel.mk_comb(float_const, s_tm), n_tm), e_tm)
      }
    }
  })
}

///|
let make_float_c : @lib.Cell[(String) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Term raise) raise) raise] = @lib.Cell::new("make_float")

///|
/// `make_float`
pub fn make_float(x : String) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Term raise) raise) raise {
  (make_float_c.get())(x)
}

///|
/// mk_float
fn step_12() -> Unit raise {
  let float_const = @term_syntax.parse_term("float_num")
  mk_float_c.set(fn(x30 : Int64) -> ((Int64) -> @kernel.Term raise) raise {
    let n = x30
    fn(x31 : Int64) -> @kernel.Term raise {
      let e = x31
      let (n_1, s) = if (n < 0L) {
        ((-(n)), @misc_vars.t_const())
      } else {
        (n, @misc_vars.f_const())
      }
      let n_tm = @kernel.rand(@arith_nat.mk_small_numeral_array(n_1))
      let e_tm = @kernel.rand(@arith_nat.mk_small_numeral_array((e + @float_theory.min_exp())))
      @kernel.mk_comb(@kernel.mk_comb(@kernel.mk_comb(float_const, s), n_tm), e_tm)
    }
  })
}

///|
let mk_float_c : @lib.Cell[(Int64) -> ((Int64) -> @kernel.Term raise) raise] = @lib.Cell::new("mk_float")

///|
/// `mk_float`
pub fn mk_float(x : Int64) -> ((Int64) -> @kernel.Term raise) raise {
  (mk_float_c.get())(x)
}

///|
/// NUM_EXP_EXP'
fn step_13() -> Unit raise {
  num_exp_exp_p_c.set(@bool.spec_all(@num_exp_theory.num_exp_exp()))
}

///|
let num_exp_exp_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_EXP_EXP'")

///|
/// `NUM_EXP_EXP'` (not in the signature of its module)
pub fn num_exp_exp_p() -> @kernel.Thm {
  num_exp_exp_p_c.get()
}

///|
/// NUM_EXP_0'
fn step_14() -> Unit raise {
  let t32 = @simp.rewrite_rule(@list.List([@nums.numeral()]))
  num_exp_0_p_c.set(@bool.spec_all(t32(@num_exp_theory.num_exp_0())))
}

///|
let num_exp_0_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_EXP_0'")

///|
/// `NUM_EXP_0'` (not in the signature of its module)
pub fn num_exp_0_p() -> @kernel.Thm {
  num_exp_0_p_c.get()
}

///|
/// NUM_EXP_LE'
fn step_15() -> Unit raise {
  num_exp_le_p_c.set(@bool.undisch_all(@bool.spec_all(@num_exp_theory.num_exp_le())))
}

///|
let num_exp_le_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_EXP_LE'")

///|
/// `NUM_EXP_LE'` (not in the signature of its module)
pub fn num_exp_le_p() -> @kernel.Thm {
  num_exp_le_p_c.get()
}

///|
/// NUM_EXP_LT'
fn step_16() -> Unit raise {
  num_exp_lt_p_c.set(@bool.undisch_all(@bool.spec_all(@num_exp_theory.num_exp_lt())))
}

///|
let num_exp_lt_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_EXP_LT'")

///|
/// `NUM_EXP_LT'` (not in the signature of its module)
pub fn num_exp_lt_p() -> @kernel.Thm {
  num_exp_lt_p_c.get()
}

///|
/// normal_lemma1
fn step_17() -> Unit raise {
  let t42 = @simp.gen_rewrite_tac(fn(x41 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x35 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s36 = @equal.land_conv(x35)
      fn(x37 : @kernel.Term) -> @kernel.Thm raise {
        s36(x37)
      }
    })((fn(x38 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s39 = @equal.depth_conv(x38)
      fn(x40 : @kernel.Term) -> @kernel.Thm raise {
        s39(x40)
      }
    })(x41))
  }, @list.List([@arith.bit0()]))
  let t34 = @tactics.try_tac(@int.arith_tac)
  let t43 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@lib.array_get(@arith_num.def_array(), 0), @num_exp_theory.num_exp()])), t34), t42), @int.arith_tac)
  let t33 = @term_syntax.parse_term("num_exp((n : Num), 1)")
  normal_lemma1_c.set(@tactics.prove(@basics.mk_eq(@kernel.mk_comb(b0_const(), @misc_vars.n_var_num()), t33), t43))
}

///|
let normal_lemma1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("normal_lemma1")

///|
/// `normal_lemma1` (not in the signature of its module)
pub fn normal_lemma1() -> @kernel.Thm {
  normal_lemma1_c.get()
}

///|
/// NORMAL_LEMMA1
fn step_18() -> Unit raise {
  normal_lemma1_v1_c.set(@arith_nat.numerals_to_num(normal_lemma1()))
}

///|
let normal_lemma1_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NORMAL_LEMMA1")

///|
/// `NORMAL_LEMMA1` (not in the signature of its module)
pub fn normal_lemma1_v1() -> @kernel.Thm {
  normal_lemma1_v1_c.get()
}

///|
/// normal_lemma2
fn step_19() -> Unit raise {
  let t45 = @tactics.then_tac(@simp.rewrite_tac(@list.List([normal_lemma1(), @num_exp_theory.num_exp_exp()])), @int.arith_tac)
  let t44 = @term_syntax.parse_term("num_exp((n : Num), SUC((e : Num)))")
  normal_lemma2_c.set(@tactics.prove(@basics.mk_eq(@kernel.mk_comb(b0_const(), @term_syntax.parse_term("num_exp((n : Num), (e : Num))")), t44), t45))
}

///|
let normal_lemma2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("normal_lemma2")

///|
/// `normal_lemma2` (not in the signature of its module)
pub fn normal_lemma2() -> @kernel.Thm {
  normal_lemma2_c.get()
}

///|
/// `normalize`
pub fn normalize(x46 : @kernel.Term) -> ((@kernel.Thm, Bool)) raise {
  let tm = x46
  if @kernel.is_comb(tm) {
    let (ltm, rtm) = @kernel.dest_comb(tm)
    let lname = (fn(x47 : (String, @kernel.HolType)) -> String raise {
      x47.0
    })(@kernel.dest_const(ltm))
    if (lname == b0_name()) {
      let lth = @kernel.inst_rule(@list.List([(rtm, @misc_vars.n_var_num())]), normal_lemma1_v1())
      let (rth, flag) = normalize(rtm)
      if flag {
        let (ltm_1, lexp) = (fn(x50 : @kernel.Term) -> (@kernel.Term, @kernel.Term) raise {
          (fn(x49 : (@kernel.Term, @kernel.Term)) -> (@kernel.Term, @kernel.Term) raise {
            @kernel.dest_comb((fn(x48 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
              x48.1
            })(x49))
          })(@kernel.dest_eq(x50))
        })((fn(x51 : @kernel.Thm) -> @kernel.Term raise {
          @kernel.concl(x51)
        })(lth))
        let (ltm_2, rtm_1) = @kernel.dest_comb(ltm_1)
        let (rn, rexp) = (fn(x54 : @kernel.Term) -> (@kernel.Term, @kernel.Term) raise {
          (fn(x53 : (@kernel.Term, @kernel.Term)) -> (@kernel.Term, @kernel.Term) raise {
            @kernel.dest_comb((fn(x52 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
              x52.1
            })(x53))
          })(@kernel.dest_eq(x54))
        })((fn(x55 : @kernel.Thm) -> @kernel.Term raise {
          @kernel.concl(x55)
        })(rth))
        let rn_1 = @kernel.rand(rn)
        let th1 = @equal.ap_thm(@equal.ap_term(ltm_2, rth), lexp)
        let th2 = @kernel.inst_rule(@list.List([(rexp, @misc_vars.e1_var_num()), (lexp, @misc_vars.e2_var_num()), (rn_1, @misc_vars.n_var_num())]), num_exp_exp_p())
        let th3 = @kernel.trans(lth, @kernel.trans(th1, th2))
        let (ltm_3, rtm_2) = (fn(x58 : @kernel.Term) -> (@kernel.Term, @kernel.Term) raise {
          (fn(x57 : (@kernel.Term, @kernel.Term)) -> (@kernel.Term, @kernel.Term) raise {
            @kernel.dest_comb((fn(x56 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
              x56.1
            })(x57))
          })(@kernel.dest_eq(x58))
        })((fn(x59 : @kernel.Thm) -> @kernel.Term raise {
          @kernel.concl(x59)
        })(th3))
        let add_th = @arith_nat.raw_add_conv_hash(rtm_2)
        let th4 = @equal.ap_term(ltm_3, add_th)
        (@kernel.trans(th3, th4), true)
      } else {
        (lth, true)
      }
    } else {
      (@kernel.refl(tm), false)
    }
  } else {
    (@kernel.refl(tm), false)
  }
}

///|
/// `to_num_exp`
pub fn to_num_exp(x60 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x60
  let (x, flag) = normalize(tm)
  if flag {
    x
  } else {
    @kernel.inst_rule(@list.List([(tm, @misc_vars.n_var_num())]), num_exp_0_p())
  }
}

///|
/// SYM_NUM_EXP_0'
fn step_20() -> Unit raise {
  sym_num_exp_0_p_c.set(@equal.sym(num_exp_0_p()))
}

///|
let sym_num_exp_0_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SYM_NUM_EXP_0'")

///|
/// `SYM_NUM_EXP_0'` (not in the signature of its module)
pub fn sym_num_exp_0_p() -> @kernel.Thm {
  sym_num_exp_0_p_c.get()
}

///|
/// NUM_EXP_n0
fn step_21() -> Unit raise {
  let t61 = @simp.rewrite_tac(@list.List([@num_exp_theory.num_exp(), @arith.mult_clauses()]))
  num_exp_n0_c.set(@tactics.prove(@term_syntax.parse_term("∀ e : Num, num_exp(0, e) == 0"), t61))
}

///|
let num_exp_n0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_EXP_n0")

///|
/// `NUM_EXP_n0` (not in the signature of its module)
pub fn num_exp_n0() -> @kernel.Thm {
  num_exp_n0_c.get()
}

///|
/// NUM_EXP_n0'
fn step_22() -> Unit raise {
  let t62 = @simp.rewrite_rule(@list.List([@nums.numeral()]))
  num_exp_n0_p_c.set(t62(@bool.spec_all(num_exp_n0())))
}

///|
let num_exp_n0_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_EXP_n0'")

///|
/// `NUM_EXP_n0'` (not in the signature of its module)
pub fn num_exp_n0_p() -> @kernel.Thm {
  num_exp_n0_p_c.get()
}

///|
/// NUM_EXP_DENORM
fn step_23() -> Unit raise {
  let t73 = @simp.simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((e : Num) == 0) → SUC(PRE(e)) == e"))]))
  let t72 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.exp())]))
  let t69 = @basics.mk_binop(@misc_vars.mul_op_num(), base_const(), @term_syntax.parse_term("(a : Num)"))
  let t70 = @basics.mk_binop(@misc_vars.mul_op_num(), @term_syntax.parse_term("(n : Num)"), t69)
  let t71 = @simp.rewrite_tac(@list.List([@int.arith_rule(@basics.mk_eq(@basics.mk_binop(@misc_vars.mul_op_num(), base_const(), @term_syntax.parse_term("(n : Num) * (a : Num)")), t70))]))
  let t68 = @simp.rewrite_tac(@list.List([@num_exp_theory.num_exp(), b0_thm()]))
  let t66 = @term_syntax.parse_term("0")
  let t67 = @simp.once_rewrite_tac(@list.List([@equal.sym(@simp.rewrite_conv(@list.List([@nums.numeral()]))(t66))]))
  let t74 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([])), t67), t68), t71), t72), t73)
  let t64 = @kernel.mk_comb(b0_const(), @term_syntax.parse_term("num_exp((n : Num), PRE((e : Num)))"))
  let t65 = @basics.mk_eq(@term_syntax.parse_term("num_exp((n : Num), (e : Num))"), t64)
  let t75 = (@bool.mk_imp(@term_syntax.parse_term("((e : Num) == _0) == false"), t65), t74)
  num_exp_denorm_c.set(@bool.undisch_all((fn(x63 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x63.0, x63.1)
  })(t75)))
}

///|
let num_exp_denorm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_EXP_DENORM")

///|
/// `NUM_EXP_DENORM` (not in the signature of its module)
pub fn num_exp_denorm() -> @kernel.Thm {
  num_exp_denorm_c.get()
}

///|
/// `denormalize`
pub fn denormalize(x76 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x76
  let (ltm, etm) = @kernel.dest_comb(tm)
  let ntm = @kernel.rand(ltm)
  if (etm == @misc_vars.zero_const()) {
    @kernel.inst_rule(@list.List([(ntm, @misc_vars.n_var_num())]), sym_num_exp_0_p())
  } else {
    if (ntm == @misc_vars.zero_const()) {
      @kernel.inst_rule(@list.List([(etm, @misc_vars.e_var_num())]), num_exp_n0_p())
    } else {
      let e_th = @arith_nat.raw_eq0_hash_conv(etm)
      let th0_p = @kernel.inst_rule(@list.List([(etm, @misc_vars.e_var_num()), (ntm, @misc_vars.n_var_num())]), num_exp_denorm())
      let th0 = @misc_functions.my_prove_hyp(e_th, th0_p)
      let (b0_tm, rtm) = @kernel.dest_comb(@kernel.rand(@kernel.concl(th0)))
      let (ltm_1, pre_tm) = @kernel.dest_comb(rtm)
      let pre_th = @arith_nat.raw_pre_hash_conv(pre_tm)
      let th1 = @equal.ap_term(ltm_1, pre_th)
      let th2 = denormalize(@kernel.rand(@kernel.concl(th1)))
      @kernel.trans(th0, @equal.ap_term(b0_tm, @kernel.trans(th1, th2)))
    }
  }
}

///|
/// `comb_number`
pub fn comb_number(x77 : @kernel.Term, x78 : Int64) -> Int64 raise {
  let tm = x77
  let n = x78
  if @kernel.is_comb(tm) {
    let t80 = (n + 1L)
    comb_number((fn(x79 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
      x79.1
    })(@kernel.dest_comb(tm)), t80)
  } else {
    n
  }
}

///|
/// `make_lo_thm`
pub fn make_lo_thm(x81 : Int64) -> @kernel.Thm raise {
  let i = x81
  let t82 = @kernel.mk_comb(@lib.array_get(@arith_num.const_array(), @lib.int64_to_int(i)), @misc_vars.n_var_num())
  let t83 = @kernel.mk_comb(@lib.array_get(@arith_num.const_array(), 0), @misc_vars.n_var_num())
  let th_concl = @basics.mk_binop(@term_syntax.parse_term("(op_lt_eq : (Num, Num) -> Bool)"), t83, t82)
  let t85 = @simp.rewrite_tac(@list.List([@calc_num.arith_le(), @arith.le_refl()]))
  let t84 = @lib.array_get(@arith_num.def_array(), 0)
  @tactics.prove(th_concl, @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@lib.array_get(@arith_num.def_array(), @lib.int64_to_int(i)), t84])), t85), @int.arith_tac))
}

///|
/// lo_thm_array
fn step_24() -> Unit raise {
  lo_thm_array_c.set(@lib.array_init(@arith_num.arith_base(), make_lo_thm))
}

///|
let lo_thm_array_c : @lib.Cell[FixedArray[@kernel.Thm]] = @lib.Cell::new("lo_thm_array")

///|
/// `lo_thm_array` (not in the signature of its module)
pub fn lo_thm_array() -> FixedArray[@kernel.Thm] {
  lo_thm_array_c.get()
}

///|
/// lo_thm_table
fn step_25() -> Unit raise {
  lo_thm_table_c.set(@lib.hashtbl_create(@lib.int64_to_int(@arith_num.arith_base())))
}

///|
let lo_thm_table_c : @lib.Cell[@lib.OHashtbl[@kernel.Term, @kernel.Thm]] = @lib.Cell::new("lo_thm_table")

///|
/// `lo_thm_table` (not in the signature of its module)
pub fn lo_thm_table() -> @lib.OHashtbl[@kernel.Term, @kernel.Thm] {
  lo_thm_table_c.get()
}

///|
/// Formal_ineqs/arith/arith_float.hl:270
fn step_26() -> Unit raise {
  let i86 = Ref::{ val: 0L }
  let n87 = (@arith_num.arith_base() - 1L)
  while true {
    if (i86.val <= n87) {
      ()
    } else {
      break
    }
    let i = i86.val
    let t88 = @lib.array_get(lo_thm_array(), @lib.int64_to_int(i))
    @lib.hashtbl_add(lo_thm_table(), @lib.array_get(@arith_num.const_array(), @lib.int64_to_int(i)), t88)
    i86.val = (i86.val + 1L)
    ()
  }
  ()
}

///|
/// `make_lo_thm2`
pub fn make_lo_thm2(x89 : Int64) -> @kernel.Thm raise {
  let i = x89
  let t90 = @kernel.mk_comb(@lib.array_get(@arith_num.const_array(), @lib.int64_to_int(i)), @misc_vars.m_var_num())
  let t91 = @kernel.mk_comb(@lib.array_get(@arith_num.const_array(), 0), @misc_vars.n_var_num())
  let t92 = @basics.mk_binop(@term_syntax.parse_term("(op_lt_eq : (Num, Num) -> Bool)"), t91, t90)
  let th_concl = @bool.mk_imp(@term_syntax.parse_term("(n : Num) <= (m : Num)"), t92)
  let t94 = @lib.array_get(@arith_num.def_array(), 0)
  let t95 = (th_concl, @tactics.then_tac(@simp.rewrite_tac(@list.List([@lib.array_get(@arith_num.def_array(), @lib.int64_to_int(i)), t94, @calc_num.arith_le()])), @int.arith_tac))
  @bool.undisch_all((fn(x93 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x93.0, x93.1)
  })(t95))
}

///|
/// lo_thm2_array
fn step_27() -> Unit raise {
  lo_thm2_array_c.set(@lib.array_init(@arith_num.arith_base(), make_lo_thm2))
}

///|
let lo_thm2_array_c : @lib.Cell[FixedArray[@kernel.Thm]] = @lib.Cell::new("lo_thm2_array")

///|
/// `lo_thm2_array` (not in the signature of its module)
pub fn lo_thm2_array() -> FixedArray[@kernel.Thm] {
  lo_thm2_array_c.get()
}

///|
/// lo_thm2_table
fn step_28() -> Unit raise {
  lo_thm2_table_c.set(@lib.hashtbl_create(@lib.int64_to_int(@arith_num.arith_base())))
}

///|
let lo_thm2_table_c : @lib.Cell[@lib.OHashtbl[@kernel.Term, @kernel.Thm]] = @lib.Cell::new("lo_thm2_table")

///|
/// `lo_thm2_table` (not in the signature of its module)
pub fn lo_thm2_table() -> @lib.OHashtbl[@kernel.Term, @kernel.Thm] {
  lo_thm2_table_c.get()
}

///|
/// Formal_ineqs/arith/arith_float.hl:286
fn step_29() -> Unit raise {
  let i96 = Ref::{ val: 0L }
  let n97 = (@arith_num.arith_base() - 1L)
  while true {
    if (i96.val <= n97) {
      ()
    } else {
      break
    }
    let i = i96.val
    let t98 = @lib.array_get(lo_thm2_array(), @lib.int64_to_int(i))
    @lib.hashtbl_add(lo_thm2_table(), @lib.array_get(@arith_num.const_array(), @lib.int64_to_int(i)), t98)
    i96.val = (i96.val + 1L)
    ()
  }
  ()
}

///|
/// `make_hi_thm`
pub fn make_hi_thm(x99 : Int64) -> @kernel.Thm raise {
  let i = x99
  let t100 = @kernel.mk_comb(@lib.array_get(@arith_num.const_array(), 0), @misc_vars.m_var_num())
  let t101 = @kernel.mk_comb(@lib.array_get(@arith_num.const_array(), @lib.int64_to_int(i)), @misc_vars.n_var_num())
  let t102 = @basics.mk_binop(@term_syntax.parse_term("(op_lt : (Num, Num) -> Bool)"), t101, t100)
  let th_concl = @bool.mk_imp(@term_syntax.parse_term("(n : Num) < (m : Num)"), t102)
  let t104 = @lib.array_get(@arith_num.def_array(), 0)
  let t105 = (th_concl, @tactics.then_tac(@simp.rewrite_tac(@list.List([@lib.array_get(@arith_num.def_array(), @lib.int64_to_int(i)), t104, @calc_num.arith_lt()])), @int.arith_tac))
  @bool.undisch_all((fn(x103 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x103.0, x103.1)
  })(t105))
}

///|
/// hi_thm_array
fn step_30() -> Unit raise {
  hi_thm_array_c.set(@lib.array_init(@arith_num.arith_base(), make_hi_thm))
}

///|
let hi_thm_array_c : @lib.Cell[FixedArray[@kernel.Thm]] = @lib.Cell::new("hi_thm_array")

///|
/// `hi_thm_array` (not in the signature of its module)
pub fn hi_thm_array() -> FixedArray[@kernel.Thm] {
  hi_thm_array_c.get()
}

///|
/// hi_thm_table
fn step_31() -> Unit raise {
  hi_thm_table_c.set(@lib.hashtbl_create(@lib.int64_to_int(@arith_num.arith_base())))
}

///|
let hi_thm_table_c : @lib.Cell[@lib.OHashtbl[@kernel.Term, @kernel.Thm]] = @lib.Cell::new("hi_thm_table")

///|
/// `hi_thm_table` (not in the signature of its module)
pub fn hi_thm_table() -> @lib.OHashtbl[@kernel.Term, @kernel.Thm] {
  hi_thm_table_c.get()
}

///|
/// Formal_ineqs/arith/arith_float.hl:303
fn step_32() -> Unit raise {
  let i106 = Ref::{ val: 0L }
  let n107 = (@arith_num.arith_base() - 1L)
  while true {
    if (i106.val <= n107) {
      ()
    } else {
      break
    }
    let i = i106.val
    let t108 = @lib.array_get(hi_thm_array(), @lib.int64_to_int(i))
    @lib.hashtbl_add(hi_thm_table(), @lib.array_get(@arith_num.const_array(), @lib.int64_to_int(i)), t108)
    i106.val = (i106.val + 1L)
    ()
  }
  ()
}

///|
/// LE_REFL'
fn step_33() -> Unit raise {
  le_refl_p_c.set(@bool.spec_all(@arith.le_refl()))
}

///|
let le_refl_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LE_REFL'")

///|
/// `LE_REFL'` (not in the signature of its module)
pub fn le_refl_p() -> @kernel.Thm {
  le_refl_p_c.get()
}

///|
/// LE_TRANS'
fn step_34() -> Unit raise {
  let t110 = @simp.rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp())]))
  le_trans_p_c.set((fn(x109 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch_all(@bool.spec_all(x109))
  })(t110(@arith.le_trans())))
}

///|
let le_trans_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LE_TRANS'")

///|
/// `LE_TRANS'` (not in the signature of its module)
pub fn le_trans_p() -> @kernel.Thm {
  le_trans_p_c.get()
}

///|
/// `lo_num_conv`
pub fn lo_num_conv(x111 : Int64, x112 : @kernel.Term) -> @kernel.Thm raise {
  let p = x111
  let tm = x112
  let n = comb_number(tm, 0L)
  if (n <= p) {
    @kernel.inst_rule(@list.List([(tm, @misc_vars.n_var_num())]), le_refl_p())
  } else {
    fn lo_bound(x113 : Int64, x114 : @kernel.Term) -> @kernel.Thm raise {
      let n_1 = x113
      let tm_1 = x114
      let (btm, rtm) = @kernel.dest_comb(tm_1)
      let th0 = @kernel.inst_rule(@list.List([(rtm, @misc_vars.n_var_num())]), @lib.hashtbl_find(lo_thm_table(), btm))
      if (n_1 > 1L) {
        let rth = lo_bound((n_1 - 1L), rtm)
        let xtm = @kernel.rand(@kernel.rator(@kernel.concl(rth)))
        let th1_p = @kernel.inst_rule(@list.List([(xtm, @misc_vars.n_var_num()), (rtm, @misc_vars.m_var_num())]), @lib.hashtbl_find(lo_thm2_table(), btm))
        let th1 = @misc_functions.my_prove_hyp(rth, th1_p)
        th1
      } else {
        th0
      }
    }
    lo_bound((n - p), tm)
  }
}

///|
/// N_LT_SUC
fn step_35() -> Unit raise {
  n_lt_suc_c.set(@int.arith_rule(@term_syntax.parse_term("(n : Num) < SUC(n)")))
}

///|
let n_lt_suc_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("N_LT_SUC")

///|
/// `N_LT_SUC` (not in the signature of its module)
pub fn n_lt_suc() -> @kernel.Thm {
  n_lt_suc_c.get()
}

///|
/// LT_IMP_LE'
fn step_36() -> Unit raise {
  lt_imp_le_p_c.set(@bool.undisch_all(@bool.spec_all(@arith.lt_imp_le())))
}

///|
let lt_imp_le_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LT_IMP_LE'")

///|
/// `LT_IMP_LE'` (not in the signature of its module)
pub fn lt_imp_le_p() -> @kernel.Thm {
  lt_imp_le_p_c.get()
}

///|
/// N_LT_SUC
fn step_37() -> Unit raise {
  n_lt_suc_v1_c.set(@int.arith_rule(@term_syntax.parse_term("(n : Num) < SUC(n)")))
}

///|
let n_lt_suc_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("N_LT_SUC")

///|
/// `N_LT_SUC` (not in the signature of its module)
pub fn n_lt_suc_v1() -> @kernel.Thm {
  n_lt_suc_v1_c.get()
}

///|
/// LT_LE_TRANS
fn step_38() -> Unit raise {
  let t115 = @term_syntax.parse_term("(n : Num) < (e : Num) → e <= (m : Num) → n < m")
  lt_le_trans_c.set(@bool.undisch_all(@int.arith_rule(t115)))
}

///|
let lt_le_trans_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LT_LE_TRANS")

///|
/// `LT_LE_TRANS` (not in the signature of its module)
pub fn lt_le_trans() -> @kernel.Thm {
  lt_le_trans_c.get()
}

///|
/// `hi_num_conv`
pub fn hi_num_conv(x116 : Int64, x117 : @kernel.Term) -> @kernel.Thm raise {
  let p = x116
  let tm = x117
  let n = comb_number(tm, 0L)
  if (n <= p) {
    @kernel.inst_rule(@list.List([(tm, @misc_vars.n_var_num())]), le_refl_p())
  } else {
    let k = (n - p)
    fn check_b0s(x118 : Int64, x119 : @kernel.Term) -> Bool raise {
      let n_1 = x118
      let tm_1 = x119
      let (btm, rtm) = @kernel.dest_comb(tm_1)
      if ((fn(x120 : (String, @kernel.HolType)) -> String raise {
        x120.0
      })(@kernel.dest_const(btm)) == b0_name()) {
        if (n_1 > 1L) {
          check_b0s((n_1 - 1L), rtm)
        } else {
          true
        }
      } else {
        false
      }
    }
    if check_b0s(k, tm) {
      @kernel.inst_rule(@list.List([(tm, @misc_vars.n_var_num())]), le_refl_p())
    } else {
      fn hi_bound(x121 : Int64, x122 : @kernel.Term) -> @kernel.Thm raise {
        let n_2 = x121
        let tm_2 = x122
        if (n_2 > 0L) {
          let (btm_1, rtm_1) = @kernel.dest_comb(tm_2)
          let r_th = hi_bound((n_2 - 1L), rtm_1)
          let xtm = @kernel.rand(@kernel.concl(r_th))
          let th0 = @kernel.inst_rule(@list.List([(rtm_1, @misc_vars.n_var_num()), (xtm, @misc_vars.m_var_num())]), @lib.hashtbl_find(hi_thm_table(), btm_1))
          @misc_functions.my_prove_hyp(r_th, th0)
        } else {
          let th0_1 = @kernel.inst_rule(@list.List([(tm_2, @misc_vars.n_var_num())]), n_lt_suc_v1())
          let (ltm, suc_tm) = @kernel.dest_comb(@kernel.concl(th0_1))
          let suc_th = @arith_nat.raw_suc_conv_hash(suc_tm)
          @kernel.eq_mp(@equal.ap_term(ltm, suc_th), th0_1)
        }
      }
      let th = hi_bound(k, tm)
      let (m_tm, l_tm) = @kernel.dest_comb(@kernel.concl(th))
      @misc_functions.my_prove_hyp(th, @kernel.inst_rule(@list.List([(@kernel.rand(m_tm), @misc_vars.m_var_num()), (l_tm, @misc_vars.n_var_num())]), lt_imp_le_p()))
    }
  }
}

///|
/// `hi_lt_num_conv`
pub fn hi_lt_num_conv(x123 : Int64, x124 : @kernel.Term) -> @kernel.Thm raise {
  let p = x123
  let tm = x124
  let n = comb_number(tm, 0L)
  if (n <= p) {
    let th0 = @kernel.inst_rule(@list.List([(tm, @misc_vars.n_var_num())]), n_lt_suc_v1())
    let (ltm, rtm) = @kernel.dest_comb(@kernel.concl(th0))
    let suc_th = @arith_nat.raw_suc_conv_hash(rtm)
    @kernel.eq_mp(@equal.ap_term(ltm, suc_th), th0)
  } else {
    let k = (n - p)
    fn check_b0s(x125 : Int64, x126 : @kernel.Term) -> Bool raise {
      let n_1 = x125
      let tm_1 = x126
      let (btm, rtm_1) = @kernel.dest_comb(tm_1)
      if ((fn(x127 : (String, @kernel.HolType)) -> String raise {
        x127.0
      })(@kernel.dest_const(btm)) == b0_name()) {
        if (n_1 > 1L) {
          check_b0s((n_1 - 1L), rtm_1)
        } else {
          true
        }
      } else {
        false
      }
    }
    if check_b0s(k, tm) {
      let th0_1 = @kernel.inst_rule(@list.List([(tm, @misc_vars.n_var_num())]), n_lt_suc_v1())
      let (ltm_1, rtm_2) = @kernel.dest_comb(@kernel.concl(th0_1))
      let suc_th_1 = @arith_nat.raw_suc_conv_hash(rtm_2)
      let suc_tm = @kernel.rand(@kernel.concl(suc_th_1))
      let th1 = hi_num_conv(p, suc_tm)
      let th2 = @kernel.eq_mp(@equal.ap_term(ltm_1, suc_th_1), th0_1)
      let th = @kernel.inst_rule(@list.List([(tm, @misc_vars.n_var_num()), (suc_tm, @misc_vars.e_var_num()), (@kernel.rand(@kernel.concl(th1)), @misc_vars.m_var_num())]), lt_le_trans())
      @misc_functions.my_prove_hyp(th1, @misc_functions.my_prove_hyp(th2, th))
    } else {
      fn hi_bound(x128 : Int64, x129 : @kernel.Term) -> @kernel.Thm raise {
        let n_2 = x128
        let tm_2 = x129
        if (n_2 > 0L) {
          let (btm_1, rtm_3) = @kernel.dest_comb(tm_2)
          let r_th = hi_bound((n_2 - 1L), rtm_3)
          let xtm = @kernel.rand(@kernel.concl(r_th))
          let th0_2 = @kernel.inst_rule(@list.List([(rtm_3, @misc_vars.n_var_num()), (xtm, @misc_vars.m_var_num())]), @lib.hashtbl_find(hi_thm_table(), btm_1))
          @misc_functions.my_prove_hyp(r_th, th0_2)
        } else {
          let th0_3 = @kernel.inst_rule(@list.List([(tm_2, @misc_vars.n_var_num())]), n_lt_suc_v1())
          let (ltm_2, suc_tm_1) = @kernel.dest_comb(@kernel.concl(th0_3))
          let suc_th_2 = @arith_nat.raw_suc_conv_hash(suc_tm_1)
          @kernel.eq_mp(@equal.ap_term(ltm_2, suc_th_2), th0_3)
        }
      }
      hi_bound(k, tm)
    }
  }
}

///|
/// `num_exp_lo`
pub fn num_exp_lo(x130 : Int64, x131 : @kernel.Term) -> @kernel.Thm raise {
  let p = x130
  let tm = x131
  let (ltm, e_tm) = @kernel.dest_comb(tm)
  let n_tm = @kernel.rand(ltm)
  let n_th = lo_num_conv(p, n_tm)
  let m_tm = @kernel.rand(@kernel.rator(@kernel.concl(n_th)))
  let (m_norm, flag) = normalize(m_tm)
  let th0_p = @kernel.inst_rule(@list.List([(m_tm, @misc_vars.m_var_num()), (n_tm, @misc_vars.n_var_num()), (e_tm, @misc_vars.e_var_num())]), num_exp_le_p())
  let th0 = @misc_functions.my_prove_hyp(n_th, th0_p)
  if flag {
    let th1 = @equal.ap_thm(@equal.ap_term(@kernel.rator(ltm), m_norm), e_tm)
    let (m_tm_1, me_tm) = (fn(x132 : @kernel.Term) -> (@kernel.Term, @kernel.Term) raise {
      @kernel.dest_comb(@kernel.rand(x132))
    })((fn(x133 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x133)
    })(m_norm))
    let th2 = @kernel.inst_rule(@list.List([(me_tm, @misc_vars.e1_var_num()), (e_tm, @misc_vars.e2_var_num()), (@kernel.rand(m_tm_1), @misc_vars.n_var_num())]), num_exp_exp_p())
    let th3 = @kernel.trans(th1, th2)
    let (ltm_1, rtm) = (fn(x134 : @kernel.Term) -> (@kernel.Term, @kernel.Term) raise {
      @kernel.dest_comb(@kernel.rand(x134))
    })((fn(x135 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x135)
    })(th3))
    let th_add = @arith_nat.raw_add_conv_hash(rtm)
    let th4 = @kernel.trans(th3, @equal.ap_term(ltm_1, th_add))
    @kernel.eq_mp(@equal.ap_thm(@equal.ap_term(@misc_vars.le_op_num(), th4), tm), th0)
  } else {
    th0
  }
}

///|
/// `num_exp_hi`
pub fn num_exp_hi(x136 : Int64, x137 : @kernel.Term) -> @kernel.Thm raise {
  let p = x136
  let tm = x137
  let (ltm, e_tm) = @kernel.dest_comb(tm)
  let n_tm = @kernel.rand(ltm)
  let n_th = hi_num_conv(p, n_tm)
  let m_tm = @kernel.rand(@kernel.concl(n_th))
  let (m_norm, flag) = normalize(m_tm)
  let th0_p = @kernel.inst_rule(@list.List([(m_tm, @misc_vars.n_var_num()), (n_tm, @misc_vars.m_var_num()), (e_tm, @misc_vars.e_var_num())]), num_exp_le_p())
  let th0 = @misc_functions.my_prove_hyp(n_th, th0_p)
  if flag {
    let th1 = @equal.ap_thm(@equal.ap_term(@kernel.rator(ltm), m_norm), e_tm)
    let (m_tm_1, me_tm) = (fn(x138 : @kernel.Term) -> (@kernel.Term, @kernel.Term) raise {
      @kernel.dest_comb(@kernel.rand(x138))
    })((fn(x139 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x139)
    })(m_norm))
    let th2 = @kernel.inst_rule(@list.List([(me_tm, @misc_vars.e1_var_num()), (e_tm, @misc_vars.e2_var_num()), (@kernel.rand(m_tm_1), @misc_vars.n_var_num())]), num_exp_exp_p())
    let th3 = @kernel.trans(th1, th2)
    let (ltm_1, rtm) = (fn(x140 : @kernel.Term) -> (@kernel.Term, @kernel.Term) raise {
      @kernel.dest_comb(@kernel.rand(x140))
    })((fn(x141 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x141)
    })(th3))
    let th_add = @arith_nat.raw_add_conv_hash(rtm)
    let th4 = @kernel.trans(th3, @equal.ap_term(ltm_1, th_add))
    @kernel.eq_mp(@equal.ap_term(@kernel.rator(@kernel.concl(th0)), th4), th0)
  } else {
    th0
  }
}

///|
/// `num_exp_hi_lt`
pub fn num_exp_hi_lt(x142 : Int64, x143 : @kernel.Term) -> @kernel.Thm raise {
  let p = x142
  let tm = x143
  let (ltm, e_tm) = @kernel.dest_comb(tm)
  let n_tm = @kernel.rand(ltm)
  let n_th = hi_lt_num_conv(p, n_tm)
  let m_tm = @kernel.rand(@kernel.concl(n_th))
  let (m_norm, flag) = normalize(m_tm)
  let th0_p = @kernel.inst_rule(@list.List([(m_tm, @misc_vars.n_var_num()), (n_tm, @misc_vars.m_var_num()), (e_tm, @misc_vars.e_var_num())]), num_exp_lt_p())
  let th0 = @misc_functions.my_prove_hyp(n_th, th0_p)
  if flag {
    let th1 = @equal.ap_thm(@equal.ap_term(@kernel.rator(ltm), m_norm), e_tm)
    let (m_tm_1, me_tm) = (fn(x144 : @kernel.Term) -> (@kernel.Term, @kernel.Term) raise {
      @kernel.dest_comb(@kernel.rand(x144))
    })((fn(x145 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x145)
    })(m_norm))
    let th2 = @kernel.inst_rule(@list.List([(me_tm, @misc_vars.e1_var_num()), (e_tm, @misc_vars.e2_var_num()), (@kernel.rand(m_tm_1), @misc_vars.n_var_num())]), num_exp_exp_p())
    let th3 = @kernel.trans(th1, th2)
    let (ltm_1, rtm) = (fn(x146 : @kernel.Term) -> (@kernel.Term, @kernel.Term) raise {
      @kernel.dest_comb(@kernel.rand(x146))
    })((fn(x147 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x147)
    })(th3))
    let th_add = @arith_nat.raw_add_conv_hash(rtm)
    let th4 = @kernel.trans(th3, @equal.ap_term(ltm_1, th_add))
    @kernel.eq_mp(@equal.ap_term(@kernel.rator(@kernel.concl(th0)), th4), th0)
  } else {
    th0
  }
}

///|
/// transform
fn step_39() -> Unit raise {
  let t148 = @simp.rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp())]))
  transform_c.set(fn(x150 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x149 : @kernel.Thm) -> @kernel.Thm raise {
      @bool.undisch_all(t148(x149))
    })(@bool.spec_all(x150))
  })
}

///|
let transform_c : @lib.Cell[(@kernel.Thm) -> @kernel.Thm raise] = @lib.Cell::new("transform")

///|
/// `transform`
pub fn transform(x : @kernel.Thm) -> @kernel.Thm raise {
  (transform_c.get())(x)
}

///|
/// NUM_EXP_LT1_EQ'
fn step_40() -> Unit raise {
  num_exp_lt1_eq_p_c.set(transform(@num_exp_theory.num_exp_lt1_eq()))
}

///|
let num_exp_lt1_eq_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_EXP_LT1_EQ'")

///|
/// `NUM_EXP_LT1_EQ'` (not in the signature of its module)
pub fn num_exp_lt1_eq_p() -> @kernel.Thm {
  num_exp_lt1_eq_p_c.get()
}

///|
/// NUM_EXP_LT2_EQ'
fn step_41() -> Unit raise {
  num_exp_lt2_eq_p_c.set(transform(@num_exp_theory.num_exp_lt2_eq()))
}

///|
let num_exp_lt2_eq_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_EXP_LT2_EQ'")

///|
/// `NUM_EXP_LT2_EQ'` (not in the signature of its module)
pub fn num_exp_lt2_eq_p() -> @kernel.Thm {
  num_exp_lt2_eq_p_c.get()
}

///|
/// NUM_EXP_LE1_EQ'
fn step_42() -> Unit raise {
  num_exp_le1_eq_p_c.set(transform(@num_exp_theory.num_exp_le1_eq()))
}

///|
let num_exp_le1_eq_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_EXP_LE1_EQ'")

///|
/// `NUM_EXP_LE1_EQ'` (not in the signature of its module)
pub fn num_exp_le1_eq_p() -> @kernel.Thm {
  num_exp_le1_eq_p_c.get()
}

///|
/// NUM_EXP_LE2_EQ'
fn step_43() -> Unit raise {
  num_exp_le2_eq_p_c.set(transform(@num_exp_theory.num_exp_le2_eq()))
}

///|
let num_exp_le2_eq_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_EXP_LE2_EQ'")

///|
/// `NUM_EXP_LE2_EQ'` (not in the signature of its module)
pub fn num_exp_le2_eq_p() -> @kernel.Thm {
  num_exp_le2_eq_p_c.get()
}

///|
/// `num_exp_lt`
pub fn num_exp_lt(x151 : @kernel.Term, x152 : @kernel.Term) -> @kernel.Thm raise {
  let tm1 = x151
  let tm2 = x152
  let (n1_tm, e1_tm) = dest_num_exp(tm1)
  let (n2_tm, e2_tm) = dest_num_exp(tm2)
  let (sub_th, le_th) = @arith_nat.raw_sub_and_le_hash_conv(e1_tm)(e2_tm)
  let r_tm = @kernel.rand(@kernel.concl(sub_th))
  if (@kernel.rand(@kernel.concl(le_th)) == e1_tm) {
    let x_expr = mk_num_exp(n1_tm, r_tm)
    let x_th = denormalize(x_expr)
    let x_tm = @kernel.rand(@kernel.concl(x_th))
    let th0 = @kernel.inst_rule(@list.List([(e2_tm, @misc_vars.e2_var_num()), (e1_tm, @misc_vars.e1_var_num()), (r_tm, @misc_vars.r_var_num()), (x_tm, @misc_vars.x_var_num()), (n1_tm, @misc_vars.n1_var_num()), (n2_tm, @misc_vars.n2_var_num())]), num_exp_lt1_eq_p())
    let th1 = @misc_functions.my_prove_hyp(x_th, @misc_functions.my_prove_hyp(sub_th, @misc_functions.my_prove_hyp(le_th, th0)))
    let lt_th = @arith_nat.raw_lt_hash_conv(@kernel.rand(@kernel.concl(th1)))
    @kernel.trans(th1, lt_th)
  } else {
    let x_expr_1 = mk_num_exp(n2_tm, r_tm)
    let x_th_1 = denormalize(x_expr_1)
    let x_tm_1 = @kernel.rand(@kernel.concl(x_th_1))
    let th0_1 = @kernel.inst_rule(@list.List([(e2_tm, @misc_vars.e2_var_num()), (e1_tm, @misc_vars.e1_var_num()), (r_tm, @misc_vars.r_var_num()), (x_tm_1, @misc_vars.x_var_num()), (n1_tm, @misc_vars.n1_var_num()), (n2_tm, @misc_vars.n2_var_num())]), num_exp_lt2_eq_p())
    let th1_1 = @misc_functions.my_prove_hyp(x_th_1, @misc_functions.my_prove_hyp(sub_th, @misc_functions.my_prove_hyp(le_th, th0_1)))
    let lt_th_1 = @arith_nat.raw_lt_hash_conv(@kernel.rand(@kernel.concl(th1_1)))
    @kernel.trans(th1_1, lt_th_1)
  }
}

///|
/// `num_exp_le`
pub fn num_exp_le(x153 : @kernel.Term, x154 : @kernel.Term) -> @kernel.Thm raise {
  let tm1 = x153
  let tm2 = x154
  let (n1_tm, e1_tm) = dest_num_exp(tm1)
  let (n2_tm, e2_tm) = dest_num_exp(tm2)
  let (sub_th, le_th) = @arith_nat.raw_sub_and_le_hash_conv(e1_tm)(e2_tm)
  let r_tm = @kernel.rand(@kernel.concl(sub_th))
  if (@kernel.rand(@kernel.concl(le_th)) == e1_tm) {
    let x_expr = mk_num_exp(n1_tm, r_tm)
    let x_th = denormalize(x_expr)
    let x_tm = @kernel.rand(@kernel.concl(x_th))
    let th0 = @kernel.inst_rule(@list.List([(e2_tm, @misc_vars.e2_var_num()), (e1_tm, @misc_vars.e1_var_num()), (r_tm, @misc_vars.r_var_num()), (x_tm, @misc_vars.x_var_num()), (n1_tm, @misc_vars.n1_var_num()), (n2_tm, @misc_vars.n2_var_num())]), num_exp_le1_eq_p())
    let th1 = @misc_functions.my_prove_hyp(x_th, @misc_functions.my_prove_hyp(sub_th, @misc_functions.my_prove_hyp(le_th, th0)))
    let le_th_1 = @arith_nat.raw_le_hash_conv(@kernel.rand(@kernel.concl(th1)))
    @kernel.trans(th1, le_th_1)
  } else {
    let x_expr_1 = mk_num_exp(n2_tm, r_tm)
    let x_th_1 = denormalize(x_expr_1)
    let x_tm_1 = @kernel.rand(@kernel.concl(x_th_1))
    let th0_1 = @kernel.inst_rule(@list.List([(e2_tm, @misc_vars.e2_var_num()), (e1_tm, @misc_vars.e1_var_num()), (r_tm, @misc_vars.r_var_num()), (x_tm_1, @misc_vars.x_var_num()), (n1_tm, @misc_vars.n1_var_num()), (n2_tm, @misc_vars.n2_var_num())]), num_exp_le2_eq_p())
    let th1_1 = @misc_functions.my_prove_hyp(x_th_1, @misc_functions.my_prove_hyp(sub_th, @misc_functions.my_prove_hyp(le_th, th0_1)))
    let le_th_2 = @arith_nat.raw_le_hash_conv(@kernel.rand(@kernel.concl(th1_1)))
    @kernel.trans(th1_1, le_th_2)
  }
}

///|
/// NUM_EXP_MUL'
fn step_44() -> Unit raise {
  num_exp_mul_p_c.set(@bool.spec_all(@num_exp_theory.num_exp_mul()))
}

///|
let num_exp_mul_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_EXP_MUL'")

///|
/// `NUM_EXP_MUL'` (not in the signature of its module)
pub fn num_exp_mul_p() -> @kernel.Thm {
  num_exp_mul_p_c.get()
}

///|
/// `num_exp_mul`
pub fn num_exp_mul(x155 : @kernel.Term, x156 : @kernel.Term) -> @kernel.Thm raise {
  let tm1 = x155
  let tm2 = x156
  let (n1_tm, e1_tm) = @kernel.dest_comb(tm1)
  let n1_tm_1 = @kernel.rand(n1_tm)
  let (n2_tm, e2_tm) = @kernel.dest_comb(tm2)
  let n2_tm_1 = @kernel.rand(n2_tm)
  let th0 = @kernel.inst_rule(@list.List([(n1_tm_1, @misc_vars.n1_var_num()), (e1_tm, @misc_vars.e1_var_num()), (n2_tm_1, @misc_vars.n2_var_num()), (e2_tm, @misc_vars.e2_var_num())]), num_exp_mul_p())
  let (ltm, tm_add) = @kernel.dest_comb(@kernel.rand(@kernel.concl(th0)))
  let tm_mul = @kernel.rand(ltm)
  let th_mul = @arith_nat.raw_mul_conv_hash(tm_mul)
  let th_add = @arith_nat.raw_add_conv_hash(tm_add)
  @kernel.trans(th0, @kernel.mk_comb_rule(@equal.ap_term(@kernel.rator(ltm), th_mul), th_add))
}

///|
/// NUM_EXP_ADD'
fn step_45() -> Unit raise {
  num_exp_add_p_c.set(@bool.undisch_all(@bool.spec_all(@num_exp_theory.num_exp_add())))
}

///|
let num_exp_add_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_EXP_ADD'")

///|
/// `NUM_EXP_ADD'` (not in the signature of its module)
pub fn num_exp_add_p() -> @kernel.Thm {
  num_exp_add_p_c.get()
}

///|
/// ADD_COMM
fn step_46() -> Unit raise {
  add_comm_c.set(@int.arith_rule(@term_syntax.parse_term("(m : Num) + (n : Num) == n + m")))
}

///|
let add_comm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ADD_COMM")

///|
/// `ADD_COMM` (not in the signature of its module)
pub fn add_comm() -> @kernel.Thm {
  add_comm_c.get()
}

///|
/// `num_exp_add`
pub fn num_exp_add(x157 : @kernel.Term, x158 : @kernel.Term) -> @kernel.Thm raise {
  let tm1 = x157
  let tm2 = x158
  let (n1_tm, e1_tm) = @kernel.dest_comb(tm1)
  let n1_tm_1 = @kernel.rand(n1_tm)
  let (n2_tm, e2_tm) = @kernel.dest_comb(tm2)
  let n2_tm_1 = @kernel.rand(n2_tm)
  let (e_sub, e_le) = @arith_nat.raw_sub_and_le_hash_conv(e1_tm)(e2_tm)
  let flag = (@kernel.rand(@kernel.concl(e_le)) == e2_tm)
  let th0_p = if flag {
    @kernel.inst_rule(@list.List([(n1_tm_1, @misc_vars.n1_var_num()), (e1_tm, @misc_vars.e1_var_num()), (n2_tm_1, @misc_vars.n2_var_num()), (e2_tm, @misc_vars.e2_var_num())]), num_exp_add_p())
  } else {
    @kernel.inst_rule(@list.List([(n2_tm_1, @misc_vars.n1_var_num()), (e2_tm, @misc_vars.e1_var_num()), (n1_tm_1, @misc_vars.n2_var_num()), (e1_tm, @misc_vars.e2_var_num())]), num_exp_add_p())
  }
  let th0 = @misc_functions.my_prove_hyp(e_le, th0_p)
  let (ltm, e0_tm) = @kernel.dest_comb(@kernel.rand(@kernel.concl(th0)))
  let (exp_tm, add_tm) = @kernel.dest_comb(ltm)
  let (ltm_1, d_tm) = @kernel.dest_comb(add_tm)
  let th1 = @equal.ap_term(@kernel.rator(d_tm), e_sub)
  let th2 = denormalize(@kernel.rand(@kernel.concl(th1)))
  let th3 = @equal.ap_term(ltm_1, @kernel.trans(th1, th2))
  let th4 = @arith_nat.raw_add_conv_hash(@kernel.rand(@kernel.concl(th3)))
  let th5 = @equal.ap_thm(@equal.ap_term(exp_tm, @kernel.trans(th3, th4)), e0_tm)
  let th = @kernel.trans(th0, th5)
  if flag {
    th
  } else {
    @kernel.trans(@kernel.inst_rule(@list.List([(tm1, @misc_vars.m_var_num()), (tm2, @misc_vars.n_var_num())]), add_comm()), th)
  }
}

///|
/// NUM_EXP_SUB1'
fn step_47() -> Unit raise {
  let t159 = @simp.rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp())]))
  num_exp_sub1_p_c.set((fn(x160 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch_all(t159(x160))
  })(@bool.spec_all(@num_exp_theory.num_exp_sub1())))
}

///|
let num_exp_sub1_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_EXP_SUB1'")

///|
/// `NUM_EXP_SUB1'` (not in the signature of its module)
pub fn num_exp_sub1_p() -> @kernel.Thm {
  num_exp_sub1_p_c.get()
}

///|
/// NUM_EXP_SUB2'
fn step_48() -> Unit raise {
  let t161 = @simp.rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp())]))
  num_exp_sub2_p_c.set((fn(x162 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch_all(t161(x162))
  })(@bool.spec_all(@num_exp_theory.num_exp_sub2())))
}

///|
let num_exp_sub2_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_EXP_SUB2'")

///|
/// `NUM_EXP_SUB2'` (not in the signature of its module)
pub fn num_exp_sub2_p() -> @kernel.Thm {
  num_exp_sub2_p_c.get()
}

///|
/// NUM_EXP_LE1'
fn step_49() -> Unit raise {
  let t163 = @simp.rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp())]))
  num_exp_le1_p_c.set((fn(x164 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch_all(t163(x164))
  })(@bool.spec_all(@num_exp_theory.num_exp_le1())))
}

///|
let num_exp_le1_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_EXP_LE1'")

///|
/// `NUM_EXP_LE1'` (not in the signature of its module)
pub fn num_exp_le1_p() -> @kernel.Thm {
  num_exp_le1_p_c.get()
}

///|
/// NUM_EXP_LE2'
fn step_50() -> Unit raise {
  let t165 = @simp.rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp())]))
  num_exp_le2_p_c.set((fn(x166 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch_all(t165(x166))
  })(@bool.spec_all(@num_exp_theory.num_exp_le2())))
}

///|
let num_exp_le2_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_EXP_LE2'")

///|
/// `NUM_EXP_LE2'` (not in the signature of its module)
pub fn num_exp_le2_p() -> @kernel.Thm {
  num_exp_le2_p_c.get()
}

///|
/// `num_exp_sub`
pub fn num_exp_sub(x167 : @kernel.Term, x168 : @kernel.Term) -> ((@kernel.Thm, @kernel.Thm)) raise {
  let tm1 = x167
  let tm2 = x168
  let (n1_tm, e1_tm) = dest_num_exp(tm1)
  let (n2_tm, e2_tm) = dest_num_exp(tm2)
  let (e_sub, e_le) = @arith_nat.raw_sub_and_le_hash_conv(e1_tm)(e2_tm)
  if (@kernel.rand(@kernel.concl(e_le)) == e1_tm) {
    let e1_sub_e2 = @kernel.rand(@kernel.concl(e_sub))
    let a0 = mk_num_exp(n1_tm, e1_sub_e2)
    let b = n2_tm
    let a_th = denormalize(a0)
    let a = @kernel.rand(@kernel.concl(a_th))
    let (th_sub, th_le) = @arith_nat.raw_sub_and_le_hash_conv(a)(b)
    if (@kernel.rand(@kernel.concl(th_le)) == a) {
      let a_sub_b = @kernel.trans(@equal.ap_thm(@equal.ap_term(@misc_vars.sub_op_num(), a_th), b), th_sub)
      let b_le_a = @kernel.eq_mp(@equal.sym(@equal.ap_term(@kernel.rator(@kernel.concl(th_le)), a_th)), th_le)
      let th0 = @equal.ap_thm(@equal.ap_term(num_exp_const_v1(), a_sub_b), e2_tm)
      let inst : (@kernel.Thm) -> @kernel.Thm raise = (x169 : @kernel.Thm) => @kernel.inst_rule(@list.List([(n1_tm, @misc_vars.n1_var_num()), (e1_tm, @misc_vars.e1_var_num()), (n2_tm, @misc_vars.n2_var_num()), (e2_tm, @misc_vars.e2_var_num()), (e1_sub_e2, @misc_vars.r_var_num())]), x169)
      let th1_sub = inst(num_exp_sub1_p())
      let th1_le = inst(num_exp_le1_p())
      let th2_sub = @misc_functions.my_prove_hyp(e_sub, @misc_functions.my_prove_hyp(e_le, th1_sub))
      let th2_le = @misc_functions.my_prove_hyp(e_sub, @misc_functions.my_prove_hyp(b_le_a, @misc_functions.my_prove_hyp(e_le, th1_le)))
      (@kernel.trans(th2_sub, th0), th2_le)
    } else {
      let b_sub_a = @kernel.trans(@equal.ap_term(@kernel.rator(@equal.lhand(@kernel.concl(th_sub))), a_th), th_sub)
      let a_le_b = @kernel.eq_mp(@equal.sym(@equal.ap_thm(@equal.ap_term(@misc_vars.le_op_num(), a_th), b)), th_le)
      let th0_1 = @equal.ap_thm(@equal.ap_term(num_exp_const_v1(), b_sub_a), e2_tm)
      let inst_1 : (@kernel.Thm) -> @kernel.Thm raise = (x170 : @kernel.Thm) => @kernel.inst_rule(@list.List([(n2_tm, @misc_vars.n1_var_num()), (e2_tm, @misc_vars.e1_var_num()), (n1_tm, @misc_vars.n2_var_num()), (e1_tm, @misc_vars.e2_var_num()), (e1_sub_e2, @misc_vars.r_var_num())]), x170)
      let th1_sub_1 = inst_1(num_exp_sub2_p())
      let th1_le_1 = inst_1(num_exp_le2_p())
      let th2_sub_1 = @misc_functions.my_prove_hyp(e_sub, @misc_functions.my_prove_hyp(e_le, th1_sub_1))
      let th2_le_1 = @misc_functions.my_prove_hyp(e_sub, @misc_functions.my_prove_hyp(a_le_b, @misc_functions.my_prove_hyp(e_le, th1_le_1)))
      (@kernel.trans(th2_sub_1, th0_1), th2_le_1)
    }
  } else {
    let e2_sub_e1 = @kernel.rand(@kernel.concl(e_sub))
    let b0 = mk_num_exp(n2_tm, e2_sub_e1)
    let a_1 = n1_tm
    let b_th = denormalize(b0)
    let b_1 = @kernel.rand(@kernel.concl(b_th))
    let (th_sub_1, th_le_1) = @arith_nat.raw_sub_and_le_hash_conv(a_1)(b_1)
    if (@kernel.rand(@kernel.concl(th_le_1)) == a_1) {
      let a_sub_b_1 = @kernel.trans(@equal.ap_term(@kernel.rator(@equal.lhand(@kernel.concl(th_sub_1))), b_th), th_sub_1)
      let b_le_a_1 = @kernel.eq_mp(@equal.sym(@equal.ap_thm(@equal.ap_term(@misc_vars.le_op_num(), b_th), a_1)), th_le_1)
      let th0_2 = @equal.ap_thm(@equal.ap_term(num_exp_const_v1(), a_sub_b_1), e1_tm)
      let inst_2 : (@kernel.Thm) -> @kernel.Thm raise = (x171 : @kernel.Thm) => @kernel.inst_rule(@list.List([(n1_tm, @misc_vars.n1_var_num()), (e1_tm, @misc_vars.e1_var_num()), (n2_tm, @misc_vars.n2_var_num()), (e2_tm, @misc_vars.e2_var_num()), (e2_sub_e1, @misc_vars.r_var_num())]), x171)
      let th1_sub_2 = inst_2(num_exp_sub2_p())
      let th1_le_2 = inst_2(num_exp_le2_p())
      let th2_sub_2 = @misc_functions.my_prove_hyp(e_sub, @misc_functions.my_prove_hyp(e_le, th1_sub_2))
      let th2_le_2 = @misc_functions.my_prove_hyp(e_sub, @misc_functions.my_prove_hyp(b_le_a_1, @misc_functions.my_prove_hyp(e_le, th1_le_2)))
      (@kernel.trans(th2_sub_2, th0_2), th2_le_2)
    } else {
      let b_sub_a_1 = @kernel.trans(@equal.ap_thm(@equal.ap_term(@misc_vars.sub_op_num(), b_th), a_1), th_sub_1)
      let a_le_b_1 = @kernel.eq_mp(@equal.sym(@equal.ap_term(@kernel.rator(@kernel.concl(th_le_1)), b_th)), th_le_1)
      let th0_3 = @equal.ap_thm(@equal.ap_term(num_exp_const_v1(), b_sub_a_1), e1_tm)
      let inst_3 : (@kernel.Thm) -> @kernel.Thm raise = (x172 : @kernel.Thm) => @kernel.inst_rule(@list.List([(n2_tm, @misc_vars.n1_var_num()), (e2_tm, @misc_vars.e1_var_num()), (n1_tm, @misc_vars.n2_var_num()), (e1_tm, @misc_vars.e2_var_num()), (e2_sub_e1, @misc_vars.r_var_num())]), x172)
      let th1_sub_3 = inst_3(num_exp_sub1_p())
      let th1_le_3 = inst_3(num_exp_le1_p())
      let th2_sub_3 = @misc_functions.my_prove_hyp(e_sub, @misc_functions.my_prove_hyp(e_le, th1_sub_3))
      let th2_le_3 = @misc_functions.my_prove_hyp(e_sub, @misc_functions.my_prove_hyp(a_le_b_1, @misc_functions.my_prove_hyp(e_le, th1_le_3)))
      (@kernel.trans(th2_sub_3, th0_3), th2_le_3)
    }
  }
}

///|
/// NUM_EXP_DIV1'
fn step_51() -> Unit raise {
  let t177 = @simp.rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp())]))
  let t175 = @simp.pure_once_rewrite_rule(@list.List([@int.arith_rule(@term_syntax.parse_term("!((x : Num) == 0) == ((x == 0) == false)"))]))
  let t173 = @simp.pure_rewrite_rule(@list.List([@nums.numeral()]))
  num_exp_div1_p_c.set((fn(x176 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x174 : @kernel.Thm) -> @kernel.Thm raise {
      @bool.undisch_all(t173(x174))
    })(t175(x176))
  })(t177(@num_exp_theory.num_exp_div1())))
}

///|
let num_exp_div1_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_EXP_DIV1'")

///|
/// `NUM_EXP_DIV1'` (not in the signature of its module)
pub fn num_exp_div1_p() -> @kernel.Thm {
  num_exp_div1_p_c.get()
}

///|
/// NUM_EXP_DIV2'
fn step_52() -> Unit raise {
  let t182 = @simp.rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp())]))
  let t180 = @simp.pure_once_rewrite_rule(@list.List([@int.arith_rule(@term_syntax.parse_term("!((x : Num) == 0) == ((x == 0) == false)"))]))
  let t178 = @simp.pure_rewrite_rule(@list.List([@nums.numeral()]))
  num_exp_div2_p_c.set((fn(x181 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x179 : @kernel.Thm) -> @kernel.Thm raise {
      @bool.undisch_all(t178(x179))
    })(t180(x181))
  })(t182(@num_exp_theory.num_exp_div2())))
}

///|
let num_exp_div2_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_EXP_DIV2'")

///|
/// `NUM_EXP_DIV2'` (not in the signature of its module)
pub fn num_exp_div2_p() -> @kernel.Thm {
  num_exp_div2_p_c.get()
}

///|
/// `num_exp_div`
pub fn num_exp_div(x183 : @kernel.Term, x184 : @kernel.Term) -> @kernel.Thm raise {
  let tm1 = x183
  let tm2 = x184
  let (n1_tm, e1_tm) = @kernel.dest_comb(tm1)
  let n1_tm_1 = @kernel.rand(n1_tm)
  let (n2_tm, e2_tm) = @kernel.dest_comb(tm2)
  let n2_tm_1 = @kernel.rand(n2_tm)
  let (e_sub, e_le) = @arith_nat.raw_sub_and_le_hash_conv(e1_tm)(e2_tm)
  let inst : (@kernel.Thm) -> @kernel.Thm raise = (x185 : @kernel.Thm) => @kernel.inst_rule(@list.List([(n1_tm_1, @misc_vars.n1_var_num()), (e1_tm, @misc_vars.e1_var_num()), (n2_tm_1, @misc_vars.n2_var_num()), (e2_tm, @misc_vars.e2_var_num())]), x185)
  let n2_not_0 = @arith_nat.raw_eq0_hash_conv(n2_tm_1)
  if ((fn(x188 : @kernel.Term) -> String raise {
    (fn(x187 : @kernel.Term) -> String raise {
      (fn(x186 : (String, @kernel.HolType)) -> String raise {
        x186.0
      })(@kernel.dest_const(x187))
    })(@kernel.rand(x188))
  })((fn(x189 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x189)
  })(n2_not_0)) == "T") {
    raise Failure("num_exp_div: n2 = 0")
  } else {
    if (@kernel.rand(@kernel.concl(e_le)) == e1_tm) {
      let th0_p = inst(num_exp_div1_p())
      let th0 = @misc_functions.my_prove_hyp(n2_not_0, @misc_functions.my_prove_hyp(e_le, th0_p))
      let (ltm, rtm) = @kernel.dest_comb(@kernel.rand(@kernel.concl(th0)))
      let (div_tm, rtm2) = @kernel.dest_comb(ltm)
      let num_exp_tm = @kernel.rator(rtm2)
      let th1 = @equal.ap_thm(@equal.ap_term(div_tm, @equal.ap_term(num_exp_tm, e_sub)), rtm)
      let (ltm_1, rtm_1) = @kernel.dest_comb(@kernel.rand(@kernel.concl(th1)))
      let tm1_1 = @kernel.rand(ltm_1)
      let th2 = @equal.ap_thm(@equal.ap_term(div_tm, denormalize(tm1_1)), rtm_1)
      let th3 = @arith_nat.raw_div_hash_conv(@kernel.rand(@kernel.concl(th2)))
      let th = @kernel.trans(th0, @kernel.trans(th1, @kernel.trans(th2, th3)))
      @kernel.trans(th, @kernel.inst_rule(@list.List([(@kernel.rand(@kernel.concl(th)), @misc_vars.n_var_num())]), num_exp_0_p()))
    } else {
      let th0_p_1 = inst(num_exp_div2_p())
      let th0_1 = @misc_functions.my_prove_hyp(n2_not_0, @misc_functions.my_prove_hyp(e_le, th0_p_1))
      let (ltm_2, rtm_2) = @kernel.dest_comb(@kernel.rand(@kernel.concl(th0_1)))
      let num_exp_tm_1 = @kernel.rator(rtm_2)
      let th1_1 = @equal.ap_term(ltm_2, @equal.ap_term(num_exp_tm_1, e_sub))
      let (ltm_3, rtm_3) = @kernel.dest_comb(@kernel.rand(@kernel.concl(th1_1)))
      let th2_1 = @equal.ap_term(ltm_3, denormalize(rtm_3))
      let th3_1 = @arith_nat.raw_div_hash_conv(@kernel.rand(@kernel.concl(th2_1)))
      let th_1 = @kernel.trans(th0_1, @kernel.trans(th1_1, @kernel.trans(th2_1, th3_1)))
      @kernel.trans(th_1, @kernel.inst_rule(@list.List([(@kernel.rand(@kernel.concl(th_1)), @misc_vars.n_var_num())]), num_exp_0_p()))
    }
  }
}

///|
/// `num_exp_op_lo`
pub fn[TA, TB] num_exp_op_lo(x190 : Int64, x191 : (TB) -> ((TA) -> @kernel.Thm raise) raise, x192 : TB, x193 : TA) -> @kernel.Thm raise {
  let p = x190
  let op = x191
  let tm1 = x192
  let tm2 = x193
  let op_th = op(tm1)(tm2)
  let rtm = @kernel.rand(@kernel.concl(op_th))
  let lo_th = num_exp_lo(p, rtm)
  let ltm = @kernel.rator(@kernel.concl(lo_th))
  let th0 = @equal.ap_term(ltm, op_th)
  @kernel.eq_mp(@equal.sym(th0), lo_th)
}

///|
/// `num_exp_op_hi`
pub fn[TA, TB] num_exp_op_hi(x194 : Int64, x195 : (TB) -> ((TA) -> @kernel.Thm raise) raise, x196 : TB, x197 : TA) -> @kernel.Thm raise {
  let p = x194
  let op = x195
  let tm1 = x196
  let tm2 = x197
  let op_th = op(tm1)(tm2)
  let rtm = @kernel.rand(@kernel.concl(op_th))
  let hi_th = num_exp_hi(p, rtm)
  let tm = @kernel.rand(@kernel.concl(hi_th))
  let th0 = @equal.ap_thm(@equal.ap_term(@misc_vars.le_op_num(), op_th), tm)
  @kernel.eq_mp(@equal.sym(th0), hi_th)
}

///|
/// `num_exp_op_hi_lt`
pub fn[TA, TB] num_exp_op_hi_lt(x198 : Int64, x199 : (TB) -> ((TA) -> @kernel.Thm raise) raise, x200 : TB, x201 : TA) -> @kernel.Thm raise {
  let p = x198
  let op = x199
  let tm1 = x200
  let tm2 = x201
  let op_th = op(tm1)(tm2)
  let rtm = @kernel.rand(@kernel.concl(op_th))
  let hi_lt_th = num_exp_hi_lt(p, rtm)
  let tm = @kernel.rand(@kernel.concl(hi_lt_th))
  let th0 = @equal.ap_thm(@equal.ap_term(@misc_vars.lt_op_num(), op_th), tm)
  @kernel.eq_mp(@equal.sym(th0), hi_lt_th)
}

///|
/// mod_plus
fn step_53() -> Unit raise {
  mod_plus_c.set(@pair.new_definition(@term_syntax.parse_term("(mod_plus : (Bool, Bool) -> Bool)((s1 : Bool), (s2 : Bool)) == (!(s1 && s2) && (s1 || s2))")))
}

///|
let mod_plus_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("mod_plus")

///|
/// `mod_plus` (not in the signature of its module)
pub fn mod_plus() -> @kernel.Thm {
  mod_plus_c.get()
}

///|
/// FLOAT_LT_FF
fn step_54() -> Unit raise {
  let t204 = @simp.rewrite_tac(@list.List([@real.real_of_num_lt(), @arith.lt_nz(), @num_exp_theory.num_exp_eq_0()]))
  let t203 = @tactics.match_mp_tac(@real.real_lt_inv())
  let t202 = @tactics.match_mp_tac(@real.real_lt_rmul_eq())
  let t205 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@float_theory.float(), @equal.gsym(@real.real_of_num_lt()), @realax.real_mul_lid(), @realax.real_div()])), t202), t203), t204), @int.arith_tac)
  float_lt_ff_c.set(@tactics.prove(@term_syntax.parse_term("(float_num(false, (n1 : Num), (e1 : Num)) < float_num(false, (n2 : Num), (e2 : Num))) == (num_exp(n1, e1) < num_exp(n2, e2))"), t205))
}

///|
let float_lt_ff_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_LT_FF")

///|
/// `FLOAT_LT_FF` (not in the signature of its module)
pub fn float_lt_ff() -> @kernel.Thm {
  float_lt_ff_c.get()
}

///|
/// FLOAT_LT_TT
fn step_55() -> Unit raise {
  let t206 = @simp.rewrite_tac(@list.List([float_lt_ff()]))
  let t207 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@float_theory.float_neg_t(), @calc_rat.real_arith(@term_syntax.parse_term("(-(a : Real) < -(b : Real)) == (b < a)"))])), t206)
  float_lt_tt_c.set(@tactics.prove(@term_syntax.parse_term("(float_num(true, (n1 : Num), (e1 : Num)) < float_num(true, (n2 : Num), (e2 : Num))) == (num_exp(n2, e2) < num_exp(n1, e1))"), t207))
}

///|
let float_lt_tt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_LT_TT")

///|
/// `FLOAT_LT_TT` (not in the signature of its module)
pub fn float_lt_tt() -> @kernel.Thm {
  float_lt_tt_c.get()
}

///|
/// FLOAT_LT_FT
fn step_56() -> Unit raise {
  let t209 = @term_syntax.parse_term("(e1 : Num)")
  let t210 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n1 : Num)"), t209]), @float_theory.float_f_pos()))
  let t208 = @term_syntax.parse_term("(e2 : Num)")
  let t211 = @tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n2 : Num)"), t208]), @float_theory.float_t_neg())), t210), @calc_rat.real_arith_tac)
  float_lt_ft_c.set(@tactics.prove(@term_syntax.parse_term("(float_num(false, (n1 : Num), (e1 : Num)) < float_num(true, (n2 : Num), (e2 : Num))) == false"), t211))
}

///|
let float_lt_ft_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_LT_FT")

///|
/// `FLOAT_LT_FT` (not in the signature of its module)
pub fn float_lt_ft() -> @kernel.Thm {
  float_lt_ft_c.get()
}

///|
/// FLOAT_LT_TF_00
fn step_57() -> Unit raise {
  let t221 = @tactics.replicate_tac(2, @tactics.disch_then(fn(x219 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x219
    @simp.rewrite_tac(@list.List([th]))
  }))
  let t218 = @simp.rewrite_tac(@list.List([]))
  let t215 = @term_syntax.parse_term("(e2 : Num)")
  let t216 = @term_syntax.parse_term("0")
  let t217 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("false"), t216, t215]), @float_theory.float_eq_0()))
  let t213 = @term_syntax.parse_term("(e1 : Num)")
  let t214 = @term_syntax.parse_term("0")
  let t222 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("true"), t214, t213]), @float_theory.float_eq_0())), t217), t218), t221), @calc_rat.real_arith_tac)
  let t223 = (@term_syntax.parse_term("(float_num(true, 0, (e1 : Num)) < float_num(false, 0, (e2 : Num))) == false"), t222)
  let t224 = @simp.pure_rewrite_rule(@list.List([@nums.numeral()]))
  float_lt_tf_00_c.set(t224((fn(x212 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x212.0, x212.1)
  })(t223)))
}

///|
let float_lt_tf_00_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_LT_TF_00")

///|
/// `FLOAT_LT_TF_00` (not in the signature of its module)
pub fn float_lt_tf_00() -> @kernel.Thm {
  float_lt_tf_00_c.get()
}

///|
/// FLOAT_LT_TF_1
fn step_58() -> Unit raise {
  let t230 = @simp.asm_rewrite_tac(@list.List([@float_theory.float_t_neg(), @float_theory.float_eq_0()]))
  let t229 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("!((a : Real) == real_of_num(0)) && a <= real_of_num(0) → a < real_of_num(0)")))
  let t228 = @simp.rewrite_tac(@list.List([@float_theory.float_f_pos()]))
  let t231 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) < real_of_num(0) && real_of_num(0) <= (b : Real) → (a < b) == true")))), t228), t229), t230)
  let t232 = (@term_syntax.parse_term("((n1 : Num) == 0) == false → (float_num(true, n1, (e1 : Num)) < float_num(false, (n2 : Num), (e2 : Num))) == true"), t231)
  let t225 = @simp.pure_rewrite_rule(@list.List([@nums.numeral()]))
  float_lt_tf_1_c.set((fn(x226 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch_all(t225(x226))
  })((fn(x227 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x227.0, x227.1)
  })(t232)))
}

///|
let float_lt_tf_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_LT_TF_1")

///|
/// `FLOAT_LT_TF_1` (not in the signature of its module)
pub fn float_lt_tf_1() -> @kernel.Thm {
  float_lt_tf_1_c.get()
}

///|
/// FLOAT_LT_TF_2
fn step_59() -> Unit raise {
  let t238 = @simp.asm_rewrite_tac(@list.List([@float_theory.float_f_pos(), @float_theory.float_eq_0()]))
  let t237 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("!((a : Real) == real_of_num(0)) && real_of_num(0) <= a → real_of_num(0) < a")))
  let t236 = @simp.rewrite_tac(@list.List([@float_theory.float_t_neg()]))
  let t239 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= real_of_num(0) && real_of_num(0) < (b : Real) → (a < b) == true")))), t236), t237), t238)
  let t240 = (@term_syntax.parse_term("((n2 : Num) == 0) == false → (float_num(true, (n1 : Num), (e1 : Num)) < float_num(false, n2, (e2 : Num))) == true"), t239)
  let t233 = @simp.pure_rewrite_rule(@list.List([@nums.numeral()]))
  float_lt_tf_2_c.set((fn(x234 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch_all(t233(x234))
  })((fn(x235 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x235.0, x235.1)
  })(t240)))
}

///|
let float_lt_tf_2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_LT_TF_2")

///|
/// `FLOAT_LT_TF_2` (not in the signature of its module)
pub fn float_lt_tf_2() -> @kernel.Thm {
  float_lt_tf_2_c.get()
}

///|
/// FLOAT_F_LT_0
fn step_60() -> Unit raise {
  let t241 = @tactics.then_tac(@tactics.mp_tac(@bool.spec_all(@float_theory.float_f_pos())), @calc_rat.real_arith_tac)
  float_f_lt_0_c.set(@tactics.prove(@term_syntax.parse_term("(float_num(false, (n : Num), (e : Num)) < real_of_num(0)) == false"), t241))
}

///|
let float_f_lt_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_F_LT_0")

///|
/// `FLOAT_F_LT_0` (not in the signature of its module)
pub fn float_f_lt_0() -> @kernel.Thm {
  float_f_lt_0_c.get()
}

///|
/// FLOAT_T_LT_0
fn step_61() -> Unit raise {
  let t245 = @simp.rewrite_tac(@list.List([@float_theory.float_t_neg(), @float_theory.float_eq_0()]))
  let t246 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) < real_of_num(0)) == (a <= real_of_num(0) && !(a == real_of_num(0)))"))])), t245), @int.arith_tac)
  let t247 = (@term_syntax.parse_term("(float_num(true, (n : Num), (e : Num)) < real_of_num(0)) == (0 < n)"), t246)
  let t242 = @equal.rand_conv(@simp.rewrite_conv(@list.List([@nums.numeral()])))
  float_t_lt_0_c.set(((x243 : @kernel.Thm) => @equal.conv_rule(t242, x243))((fn(x244 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x244.0, x244.1)
  })(t247)))
}

///|
let float_t_lt_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_T_LT_0")

///|
/// `FLOAT_T_LT_0` (not in the signature of its module)
pub fn float_t_lt_0() -> @kernel.Thm {
  float_t_lt_0_c.get()
}

///|
/// FLOAT_F_GT_0
fn step_62() -> Unit raise {
  let t251 = @simp.rewrite_tac(@list.List([@float_theory.float_f_pos(), @float_theory.float_eq_0()]))
  let t252 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < (a : Real)) == (real_of_num(0) <= a && !(a == real_of_num(0)))"))])), t251), @int.arith_tac)
  let t253 = (@term_syntax.parse_term("(real_of_num(0) < float_num(false, (n : Num), (e : Num))) == (0 < n)"), t252)
  let t248 = @equal.rand_conv(@simp.rewrite_conv(@list.List([@nums.numeral()])))
  float_f_gt_0_c.set(((x249 : @kernel.Thm) => @equal.conv_rule(t248, x249))((fn(x250 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x250.0, x250.1)
  })(t253)))
}

///|
let float_f_gt_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_F_GT_0")

///|
/// `FLOAT_F_GT_0` (not in the signature of its module)
pub fn float_f_gt_0() -> @kernel.Thm {
  float_f_gt_0_c.get()
}

///|
/// FLOAT_T_GT_0
fn step_63() -> Unit raise {
  let t254 = @tactics.then_tac(@tactics.mp_tac(@bool.spec_all(@float_theory.float_t_neg())), @calc_rat.real_arith_tac)
  float_t_gt_0_c.set(@tactics.prove(@term_syntax.parse_term("(real_of_num(0) < float_num(true, (n : Num), (e : Num))) == false"), t254))
}

///|
let float_t_gt_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_T_GT_0")

///|
/// `FLOAT_T_GT_0` (not in the signature of its module)
pub fn float_t_gt_0() -> @kernel.Thm {
  float_t_gt_0_c.get()
}

///|
/// `float_lt0`
pub fn float_lt0(x255 : @kernel.Term) -> @kernel.Thm raise {
  let f1 = x255
  let (s, n_tm, e_tm) = dest_float(f1)
  let inst : (@kernel.Thm) -> @kernel.Thm raise = (x256 : @kernel.Thm) => @kernel.inst_rule(@list.List([(n_tm, @misc_vars.n_var_num()), (e_tm, @misc_vars.e_var_num())]), x256)
  if (s == "F") {
    inst(float_f_lt_0())
  } else {
    let gt_th = @arith_nat.raw_gt0_hash_conv(n_tm)
    @kernel.trans(inst(float_t_lt_0()), gt_th)
  }
}

///|
/// `float_gt0`
pub fn float_gt0(x257 : @kernel.Term) -> @kernel.Thm raise {
  let f1 = x257
  let (s, n_tm, e_tm) = dest_float(f1)
  let inst : (@kernel.Thm) -> @kernel.Thm raise = (x258 : @kernel.Thm) => @kernel.inst_rule(@list.List([(n_tm, @misc_vars.n_var_num()), (e_tm, @misc_vars.e_var_num())]), x258)
  if (s == "F") {
    let gt_th = @arith_nat.raw_gt0_hash_conv(n_tm)
    @kernel.trans(inst(float_f_gt_0()), gt_th)
  } else {
    inst(float_t_gt_0())
  }
}

///|
/// `float_lt`
pub fn float_lt(x259 : @kernel.Term, x260 : @kernel.Term) -> @kernel.Thm raise {
  let f1 = x259
  let f2 = x260
  let (s1, n1, e1) = dest_float(f1)
  let (s2, n2, e2) = dest_float(f2)
  let inst : (@kernel.Thm) -> @kernel.Thm raise = (x261 : @kernel.Thm) => @kernel.inst_rule(@list.List([(n1, @misc_vars.n1_var_num()), (e1, @misc_vars.e1_var_num()), (n2, @misc_vars.n2_var_num()), (e2, @misc_vars.e2_var_num())]), x261)
  if (s1 == "F") {
    if (s2 == "F") {
      let th0 = inst(float_lt_ff())
      let (ltm, tm2) = @kernel.dest_comb(@kernel.rand(@kernel.concl(th0)))
      let lt_th = num_exp_lt(@kernel.rand(ltm), tm2)
      @kernel.trans(th0, lt_th)
    } else {
      inst(float_lt_ft())
    }
  } else {
    if (s2 == "F") {
      if (@kernel.is_const(n1) && @kernel.is_const(n2)) {
        inst(float_lt_tf_00())
      } else {
        let n1_0 = @arith_nat.raw_eq0_hash_conv(n1)
        if ((fn(x264 : @kernel.Term) -> String raise {
          (fn(x263 : @kernel.Term) -> String raise {
            (fn(x262 : (String, @kernel.HolType)) -> String raise {
              x262.0
            })(@kernel.dest_const(x263))
          })(@kernel.rand(x264))
        })((fn(x265 : @kernel.Thm) -> @kernel.Term raise {
          @kernel.concl(x265)
        })(n1_0)) == "F") {
          @misc_functions.my_prove_hyp(n1_0, inst(float_lt_tf_1()))
        } else {
          let n2_0 = @arith_nat.raw_eq0_hash_conv(n2)
          if ((fn(x268 : @kernel.Term) -> String raise {
            (fn(x267 : @kernel.Term) -> String raise {
              (fn(x266 : (String, @kernel.HolType)) -> String raise {
                x266.0
              })(@kernel.dest_const(x267))
            })(@kernel.rand(x268))
          })((fn(x269 : @kernel.Thm) -> @kernel.Term raise {
            @kernel.concl(x269)
          })(n2_0)) == "F") {
            @misc_functions.my_prove_hyp(n2_0, inst(float_lt_tf_2()))
          } else {
            raise Failure("float_lt: D0 _0 exception")
          }
        }
      }
    } else {
      let th0_1 = inst(float_lt_tt())
      let (ltm_1, tm2_1) = @kernel.dest_comb(@kernel.rand(@kernel.concl(th0_1)))
      let lt_th_1 = num_exp_lt(@kernel.rand(ltm_1), tm2_1)
      @kernel.trans(th0_1, lt_th_1)
    }
  }
}

///|
/// FLOAT_LE_FF
fn step_64() -> Unit raise {
  let t272 = @simp.rewrite_tac(@list.List([@real.real_of_num_lt(), @arith.lt_nz(), @num_exp_theory.num_exp_eq_0()]))
  let t271 = @tactics.match_mp_tac(@real.real_lt_inv())
  let t270 = @tactics.match_mp_tac(@real.real_le_rmul_eq())
  let t273 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@float_theory.float(), @equal.gsym(@realax.real_of_num_le()), @realax.real_mul_lid(), @realax.real_div()])), t270), t271), t272), @int.arith_tac)
  float_le_ff_c.set(@tactics.prove(@term_syntax.parse_term("(float_num(false, (n1 : Num), (e1 : Num)) <= float_num(false, (n2 : Num), (e2 : Num))) == (num_exp(n1, e1) <= num_exp(n2, e2))"), t273))
}

///|
let float_le_ff_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_LE_FF")

///|
/// `FLOAT_LE_FF` (not in the signature of its module)
pub fn float_le_ff() -> @kernel.Thm {
  float_le_ff_c.get()
}

///|
/// FLOAT_LE_TT
fn step_65() -> Unit raise {
  let t274 = @simp.rewrite_tac(@list.List([float_le_ff()]))
  let t275 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@float_theory.float_neg_t(), @calc_rat.real_arith(@term_syntax.parse_term("(-(a : Real) <= -(b : Real)) == (b <= a)"))])), t274)
  float_le_tt_c.set(@tactics.prove(@term_syntax.parse_term("(float_num(true, (n1 : Num), (e1 : Num)) <= float_num(true, (n2 : Num), (e2 : Num))) == (num_exp(n2, e2) <= num_exp(n1, e1))"), t275))
}

///|
let float_le_tt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_LE_TT")

///|
/// `FLOAT_LE_TT` (not in the signature of its module)
pub fn float_le_tt() -> @kernel.Thm {
  float_le_tt_c.get()
}

///|
/// FLOAT_LE_TF
fn step_66() -> Unit raise {
  let t277 = @term_syntax.parse_term("(e2 : Num)")
  let t278 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n2 : Num)"), t277]), @float_theory.float_f_pos()))
  let t276 = @term_syntax.parse_term("(e1 : Num)")
  let t279 = @tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n1 : Num)"), t276]), @float_theory.float_t_neg())), t278), @calc_rat.real_arith_tac)
  float_le_tf_c.set(@tactics.prove(@term_syntax.parse_term("(float_num(true, (n1 : Num), (e1 : Num)) <= float_num(false, (n2 : Num), (e2 : Num))) == true"), t279))
}

///|
let float_le_tf_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_LE_TF")

///|
/// `FLOAT_LE_TF` (not in the signature of its module)
pub fn float_le_tf() -> @kernel.Thm {
  float_le_tf_c.get()
}

///|
/// FLOAT_LE_FT
fn step_67() -> Unit raise {
  let t291 = @simp.rewrite_tac(@list.List([@float_theory.float(), num_exp_n0(), @realax.real_div(), @calc_int.real_mul_lzero(), @calc_int.real_mul_rzero()]))
  let t292 = @tactics.then_tac(@tactics.disch_then(fn(x289 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x289
    @simp.rewrite_tac(@list.List([th]))
  }), t291)
  let t288 = @simp.rewrite_tac(@list.List([@float_theory.float_eq_0()]))
  let t286 = @simp.asm_rewrite_tac(@list.List([]))
  let t284 = @term_syntax.parse_term("(e1 : Num)")
  let t285 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n1 : Num)"), t284]), @float_theory.float_f_pos()))
  let t283 = @term_syntax.parse_term("(e2 : Num)")
  let t287 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n2 : Num)"), t283]), @float_theory.float_t_neg())), t285), t286), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t293 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.disch_tac, @tactics.subgoal_then(@term_syntax.parse_term("float_num(false, (n1 : Num), (e1 : Num)) == real_of_num(0) && float_num(true, (n2 : Num), (e2 : Num)) == real_of_num(0)"), fn(x280 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s281 = @tactics.mp_tac(x280)
    fn(x282 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s281(x282)
    }
  })), t287), t288), t292])
  let t294 = @tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realarith.real_le_lt(), float_lt_ft()])), @tactics.eq_tac), t293)
  float_le_ft_c.set(@tactics.prove(@term_syntax.parse_term("(float_num(false, (n1 : Num), (e1 : Num)) <= float_num(true, (n2 : Num), (e2 : Num))) == (n1 == 0 && n2 == 0)"), t294))
}

///|
let float_le_ft_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_LE_FT")

///|
/// `FLOAT_LE_FT` (not in the signature of its module)
pub fn float_le_ft() -> @kernel.Thm {
  float_le_ft_c.get()
}

///|
/// FLOAT_LE_FT_00
fn step_68() -> Unit raise {
  let t296 = @simp.rewrite_tac(@list.List([float_le_ft()]))
  let t297 = (@term_syntax.parse_term("(float_num(false, 0, (e1 : Num)) <= float_num(true, 0, (e2 : Num))) == true"), t296)
  let t298 = @simp.pure_rewrite_rule(@list.List([@nums.numeral()]))
  float_le_ft_00_c.set(t298((fn(x295 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x295.0, x295.1)
  })(t297)))
}

///|
let float_le_ft_00_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_LE_FT_00")

///|
/// `FLOAT_LE_FT_00` (not in the signature of its module)
pub fn float_le_ft_00() -> @kernel.Thm {
  float_le_ft_00_c.get()
}

///|
/// FLOAT_LE_FT_1
fn step_69() -> Unit raise {
  let t302 = @tactics.then_tac(@tactics.disch_tac, @simp.asm_rewrite_tac(@list.List([float_le_ft()])))
  let t303 = (@term_syntax.parse_term("((n1 : Num) == 0) == false → (float_num(false, n1, (e1 : Num)) <= float_num(true, (n2 : Num), (e2 : Num))) == false"), t302)
  let t299 = @simp.pure_rewrite_rule(@list.List([@nums.numeral()]))
  float_le_ft_1_c.set((fn(x300 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch_all(t299(x300))
  })((fn(x301 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x301.0, x301.1)
  })(t303)))
}

///|
let float_le_ft_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_LE_FT_1")

///|
/// `FLOAT_LE_FT_1` (not in the signature of its module)
pub fn float_le_ft_1() -> @kernel.Thm {
  float_le_ft_1_c.get()
}

///|
/// FLOAT_LE_FT_2
fn step_70() -> Unit raise {
  let t307 = @tactics.then_tac(@tactics.disch_tac, @simp.asm_rewrite_tac(@list.List([float_le_ft()])))
  let t308 = (@term_syntax.parse_term("((n2 : Num) == 0) == false → (float_num(false, (n1 : Num), (e1 : Num)) <= float_num(true, n2, (e2 : Num))) == false"), t307)
  let t304 = @simp.pure_rewrite_rule(@list.List([@nums.numeral()]))
  float_le_ft_2_c.set((fn(x305 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch_all(t304(x305))
  })((fn(x306 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x306.0, x306.1)
  })(t308)))
}

///|
let float_le_ft_2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_LE_FT_2")

///|
/// `FLOAT_LE_FT_2` (not in the signature of its module)
pub fn float_le_ft_2() -> @kernel.Thm {
  float_le_ft_2_c.get()
}

///|
/// FLOAT_F_LE_0
fn step_71() -> Unit raise {
  let t312 = @tactics.mp_tac(@bool.spec_all(@float_theory.float_f_pos()))
  let t313 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@bool.spec(@term_syntax.parse_term("false"), @float_theory.float_eq_0()))])), t312), @calc_rat.real_arith_tac)
  let t314 = (@term_syntax.parse_term("(float_num(false, (n : Num), (e : Num)) <= real_of_num(0)) == (n == 0)"), t313)
  let t309 = @equal.rand_conv(@simp.rewrite_conv(@list.List([@nums.numeral()])))
  float_f_le_0_c.set(((x310 : @kernel.Thm) => @equal.conv_rule(t309, x310))((fn(x311 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x311.0, x311.1)
  })(t314)))
}

///|
let float_f_le_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_F_LE_0")

///|
/// `FLOAT_F_LE_0` (not in the signature of its module)
pub fn float_f_le_0() -> @kernel.Thm {
  float_f_le_0_c.get()
}

///|
/// FLOAT_T_LE_0
fn step_72() -> Unit raise {
  let t315 = @simp.rewrite_tac(@list.List([@float_theory.float_t_neg()]))
  float_t_le_0_c.set(@tactics.prove(@term_syntax.parse_term("(float_num(true, (n : Num), (e : Num)) <= real_of_num(0)) == true"), t315))
}

///|
let float_t_le_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_T_LE_0")

///|
/// `FLOAT_T_LE_0` (not in the signature of its module)
pub fn float_t_le_0() -> @kernel.Thm {
  float_t_le_0_c.get()
}

///|
/// FLOAT_F_GE_0
fn step_73() -> Unit raise {
  let t316 = @simp.rewrite_tac(@list.List([@float_theory.float_f_pos()]))
  float_f_ge_0_c.set(@tactics.prove(@term_syntax.parse_term("(real_of_num(0) <= float_num(false, (n : Num), (e : Num))) == true"), t316))
}

///|
let float_f_ge_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_F_GE_0")

///|
/// `FLOAT_F_GE_0` (not in the signature of its module)
pub fn float_f_ge_0() -> @kernel.Thm {
  float_f_ge_0_c.get()
}

///|
/// FLOAT_T_GE_0
fn step_74() -> Unit raise {
  let t320 = @tactics.mp_tac(@bool.spec_all(@float_theory.float_t_neg()))
  let t321 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@bool.spec(@term_syntax.parse_term("true"), @float_theory.float_eq_0()))])), t320), @calc_rat.real_arith_tac)
  let t322 = (@term_syntax.parse_term("(real_of_num(0) <= float_num(true, (n : Num), (e : Num))) == (n == 0)"), t321)
  let t317 = @equal.rand_conv(@simp.rewrite_conv(@list.List([@nums.numeral()])))
  float_t_ge_0_c.set(((x318 : @kernel.Thm) => @equal.conv_rule(t317, x318))((fn(x319 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x319.0, x319.1)
  })(t322)))
}

///|
let float_t_ge_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_T_GE_0")

///|
/// `FLOAT_T_GE_0` (not in the signature of its module)
pub fn float_t_ge_0() -> @kernel.Thm {
  float_t_ge_0_c.get()
}

///|
/// `float_le0`
pub fn float_le0(x323 : @kernel.Term) -> @kernel.Thm raise {
  let f1 = x323
  let (s, n_tm, e_tm) = dest_float(f1)
  let inst : (@kernel.Thm) -> @kernel.Thm raise = (x324 : @kernel.Thm) => @kernel.inst_rule(@list.List([(n_tm, @misc_vars.n_var_num()), (e_tm, @misc_vars.e_var_num())]), x324)
  if (s == "T") {
    inst(float_t_le_0())
  } else {
    let eq_th = @arith_nat.raw_eq0_hash_conv(n_tm)
    @kernel.trans(inst(float_f_le_0()), eq_th)
  }
}

///|
/// `float_ge0`
pub fn float_ge0(x325 : @kernel.Term) -> @kernel.Thm raise {
  let f1 = x325
  let (s, n_tm, e_tm) = dest_float(f1)
  let inst : (@kernel.Thm) -> @kernel.Thm raise = (x326 : @kernel.Thm) => @kernel.inst_rule(@list.List([(n_tm, @misc_vars.n_var_num()), (e_tm, @misc_vars.e_var_num())]), x326)
  if (s == "T") {
    let eq_th = @arith_nat.raw_eq0_hash_conv(n_tm)
    @kernel.trans(inst(float_t_ge_0()), eq_th)
  } else {
    inst(float_f_ge_0())
  }
}

///|
/// `float_le`
pub fn float_le(x327 : @kernel.Term, x328 : @kernel.Term) -> @kernel.Thm raise {
  let f1 = x327
  let f2 = x328
  let (s1, n1, e1) = dest_float(f1)
  let (s2, n2, e2) = dest_float(f2)
  let inst : (@kernel.Thm) -> @kernel.Thm raise = (x329 : @kernel.Thm) => @kernel.inst_rule(@list.List([(n1, @misc_vars.n1_var_num()), (e1, @misc_vars.e1_var_num()), (n2, @misc_vars.n2_var_num()), (e2, @misc_vars.e2_var_num())]), x329)
  if (s2 == "F") {
    if (s1 == "F") {
      let th0 = inst(float_le_ff())
      let (ltm, tm2) = @kernel.dest_comb(@kernel.rand(@kernel.concl(th0)))
      let le_th = num_exp_le(@kernel.rand(ltm), tm2)
      @kernel.trans(th0, le_th)
    } else {
      inst(float_le_tf())
    }
  } else {
    if (s1 == "F") {
      if (@kernel.is_const(n1) && @kernel.is_const(n2)) {
        inst(float_le_ft_00())
      } else {
        let n1_0 = @arith_nat.raw_eq0_hash_conv(n1)
        if ((fn(x332 : @kernel.Term) -> String raise {
          (fn(x331 : @kernel.Term) -> String raise {
            (fn(x330 : (String, @kernel.HolType)) -> String raise {
              x330.0
            })(@kernel.dest_const(x331))
          })(@kernel.rand(x332))
        })((fn(x333 : @kernel.Thm) -> @kernel.Term raise {
          @kernel.concl(x333)
        })(n1_0)) == "F") {
          @misc_functions.my_prove_hyp(n1_0, inst(float_le_ft_1()))
        } else {
          let n2_0 = @arith_nat.raw_eq0_hash_conv(n2)
          if ((fn(x336 : @kernel.Term) -> String raise {
            (fn(x335 : @kernel.Term) -> String raise {
              (fn(x334 : (String, @kernel.HolType)) -> String raise {
                x334.0
              })(@kernel.dest_const(x335))
            })(@kernel.rand(x336))
          })((fn(x337 : @kernel.Thm) -> @kernel.Term raise {
            @kernel.concl(x337)
          })(n2_0)) == "F") {
            @misc_functions.my_prove_hyp(n2_0, inst(float_le_ft_2()))
          } else {
            raise Failure("float_lt: D0 _0 exception")
          }
        }
      }
    } else {
      let th0_1 = inst(float_le_tt())
      let (ltm_1, tm2_1) = @kernel.dest_comb(@kernel.rand(@kernel.concl(th0_1)))
      let le_th_1 = num_exp_le(@kernel.rand(ltm_1), tm2_1)
      @kernel.trans(th0_1, le_th_1)
    }
  }
}

///|
/// FLOAT_MIN_1
fn step_75() -> Unit raise {
  let t339 = (@term_syntax.parse_term("((f1 : Real) <= (f2 : Real)) == true → min(f1, f2) == f1"), @calc_rat.real_arith_tac)
  float_min_1_c.set(@bool.undisch_all((fn(x338 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x338.0, x338.1)
  })(t339)))
}

///|
let float_min_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_MIN_1")

///|
/// `FLOAT_MIN_1` (not in the signature of its module)
pub fn float_min_1() -> @kernel.Thm {
  float_min_1_c.get()
}

///|
/// FLOAT_MIN_2
fn step_76() -> Unit raise {
  let t341 = (@term_syntax.parse_term("((f1 : Real) <= (f2 : Real)) == false → min(f1, f2) == f2"), @calc_rat.real_arith_tac)
  float_min_2_c.set(@bool.undisch_all((fn(x340 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x340.0, x340.1)
  })(t341)))
}

///|
let float_min_2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_MIN_2")

///|
/// `FLOAT_MIN_2` (not in the signature of its module)
pub fn float_min_2() -> @kernel.Thm {
  float_min_2_c.get()
}

///|
/// FLOAT_MAX_1
fn step_77() -> Unit raise {
  let t343 = (@term_syntax.parse_term("((f1 : Real) <= (f2 : Real)) == true → max(f1, f2) == f2"), @calc_rat.real_arith_tac)
  float_max_1_c.set(@bool.undisch_all((fn(x342 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x342.0, x342.1)
  })(t343)))
}

///|
let float_max_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_MAX_1")

///|
/// `FLOAT_MAX_1` (not in the signature of its module)
pub fn float_max_1() -> @kernel.Thm {
  float_max_1_c.get()
}

///|
/// FLOAT_MAX_2
fn step_78() -> Unit raise {
  let t345 = (@term_syntax.parse_term("((f1 : Real) <= (f2 : Real)) == false → max(f1, f2) == f1"), @calc_rat.real_arith_tac)
  float_max_2_c.set(@bool.undisch_all((fn(x344 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x344.0, x344.1)
  })(t345)))
}

///|
let float_max_2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_MAX_2")

///|
/// `FLOAT_MAX_2` (not in the signature of its module)
pub fn float_max_2() -> @kernel.Thm {
  float_max_2_c.get()
}

///|
/// `float_min`
pub fn float_min(x346 : @kernel.Term, x347 : @kernel.Term) -> @kernel.Thm raise {
  let f1 = x346
  let f2 = x347
  let inst : (@kernel.Thm) -> @kernel.Thm raise = (x348 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1, @misc_vars.f1_var_real()), (f2, @misc_vars.f2_var_real())]), x348)
  let le_th = float_le(f1, f2)
  let th0 = if ((fn(x351 : @kernel.Term) -> String raise {
    (fn(x350 : @kernel.Term) -> String raise {
      (fn(x349 : (String, @kernel.HolType)) -> String raise {
        x349.0
      })(@kernel.dest_const(x350))
    })(@kernel.rand(x351))
  })((fn(x352 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x352)
  })(le_th)) == "T") {
    inst(float_min_1())
  } else {
    inst(float_min_2())
  }
  @misc_functions.my_prove_hyp(le_th, th0)
}

///|
/// `float_max`
pub fn float_max(x353 : @kernel.Term, x354 : @kernel.Term) -> @kernel.Thm raise {
  let f1 = x353
  let f2 = x354
  let inst : (@kernel.Thm) -> @kernel.Thm raise = (x355 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1, @misc_vars.f1_var_real()), (f2, @misc_vars.f2_var_real())]), x355)
  let le_th = float_le(f1, f2)
  let th0 = if ((fn(x358 : @kernel.Term) -> String raise {
    (fn(x357 : @kernel.Term) -> String raise {
      (fn(x356 : (String, @kernel.HolType)) -> String raise {
        x356.0
      })(@kernel.dest_const(x357))
    })(@kernel.rand(x358))
  })((fn(x359 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x359)
  })(le_th)) == "T") {
    inst(float_max_1())
  } else {
    inst(float_max_2())
  }
  @misc_functions.my_prove_hyp(le_th, th0)
}

///|
/// `float_min_max`
pub fn float_min_max(x360 : @kernel.Term, x361 : @kernel.Term) -> ((@kernel.Thm, @kernel.Thm)) raise {
  let f1 = x360
  let f2 = x361
  let inst : (@kernel.Thm) -> @kernel.Thm raise = (x362 : @kernel.Thm) => @kernel.inst_rule(@list.List([(f1, @misc_vars.f1_var_real()), (f2, @misc_vars.f2_var_real())]), x362)
  let le_th = float_le(f1, f2)
  let (th_min, th_max) = if ((fn(x365 : @kernel.Term) -> String raise {
    (fn(x364 : @kernel.Term) -> String raise {
      (fn(x363 : (String, @kernel.HolType)) -> String raise {
        x363.0
      })(@kernel.dest_const(x364))
    })(@kernel.rand(x365))
  })((fn(x366 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x366)
  })(le_th)) == "T") {
    let t367 = inst(float_max_1())
    (inst(float_min_1()), t367)
  } else {
    let t368 = inst(float_max_2())
    (inst(float_min_2()), t368)
  }
  let t369 = @misc_functions.my_prove_hyp(le_th, th_max)
  (@misc_functions.my_prove_hyp(le_th, th_min), t369)
}

///|
/// FLOAT_MUL
fn step_79() -> Unit raise {
  let t392 = @simp.asm_rewrite_tac(@list.List([@realax.real_of_num_mul()]))
  let t391 = @simp.rewrite_tac(@list.List([@realax.real_mul_assoc()]))
  let t390 = @tactics.disch_then(fn(x388 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x388
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t387 = @simp.asm_rewrite_tac(@list.List([]))
  let t384 = @term_syntax.parse_term("min_exp")
  let t385 = @term_syntax.parse_term("(e : Num)")
  let t386 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num)"), t385, t384]), @num_exp_theory.num_exp_sub_lemma()))
  let t383 = @simp.rewrite_tac(@list.List([@real.real_eq_mul_lcancel()]))
  let t382 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_mul_assoc())]))
  let t381 = @simp.rewrite_tac(@list.List([@realax.real_div()]))
  let t380 = @tactics.disch_then(fn(x378 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x378
    @simp.rewrite_tac(@list.List([th]))
  })
  let t376 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("-real_of_num(1) * -real_of_num(1) == real_of_num(1)")), @realax.real_mul_lid(), @realarith.real_mul_rid()]))
  let t377 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([mod_plus()])), @class.cond_cases_tac), @class.cond_cases_tac), t376), @tactics.all_tac])
  let t375 = @tactics.subgoal_then(@term_syntax.parse_term("(if (s1 : Bool) { -real_of_num(1) } else { real_of_num(1) }) * (if (s2 : Bool) { -real_of_num(1) } else { real_of_num(1) }) == (if mod_plus(s1, s2) { -real_of_num(1) } else { real_of_num(1) })"), fn(x372 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s373 = @tactics.mp_tac(x372)
    fn(x374 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s373(x374)
    }
  })
  let t371 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * ((b : Real) / (c : Real)) * ((d : Real) * ((e : Real) / (f : Real))) == a * d * (b * e / c / f)"))]))
  let t370 = @simp.rewrite_tac(@list.List([@float_theory.float()]))
  let t393 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t370), t371), t375), t377), t380), t381), t382), t383), @tactics.disj2_tac), t386), t387), t390), t391), t392)
  float_mul_c.set(@tactics.prove(@term_syntax.parse_term("∀ s1 : Bool, ∀ s2 : Bool, min_exp <= (e : Num) && num_exp((n1 : Num), (e1 : Num)) * num_exp((n2 : Num), (e2 : Num)) == num_exp((n : Num), e) → float_num(s1, n1, e1) * float_num(s2, n2, e2) == float_num(mod_plus(s1, s2), n, e - min_exp)"), t393))
}

///|
let float_mul_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_MUL")

///|
/// `FLOAT_MUL` (not in the signature of its module)
pub fn float_mul() -> @kernel.Thm {
  float_mul_c.get()
}

///|
/// FLOAT_MUL_FF
fn step_80() -> Unit raise {
  let t394 = @simp.simp_tac(@list.List([float_mul(), mod_plus()]))
  float_mul_ff_c.set(@tactics.prove(@term_syntax.parse_term("min_exp <= (e : Num) && e - min_exp == (r : Num) && num_exp((n1 : Num), (e1 : Num)) * num_exp((n2 : Num), (e2 : Num)) == num_exp((n : Num), e) → float_num(false, n1, e1) * float_num(false, n2, e2) == float_num(false, n, r)"), t394))
}

///|
let float_mul_ff_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_MUL_FF")

///|
/// `FLOAT_MUL_FF` (not in the signature of its module)
pub fn float_mul_ff() -> @kernel.Thm {
  float_mul_ff_c.get()
}

///|
/// FLOAT_MUL_FT
fn step_81() -> Unit raise {
  let t395 = @simp.simp_tac(@list.List([float_mul(), mod_plus()]))
  float_mul_ft_c.set(@tactics.prove(@term_syntax.parse_term("min_exp <= (e : Num) && e - min_exp == (r : Num) && num_exp((n1 : Num), (e1 : Num)) * num_exp((n2 : Num), (e2 : Num)) == num_exp((n : Num), e) → float_num(false, n1, e1) * float_num(true, n2, e2) == float_num(true, n, r)"), t395))
}

///|
let float_mul_ft_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_MUL_FT")

///|
/// `FLOAT_MUL_FT` (not in the signature of its module)
pub fn float_mul_ft() -> @kernel.Thm {
  float_mul_ft_c.get()
}

///|
/// FLOAT_MUL_TF
fn step_82() -> Unit raise {
  let t396 = @simp.simp_tac(@list.List([float_mul(), mod_plus()]))
  float_mul_tf_c.set(@tactics.prove(@term_syntax.parse_term("min_exp <= (e : Num) && e - min_exp == (r : Num) && num_exp((n1 : Num), (e1 : Num)) * num_exp((n2 : Num), (e2 : Num)) == num_exp((n : Num), e) → float_num(true, n1, e1) * float_num(false, n2, e2) == float_num(true, n, r)"), t396))
}

///|
let float_mul_tf_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_MUL_TF")

///|
/// `FLOAT_MUL_TF` (not in the signature of its module)
pub fn float_mul_tf() -> @kernel.Thm {
  float_mul_tf_c.get()
}

///|
/// FLOAT_MUL_TT
fn step_83() -> Unit raise {
  let t397 = @simp.simp_tac(@list.List([float_mul(), mod_plus()]))
  float_mul_tt_c.set(@tactics.prove(@term_syntax.parse_term("min_exp <= (e : Num) && e - min_exp == (r : Num) && num_exp((n1 : Num), (e1 : Num)) * num_exp((n2 : Num), (e2 : Num)) == num_exp((n : Num), e) → float_num(true, n1, e1) * float_num(true, n2, e2) == float_num(false, n, r)"), t397))
}

///|
let float_mul_tt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_MUL_TT")

///|
/// `FLOAT_MUL_TT` (not in the signature of its module)
pub fn float_mul_tt() -> @kernel.Thm {
  float_mul_tt_c.get()
}

///|
let float_mul_0x_hi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_MUL_0x_hi")

///|
/// `FLOAT_MUL_0x_hi` (not in the signature of its module)
pub fn float_mul_0x_hi() -> @kernel.Thm {
  float_mul_0x_hi_c.get()
}

///|
let float_mul_0x_lo_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_MUL_0x_lo")

///|
/// `FLOAT_MUL_0x_lo` (not in the signature of its module)
pub fn float_mul_0x_lo() -> @kernel.Thm {
  float_mul_0x_lo_c.get()
}

///|
let float_mul_x0_hi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_MUL_x0_hi")

///|
/// `FLOAT_MUL_x0_hi` (not in the signature of its module)
pub fn float_mul_x0_hi() -> @kernel.Thm {
  float_mul_x0_hi_c.get()
}

///|
let float_mul_x0_lo_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_MUL_x0_lo")

///|
/// `FLOAT_MUL_x0_lo` (not in the signature of its module)
pub fn float_mul_x0_lo() -> @kernel.Thm {
  float_mul_x0_lo_c.get()
}

///|
/// FLOAT_MUL_0x_hi, FLOAT_MUL_0x_lo, FLOAT_MUL_x0_hi, FLOAT_MUL_x0_lo
fn step_84() -> Unit raise {
  let mul_0x_hi = @term_syntax.parse_term("((n1 : Num) == 0) == true → float_num((s1 : Bool), n1, (e1 : Num)) * (f2 : Real) <= float_num(false, 0, min_exp)")
  let mul_0x_lo = @term_syntax.parse_term("((n1 : Num) == 0) == true → float_num(false, 0, min_exp) <= float_num((s1 : Bool), n1, (e1 : Num)) * (f2 : Real)")
  let mul_x0_hi = @term_syntax.parse_term("((n2 : Num) == 0) == true → (f1 : Real) * float_num((s2 : Bool), n2, (e2 : Num)) <= float_num(false, 0, min_exp)")
  let mul_x0_lo = @term_syntax.parse_term("((n2 : Num) == 0) == true → float_num(false, 0, min_exp) <= (f1 : Real) * float_num((s2 : Bool), n2, (e2 : Num))")
  let t399 = @simp.simp_tac(@list.List([@calc_int.real_mul_lzero(), @calc_int.real_mul_rzero(), @realax.real_le_refl()]))
  let t398 = @term_syntax.parse_term("0")
  let proof : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise = @tactics.then_tac(@tactics.mp_tac(@bool.gen_all(@bool.specl(@list.List([@term_syntax.parse_term("(s : Bool)"), t398]), @float_theory.float_eq_0()))), t399)
  let t400 = @tactics.prove(mul_x0_lo, proof)
  let t401 = @tactics.prove(mul_x0_hi, proof)
  let t402 = @tactics.prove(mul_0x_lo, proof)
  let (float_mul_0x_hi, float_mul_0x_lo, float_mul_x0_hi, float_mul_x0_lo) = (@tactics.prove(mul_0x_hi, proof), t402, t401, t400)
  float_mul_0x_hi_c.set(float_mul_0x_hi)
  float_mul_0x_lo_c.set(float_mul_0x_lo)
  float_mul_x0_hi_c.set(float_mul_x0_hi)
  float_mul_x0_lo_c.set(float_mul_x0_lo)
}

///|
let float_mul_ff_hi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_MUL_FF_hi")

///|
/// `FLOAT_MUL_FF_hi` (not in the signature of its module)
pub fn float_mul_ff_hi() -> @kernel.Thm {
  float_mul_ff_hi_c.get()
}

///|
let float_mul_ff_lo_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_MUL_FF_lo")

///|
/// `FLOAT_MUL_FF_lo` (not in the signature of its module)
pub fn float_mul_ff_lo() -> @kernel.Thm {
  float_mul_ff_lo_c.get()
}

///|
/// FLOAT_MUL_FF_hi, FLOAT_MUL_FF_lo
fn step_85() -> Unit raise {
  let ff_hi = @term_syntax.parse_term("min_exp <= (e : Num) && e - min_exp == (r : Num) && num_exp((n1 : Num), (e1 : Num)) * num_exp((n2 : Num), (e2 : Num)) <= num_exp((n : Num), e) → float_num(false, n1, e1) * float_num(false, n2, e2) <= float_num(false, n, r)")
  let ff_lo = @term_syntax.parse_term("min_exp <= (e : Num) && e - min_exp == (r : Num) && num_exp((n : Num), e) <= num_exp((n1 : Num), (e1 : Num)) * num_exp((n2 : Num), (e2 : Num)) → float_num(false, n, r) <= float_num(false, n1, e1) * float_num(false, n2, e2)")
  let t429 = @simp.asm_rewrite_tac(@list.List([@real.real_le_inv_eq(), @realarith.real_pos()]))
  let t428 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t427 = @tactics.disch_then(fn(x425 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x425
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t424 = @simp.asm_rewrite_tac(@list.List([]))
  let t421 = @term_syntax.parse_term("min_exp")
  let t422 = @term_syntax.parse_term("(e : Num)")
  let t423 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num)"), t422, t421]), @num_exp_theory.num_exp_sub_lemma()))
  let t420 = @simp.rewrite_tac(@list.List([@real.real_le_inv_eq(), @realarith.real_pos()]))
  let t419 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t418 = @simp.rewrite_tac(@list.List([@realax.real_mul_assoc()]))
  let t417 = @simp.rewrite_tac(@list.List([@realax.real_div()]))
  let t416 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) / (b : Real) * ((c : Real) / (d : Real)) == a * c / b / d"))]))
  let t415 = @simp.asm_rewrite_tac(@list.List([@float_theory.float(), @realax.real_mul_lid()]))
  let t412 = @term_syntax.parse_term("(y : Real) == real_of_num(num_exp((n2 : Num), (e2 : Num)))")
  let t413 = @term_syntax.parse_term("(x : Real) == real_of_num(num_exp((n1 : Num), (e1 : Num)))")
  let t414 = @tactics.map_every(@simp.abbrev_tac, @list.List([@term_syntax.parse_term("(z : Real) == real_of_num(num_exp((n : Num), (e : Num)))"), t413, t412]))
  let t410 = @equal.gsym(@realax.real_of_num_mul())
  let t411 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_le()), t410]))
  let t409 = @tactics.pop_assum(fn(x407 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x407
    @simp.rewrite_tac(@list.List([@equal.sym(th)]))
  })
  let t406 = @tactics.pop_assum(fn(x403 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s404 = @tactics.mp_tac(x403)
    fn(x405 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s404(x405)
    }
  })
  let proof : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t406), t409), t411), @tactics.disch_tac), t414), t415), t416), t417), t418), t419), t420), t423), t424), t427), t428), t429)
  let t430 = @tactics.prove(ff_lo, proof)
  let (float_mul_ff_hi, float_mul_ff_lo) = (@tactics.prove(ff_hi, proof), t430)
  float_mul_ff_hi_c.set(float_mul_ff_hi)
  float_mul_ff_lo_c.set(float_mul_ff_lo)
}

///|
let float_mul_tt_hi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_MUL_TT_hi")

///|
/// `FLOAT_MUL_TT_hi` (not in the signature of its module)
pub fn float_mul_tt_hi() -> @kernel.Thm {
  float_mul_tt_hi_c.get()
}

///|
let float_mul_tt_lo_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_MUL_TT_lo")

///|
/// `FLOAT_MUL_TT_lo` (not in the signature of its module)
pub fn float_mul_tt_lo() -> @kernel.Thm {
  float_mul_tt_lo_c.get()
}

///|
/// FLOAT_MUL_TT_hi, FLOAT_MUL_TT_lo
fn step_86() -> Unit raise {
  let tt_hi = @term_syntax.parse_term("min_exp <= (e : Num) && e - min_exp == (r : Num) && num_exp((n1 : Num), (e1 : Num)) * num_exp((n2 : Num), (e2 : Num)) <= num_exp((n : Num), e) → float_num(true, n1, e1) * float_num(true, n2, e2) <= float_num(false, n, r)")
  let tt_lo = @term_syntax.parse_term("min_exp <= (e : Num) && e - min_exp == (r : Num) && num_exp((n : Num), e) <= num_exp((n1 : Num), (e1 : Num)) * num_exp((n2 : Num), (e2 : Num)) → float_num(false, n, r) <= float_num(true, n1, e1) * float_num(true, n2, e2)")
  let t432 = @simp.rewrite_tac(@list.List([float_mul_ff_hi(), float_mul_ff_lo()]))
  let t431 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("-(a : Real) * -(b : Real) == a * b"))]))
  let proof : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@float_theory.float_neg_t()])), t431), t432)
  let t433 = @tactics.prove(tt_lo, proof)
  let (float_mul_tt_hi, float_mul_tt_lo) = (@tactics.prove(tt_hi, proof), t433)
  float_mul_tt_hi_c.set(float_mul_tt_hi)
  float_mul_tt_lo_c.set(float_mul_tt_lo)
}

///|
let float_mul_ft_hi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_MUL_FT_hi")

///|
/// `FLOAT_MUL_FT_hi` (not in the signature of its module)
pub fn float_mul_ft_hi() -> @kernel.Thm {
  float_mul_ft_hi_c.get()
}

///|
let float_mul_ft_lo_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_MUL_FT_lo")

///|
/// `FLOAT_MUL_FT_lo` (not in the signature of its module)
pub fn float_mul_ft_lo() -> @kernel.Thm {
  float_mul_ft_lo_c.get()
}

///|
/// FLOAT_MUL_FT_hi, FLOAT_MUL_FT_lo
fn step_87() -> Unit raise {
  let ft_hi = @term_syntax.parse_term("min_exp <= (e : Num) && e - min_exp == (r : Num) && num_exp((n : Num), e) <= num_exp((n1 : Num), (e1 : Num)) * num_exp((n2 : Num), (e2 : Num)) → float_num(false, n1, e1) * float_num(true, n2, e2) <= float_num(true, n, r)")
  let ft_lo = @term_syntax.parse_term("min_exp <= (e : Num) && e - min_exp == (r : Num) && num_exp((n1 : Num), (e1 : Num)) * num_exp((n2 : Num), (e2 : Num)) <= num_exp((n : Num), e) → float_num(true, n, r) <= float_num(false, n1, e1) * float_num(true, n2, e2)")
  let t436 = @simp.rewrite_tac(@list.List([float_mul_ff_hi(), float_mul_ff_lo()]))
  let t435 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-(c : Real) <= (a : Real) * -(b : Real)) == (a * b <= c)"))]))
  let t434 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) * -(b : Real) <= -(c : Real)) == (c <= a * b)"))]))
  let proof : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@float_theory.float_neg_t()])), t434), t435), t436)
  let t437 = @tactics.prove(ft_lo, proof)
  let (float_mul_ft_hi, float_mul_ft_lo) = (@tactics.prove(ft_hi, proof), t437)
  float_mul_ft_hi_c.set(float_mul_ft_hi)
  float_mul_ft_lo_c.set(float_mul_ft_lo)
}

///|
let float_mul_tf_hi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_MUL_TF_hi")

///|
/// `FLOAT_MUL_TF_hi` (not in the signature of its module)
pub fn float_mul_tf_hi() -> @kernel.Thm {
  float_mul_tf_hi_c.get()
}

///|
let float_mul_tf_lo_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_MUL_TF_lo")

///|
/// `FLOAT_MUL_TF_lo` (not in the signature of its module)
pub fn float_mul_tf_lo() -> @kernel.Thm {
  float_mul_tf_lo_c.get()
}

///|
/// FLOAT_MUL_TF_hi, FLOAT_MUL_TF_lo
fn step_88() -> Unit raise {
  let ft_hi = @term_syntax.parse_term("min_exp <= (e : Num) && e - min_exp == (r : Num) && num_exp((n : Num), e) <= num_exp((n1 : Num), (e1 : Num)) * num_exp((n2 : Num), (e2 : Num)) → float_num(true, n1, e1) * float_num(false, n2, e2) <= float_num(true, n, r)")
  let ft_lo = @term_syntax.parse_term("min_exp <= (e : Num) && e - min_exp == (r : Num) && num_exp((n1 : Num), (e1 : Num)) * num_exp((n2 : Num), (e2 : Num)) <= num_exp((n : Num), e) → float_num(true, n, r) <= float_num(true, n1, e1) * float_num(false, n2, e2)")
  let t440 = @simp.rewrite_tac(@list.List([float_mul_ff_hi(), float_mul_ff_lo()]))
  let t439 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-(c : Real) <= -(a : Real) * (b : Real)) == (a * b <= c)"))]))
  let t438 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-(a : Real) * (b : Real) <= -(c : Real)) == (c <= a * b)"))]))
  let proof : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@float_theory.float_neg_t()])), t438), t439), t440)
  let t441 = @tactics.prove(ft_lo, proof)
  let (float_mul_tf_hi, float_mul_tf_lo) = (@tactics.prove(ft_hi, proof), t441)
  float_mul_tf_hi_c.set(float_mul_tf_hi)
  float_mul_tf_lo_c.set(float_mul_tf_lo)
}

///|
/// transform
fn step_89() -> Unit raise {
  let t443 = @simp.pure_rewrite_rule(@list.List([@float_theory.min_exp_def(), @equal.gsym(@theorems.imp_imp())]))
  transform_v1_c.set(fn(x444 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x442 : @kernel.Thm) -> @kernel.Thm raise {
      @bool.undisch_all(@arith_nat.numerals_to_num(x442))
    })(t443(x444))
  })
}

///|
let transform_v1_c : @lib.Cell[(@kernel.Thm) -> @kernel.Thm raise] = @lib.Cell::new("transform")

///|
/// `transform`
pub fn transform_v1(x : @kernel.Thm) -> @kernel.Thm raise {
  (transform_v1_c.get())(x)
}

///|
/// FLOAT_MUL_FF_hi'
fn step_90() -> Unit raise {
  float_mul_ff_hi_p_c.set(transform_v1(float_mul_ff_hi()))
}

///|
let float_mul_ff_hi_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_MUL_FF_hi'")

///|
/// `FLOAT_MUL_FF_hi'` (not in the signature of its module)
pub fn float_mul_ff_hi_p() -> @kernel.Thm {
  float_mul_ff_hi_p_c.get()
}

///|
/// FLOAT_MUL_FF_lo'
fn step_91() -> Unit raise {
  float_mul_ff_lo_p_c.set(transform_v1(float_mul_ff_lo()))
}

///|
let float_mul_ff_lo_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_MUL_FF_lo'")

///|
/// `FLOAT_MUL_FF_lo'` (not in the signature of its module)
pub fn float_mul_ff_lo_p() -> @kernel.Thm {
  float_mul_ff_lo_p_c.get()
}

///|
/// FLOAT_MUL_TT_hi'
fn step_92() -> Unit raise {
  float_mul_tt_hi_p_c.set(transform_v1(float_mul_tt_hi()))
}

///|
let float_mul_tt_hi_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_MUL_TT_hi'")

///|
/// `FLOAT_MUL_TT_hi'` (not in the signature of its module)
pub fn float_mul_tt_hi_p() -> @kernel.Thm {
  float_mul_tt_hi_p_c.get()
}

///|
/// FLOAT_MUL_TT_lo'
fn step_93() -> Unit raise {
  float_mul_tt_lo_p_c.set(transform_v1(float_mul_tt_lo()))
}

///|
let float_mul_tt_lo_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_MUL_TT_lo'")

///|
/// `FLOAT_MUL_TT_lo'` (not in the signature of its module)
pub fn float_mul_tt_lo_p() -> @kernel.Thm {
  float_mul_tt_lo_p_c.get()
}

///|
/// FLOAT_MUL_FT_hi'
fn step_94() -> Unit raise {
  float_mul_ft_hi_p_c.set(transform_v1(float_mul_ft_hi()))
}

///|
let float_mul_ft_hi_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_MUL_FT_hi'")

///|
/// `FLOAT_MUL_FT_hi'` (not in the signature of its module)
pub fn float_mul_ft_hi_p() -> @kernel.Thm {
  float_mul_ft_hi_p_c.get()
}

///|
/// FLOAT_MUL_FT_lo'
fn step_95() -> Unit raise {
  float_mul_ft_lo_p_c.set(transform_v1(float_mul_ft_lo()))
}

///|
let float_mul_ft_lo_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_MUL_FT_lo'")

///|
/// `FLOAT_MUL_FT_lo'` (not in the signature of its module)
pub fn float_mul_ft_lo_p() -> @kernel.Thm {
  float_mul_ft_lo_p_c.get()
}

///|
/// FLOAT_MUL_TF_hi'
fn step_96() -> Unit raise {
  float_mul_tf_hi_p_c.set(transform_v1(float_mul_tf_hi()))
}

///|
let float_mul_tf_hi_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_MUL_TF_hi'")

///|
/// `FLOAT_MUL_TF_hi'` (not in the signature of its module)
pub fn float_mul_tf_hi_p() -> @kernel.Thm {
  float_mul_tf_hi_p_c.get()
}

///|
/// FLOAT_MUL_TF_lo'
fn step_97() -> Unit raise {
  float_mul_tf_lo_p_c.set(transform_v1(float_mul_tf_lo()))
}

///|
let float_mul_tf_lo_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_MUL_TF_lo'")

///|
/// `FLOAT_MUL_TF_lo'` (not in the signature of its module)
pub fn float_mul_tf_lo_p() -> @kernel.Thm {
  float_mul_tf_lo_p_c.get()
}

///|
/// FLOAT_MUL_0x_hi'
fn step_98() -> Unit raise {
  float_mul_0x_hi_p_c.set(transform_v1(float_mul_0x_hi()))
}

///|
let float_mul_0x_hi_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_MUL_0x_hi'")

///|
/// `FLOAT_MUL_0x_hi'` (not in the signature of its module)
pub fn float_mul_0x_hi_p() -> @kernel.Thm {
  float_mul_0x_hi_p_c.get()
}

///|
/// FLOAT_MUL_0x_lo'
fn step_99() -> Unit raise {
  float_mul_0x_lo_p_c.set(transform_v1(float_mul_0x_lo()))
}

///|
let float_mul_0x_lo_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_MUL_0x_lo'")

///|
/// `FLOAT_MUL_0x_lo'` (not in the signature of its module)
pub fn float_mul_0x_lo_p() -> @kernel.Thm {
  float_mul_0x_lo_p_c.get()
}

///|
/// FLOAT_MUL_x0_hi'
fn step_100() -> Unit raise {
  float_mul_x0_hi_p_c.set(transform_v1(float_mul_x0_hi()))
}

///|
let float_mul_x0_hi_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_MUL_x0_hi'")

///|
/// `FLOAT_MUL_x0_hi'` (not in the signature of its module)
pub fn float_mul_x0_hi_p() -> @kernel.Thm {
  float_mul_x0_hi_p_c.get()
}

///|
/// FLOAT_MUL_x0_lo'
fn step_101() -> Unit raise {
  float_mul_x0_lo_p_c.set(transform_v1(float_mul_x0_lo()))
}

///|
let float_mul_x0_lo_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_MUL_x0_lo'")

///|
/// `FLOAT_MUL_x0_lo'` (not in the signature of its module)
pub fn float_mul_x0_lo_p() -> @kernel.Thm {
  float_mul_x0_lo_p_c.get()
}

///|
/// FLOAT_MUL_FF'
fn step_102() -> Unit raise {
  float_mul_ff_p_c.set(transform_v1(float_mul_ff()))
}

///|
let float_mul_ff_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_MUL_FF'")

///|
/// `FLOAT_MUL_FF'` (not in the signature of its module)
pub fn float_mul_ff_p() -> @kernel.Thm {
  float_mul_ff_p_c.get()
}

///|
/// FLOAT_MUL_TT'
fn step_103() -> Unit raise {
  float_mul_tt_p_c.set(transform_v1(float_mul_tt()))
}

///|
let float_mul_tt_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_MUL_TT'")

///|
/// `FLOAT_MUL_TT'` (not in the signature of its module)
pub fn float_mul_tt_p() -> @kernel.Thm {
  float_mul_tt_p_c.get()
}

///|
/// FLOAT_MUL_FT'
fn step_104() -> Unit raise {
  float_mul_ft_p_c.set(transform_v1(float_mul_ft()))
}

///|
let float_mul_ft_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_MUL_FT'")

///|
/// `FLOAT_MUL_FT'` (not in the signature of its module)
pub fn float_mul_ft_p() -> @kernel.Thm {
  float_mul_ft_p_c.get()
}

///|
/// FLOAT_MUL_TF'
fn step_105() -> Unit raise {
  float_mul_tf_p_c.set(transform_v1(float_mul_tf()))
}

///|
let float_mul_tf_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_MUL_TF'")

///|
/// `FLOAT_MUL_TF'` (not in the signature of its module)
pub fn float_mul_tf_p() -> @kernel.Thm {
  float_mul_tf_p_c.get()
}

///|
/// `float_mul_eq`
pub fn float_mul_eq(x445 : @kernel.Term, x446 : @kernel.Term) -> @kernel.Thm raise {
  let f1 = x445
  let f2 = x446
  let (s1, n1, e1) = dest_float(f1)
  let (s2, n2, e2) = dest_float(f2)
  let flag = (s1 == s2)
  let num_exp1 = mk_num_exp(n1, e1)
  let num_exp2 = mk_num_exp(n2, e2)
  let mul_th = num_exp_mul(num_exp1, num_exp2)
  let (n_tm, e_tm) = dest_num_exp(@kernel.rand(@kernel.concl(mul_th)))
  let (sub_th, le_th) = @arith_nat.raw_sub_and_le_hash_conv(e_tm)(@float_theory.min_exp_num_const())
  if (@kernel.rand(@kernel.concl(le_th)) != e_tm) {
    raise Failure("float_mul_eq: underflow")
  } else {
    let r_tm = @kernel.rand(@kernel.concl(sub_th))
    let inst : (@kernel.Thm) -> @kernel.Thm raise = (x447 : @kernel.Thm) => @kernel.inst_rule(@list.List([(e_tm, @misc_vars.e_var_num()), (r_tm, @misc_vars.r_var_num()), (n_tm, @misc_vars.n_var_num()), (n1, @misc_vars.n1_var_num()), (e1, @misc_vars.e1_var_num()), (n2, @misc_vars.n2_var_num()), (e2, @misc_vars.e2_var_num())]), x447)
    let th0 = inst(if flag {
      if (s1 == "F") {
        float_mul_ff_p()
      } else {
        float_mul_tt_p()
      }
    } else {
      if (s1 == "F") {
        float_mul_ft_p()
      } else {
        float_mul_tf_p()
      }
    })
    @misc_functions.my_prove_hyp(sub_th, @misc_functions.my_prove_hyp(mul_th, @misc_functions.my_prove_hyp(le_th, th0)))
  }
}

///|
/// `float_mul_lo`
pub fn float_mul_lo(x448 : Int64, x449 : @kernel.Term, x450 : @kernel.Term) -> @kernel.Thm raise {
  let pp = x448
  let f1 = x449
  let f2 = x450
  let (s1, n1, e1) = dest_float(f1)
  let (s2, n2, e2) = dest_float(f2)
  let n1_eq0_th = @arith_nat.raw_eq0_hash_conv(n1)
  if (@kernel.rand((fn(x451 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x451)
  })(n1_eq0_th)) == @misc_vars.t_const()) {
    let t453 = @list.List([(e1, @misc_vars.e1_var_num()), (f2, @misc_vars.f2_var_real()), (n1, @misc_vars.n1_var_num()), (if (s1 == "T") {
      @misc_vars.t_const()
    } else {
      @misc_vars.f_const()
    }, @misc_vars.s1_var_bool())])
    ((x452 : @kernel.Thm) => @misc_functions.my_prove_hyp(n1_eq0_th, x452))(((x454 : @kernel.Thm) => @kernel.inst_rule(t453, x454))(float_mul_0x_lo_p()))
  } else {
    let n2_eq0_th = @arith_nat.raw_eq0_hash_conv(n2)
    if (@kernel.rand((fn(x455 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x455)
    })(n2_eq0_th)) == @misc_vars.t_const()) {
      let t457 = @list.List([(e2, @misc_vars.e2_var_num()), (f1, @misc_vars.f1_var_real()), (n2, @misc_vars.n2_var_num()), (if (s2 == "T") {
        @misc_vars.t_const()
      } else {
        @misc_vars.f_const()
      }, @misc_vars.s2_var_bool())])
      ((x456 : @kernel.Thm) => @misc_functions.my_prove_hyp(n2_eq0_th, x456))(((x458 : @kernel.Thm) => @kernel.inst_rule(t457, x458))(float_mul_x0_lo_p()))
    } else {
      let flag = (s1 == s2)
      let num_exp1 = mk_num_exp(n1, e1)
      let num_exp2 = mk_num_exp(n2, e2)
      let (mul_th, n_tm_2, e_tm_2) = if flag {
        let th = num_exp_op_lo(pp, fn(x459 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          fn(x460 : @kernel.Term) -> @kernel.Thm raise {
            num_exp_mul(x459, x460)
          }
        }, num_exp1, num_exp2)
        let (n_tm, e_tm) = dest_num_exp(@equal.lhand(@kernel.concl(th)))
        (th, n_tm, e_tm)
      } else {
        let th_1 = num_exp_op_hi(pp, fn(x461 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          fn(x462 : @kernel.Term) -> @kernel.Thm raise {
            num_exp_mul(x461, x462)
          }
        }, num_exp1, num_exp2)
        let (n_tm_1, e_tm_1) = dest_num_exp(@kernel.rand(@kernel.concl(th_1)))
        (th_1, n_tm_1, e_tm_1)
      }
      let (sub_th, le_th) = @arith_nat.raw_sub_and_le_hash_conv(e_tm_2)(@float_theory.min_exp_num_const())
      if (@kernel.rand(@kernel.concl(le_th)) != e_tm_2) {
        raise Failure("float_mul_lo: underflow")
      } else {
        let r_tm = @kernel.rand(@kernel.concl(sub_th))
        let inst : (@kernel.Thm) -> @kernel.Thm raise = (x463 : @kernel.Thm) => @kernel.inst_rule(@list.List([(e_tm_2, @misc_vars.e_var_num()), (r_tm, @misc_vars.r_var_num()), (n_tm_2, @misc_vars.n_var_num()), (n1, @misc_vars.n1_var_num()), (e1, @misc_vars.e1_var_num()), (n2, @misc_vars.n2_var_num()), (e2, @misc_vars.e2_var_num())]), x463)
        let th0 = inst(if flag {
          if (s1 == "F") {
            float_mul_ff_lo_p()
          } else {
            float_mul_tt_lo_p()
          }
        } else {
          if (s1 == "F") {
            float_mul_ft_lo_p()
          } else {
            float_mul_tf_lo_p()
          }
        })
        @misc_functions.my_prove_hyp(sub_th, @misc_functions.my_prove_hyp(mul_th, @misc_functions.my_prove_hyp(le_th, th0)))
      }
    }
  }
}

///|
/// `float_mul_hi`
pub fn float_mul_hi(x464 : Int64, x465 : @kernel.Term, x466 : @kernel.Term) -> @kernel.Thm raise {
  let pp = x464
  let f1 = x465
  let f2 = x466
  let (s1, n1, e1) = dest_float(f1)
  let (s2, n2, e2) = dest_float(f2)
  let n1_eq0_th = @arith_nat.raw_eq0_hash_conv(n1)
  if (@kernel.rand((fn(x467 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x467)
  })(n1_eq0_th)) == @misc_vars.t_const()) {
    let t469 = @list.List([(e1, @misc_vars.e1_var_num()), (f2, @misc_vars.f2_var_real()), (n1, @misc_vars.n1_var_num()), (if (s1 == "T") {
      @misc_vars.t_const()
    } else {
      @misc_vars.f_const()
    }, @misc_vars.s1_var_bool())])
    ((x468 : @kernel.Thm) => @misc_functions.my_prove_hyp(n1_eq0_th, x468))(((x470 : @kernel.Thm) => @kernel.inst_rule(t469, x470))(float_mul_0x_hi_p()))
  } else {
    let n2_eq0_th = @arith_nat.raw_eq0_hash_conv(n2)
    if (@kernel.rand((fn(x471 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x471)
    })(n2_eq0_th)) == @misc_vars.t_const()) {
      let t473 = @list.List([(e2, @misc_vars.e2_var_num()), (f1, @misc_vars.f1_var_real()), (n2, @misc_vars.n2_var_num()), (if (s2 == "T") {
        @misc_vars.t_const()
      } else {
        @misc_vars.f_const()
      }, @misc_vars.s2_var_bool())])
      ((x472 : @kernel.Thm) => @misc_functions.my_prove_hyp(n2_eq0_th, x472))(((x474 : @kernel.Thm) => @kernel.inst_rule(t473, x474))(float_mul_x0_hi_p()))
    } else {
      let flag = (s1 == s2)
      let num_exp1 = mk_num_exp(n1, e1)
      let num_exp2 = mk_num_exp(n2, e2)
      let (mul_th, n_tm_2, e_tm_2) = if flag {
        let th = num_exp_op_hi(pp, fn(x475 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          fn(x476 : @kernel.Term) -> @kernel.Thm raise {
            num_exp_mul(x475, x476)
          }
        }, num_exp1, num_exp2)
        let (n_tm, e_tm) = dest_num_exp(@kernel.rand(@kernel.concl(th)))
        (th, n_tm, e_tm)
      } else {
        let th_1 = num_exp_op_lo(pp, fn(x477 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          fn(x478 : @kernel.Term) -> @kernel.Thm raise {
            num_exp_mul(x477, x478)
          }
        }, num_exp1, num_exp2)
        let (n_tm_1, e_tm_1) = dest_num_exp(@equal.lhand(@kernel.concl(th_1)))
        (th_1, n_tm_1, e_tm_1)
      }
      let (sub_th, le_th) = @arith_nat.raw_sub_and_le_hash_conv(e_tm_2)(@float_theory.min_exp_num_const())
      if (@kernel.rand(@kernel.concl(le_th)) != e_tm_2) {
        raise Failure("float_mul_hi: underflow")
      } else {
        let r_tm = @kernel.rand(@kernel.concl(sub_th))
        let inst : (@kernel.Thm) -> @kernel.Thm raise = (x479 : @kernel.Thm) => @kernel.inst_rule(@list.List([(e_tm_2, @misc_vars.e_var_num()), (r_tm, @misc_vars.r_var_num()), (n_tm_2, @misc_vars.n_var_num()), (n1, @misc_vars.n1_var_num()), (e1, @misc_vars.e1_var_num()), (n2, @misc_vars.n2_var_num()), (e2, @misc_vars.e2_var_num())]), x479)
        let th0 = inst(if flag {
          if (s1 == "F") {
            float_mul_ff_hi_p()
          } else {
            float_mul_tt_hi_p()
          }
        } else {
          if (s1 == "F") {
            float_mul_ft_hi_p()
          } else {
            float_mul_tf_hi_p()
          }
        })
        @misc_functions.my_prove_hyp(sub_th, @misc_functions.my_prove_hyp(mul_th, @misc_functions.my_prove_hyp(le_th, th0)))
      }
    }
  }
}

///|
/// DIV_lemma
fn step_106() -> Unit raise {
  let t486 = @simp.simp_tac(@list.List([@floor.floor(), @realarith.real_lt_imp_le()]))
  let t485 = @tactics.disch_then(fn(x483 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x483
    @simp.rewrite_tac(@list.List([@equal.sym(th)]))
  })
  let t482 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_add())]))
  let t480 = @term_syntax.parse_term("(x : Num)")
  let t481 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(y : Num)"), t480]), @floor.floor_div_div()))
  let t487 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t481), t482), t485), t486)
  div_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Num, ∀ y : Num, !(y == 0) → real_of_num(DIV(x, y)) <= real_of_num(x) / real_of_num(y) && real_of_num(x) / real_of_num(y) <= real_of_num(DIV(x, y) + 1)"), t487))
}

///|
let div_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DIV_lemma")

///|
/// `DIV_lemma` (not in the signature of its module)
pub fn div_lemma() -> @kernel.Thm {
  div_lemma_c.get()
}

///|
/// FLOAT_DIV_FF
fn step_107() -> Unit raise {
  let t541 = @simp.asm_simp_tac(@list.List([]))
  let t539 = @simp.asm_rewrite_tac(@list.List([@arith.exp()]))
  let t538 = @simp.rewrite_tac(@list.List([@num_exp_theory.num_exp(), @arith.mult_eq_0(), @class.de_morgan_thm()]))
  let t540 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("y"), t538), t539), @int.arith_tac), @tactics.all_tac])
  let t537 = @tactics.mp_tac(@bool.spec_all(div_lemma()))
  let t536 = @simp.rewrite_tac(@list.List([@real.real_le_inv_eq(), @realarith.real_pos()]))
  let t535 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t534 = @simp.asm_simp_tac(@list.List([@realax.real_mul_linv(), @realax.real_mul_lid()]))
  let t533 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * ((b : Real) * (c : Real)) * (d : Real) == d * a * (b * c)"))]))
  let t532 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_mul())]))
  let t531 = @simp.rewrite_tac(@list.List([@num_exp_theory.num_exp_sum()]))
  let t530 = @simp.once_rewrite_tac(@list.List([@num_exp_theory.num_exp_sum1()]))
  let t529 = @simp.rewrite_tac(@list.List([@real.real_le_inv_eq(), @realarith.real_pos()]))
  let t528 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t527 = @simp.rewrite_tac(@list.List([@realax.real_mul_assoc()]))
  let t526 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * (b : Real) * (c : Real) == a * c * b"))]))
  let t525 = @tactics.disch_then(fn(x523 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x523
    @simp.rewrite_tac(@list.List([th]))
  })
  let t521 = @simp.asm_simp_tac(@list.List([@real.real_mul_rinv(), @realax.real_mul_lid()]))
  let t520 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.real_pow_eq_0()])), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t514 = @term_syntax.parse_term("real_of_num(0)")
  let t512 = @term_syntax.parse_term("(k : Num)")
  let t513 = @kernel.mk_comb(@term_syntax.parse_term("real_of_num"), base_const())
  let t515 = @basics.mk_eq(@basics.mk_binop(@term_syntax.parse_term("real_pow"), t513, t512), t514)
  let t519 = @tactics.subgoal_then(@kernel.mk_comb(@term_syntax.parse_term("op_tilde"), t515), fn(x516 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s517 = @tactics.assume_tac(x516)
    fn(x518 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s517(x518)
    }
  })
  let t511 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * (b : Real) * (c : Real) * ((d : Real) * ((e : Real) * (f : Real))) == b * f * (a * (c * (d * e)))"))]))
  let t510 = @simp.rewrite_tac(@list.List([@real.real_pow_add(), @real.real_inv_mul()]))
  let t509 = @simp.rewrite_tac(@list.List([@realax.real_mul_lid(), @real.real_inv_mul(), @real.real_inv_1(), @realax.real_pow(), @realarith.real_mul_rid()]))
  let t507 = @equal.gsym(@calc_int.real_of_num_pow())
  let t508 = @simp.rewrite_tac(@list.List([@num_exp_theory.num_exp(), @equal.gsym(@realax.real_of_num_mul()), t507]))
  let t506 = @simp.rewrite_tac(@list.List([@realax.real_div()]))
  let t505 = @simp.expand_tac("y")
  let t522 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("x"), t505), t506), t508), t509), t510), t511), t519), t520), t521), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t504 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(num_exp((n1 : Num), (e1 : Num))) * inv(real_of_num(num_exp((n2 : Num), (e2 : Num)))) == real_of_num((x : Num)) / real_of_num((y : Num)) * (real_of_num(num_exp(1, e1)) * inv(real_of_num(num_exp(1, e2 + (k : Num)))))"), fn(x501 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s502 = @tactics.mp_tac(x501)
    fn(x503 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s502(x503)
    }
  })
  let t500 = @simp.asm_simp_tac(@list.List([@num_exp_theory.num_exp_sub_lemma()]))
  let t499 = @simp.asm_simp_tac(@list.List([@realax.real_mul_linv(), @realax.real_mul_lid()]))
  let t498 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@num_exp_theory.num_exp(), @realax.real_of_num_eq(), @arith.mult_clauses(), @arith.exp_eq_0()])), @int.arith_tac), @tactics.all_tac])
  let t497 = @tactics.subgoal_then(@term_syntax.parse_term("!(real_of_num(num_exp(1, min_exp)) == real_of_num(0))"), fn(x494 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s495 = @tactics.assume_tac(x494)
    fn(x496 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s495(x496)
    }
  })
  let t493 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * (b : Real) * ((c : Real) * (d : Real)) == b * d * (a * c)"))]))
  let t492 = @simp.rewrite_tac(@list.List([@realax.real_div(), @real.real_inv_mul(), @real.real_inv_inv()]))
  let t491 = @simp.rewrite_tac(@list.List([@float_theory.float(), @realax.real_mul_lid()]))
  let t490 = @tactics.repeat_tac(@tactics.strip_tac)
  let t488 = @term_syntax.parse_term("(y : Num) == num_exp((n2 : Num), 0)")
  let t489 = @term_syntax.parse_term("(x : Num) == num_exp((n1 : Num), (k : Num))")
  let t542 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@simp.abbrev_tac, @list.List([@term_syntax.parse_term("(z : Num) == num_exp((n : Num), (e : Num))"), t489, t488])), t490), t491), t492), t493), t497), t498), t499), t500), t504), t522), t525), t526), t527), t528), t529), t530), t531), t532), t533), t534), t535), t536), t537), @tactics.ants_tac), t540), t541)
  float_div_ff_c.set(@tactics.prove(@term_syntax.parse_term("(e2 : Num) + (k : Num) <= min_exp + ((e : Num) + (e1 : Num)) && !((n2 : Num) == 0) && DIV(num_exp((n1 : Num), k), num_exp(n2, 0)) == num_exp((n : Num), e) → float_num(false, n, min_exp + (e + e1) - (e2 + k)) <= float_num(false, n1, e1) / float_num(false, n2, e2)"), t542))
}

///|
let float_div_ff_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_DIV_FF")

///|
/// `FLOAT_DIV_FF` (not in the signature of its module)
pub fn float_div_ff() -> @kernel.Thm {
  float_div_ff_c.get()
}

///|
/// FLOAT_DIV_0x_lo
fn step_108() -> Unit raise {
  let t543 = @simp.simp_tac(@list.List([@realax.real_div(), float_mul_0x_lo()]))
  float_div_0x_lo_c.set(@tactics.prove(@term_syntax.parse_term("((n1 : Num) == 0) == true → float_num(false, 0, min_exp) <= float_num((s1 : Bool), n1, (e1 : Num)) / (f2 : Real)"), t543))
}

///|
let float_div_0x_lo_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_DIV_0x_lo")

///|
/// `FLOAT_DIV_0x_lo` (not in the signature of its module)
pub fn float_div_0x_lo() -> @kernel.Thm {
  float_div_0x_lo_c.get()
}

///|
/// FLOAT_DIV_0x_hi
fn step_109() -> Unit raise {
  let t544 = @simp.simp_tac(@list.List([@realax.real_div(), float_mul_0x_hi()]))
  float_div_0x_hi_c.set(@tactics.prove(@term_syntax.parse_term("((n1 : Num) == 0) == true → float_num((s1 : Bool), n1, (e1 : Num)) / (f2 : Real) <= float_num(false, 0, min_exp)"), t544))
}

///|
let float_div_0x_hi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_DIV_0x_hi")

///|
/// `FLOAT_DIV_0x_hi` (not in the signature of its module)
pub fn float_div_0x_hi() -> @kernel.Thm {
  float_div_0x_hi_c.get()
}

///|
/// FLOAT_DIV_FF_lo
fn step_110() -> Unit raise {
  let t608 = @simp.asm_rewrite_tac(@list.List([@realax.real_of_num_le()]))
  let t607 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(DIV((x : Num), (y : Num)))"))
  let t606 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t604 = @simp.asm_rewrite_tac(@list.List([@arith.exp()]))
  let t603 = @simp.rewrite_tac(@list.List([@num_exp_theory.num_exp(), @arith.mult_eq_0(), @class.de_morgan_thm()]))
  let t605 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("y"), t603), t604), @int.arith_tac), @tactics.all_tac])
  let t602 = @tactics.mp_tac(@bool.spec_all(div_lemma()))
  let t601 = @simp.rewrite_tac(@list.List([@real.real_le_inv_eq(), @realarith.real_pos()]))
  let t600 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t599 = @simp.asm_simp_tac(@list.List([@realax.real_mul_linv(), @realax.real_mul_lid()]))
  let t598 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * ((b : Real) * (c : Real)) * (d : Real) == d * a * (b * c)"))]))
  let t597 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_mul())]))
  let t596 = @simp.rewrite_tac(@list.List([@num_exp_theory.num_exp_sum()]))
  let t595 = @simp.once_rewrite_tac(@list.List([@num_exp_theory.num_exp_sum1()]))
  let t594 = @simp.rewrite_tac(@list.List([@real.real_le_inv_eq(), @realarith.real_pos()]))
  let t593 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t592 = @simp.rewrite_tac(@list.List([@realax.real_mul_assoc()]))
  let t591 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * (b : Real) * (c : Real) == a * c * b"))]))
  let t590 = @tactics.disch_then(fn(x588 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x588
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t586 = @simp.asm_simp_tac(@list.List([@real.real_mul_rinv(), @realax.real_mul_lid()]))
  let t585 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.real_pow_eq_0()])), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t579 = @term_syntax.parse_term("real_of_num(0)")
  let t577 = @term_syntax.parse_term("(k : Num)")
  let t578 = @kernel.mk_comb(@term_syntax.parse_term("real_of_num"), base_const())
  let t580 = @basics.mk_eq(@basics.mk_binop(@term_syntax.parse_term("real_pow"), t578, t577), t579)
  let t584 = @tactics.subgoal_then(@kernel.mk_comb(@term_syntax.parse_term("op_tilde"), t580), fn(x581 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s582 = @tactics.assume_tac(x581)
    fn(x583 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s582(x583)
    }
  })
  let t576 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * (b : Real) * (c : Real) * ((d : Real) * ((e : Real) * (f : Real))) == b * f * (a * (c * (d * e)))"))]))
  let t575 = @simp.rewrite_tac(@list.List([@real.real_pow_add(), @real.real_inv_mul()]))
  let t574 = @simp.rewrite_tac(@list.List([@realax.real_mul_lid(), @real.real_inv_mul(), @real.real_inv_1(), @realax.real_pow(), @realarith.real_mul_rid()]))
  let t572 = @equal.gsym(@calc_int.real_of_num_pow())
  let t573 = @simp.rewrite_tac(@list.List([@num_exp_theory.num_exp(), @equal.gsym(@realax.real_of_num_mul()), t572]))
  let t571 = @simp.rewrite_tac(@list.List([@realax.real_div()]))
  let t570 = @simp.expand_tac("y")
  let t587 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("x"), t570), t571), t573), t574), t575), t576), t584), t585), t586), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t569 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(num_exp((n1 : Num), (e1 : Num))) * inv(real_of_num(num_exp((n2 : Num), (e2 : Num)))) == real_of_num((x : Num)) / real_of_num((y : Num)) * (real_of_num(num_exp(1, e1)) * inv(real_of_num(num_exp(1, e2 + (k : Num)))))"), fn(x566 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s567 = @tactics.mp_tac(x566)
    fn(x568 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s567(x568)
    }
  })
  let t565 = @simp.asm_simp_tac(@list.List([@num_exp_theory.num_exp_sub_lemma()]))
  let t564 = @simp.asm_simp_tac(@list.List([@realax.real_mul_linv(), @realax.real_mul_lid()]))
  let t563 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@num_exp_theory.num_exp(), @realax.real_of_num_eq(), @arith.mult_clauses(), @arith.exp_eq_0()])), @int.arith_tac), @tactics.all_tac])
  let t562 = @tactics.subgoal_then(@term_syntax.parse_term("!(real_of_num(num_exp(1, min_exp)) == real_of_num(0))"), fn(x559 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s560 = @tactics.assume_tac(x559)
    fn(x561 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s560(x561)
    }
  })
  let t558 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * (b : Real) * ((c : Real) * (d : Real)) == b * d * (a * c)"))]))
  let t557 = @simp.rewrite_tac(@list.List([@realax.real_div(), @real.real_inv_mul(), @real.real_inv_inv()]))
  let t556 = @simp.rewrite_tac(@list.List([@float_theory.float(), @realax.real_mul_lid()]))
  let t555 = @tactics.repeat_tac(@tactics.strip_tac)
  let t554 = @tactics.replicate_tac(3, @tactics.pop_assum(fn(x552 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x552
    @simp.rewrite_tac(@list.List([@equal.sym(th)]))
  }))
  let t551 = @tactics.replicate_tac(3, @tactics.pop_assum(fn(x548 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s549 = @tactics.mp_tac(x548)
    fn(x550 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s549(x550)
    }
  }))
  let t547 = @tactics.repeat_tac(@tactics.strip_tac)
  let t545 = @term_syntax.parse_term("(y : Num) == num_exp((n2 : Num), 0)")
  let t546 = @term_syntax.parse_term("(x : Num) == num_exp((n1 : Num), (k : Num))")
  let t609 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@simp.abbrev_tac, @list.List([@term_syntax.parse_term("(z : Num) == num_exp((n : Num), (e : Num))"), t546, t545])), t547), t551), t554), t555), t556), t557), t558), t562), t563), t564), t565), t569), t587), t590), t591), t592), t593), t594), t595), t596), t597), t598), t599), t600), t601), t602), @tactics.ants_tac), t605), @tactics.strip_tac), t606), t607), t608)
  float_div_ff_lo_c.set(@tactics.prove(@term_syntax.parse_term("(e2 : Num) + (k : Num) == (r1 : Num) && min_exp + ((e : Num) + (e1 : Num)) == (r2 : Num) && r2 - r1 == (r : Num) && r1 <= r2 && !((n2 : Num) == 0) && num_exp((n : Num), e) <= DIV(num_exp((n1 : Num), k), num_exp(n2, 0)) → float_num(false, n, r) <= float_num(false, n1, e1) / float_num(false, n2, e2)"), t609))
}

///|
let float_div_ff_lo_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_DIV_FF_lo")

///|
/// `FLOAT_DIV_FF_lo` (not in the signature of its module)
pub fn float_div_ff_lo() -> @kernel.Thm {
  float_div_ff_lo_c.get()
}

///|
/// FLOAT_DIV_FF_hi
fn step_111() -> Unit raise {
  let t674 = @tactics.undisch_tac(@term_syntax.parse_term("DIV((x : Num), (y : Num)) < (z : Num)"))
  let t673 = @simp.asm_rewrite_tac(@list.List([@realax.real_of_num_le()]))
  let t672 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(DIV((x : Num), (y : Num)) + 1)"))
  let t671 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t669 = @simp.asm_rewrite_tac(@list.List([@arith.exp()]))
  let t668 = @simp.rewrite_tac(@list.List([@num_exp_theory.num_exp(), @arith.mult_eq_0(), @class.de_morgan_thm()]))
  let t670 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("y"), t668), t669), @int.arith_tac), @tactics.all_tac])
  let t667 = @tactics.mp_tac(@bool.spec_all(div_lemma()))
  let t666 = @simp.rewrite_tac(@list.List([@real.real_le_inv_eq(), @realarith.real_pos()]))
  let t665 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t664 = @simp.asm_simp_tac(@list.List([@realax.real_mul_linv(), @realax.real_mul_lid()]))
  let t663 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * ((b : Real) * (c : Real)) * (d : Real) == d * a * (b * c)"))]))
  let t662 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_mul())]))
  let t661 = @simp.rewrite_tac(@list.List([@num_exp_theory.num_exp_sum()]))
  let t660 = @simp.once_rewrite_tac(@list.List([@num_exp_theory.num_exp_sum1()]))
  let t659 = @simp.rewrite_tac(@list.List([@real.real_le_inv_eq(), @realarith.real_pos()]))
  let t658 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t657 = @simp.rewrite_tac(@list.List([@realax.real_mul_assoc()]))
  let t656 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * (b : Real) * (c : Real) == a * c * b"))]))
  let t655 = @tactics.disch_then(fn(x653 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x653
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t651 = @simp.asm_simp_tac(@list.List([@real.real_mul_rinv(), @realax.real_mul_lid()]))
  let t650 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.real_pow_eq_0()])), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t644 = @term_syntax.parse_term("real_of_num(0)")
  let t642 = @term_syntax.parse_term("(k : Num)")
  let t643 = @kernel.mk_comb(@term_syntax.parse_term("real_of_num"), base_const())
  let t645 = @basics.mk_eq(@basics.mk_binop(@term_syntax.parse_term("real_pow"), t643, t642), t644)
  let t649 = @tactics.subgoal_then(@kernel.mk_comb(@term_syntax.parse_term("op_tilde"), t645), fn(x646 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s647 = @tactics.assume_tac(x646)
    fn(x648 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s647(x648)
    }
  })
  let t641 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * (b : Real) * (c : Real) * ((d : Real) * ((e : Real) * (f : Real))) == b * f * (a * (c * (d * e)))"))]))
  let t640 = @simp.rewrite_tac(@list.List([@real.real_pow_add(), @real.real_inv_mul()]))
  let t639 = @simp.rewrite_tac(@list.List([@realax.real_mul_lid(), @real.real_inv_mul(), @real.real_inv_1(), @realax.real_pow(), @realarith.real_mul_rid()]))
  let t637 = @equal.gsym(@calc_int.real_of_num_pow())
  let t638 = @simp.rewrite_tac(@list.List([@num_exp_theory.num_exp(), @equal.gsym(@realax.real_of_num_mul()), t637]))
  let t636 = @simp.rewrite_tac(@list.List([@realax.real_div()]))
  let t635 = @simp.expand_tac("y")
  let t652 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("x"), t635), t636), t638), t639), t640), t641), t649), t650), t651), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t634 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(num_exp((n1 : Num), (e1 : Num))) * inv(real_of_num(num_exp((n2 : Num), (e2 : Num)))) == real_of_num((x : Num)) / real_of_num((y : Num)) * (real_of_num(num_exp(1, e1)) * inv(real_of_num(num_exp(1, e2 + (k : Num)))))"), fn(x631 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s632 = @tactics.mp_tac(x631)
    fn(x633 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s632(x633)
    }
  })
  let t630 = @simp.asm_simp_tac(@list.List([@num_exp_theory.num_exp_sub_lemma()]))
  let t629 = @simp.asm_simp_tac(@list.List([@realax.real_mul_linv(), @realax.real_mul_lid()]))
  let t628 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@num_exp_theory.num_exp(), @realax.real_of_num_eq(), @arith.mult_clauses(), @arith.exp_eq_0()])), @int.arith_tac), @tactics.all_tac])
  let t627 = @tactics.subgoal_then(@term_syntax.parse_term("!(real_of_num(num_exp(1, min_exp)) == real_of_num(0))"), fn(x624 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s625 = @tactics.assume_tac(x624)
    fn(x626 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s625(x626)
    }
  })
  let t623 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * (b : Real) * ((c : Real) * (d : Real)) == b * d * (a * c)"))]))
  let t622 = @simp.rewrite_tac(@list.List([@realax.real_div(), @real.real_inv_mul(), @real.real_inv_inv()]))
  let t621 = @simp.rewrite_tac(@list.List([@float_theory.float(), @realax.real_mul_lid()]))
  let t620 = @tactics.repeat_tac(@tactics.strip_tac)
  let t619 = @tactics.replicate_tac(3, @tactics.pop_assum(fn(x617 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x617
    @simp.rewrite_tac(@list.List([@equal.sym(th)]))
  }))
  let t616 = @tactics.replicate_tac(3, @tactics.pop_assum(fn(x613 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s614 = @tactics.mp_tac(x613)
    fn(x615 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s614(x615)
    }
  }))
  let t612 = @tactics.repeat_tac(@tactics.strip_tac)
  let t610 = @term_syntax.parse_term("(y : Num) == num_exp((n2 : Num), 0)")
  let t611 = @term_syntax.parse_term("(x : Num) == num_exp((n1 : Num), (k : Num))")
  let t675 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@simp.abbrev_tac, @list.List([@term_syntax.parse_term("(z : Num) == num_exp((n : Num), (e : Num))"), t611, t610])), t612), t616), t619), t620), t621), t622), t623), t627), t628), t629), t630), t634), t652), t655), t656), t657), t658), t659), t660), t661), t662), t663), t664), t665), t666), t667), @tactics.ants_tac), t670), @tactics.strip_tac), t671), t672), t673), t674), @int.arith_tac)
  float_div_ff_hi_c.set(@tactics.prove(@term_syntax.parse_term("(e2 : Num) + (k : Num) == (r1 : Num) && min_exp + ((e : Num) + (e1 : Num)) == (r2 : Num) && r2 - r1 == (r : Num) && r1 <= r2 && !((n2 : Num) == 0) && DIV(num_exp((n1 : Num), k), num_exp(n2, 0)) < num_exp((n : Num), e) → float_num(false, n1, e1) / float_num(false, n2, e2) <= float_num(false, n, r)"), t675))
}

///|
let float_div_ff_hi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_DIV_FF_hi")

///|
/// `FLOAT_DIV_FF_hi` (not in the signature of its module)
pub fn float_div_ff_hi() -> @kernel.Thm {
  float_div_ff_hi_c.get()
}

///|
/// FLOAT_DIV_TT_lo
fn step_112() -> Unit raise {
  let t678 = @simp.rewrite_tac(@list.List([float_div_ff_lo()]))
  let t677 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t676 = @simp.rewrite_tac(@list.List([@realax.real_div(), @real.real_inv_neg(), @real.real_neg_mul2()]))
  let t679 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@float_theory.float_neg_t()])), t676), t677), t678)
  float_div_tt_lo_c.set(@tactics.prove(@term_syntax.parse_term("(e2 : Num) + (k : Num) == (r1 : Num) && min_exp + ((e : Num) + (e1 : Num)) == (r2 : Num) && r2 - r1 == (r : Num) && r1 <= r2 && !((n2 : Num) == 0) && num_exp((n : Num), e) <= DIV(num_exp((n1 : Num), k), num_exp(n2, 0)) → float_num(false, n, r) <= float_num(true, n1, e1) / float_num(true, n2, e2)"), t679))
}

///|
let float_div_tt_lo_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_DIV_TT_lo")

///|
/// `FLOAT_DIV_TT_lo` (not in the signature of its module)
pub fn float_div_tt_lo() -> @kernel.Thm {
  float_div_tt_lo_c.get()
}

///|
/// FLOAT_DIV_TT_hi
fn step_113() -> Unit raise {
  let t682 = @simp.rewrite_tac(@list.List([float_div_ff_hi()]))
  let t681 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t680 = @simp.rewrite_tac(@list.List([@realax.real_div(), @real.real_inv_neg(), @real.real_neg_mul2()]))
  let t683 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@float_theory.float_neg_t()])), t680), t681), t682)
  float_div_tt_hi_c.set(@tactics.prove(@term_syntax.parse_term("(e2 : Num) + (k : Num) == (r1 : Num) && min_exp + ((e : Num) + (e1 : Num)) == (r2 : Num) && r2 - r1 == (r : Num) && r1 <= r2 && !((n2 : Num) == 0) && DIV(num_exp((n1 : Num), k), num_exp(n2, 0)) < num_exp((n : Num), e) → float_num(true, n1, e1) / float_num(true, n2, e2) <= float_num(false, n, r)"), t683))
}

///|
let float_div_tt_hi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_DIV_TT_hi")

///|
/// `FLOAT_DIV_TT_hi` (not in the signature of its module)
pub fn float_div_tt_hi() -> @kernel.Thm {
  float_div_tt_hi_c.get()
}

///|
/// FLOAT_DIV_FT_lo
fn step_114() -> Unit raise {
  let t687 = @simp.rewrite_tac(@list.List([float_div_ff_hi()]))
  let t686 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t685 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-(a : Real) <= (b : Real) * -(c : Real)) == (b * c <= a)"))]))
  let t684 = @simp.rewrite_tac(@list.List([@realax.real_div(), @real.real_inv_neg()]))
  let t688 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@float_theory.float_neg_t()])), t684), t685), t686), t687)
  float_div_ft_lo_c.set(@tactics.prove(@term_syntax.parse_term("(e2 : Num) + (k : Num) == (r1 : Num) && min_exp + ((e : Num) + (e1 : Num)) == (r2 : Num) && r2 - r1 == (r : Num) && r1 <= r2 && !((n2 : Num) == 0) && DIV(num_exp((n1 : Num), k), num_exp(n2, 0)) < num_exp((n : Num), e) → float_num(true, n, r) <= float_num(false, n1, e1) / float_num(true, n2, e2)"), t688))
}

///|
let float_div_ft_lo_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_DIV_FT_lo")

///|
/// `FLOAT_DIV_FT_lo` (not in the signature of its module)
pub fn float_div_ft_lo() -> @kernel.Thm {
  float_div_ft_lo_c.get()
}

///|
/// FLOAT_DIV_FT_hi
fn step_115() -> Unit raise {
  let t692 = @simp.rewrite_tac(@list.List([float_div_ff_lo()]))
  let t691 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t690 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) * -(b : Real) <= -(c : Real)) == (c <= a * b)"))]))
  let t689 = @simp.rewrite_tac(@list.List([@realax.real_div(), @real.real_inv_neg()]))
  let t693 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@float_theory.float_neg_t()])), t689), t690), t691), t692)
  float_div_ft_hi_c.set(@tactics.prove(@term_syntax.parse_term("(e2 : Num) + (k : Num) == (r1 : Num) && min_exp + ((e : Num) + (e1 : Num)) == (r2 : Num) && r2 - r1 == (r : Num) && r1 <= r2 && !((n2 : Num) == 0) && num_exp((n : Num), e) <= DIV(num_exp((n1 : Num), k), num_exp(n2, 0)) → float_num(false, n1, e1) / float_num(true, n2, e2) <= float_num(true, n, r)"), t693))
}

///|
let float_div_ft_hi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_DIV_FT_hi")

///|
/// `FLOAT_DIV_FT_hi` (not in the signature of its module)
pub fn float_div_ft_hi() -> @kernel.Thm {
  float_div_ft_hi_c.get()
}

///|
/// FLOAT_DIV_TF_lo
fn step_116() -> Unit raise {
  let t697 = @simp.rewrite_tac(@list.List([float_div_ff_hi()]))
  let t696 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t695 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-(a : Real) <= -(b : Real) * (c : Real)) == (b * c <= a)"))]))
  let t694 = @simp.rewrite_tac(@list.List([@realax.real_div(), @real.real_inv_neg()]))
  let t698 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@float_theory.float_neg_t()])), t694), t695), t696), t697)
  float_div_tf_lo_c.set(@tactics.prove(@term_syntax.parse_term("(e2 : Num) + (k : Num) == (r1 : Num) && min_exp + ((e : Num) + (e1 : Num)) == (r2 : Num) && r2 - r1 == (r : Num) && r1 <= r2 && !((n2 : Num) == 0) && DIV(num_exp((n1 : Num), k), num_exp(n2, 0)) < num_exp((n : Num), e) → float_num(true, n, r) <= float_num(true, n1, e1) / float_num(false, n2, e2)"), t698))
}

///|
let float_div_tf_lo_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_DIV_TF_lo")

///|
/// `FLOAT_DIV_TF_lo` (not in the signature of its module)
pub fn float_div_tf_lo() -> @kernel.Thm {
  float_div_tf_lo_c.get()
}

///|
/// FLOAT_DIV_TF_hi
fn step_117() -> Unit raise {
  let t702 = @simp.rewrite_tac(@list.List([float_div_ff_lo()]))
  let t701 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t700 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-(a : Real) * (b : Real) <= -(c : Real)) == (c <= a * b)"))]))
  let t699 = @simp.rewrite_tac(@list.List([@realax.real_div(), @real.real_inv_neg()]))
  let t703 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@float_theory.float_neg_t()])), t699), t700), t701), t702)
  float_div_tf_hi_c.set(@tactics.prove(@term_syntax.parse_term("(e2 : Num) + (k : Num) == (r1 : Num) && min_exp + ((e : Num) + (e1 : Num)) == (r2 : Num) && r2 - r1 == (r : Num) && r1 <= r2 && !((n2 : Num) == 0) && num_exp((n : Num), e) <= DIV(num_exp((n1 : Num), k), num_exp(n2, 0)) → float_num(true, n1, e1) / float_num(false, n2, e2) <= float_num(true, n, r)"), t703))
}

///|
let float_div_tf_hi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_DIV_TF_hi")

///|
/// `FLOAT_DIV_TF_hi` (not in the signature of its module)
pub fn float_div_tf_hi() -> @kernel.Thm {
  float_div_tf_hi_c.get()
}

///|
/// transform
fn step_118() -> Unit raise {
  let t707 = @simp.pure_rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp()), @float_theory.min_exp_def()]))
  let t704 = @simp.pure_rewrite_rule(@list.List([@class.taut(@term_syntax.parse_term("!(P : Bool) == (P == false)"))]))
  transform_v2_c.set(fn(x708 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x706 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x705 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.undisch_all(t704(x705))
      })(@arith_nat.numerals_to_num(x706))
    })(t707(x708))
  })
}

///|
let transform_v2_c : @lib.Cell[(@kernel.Thm) -> @kernel.Thm raise] = @lib.Cell::new("transform")

///|
/// `transform`
pub fn transform_v2(x : @kernel.Thm) -> @kernel.Thm raise {
  (transform_v2_c.get())(x)
}

///|
/// FLOAT_DIV_FF_hi'
fn step_119() -> Unit raise {
  float_div_ff_hi_p_c.set(transform_v2(float_div_ff_hi()))
}

///|
let float_div_ff_hi_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_DIV_FF_hi'")

///|
/// `FLOAT_DIV_FF_hi'` (not in the signature of its module)
pub fn float_div_ff_hi_p() -> @kernel.Thm {
  float_div_ff_hi_p_c.get()
}

///|
/// FLOAT_DIV_FF_lo'
fn step_120() -> Unit raise {
  float_div_ff_lo_p_c.set(transform_v2(float_div_ff_lo()))
}

///|
let float_div_ff_lo_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_DIV_FF_lo'")

///|
/// `FLOAT_DIV_FF_lo'` (not in the signature of its module)
pub fn float_div_ff_lo_p() -> @kernel.Thm {
  float_div_ff_lo_p_c.get()
}

///|
/// FLOAT_DIV_TT_hi'
fn step_121() -> Unit raise {
  float_div_tt_hi_p_c.set(transform_v2(float_div_tt_hi()))
}

///|
let float_div_tt_hi_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_DIV_TT_hi'")

///|
/// `FLOAT_DIV_TT_hi'` (not in the signature of its module)
pub fn float_div_tt_hi_p() -> @kernel.Thm {
  float_div_tt_hi_p_c.get()
}

///|
/// FLOAT_DIV_TT_lo'
fn step_122() -> Unit raise {
  float_div_tt_lo_p_c.set(transform_v2(float_div_tt_lo()))
}

///|
let float_div_tt_lo_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_DIV_TT_lo'")

///|
/// `FLOAT_DIV_TT_lo'` (not in the signature of its module)
pub fn float_div_tt_lo_p() -> @kernel.Thm {
  float_div_tt_lo_p_c.get()
}

///|
/// FLOAT_DIV_FT_hi'
fn step_123() -> Unit raise {
  float_div_ft_hi_p_c.set(transform_v2(float_div_ft_hi()))
}

///|
let float_div_ft_hi_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_DIV_FT_hi'")

///|
/// `FLOAT_DIV_FT_hi'` (not in the signature of its module)
pub fn float_div_ft_hi_p() -> @kernel.Thm {
  float_div_ft_hi_p_c.get()
}

///|
/// FLOAT_DIV_FT_lo'
fn step_124() -> Unit raise {
  float_div_ft_lo_p_c.set(transform_v2(float_div_ft_lo()))
}

///|
let float_div_ft_lo_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_DIV_FT_lo'")

///|
/// `FLOAT_DIV_FT_lo'` (not in the signature of its module)
pub fn float_div_ft_lo_p() -> @kernel.Thm {
  float_div_ft_lo_p_c.get()
}

///|
/// FLOAT_DIV_TF_hi'
fn step_125() -> Unit raise {
  float_div_tf_hi_p_c.set(transform_v2(float_div_tf_hi()))
}

///|
let float_div_tf_hi_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_DIV_TF_hi'")

///|
/// `FLOAT_DIV_TF_hi'` (not in the signature of its module)
pub fn float_div_tf_hi_p() -> @kernel.Thm {
  float_div_tf_hi_p_c.get()
}

///|
/// FLOAT_DIV_TF_lo'
fn step_126() -> Unit raise {
  float_div_tf_lo_p_c.set(transform_v2(float_div_tf_lo()))
}

///|
let float_div_tf_lo_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_DIV_TF_lo'")

///|
/// `FLOAT_DIV_TF_lo'` (not in the signature of its module)
pub fn float_div_tf_lo_p() -> @kernel.Thm {
  float_div_tf_lo_p_c.get()
}

///|
/// FLOAT_DIV_0x_hi'
fn step_127() -> Unit raise {
  float_div_0x_hi_p_c.set(transform_v2(float_div_0x_hi()))
}

///|
let float_div_0x_hi_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_DIV_0x_hi'")

///|
/// `FLOAT_DIV_0x_hi'` (not in the signature of its module)
pub fn float_div_0x_hi_p() -> @kernel.Thm {
  float_div_0x_hi_p_c.get()
}

///|
/// FLOAT_DIV_0x_lo'
fn step_128() -> Unit raise {
  float_div_0x_lo_p_c.set(transform_v2(float_div_0x_lo()))
}

///|
let float_div_0x_lo_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_DIV_0x_lo'")

///|
/// `FLOAT_DIV_0x_lo'` (not in the signature of its module)
pub fn float_div_0x_lo_p() -> @kernel.Thm {
  float_div_0x_lo_p_c.get()
}

///|
/// `float_div_lo`
pub fn float_div_lo(x709 : Int64, x710 : @kernel.Term, x711 : @kernel.Term) -> @kernel.Thm raise {
  let pp = x709
  let f1 = x710
  let f2 = x711
  let (s1, n1, e1) = dest_float(f1)
  let (s2, n2, e2) = dest_float(f2)
  let n1_eq0_th = @arith_nat.raw_eq0_hash_conv(n1)
  if (@kernel.rand((fn(x712 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x712)
  })(n1_eq0_th)) == @misc_vars.t_const()) {
    let t714 = @list.List([(e1, @misc_vars.e1_var_num()), (f2, @misc_vars.f2_var_real()), (n1, @misc_vars.n1_var_num()), (if (s1 == "T") {
      @misc_vars.t_const()
    } else {
      @misc_vars.f_const()
    }, @misc_vars.s1_var_bool())])
    ((x713 : @kernel.Thm) => @misc_functions.my_prove_hyp(n1_eq0_th, x713))(((x715 : @kernel.Thm) => @kernel.inst_rule(t714, x715))(float_div_0x_lo_p()))
  } else {
    let flag = (s1 == s2)
    let k_tm = @kernel.rand(@arith_nat.mk_small_numeral_array((2L * pp)))
    let num_exp1 = mk_num_exp(n1, k_tm)
    let num_exp2 = mk_num_exp(n2, @misc_vars.zero_const())
    let (div_th, n_tm_2, e_tm_2) = if flag {
      let th = num_exp_op_lo(pp, fn(x716 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        fn(x717 : @kernel.Term) -> @kernel.Thm raise {
          num_exp_div(x716, x717)
        }
      }, num_exp1, num_exp2)
      let (n_tm, e_tm) = dest_num_exp(@equal.lhand(@kernel.concl(th)))
      (th, n_tm, e_tm)
    } else {
      let th_1 = num_exp_op_hi_lt(pp, fn(x718 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        fn(x719 : @kernel.Term) -> @kernel.Thm raise {
          num_exp_div(x718, x719)
        }
      }, num_exp1, num_exp2)
      let (n_tm_1, e_tm_1) = dest_num_exp(@kernel.rand(@kernel.concl(th_1)))
      (th_1, n_tm_1, e_tm_1)
    }
    let r1_th = @arith_nat.raw_add_conv_hash(@basics.mk_binop(@misc_vars.add_op_num(), e2, k_tm))
    let r1_tm = @kernel.rand(@kernel.concl(r1_th))
    let e_plus_e1 = @arith_nat.raw_add_conv_hash(@basics.mk_binop(@misc_vars.add_op_num(), e_tm_2, e1))
    let (ltm, rtm) = @kernel.dest_comb(@kernel.concl(e_plus_e1))
    let r2_th_p = @arith_nat.raw_add_conv_hash(@basics.mk_binop(@misc_vars.add_op_num(), @float_theory.min_exp_num_const(), rtm))
    let r2_th = @kernel.trans(@equal.ap_term(@kernel.mk_comb(@misc_vars.add_op_num(), @float_theory.min_exp_num_const()), e_plus_e1), r2_th_p)
    let r2_tm = @kernel.rand(@kernel.concl(r2_th))
    let (sub_th, le_th) = @arith_nat.raw_sub_and_le_hash_conv(r2_tm)(r1_tm)
    if (@kernel.rand(@kernel.concl(le_th)) != r2_tm) {
      raise Failure("float_div_lo: underflow")
    } else {
      let r_tm = @kernel.rand(@kernel.concl(sub_th))
      let n2_not_zero = @arith_nat.raw_eq0_hash_conv(n2)
      let inst : (@kernel.Thm) -> @kernel.Thm raise = (x720 : @kernel.Thm) => @kernel.inst_rule(@list.List([(r1_tm, @misc_vars.r1_var_num()), (r2_tm, @misc_vars.r2_var_num()), (n1, @misc_vars.n1_var_num()), (e1, @misc_vars.e1_var_num()), (e_tm_2, @misc_vars.e_var_num()), (k_tm, @misc_vars.k_var_num()), (n2, @misc_vars.n2_var_num()), (e2, @misc_vars.e2_var_num()), (n_tm_2, @misc_vars.n_var_num()), (r_tm, @misc_vars.r_var_num())]), x720)
      let th0 = inst(if flag {
        if (s1 == "F") {
          float_div_ff_lo_p()
        } else {
          float_div_tt_lo_p()
        }
      } else {
        if (s1 == "F") {
          float_div_ft_lo_p()
        } else {
          float_div_tf_lo_p()
        }
      })
      let th1 = @misc_functions.my_prove_hyp(n2_not_zero, @misc_functions.my_prove_hyp(div_th, @misc_functions.my_prove_hyp(le_th, th0)))
      @misc_functions.my_prove_hyp(sub_th, @misc_functions.my_prove_hyp(r2_th, @misc_functions.my_prove_hyp(r1_th, th1)))
    }
  }
}

///|
/// `float_div_hi`
pub fn float_div_hi(x721 : Int64, x722 : @kernel.Term, x723 : @kernel.Term) -> @kernel.Thm raise {
  let pp = x721
  let f1 = x722
  let f2 = x723
  let (s1, n1, e1) = dest_float(f1)
  let (s2, n2, e2) = dest_float(f2)
  let n1_eq0_th = @arith_nat.raw_eq0_hash_conv(n1)
  if (@kernel.rand((fn(x724 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x724)
  })(n1_eq0_th)) == @misc_vars.t_const()) {
    let t726 = @list.List([(e1, @misc_vars.e1_var_num()), (f2, @misc_vars.f2_var_real()), (n1, @misc_vars.n1_var_num()), (if (s1 == "T") {
      @misc_vars.t_const()
    } else {
      @misc_vars.f_const()
    }, @misc_vars.s1_var_bool())])
    ((x725 : @kernel.Thm) => @misc_functions.my_prove_hyp(n1_eq0_th, x725))(((x727 : @kernel.Thm) => @kernel.inst_rule(t726, x727))(float_div_0x_hi_p()))
  } else {
    let flag = (s1 == s2)
    let k_tm = @kernel.rand(@arith_nat.mk_small_numeral_array((2L * pp)))
    let num_exp1 = mk_num_exp(n1, k_tm)
    let num_exp2 = mk_num_exp(n2, @misc_vars.zero_const())
    let (div_th, n_tm_2, e_tm_2) = if flag {
      let th = num_exp_op_hi_lt(pp, fn(x728 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        fn(x729 : @kernel.Term) -> @kernel.Thm raise {
          num_exp_div(x728, x729)
        }
      }, num_exp1, num_exp2)
      let (n_tm, e_tm) = dest_num_exp(@kernel.rand(@kernel.concl(th)))
      (th, n_tm, e_tm)
    } else {
      let th_1 = num_exp_op_lo(pp, fn(x730 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        fn(x731 : @kernel.Term) -> @kernel.Thm raise {
          num_exp_div(x730, x731)
        }
      }, num_exp1, num_exp2)
      let (n_tm_1, e_tm_1) = dest_num_exp(@equal.lhand(@kernel.concl(th_1)))
      (th_1, n_tm_1, e_tm_1)
    }
    let r1_th = @arith_nat.raw_add_conv_hash(@basics.mk_binop(@misc_vars.add_op_num(), e2, k_tm))
    let r1_tm = @kernel.rand(@kernel.concl(r1_th))
    let e_plus_e1 = @arith_nat.raw_add_conv_hash(@basics.mk_binop(@misc_vars.add_op_num(), e_tm_2, e1))
    let (ltm, rtm) = @kernel.dest_comb(@kernel.concl(e_plus_e1))
    let r2_th_p = @arith_nat.raw_add_conv_hash(@basics.mk_binop(@misc_vars.add_op_num(), @float_theory.min_exp_num_const(), rtm))
    let r2_th = @kernel.trans(@equal.ap_term(@kernel.mk_comb(@misc_vars.add_op_num(), @float_theory.min_exp_num_const()), e_plus_e1), r2_th_p)
    let r2_tm = @kernel.rand(@kernel.concl(r2_th))
    let (sub_th, le_th) = @arith_nat.raw_sub_and_le_hash_conv(r2_tm)(r1_tm)
    if (@kernel.rand(@kernel.concl(le_th)) != r2_tm) {
      raise Failure("float_div_hi: underflow")
    } else {
      let r_tm = @kernel.rand(@kernel.concl(sub_th))
      let n2_not_zero = @arith_nat.raw_eq0_hash_conv(n2)
      let inst : (@kernel.Thm) -> @kernel.Thm raise = (x732 : @kernel.Thm) => @kernel.inst_rule(@list.List([(r1_tm, @misc_vars.r1_var_num()), (r2_tm, @misc_vars.r2_var_num()), (n1, @misc_vars.n1_var_num()), (e1, @misc_vars.e1_var_num()), (e_tm_2, @misc_vars.e_var_num()), (k_tm, @misc_vars.k_var_num()), (n2, @misc_vars.n2_var_num()), (e2, @misc_vars.e2_var_num()), (n_tm_2, @misc_vars.n_var_num()), (r_tm, @misc_vars.r_var_num())]), x732)
      let th0 = inst(if flag {
        if (s1 == "F") {
          float_div_ff_hi_p()
        } else {
          float_div_tt_hi_p()
        }
      } else {
        if (s1 == "F") {
          float_div_ft_hi_p()
        } else {
          float_div_tf_hi_p()
        }
      })
      let th1 = @misc_functions.my_prove_hyp(n2_not_zero, @misc_functions.my_prove_hyp(div_th, @misc_functions.my_prove_hyp(le_th, th0)))
      @misc_functions.my_prove_hyp(sub_th, @misc_functions.my_prove_hyp(r2_th, @misc_functions.my_prove_hyp(r1_th, th1)))
    }
  }
}

///|
/// FLOAT_ADD_FF
fn step_129() -> Unit raise {
  let t735 = @simp.asm_rewrite_tac(@list.List([@realax.real_of_num_add()]))
  let t734 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) / (b : Real) + (c : Real) / b == (a + c) / b"))]))
  let t733 = @simp.rewrite_tac(@list.List([@float_theory.float(), @realax.real_mul_lid()]))
  let t736 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t733), t734), t735)
  float_add_ff_c.set(@tactics.prove(@term_syntax.parse_term("num_exp((n1 : Num), (e1 : Num)) + num_exp((n2 : Num), (e2 : Num)) == num_exp((n : Num), (e : Num)) → float_num(false, n1, e1) + float_num(false, n2, e2) == float_num(false, n, e)"), t736))
}

///|
let float_add_ff_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_ADD_FF")

///|
/// `FLOAT_ADD_FF` (not in the signature of its module)
pub fn float_add_ff() -> @kernel.Thm {
  float_add_ff_c.get()
}

///|
/// FLOAT_ADD_TT
fn step_130() -> Unit raise {
  let t737 = @simp.rewrite_tac(@list.List([float_add_ff()]))
  let t738 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@float_theory.float_neg_t(), @calc_rat.real_arith(@term_syntax.parse_term("(-(a : Real) + -(b : Real) == -(c : Real)) == (a + b == c)"))])), t737)
  float_add_tt_c.set(@tactics.prove(@term_syntax.parse_term("num_exp((n1 : Num), (e1 : Num)) + num_exp((n2 : Num), (e2 : Num)) == num_exp((n : Num), (e : Num)) → float_num(true, n1, e1) + float_num(true, n2, e2) == float_num(true, n, e)"), t738))
}

///|
let float_add_tt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_ADD_TT")

///|
/// `FLOAT_ADD_TT` (not in the signature of its module)
pub fn float_add_tt() -> @kernel.Thm {
  float_add_tt_c.get()
}

///|
/// FLOAT_ADD_FF_lo
fn step_131() -> Unit raise {
  let t748 = @simp.asm_rewrite_tac(@list.List([@real.real_le_inv_eq(), @realarith.real_pos()]))
  let t747 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t746 = @simp.rewrite_tac(@list.List([@realax.real_div()]))
  let t745 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) / (b : Real) + (c : Real) / b == (a + c) / b"))]))
  let t744 = @simp.asm_rewrite_tac(@list.List([@float_theory.float(), @realax.real_mul_lid()]))
  let t741 = @term_syntax.parse_term("(y : Real) == real_of_num(num_exp((n2 : Num), (e2 : Num)))")
  let t742 = @term_syntax.parse_term("(x : Real) == real_of_num(num_exp((n1 : Num), (e1 : Num)))")
  let t743 = @tactics.map_every(@simp.abbrev_tac, @list.List([@term_syntax.parse_term("(z : Real) == real_of_num(num_exp((n : Num), (e : Num)))"), t742, t741]))
  let t740 = @tactics.repeat_tac(@tactics.strip_tac)
  let t739 = @equal.gsym(@realax.real_of_num_add())
  let t749 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_le()), t739])), t740), t743), t744), t745), t746), t747), t748)
  float_add_ff_lo_c.set(@tactics.prove(@term_syntax.parse_term("num_exp((n : Num), (e : Num)) <= num_exp((n1 : Num), (e1 : Num)) + num_exp((n2 : Num), (e2 : Num)) → float_num(false, n, e) <= float_num(false, n1, e1) + float_num(false, n2, e2)"), t749))
}

///|
let float_add_ff_lo_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_ADD_FF_lo")

///|
/// `FLOAT_ADD_FF_lo` (not in the signature of its module)
pub fn float_add_ff_lo() -> @kernel.Thm {
  float_add_ff_lo_c.get()
}

///|
/// FLOAT_ADD_FF_hi
fn step_132() -> Unit raise {
  let t759 = @simp.asm_rewrite_tac(@list.List([@real.real_le_inv_eq(), @realarith.real_pos()]))
  let t758 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t757 = @simp.rewrite_tac(@list.List([@realax.real_div()]))
  let t756 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) / (b : Real) + (c : Real) / b == (a + c) / b"))]))
  let t755 = @simp.asm_rewrite_tac(@list.List([@float_theory.float(), @realax.real_mul_lid()]))
  let t752 = @term_syntax.parse_term("(y : Real) == real_of_num(num_exp((n2 : Num), (e2 : Num)))")
  let t753 = @term_syntax.parse_term("(x : Real) == real_of_num(num_exp((n1 : Num), (e1 : Num)))")
  let t754 = @tactics.map_every(@simp.abbrev_tac, @list.List([@term_syntax.parse_term("(z : Real) == real_of_num(num_exp((n : Num), (e : Num)))"), t753, t752]))
  let t751 = @tactics.repeat_tac(@tactics.strip_tac)
  let t750 = @equal.gsym(@realax.real_of_num_add())
  let t760 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_le()), t750])), t751), t754), t755), t756), t757), t758), t759)
  float_add_ff_hi_c.set(@tactics.prove(@term_syntax.parse_term("num_exp((n1 : Num), (e1 : Num)) + num_exp((n2 : Num), (e2 : Num)) <= num_exp((n : Num), (e : Num)) → float_num(false, n1, e1) + float_num(false, n2, e2) <= float_num(false, n, e)"), t760))
}

///|
let float_add_ff_hi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_ADD_FF_hi")

///|
/// `FLOAT_ADD_FF_hi` (not in the signature of its module)
pub fn float_add_ff_hi() -> @kernel.Thm {
  float_add_ff_hi_c.get()
}

///|
/// FLOAT_ADD_TT_lo
fn step_133() -> Unit raise {
  let t761 = @simp.rewrite_tac(@list.List([float_add_ff_hi()]))
  let t762 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@float_theory.float_neg_t(), @calc_rat.real_arith(@term_syntax.parse_term("(-(a : Real) <= -(b : Real) + -(c : Real)) == (b + c <= a)"))])), t761)
  float_add_tt_lo_c.set(@tactics.prove(@term_syntax.parse_term("num_exp((n1 : Num), (e1 : Num)) + num_exp((n2 : Num), (e2 : Num)) <= num_exp((n : Num), (e : Num)) → float_num(true, n, e) <= float_num(true, n1, e1) + float_num(true, n2, e2)"), t762))
}

///|
let float_add_tt_lo_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_ADD_TT_lo")

///|
/// `FLOAT_ADD_TT_lo` (not in the signature of its module)
pub fn float_add_tt_lo() -> @kernel.Thm {
  float_add_tt_lo_c.get()
}

///|
/// FLOAT_ADD_TT_hi
fn step_134() -> Unit raise {
  let t763 = @simp.rewrite_tac(@list.List([float_add_ff_lo()]))
  let t764 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@float_theory.float_neg_t(), @calc_rat.real_arith(@term_syntax.parse_term("(-(b : Real) + -(c : Real) <= -(a : Real)) == (a <= b + c)"))])), t763)
  float_add_tt_hi_c.set(@tactics.prove(@term_syntax.parse_term("num_exp((n : Num), (e : Num)) <= num_exp((n1 : Num), (e1 : Num)) + num_exp((n2 : Num), (e2 : Num)) → float_num(true, n1, e1) + float_num(true, n2, e2) <= float_num(true, n, e)"), t764))
}

///|
let float_add_tt_hi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_ADD_TT_hi")

///|
/// `FLOAT_ADD_TT_hi` (not in the signature of its module)
pub fn float_add_tt_hi() -> @kernel.Thm {
  float_add_tt_hi_c.get()
}

///|
/// FLOAT_ADD_FT_F_lo
fn step_135() -> Unit raise {
  let t770 = @simp.rewrite_tac(@list.List([@num_exp_theory.num_exp(), @float_theory.min_exp_def(), @arith.mult_clauses(), @equal.gsym(@calc_int.real_of_num_pow())]))
  let t768 = @equal.gsym(@real.real_of_num_sub())
  let t769 = @simp.asm_simp_tac(@list.List([@equal.gsym(@realax.real_of_num_le()), t768]))
  let t767 = @simp.asm_rewrite_tac(@list.List([@float_theory.float_neg_t(), @float_theory.float(), @realax.real_mul_lid()]))
  let t765 = @term_syntax.parse_term("(y : Num) == num_exp((n2 : Num), (e2 : Num))")
  let t766 = @term_syntax.parse_term("(x : Num) == num_exp((n1 : Num), (e1 : Num))")
  let t771 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@simp.abbrev_tac, @list.List([@term_syntax.parse_term("(z : Num) == num_exp((n : Num), (e : Num))"), t766, t765])), t767), @tactics.disch_tac), t769), t770), @calc_rat.real_arith_tac)
  float_add_ft_f_lo_c.set(@tactics.prove(@term_syntax.parse_term("num_exp((n2 : Num), (e2 : Num)) <= num_exp((n1 : Num), (e1 : Num)) → num_exp((n : Num), (e : Num)) <= num_exp(n1, e1) - num_exp(n2, e2) → float_num(false, n, e) <= float_num(false, n1, e1) + float_num(true, n2, e2)"), t771))
}

///|
let float_add_ft_f_lo_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_ADD_FT_F_lo")

///|
/// `FLOAT_ADD_FT_F_lo` (not in the signature of its module)
pub fn float_add_ft_f_lo() -> @kernel.Thm {
  float_add_ft_f_lo_c.get()
}

///|
/// FLOAT_ADD_FT_T_lo
fn step_136() -> Unit raise {
  let t777 = @simp.rewrite_tac(@list.List([@num_exp_theory.num_exp(), @float_theory.min_exp_def(), @arith.mult_clauses(), @equal.gsym(@calc_int.real_of_num_pow())]))
  let t775 = @equal.gsym(@real.real_of_num_sub())
  let t776 = @simp.asm_simp_tac(@list.List([@equal.gsym(@realax.real_of_num_le()), t775]))
  let t774 = @simp.asm_rewrite_tac(@list.List([@float_theory.float_neg_t(), @float_theory.float(), @realax.real_mul_lid()]))
  let t772 = @term_syntax.parse_term("(y : Num) == num_exp((n2 : Num), (e2 : Num))")
  let t773 = @term_syntax.parse_term("(x : Num) == num_exp((n1 : Num), (e1 : Num))")
  let t778 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@simp.abbrev_tac, @list.List([@term_syntax.parse_term("(z : Num) == num_exp((n : Num), (e : Num))"), t773, t772])), t774), @tactics.disch_tac), t776), t777), @calc_rat.real_arith_tac)
  float_add_ft_t_lo_c.set(@tactics.prove(@term_syntax.parse_term("num_exp((n1 : Num), (e1 : Num)) <= num_exp((n2 : Num), (e2 : Num)) → num_exp(n2, e2) - num_exp(n1, e1) <= num_exp((n : Num), (e : Num)) → float_num(true, n, e) <= float_num(false, n1, e1) + float_num(true, n2, e2)"), t778))
}

///|
let float_add_ft_t_lo_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_ADD_FT_T_lo")

///|
/// `FLOAT_ADD_FT_T_lo` (not in the signature of its module)
pub fn float_add_ft_t_lo() -> @kernel.Thm {
  float_add_ft_t_lo_c.get()
}

///|
/// FLOAT_ADD_FT_F_hi
fn step_137() -> Unit raise {
  let t779 = @simp.rewrite_tac(@list.List([@equal.gsym(@float_theory.float_neg_t()), float_add_ft_t_lo()]))
  let t780 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@float_theory.float_neg_t(), @calc_rat.real_arith(@term_syntax.parse_term("((a : Real) + -(b : Real) <= (c : Real)) == (-c <= b + -a)"))])), t779)
  float_add_ft_f_hi_c.set(@tactics.prove(@term_syntax.parse_term("num_exp((n2 : Num), (e2 : Num)) <= num_exp((n1 : Num), (e1 : Num)) → num_exp(n1, e1) - num_exp(n2, e2) <= num_exp((n : Num), (e : Num)) → float_num(false, n1, e1) + float_num(true, n2, e2) <= float_num(false, n, e)"), t780))
}

///|
let float_add_ft_f_hi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_ADD_FT_F_hi")

///|
/// `FLOAT_ADD_FT_F_hi` (not in the signature of its module)
pub fn float_add_ft_f_hi() -> @kernel.Thm {
  float_add_ft_f_hi_c.get()
}

///|
/// FLOAT_ADD_FT_T_hi
fn step_138() -> Unit raise {
  let t781 = @simp.rewrite_tac(@list.List([@equal.gsym(@float_theory.float_neg_t()), float_add_ft_f_lo()]))
  let t782 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@float_theory.float_neg_t(), @calc_rat.real_arith(@term_syntax.parse_term("((a : Real) + -(b : Real) <= -(c : Real)) == (c <= b + -a)"))])), t781)
  float_add_ft_t_hi_c.set(@tactics.prove(@term_syntax.parse_term("num_exp((n1 : Num), (e1 : Num)) <= num_exp((n2 : Num), (e2 : Num)) → num_exp((n : Num), (e : Num)) <= num_exp(n2, e2) - num_exp(n1, e1) → float_num(false, n1, e1) + float_num(true, n2, e2) <= float_num(true, n, e)"), t782))
}

///|
let float_add_ft_t_hi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_ADD_FT_T_hi")

///|
/// `FLOAT_ADD_FT_T_hi` (not in the signature of its module)
pub fn float_add_ft_t_hi() -> @kernel.Thm {
  float_add_ft_t_hi_c.get()
}

///|
/// REAL_ADD_COMM
fn step_139() -> Unit raise {
  real_add_comm_c.set(@bool.conjunct1(@calc_int.real_add_ac()))
}

///|
let real_add_comm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_ADD_COMM")

///|
/// `REAL_ADD_COMM` (not in the signature of its module)
pub fn real_add_comm() -> @kernel.Thm {
  real_add_comm_c.get()
}

///|
/// transform
fn step_140() -> Unit raise {
  let t783 = @simp.rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp())]))
  transform_v3_c.set(fn(x785 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x784 : @kernel.Thm) -> @kernel.Thm raise {
      @bool.undisch_all(t783(x784))
    })(@arith_nat.numerals_to_num(x785))
  })
}

///|
let transform_v3_c : @lib.Cell[(@kernel.Thm) -> @kernel.Thm raise] = @lib.Cell::new("transform")

///|
/// `transform`
pub fn transform_v3(x : @kernel.Thm) -> @kernel.Thm raise {
  (transform_v3_c.get())(x)
}

///|
/// FLOAT_ADD_FF_hi'
fn step_141() -> Unit raise {
  float_add_ff_hi_p_c.set(transform_v3(float_add_ff_hi()))
}

///|
let float_add_ff_hi_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_ADD_FF_hi'")

///|
/// `FLOAT_ADD_FF_hi'` (not in the signature of its module)
pub fn float_add_ff_hi_p() -> @kernel.Thm {
  float_add_ff_hi_p_c.get()
}

///|
/// FLOAT_ADD_FF_lo'
fn step_142() -> Unit raise {
  float_add_ff_lo_p_c.set(transform_v3(float_add_ff_lo()))
}

///|
let float_add_ff_lo_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_ADD_FF_lo'")

///|
/// `FLOAT_ADD_FF_lo'` (not in the signature of its module)
pub fn float_add_ff_lo_p() -> @kernel.Thm {
  float_add_ff_lo_p_c.get()
}

///|
/// FLOAT_ADD_TT_hi'
fn step_143() -> Unit raise {
  float_add_tt_hi_p_c.set(transform_v3(float_add_tt_hi()))
}

///|
let float_add_tt_hi_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_ADD_TT_hi'")

///|
/// `FLOAT_ADD_TT_hi'` (not in the signature of its module)
pub fn float_add_tt_hi_p() -> @kernel.Thm {
  float_add_tt_hi_p_c.get()
}

///|
/// FLOAT_ADD_TT_lo'
fn step_144() -> Unit raise {
  float_add_tt_lo_p_c.set(transform_v3(float_add_tt_lo()))
}

///|
let float_add_tt_lo_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_ADD_TT_lo'")

///|
/// `FLOAT_ADD_TT_lo'` (not in the signature of its module)
pub fn float_add_tt_lo_p() -> @kernel.Thm {
  float_add_tt_lo_p_c.get()
}

///|
/// FLOAT_ADD_FT_F_lo'
fn step_145() -> Unit raise {
  float_add_ft_f_lo_p_c.set(transform_v3(float_add_ft_f_lo()))
}

///|
let float_add_ft_f_lo_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_ADD_FT_F_lo'")

///|
/// `FLOAT_ADD_FT_F_lo'` (not in the signature of its module)
pub fn float_add_ft_f_lo_p() -> @kernel.Thm {
  float_add_ft_f_lo_p_c.get()
}

///|
/// FLOAT_ADD_FT_T_lo'
fn step_146() -> Unit raise {
  float_add_ft_t_lo_p_c.set(transform_v3(float_add_ft_t_lo()))
}

///|
let float_add_ft_t_lo_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_ADD_FT_T_lo'")

///|
/// `FLOAT_ADD_FT_T_lo'` (not in the signature of its module)
pub fn float_add_ft_t_lo_p() -> @kernel.Thm {
  float_add_ft_t_lo_p_c.get()
}

///|
/// FLOAT_ADD_FT_F_hi'
fn step_147() -> Unit raise {
  float_add_ft_f_hi_p_c.set(transform_v3(float_add_ft_f_hi()))
}

///|
let float_add_ft_f_hi_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_ADD_FT_F_hi'")

///|
/// `FLOAT_ADD_FT_F_hi'` (not in the signature of its module)
pub fn float_add_ft_f_hi_p() -> @kernel.Thm {
  float_add_ft_f_hi_p_c.get()
}

///|
/// FLOAT_ADD_FT_T_hi'
fn step_148() -> Unit raise {
  float_add_ft_t_hi_p_c.set(transform_v3(float_add_ft_t_hi()))
}

///|
let float_add_ft_t_hi_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_ADD_FT_T_hi'")

///|
/// `FLOAT_ADD_FT_T_hi'` (not in the signature of its module)
pub fn float_add_ft_t_hi_p() -> @kernel.Thm {
  float_add_ft_t_hi_p_c.get()
}

///|
/// `float_add_lo`
pub fn float_add_lo(x786 : Int64, x787 : @kernel.Term, x788 : @kernel.Term) -> @kernel.Thm raise {
  let pp = x786
  let f1 = x787
  let f2 = x788
  let (s1, n1, e1) = dest_float(f1)
  let (s2, n2, e2) = dest_float(f2)
  if (s1 == s2) {
    let num_exp1 = mk_num_exp(n1, e1)
    let num_exp2 = mk_num_exp(n2, e2)
    if (s1 == "F") {
      let add_th = num_exp_op_lo(pp, fn(x789 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        fn(x790 : @kernel.Term) -> @kernel.Thm raise {
          num_exp_add(x789, x790)
        }
      }, num_exp1, num_exp2)
      let (n_tm, e_tm) = dest_num_exp(@equal.lhand(@kernel.concl(add_th)))
      let th0 = @kernel.inst_rule(@list.List([(e_tm, @misc_vars.e_var_num()), (n_tm, @misc_vars.n_var_num()), (n1, @misc_vars.n1_var_num()), (e1, @misc_vars.e1_var_num()), (n2, @misc_vars.n2_var_num()), (e2, @misc_vars.e2_var_num())]), float_add_ff_lo_p())
      @misc_functions.my_prove_hyp(add_th, th0)
    } else {
      let add_th_1 = num_exp_op_hi(pp, fn(x791 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        fn(x792 : @kernel.Term) -> @kernel.Thm raise {
          num_exp_add(x791, x792)
        }
      }, num_exp1, num_exp2)
      let (n_tm_1, e_tm_1) = dest_num_exp(@kernel.rand(@kernel.concl(add_th_1)))
      let th0_1 = @kernel.inst_rule(@list.List([(e_tm_1, @misc_vars.e_var_num()), (n_tm_1, @misc_vars.n_var_num()), (n1, @misc_vars.n1_var_num()), (e1, @misc_vars.e1_var_num()), (n2, @misc_vars.n2_var_num()), (e2, @misc_vars.e2_var_num())]), float_add_tt_lo_p())
      @misc_functions.my_prove_hyp(add_th_1, th0_1)
    }
  } else {
    let (th0_2, n1_1, e1_1, n2_1, e2_1) = if (s1 == "T") {
      (@kernel.inst_rule(@list.List([(f2, @misc_vars.m_var_real()), (f1, @misc_vars.n_var_real())]), real_add_comm()), n2, e2, n1, e1)
    } else {
      (@kernel.refl(@basics.mk_binop(@misc_vars.add_op_real(), f1, f2)), n1, e1, n2, e2)
    }
    let num_exp1_1 = mk_num_exp(n1_1, e1_1)
    let num_exp2_1 = mk_num_exp(n2_1, e2_1)
    let (sub_th, le_th) = num_exp_sub(num_exp1_1, num_exp2_1)
    let sub_tm = @kernel.rand(@kernel.concl(sub_th))
    if (@kernel.rand(@kernel.concl(le_th)) == num_exp1_1) {
      let lo_th = num_exp_lo(pp, sub_tm)
      let (n_tm_2, e_tm_2) = dest_num_exp(@equal.lhand(@kernel.concl(lo_th)))
      let t793 = @equal.sym(sub_th)
      let lo_sub_th = @kernel.eq_mp(@equal.ap_term(@kernel.rator(@kernel.concl(lo_th)), t793), lo_th)
      let th1 = @kernel.inst_rule(@list.List([(n1_1, @misc_vars.n1_var_num()), (e1_1, @misc_vars.e1_var_num()), (n2_1, @misc_vars.n2_var_num()), (e2_1, @misc_vars.e2_var_num()), (n_tm_2, @misc_vars.n_var_num()), (e_tm_2, @misc_vars.e_var_num())]), float_add_ft_f_lo_p())
      let th2 = @misc_functions.my_prove_hyp(lo_sub_th, @misc_functions.my_prove_hyp(le_th, th1))
      @kernel.eq_mp(@equal.ap_term(@kernel.rator(@kernel.concl(th2)), th0_2), th2)
    } else {
      let hi_th = num_exp_hi(pp, sub_tm)
      let (n_tm_3, e_tm_3) = dest_num_exp(@kernel.rand(@kernel.concl(hi_th)))
      let t794 = @kernel.rand(@kernel.concl(hi_th))
      let hi_sub_th = @kernel.eq_mp(@equal.sym(@equal.ap_thm(@equal.ap_term(@misc_vars.le_op_num(), sub_th), t794)), hi_th)
      let th1_1 = @kernel.inst_rule(@list.List([(n1_1, @misc_vars.n1_var_num()), (e1_1, @misc_vars.e1_var_num()), (n2_1, @misc_vars.n2_var_num()), (e2_1, @misc_vars.e2_var_num()), (n_tm_3, @misc_vars.n_var_num()), (e_tm_3, @misc_vars.e_var_num())]), float_add_ft_t_lo_p())
      let th2_1 = @misc_functions.my_prove_hyp(hi_sub_th, @misc_functions.my_prove_hyp(le_th, th1_1))
      @kernel.eq_mp(@equal.ap_term(@kernel.rator(@kernel.concl(th2_1)), th0_2), th2_1)
    }
  }
}

///|
/// `float_add_hi`
pub fn float_add_hi(x795 : Int64, x796 : @kernel.Term, x797 : @kernel.Term) -> @kernel.Thm raise {
  let pp = x795
  let f1 = x796
  let f2 = x797
  let (s1, n1, e1) = dest_float(f1)
  let (s2, n2, e2) = dest_float(f2)
  if (s1 == s2) {
    let num_exp1 = mk_num_exp(n1, e1)
    let num_exp2 = mk_num_exp(n2, e2)
    if (s1 == "F") {
      let add_th = num_exp_op_hi(pp, fn(x798 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        fn(x799 : @kernel.Term) -> @kernel.Thm raise {
          num_exp_add(x798, x799)
        }
      }, num_exp1, num_exp2)
      let (n_tm, e_tm) = dest_num_exp(@kernel.rand(@kernel.concl(add_th)))
      let th0 = @kernel.inst_rule(@list.List([(e_tm, @misc_vars.e_var_num()), (n_tm, @misc_vars.n_var_num()), (n1, @misc_vars.n1_var_num()), (e1, @misc_vars.e1_var_num()), (n2, @misc_vars.n2_var_num()), (e2, @misc_vars.e2_var_num())]), float_add_ff_hi_p())
      @misc_functions.my_prove_hyp(add_th, th0)
    } else {
      let add_th_1 = num_exp_op_lo(pp, fn(x800 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        fn(x801 : @kernel.Term) -> @kernel.Thm raise {
          num_exp_add(x800, x801)
        }
      }, num_exp1, num_exp2)
      let (n_tm_1, e_tm_1) = dest_num_exp(@equal.lhand(@kernel.concl(add_th_1)))
      let th0_1 = @kernel.inst_rule(@list.List([(e_tm_1, @misc_vars.e_var_num()), (n_tm_1, @misc_vars.n_var_num()), (n1, @misc_vars.n1_var_num()), (e1, @misc_vars.e1_var_num()), (n2, @misc_vars.n2_var_num()), (e2, @misc_vars.e2_var_num())]), float_add_tt_hi_p())
      @misc_functions.my_prove_hyp(add_th_1, th0_1)
    }
  } else {
    let (th0_2, n1_1, e1_1, n2_1, e2_1) = if (s1 == "T") {
      (@kernel.inst_rule(@list.List([(f2, @misc_vars.m_var_real()), (f1, @misc_vars.n_var_real())]), real_add_comm()), n2, e2, n1, e1)
    } else {
      (@kernel.refl(@basics.mk_binop(@misc_vars.add_op_real(), f1, f2)), n1, e1, n2, e2)
    }
    let num_exp1_1 = mk_num_exp(n1_1, e1_1)
    let num_exp2_1 = mk_num_exp(n2_1, e2_1)
    let (sub_th, le_th) = num_exp_sub(num_exp1_1, num_exp2_1)
    let sub_tm = @kernel.rand(@kernel.concl(sub_th))
    if (@kernel.rand(@kernel.concl(le_th)) == num_exp1_1) {
      let hi_th = num_exp_hi(pp, sub_tm)
      let (n_tm_2, e_tm_2) = dest_num_exp(@kernel.rand(@kernel.concl(hi_th)))
      let t802 = @kernel.rand(@kernel.concl(hi_th))
      let hi_sub_th = @kernel.eq_mp(@equal.sym(@equal.ap_thm(@equal.ap_term(@misc_vars.le_op_num(), sub_th), t802)), hi_th)
      let th1 = @kernel.inst_rule(@list.List([(n1_1, @misc_vars.n1_var_num()), (e1_1, @misc_vars.e1_var_num()), (n2_1, @misc_vars.n2_var_num()), (e2_1, @misc_vars.e2_var_num()), (n_tm_2, @misc_vars.n_var_num()), (e_tm_2, @misc_vars.e_var_num())]), float_add_ft_f_hi_p())
      let th2 = @misc_functions.my_prove_hyp(hi_sub_th, @misc_functions.my_prove_hyp(le_th, th1))
      let t803 = @kernel.rand(@kernel.concl(th2))
      @kernel.eq_mp(@equal.ap_thm(@equal.ap_term(@misc_vars.le_op_real(), th0_2), t803), th2)
    } else {
      let lo_th = num_exp_lo(pp, sub_tm)
      let (n_tm_3, e_tm_3) = dest_num_exp(@equal.lhand(@kernel.concl(lo_th)))
      let t804 = @equal.sym(sub_th)
      let lo_sub_th = @kernel.eq_mp(@equal.ap_term(@kernel.rator(@kernel.concl(lo_th)), t804), lo_th)
      let th1_1 = @kernel.inst_rule(@list.List([(n1_1, @misc_vars.n1_var_num()), (e1_1, @misc_vars.e1_var_num()), (n2_1, @misc_vars.n2_var_num()), (e2_1, @misc_vars.e2_var_num()), (n_tm_3, @misc_vars.n_var_num()), (e_tm_3, @misc_vars.e_var_num())]), float_add_ft_t_hi_p())
      let th2_1 = @misc_functions.my_prove_hyp(lo_sub_th, @misc_functions.my_prove_hyp(le_th, th1_1))
      let t805 = @kernel.rand(@kernel.concl(th2_1))
      @kernel.eq_mp(@equal.ap_thm(@equal.ap_term(@misc_vars.le_op_real(), th0_2), t805), th2_1)
    }
  }
}

///|
/// FLOAT_SUB_F_EQ_ADD
fn step_149() -> Unit raise {
  let t807 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@float_theory.float_neg_t()])), @calc_rat.real_arith_tac)
  let t808 = (@term_syntax.parse_term("(f1 : Real) - float_num(false, (n2 : Num), (e2 : Num)) == f1 + float_num(true, n2, e2)"), t807)
  float_sub_f_eq_add_c.set(@equal.sym((fn(x806 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x806.0, x806.1)
  })(t808)))
}

///|
let float_sub_f_eq_add_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_SUB_F_EQ_ADD")

///|
/// `FLOAT_SUB_F_EQ_ADD` (not in the signature of its module)
pub fn float_sub_f_eq_add() -> @kernel.Thm {
  float_sub_f_eq_add_c.get()
}

///|
/// FLOAT_SUB_T_EQ_ADD
fn step_150() -> Unit raise {
  let t810 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@float_theory.float_neg_t()])), @calc_rat.real_arith_tac)
  let t811 = (@term_syntax.parse_term("(f1 : Real) - float_num(true, (n2 : Num), (e2 : Num)) == f1 + float_num(false, n2, e2)"), t810)
  float_sub_t_eq_add_c.set(@equal.sym((fn(x809 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x809.0, x809.1)
  })(t811)))
}

///|
let float_sub_t_eq_add_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_SUB_T_EQ_ADD")

///|
/// `FLOAT_SUB_T_EQ_ADD` (not in the signature of its module)
pub fn float_sub_t_eq_add() -> @kernel.Thm {
  float_sub_t_eq_add_c.get()
}

///|
/// `float_sub_lo`
pub fn float_sub_lo(x812 : Int64, x813 : @kernel.Term, x814 : @kernel.Term) -> @kernel.Thm raise {
  let pp = x812
  let f1 = x813
  let f2 = x814
  let (s2, n2, e2) = dest_float(f2)
  let th0 = @kernel.inst_rule(@list.List([(f1, @misc_vars.f1_var_real()), (n2, @misc_vars.n2_var_num()), (e2, @misc_vars.e2_var_num())]), if (s2 == "F") {
    float_sub_f_eq_add()
  } else {
    float_sub_t_eq_add()
  })
  let (ltm, f2_tm) = @kernel.dest_comb(@equal.lhand(@kernel.concl(th0)))
  let f1_tm = @kernel.rand(ltm)
  let lo_th = float_add_lo(pp, f1_tm, f2_tm)
  @kernel.eq_mp(@equal.ap_term(@kernel.rator(@kernel.concl(lo_th)), th0), lo_th)
}

///|
/// `float_sub_hi`
pub fn float_sub_hi(x815 : Int64, x816 : @kernel.Term, x817 : @kernel.Term) -> @kernel.Thm raise {
  let pp = x815
  let f1 = x816
  let f2 = x817
  let (s2, n2, e2) = dest_float(f2)
  let th0 = @kernel.inst_rule(@list.List([(f1, @misc_vars.f1_var_real()), (n2, @misc_vars.n2_var_num()), (e2, @misc_vars.e2_var_num())]), if (s2 == "F") {
    float_sub_f_eq_add()
  } else {
    float_sub_t_eq_add()
  })
  let (ltm, f2_tm) = @kernel.dest_comb(@equal.lhand(@kernel.concl(th0)))
  let f1_tm = @kernel.rand(ltm)
  let hi_th = float_add_hi(pp, f1_tm, f2_tm)
  let t818 = @kernel.rand(@kernel.concl(hi_th))
  @kernel.eq_mp(@equal.ap_thm(@equal.ap_term(@misc_vars.le_op_real(), th0), t818), hi_th)
}

///|
/// FLOAT_PRE_EXP
fn step_151() -> Unit raise {
  let t838 = @simp.rewrite_tac(@list.List([@arith.exp()]))
  let t837 = @tactics.disch_then(fn(x835 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x835
    @tactics.conv_tac(@equal.land_conv(@simp.once_rewrite_conv(@list.List([th_1]))))
  })
  let t834 = @list.List([@tactics.then_tac(@tactics.pop_assum(fn(x831 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s832 = @tactics.mp_tac(x831)
    fn(x833 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s832(x833)
    }
  }), @int.arith_tac), @tactics.all_tac])
  let t830 = @tactics.subgoal_then(@term_syntax.parse_term("(e : Num) == SUC(PRE(e))"), fn(x827 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s828 = @tactics.mp_tac(x827)
    fn(x829 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s828(x829)
    }
  })
  let t826 = @simp.rewrite_tac(@list.List([@num_exp_theory.num_exp(), b0_thm(), @realax.real_of_num_eq()]))
  let t825 = @simp.rewrite_tac(@list.List([@float_theory.float(), @realax.real_mul_lid(), @realax.real_div(), @real.real_eq_mul_rcancel()]))
  let t839 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.pop_assum(fn(x823 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x823
    @simp.rewrite_tac(@list.List([@equal.sym(th)]))
  })), t825), @tactics.disj1_tac), t826), t830), t834), t837), t838), @int.arith_tac)
  let t820 = @term_syntax.parse_term("(e1 : Num)")
  let t819 = @kernel.mk_comb(b0_const(), @misc_vars.m_var_num())
  let t821 = @kernel.mk_comb(@kernel.mk_comb(@term_syntax.parse_term("float_num(false)"), t819), t820)
  let t822 = @basics.mk_eq(@term_syntax.parse_term("float_num(false, (m : Num), (e : Num))"), t821)
  float_pre_exp_c.set(@tactics.prove(@bool.mk_imp(@term_syntax.parse_term("!((e : Num) == 0) && PRE(e) == (e1 : Num)"), t822), t839))
}

///|
let float_pre_exp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_PRE_EXP")

///|
/// `FLOAT_PRE_EXP` (not in the signature of its module)
pub fn float_pre_exp() -> @kernel.Thm {
  float_pre_exp_c.get()
}

///|
/// DIV2_EVEN_lemma
fn step_152() -> Unit raise {
  let t842 = @tactics.match_mp_tac(@arith.div_mult())
  let t841 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(x : Num) == (y : Num) → 2 * x == 2 * y")))
  let t840 = @simp.asm_rewrite_tac(@list.List([]))
  let t843 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@arith.even_exists()]))), @tactics.strip_tac), t840), t841), t842), @int.arith_tac)
  div2_even_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, EVEN(n) → 2 * DIV(n, 2) == n"), t843))
}

///|
let div2_even_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DIV2_EVEN_lemma")

///|
/// `DIV2_EVEN_lemma` (not in the signature of its module)
pub fn div2_even_lemma() -> @kernel.Thm {
  div2_even_lemma_c.get()
}

///|
/// FLOAT_SQRT_EVEN_lo
fn step_153() -> Unit raise {
  let t955 = @tactics.match_mp_tac(@real.real_pow_le())
  let t954 = @tactics.match_mp_tac(@real.real_le_inv())
  let t952 = @tactics.match_mp_tac(@real.real_pow_le())
  let t950 = @simp.rewrite_tac(@list.List([@real.real_of_num_lt(), @arith.exp_lt_0()]))
  let t949 = @simp.asm_rewrite_tac(@list.List([@realax.real_of_num_mul(), @calc_int.real_of_num_pow(), @realax.real_of_num_le()]))
  let t948 = @tactics.disch_then(@tactics.match_mp_tac)
  let t946 = @equal.gsym(@calc_int.real_of_num_pow())
  let t947 = @simp.rewrite_tac(@list.List([@num_exp_theory.num_exp(), @equal.gsym(@realax.real_of_num_mul()), t946, @realax.real_mul_lid()]))
  let t940 = @term_syntax.parse_term("real_of_num((m : Num))")
  let t941 = @term_syntax.parse_term("real_of_num((f1 : Num) * f1)")
  let t942 = @list.List([@term_syntax.parse_term("real_of_num(num_exp(1, 2 * (p : Num)))"), t941, t940])
  let t945 = @tactics.disch_then(fn(x944 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x937 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s938 = @tactics.mp_tac(x937)
      fn(x939 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s938(x939)
      }
    })(((x943 : @kernel.Thm) => @bool.specl(t942, x943))(x944))
  })
  let t935 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) → !(x == real_of_num(0))")), @realax.real_mul_linv(), @realarith.real_mul_rid()]))
  let t934 = @tactics.disch_then(fn(x931 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_9 = x931
    let t933 = @equal.gsym(@realax.real_mul_assoc())
    @simp.rewrite_tac(@list.List([@equal.sym(th_9), t933]))
  })
  let t930 = @simp.asm_rewrite_tac(@list.List([]))
  let t927 = @term_syntax.parse_term("(x : Real)")
  let t928 = @term_syntax.parse_term("(z : Real)")
  let t929 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(y : Real) * inv((x : Real))"), t928, t927]), @real.real_le_rmul_eq()))
  let t936 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t929), t930), t934), t935), @tactics.all_tac])
  let t951 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, ∀ z : Real, real_of_num(0) < x && y <= z * x → y * inv(x) <= z"), fn(x924 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s925 = @tactics.mp_tac(x924)
    fn(x926 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s925(x926)
    }
  }), t936), t945), t947), t948), t949), t950), @int.arith_tac), @tactics.all_tac])
  let t923 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t922 = @simp.rewrite_tac(@list.List([@realax.real_mul_assoc()]))
  let t921 = @tactics.disch_then(fn(x919 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_8 = x919
    @simp.rewrite_tac(@list.List([@equal.sym(th_8)]))
  })
  let t916 = @equal.gsym(@calc_int.real_of_num_pow())
  let t917 = @equal.gsym(@realax.real_of_num_mul())
  let t918 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_eq()), t917, t916]))
  let t915 = @tactics.first_x_assum(fn(x914 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x905 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s906 = @tactics.mp_tac(x905)
      fn(x907 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s906(x907)
      }
    })(((x913 : @kernel.Thm) => @lib.check(fn(x908 : @kernel.Thm) -> Bool raise {
      let th_7 = x908
      ((fn(x911 : @kernel.Term) -> String raise {
        (fn(x910 : @kernel.Term) -> String raise {
          (fn(x909 : (String, @kernel.HolType)) -> String raise {
            x909.0
          })(@kernel.dest_var(x910))
        })(@equal.lhand(x911))
      })((fn(x912 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x912)
      })(th_7)) == "f1")
    }, x913))(x914))
  })
  let t904 = @tactics.disch_then(fn(x902 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_6 = x902
    @simp.simp_tac(@list.List([th_6, @real.real_mul_rinv(), @realax.real_mul_lid()]))
  })
  let t900 = @equal.gsym(@realax.real_of_num_mul())
  let t901 = @simp.rewrite_tac(@list.List([@num_exp_theory.num_exp(), @realax.real_mul_lid(), @equal.gsym(@calc_int.real_of_num_pow()), t900]))
  let t899 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.real_of_num_eq(), @num_exp_theory.num_exp_eq_0()])), @int.arith_tac), @tactics.all_tac])
  let t898 = @tactics.subgoal_then(@term_syntax.parse_term("!(real_of_num(num_exp(1, min_exp)) == real_of_num(0))"), fn(x895 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s896 = @tactics.mp_tac(x895)
    fn(x897 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s896(x897)
    }
  })
  let t894 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(n : Real) * n * ((e : Real) * e * ((x : Real) * (y : Real)) * (z : Real) * (u : Real)) == n * e * (n * e * (x * u * (z * y)))"))]))
  let t893 = @simp.rewrite_tac(@list.List([@real.real_pow_add()]))
  let t891 = @simp.asm_simp_tac(@list.List([div2_even_lemma()]))
  let t890 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@float_theory.min_exp_def()])), @int.arith_tac), @tactics.all_tac])
  let t889 = @tactics.subgoal_then(@term_syntax.parse_term("EVEN(min_exp)"), fn(x886 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s887 = @tactics.assume_tac(x886)
    fn(x888 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s887(x888)
    }
  })
  let t885 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(b1 : Num) == (b2 : Num) && (c1 : Num) == (c2 : Num) → (a : Num) + (b1 + c1) == a + (b2 + c2)")))
  let t884 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("2 * ((e1 : Num) + ((b : Num) + (c : Num))) == e1 + e1 + (2 * c + 2 * b)"))]))
  let t892 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("r"), t884), t885), t889), t890), t891), @tactics.all_tac])
  let t883 = @tactics.subgoal_then(@term_syntax.parse_term("2 * (r : Num) == (e1 : Num) + e1 + (min_exp + (e : Num))"), fn(x881 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_5 = x881
    @simp.rewrite_tac(@list.List([th_5]))
  })
  let t880 = @tactics.disch_then(fn(x878 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_4 = x878
    @simp.rewrite_tac(@list.List([@equal.sym(th_4), @realax.real_div()]))
  })
  let t877 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(p : Num) <= (r : Num) → 2 * p <= 2 * r"))]))
  let t874 = @term_syntax.parse_term("2 * (p : Num)")
  let t875 = @term_syntax.parse_term("2 * (r : Num)")
  let t876 = @tactics.mp_tac(@bool.specl(@list.List([@kernel.mk_comb(@misc_vars.amp_op_real(), base_const()), t875, t874]), @real.real_div_pow2()))
  let t873 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(r : Num) - (p : Num) + (r - p) == 2 * r - 2 * p"))]))
  let t872 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_pow_add())]))
  let t953 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * (b : Real) * a * b * (c : Real) == a * a * (b * b * c)"))])), t872), t873), t876), @tactics.ants_tac), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t877), t880), t883), t892), t893), t894), t898), t899), t901), t904), t915), t918), t921), t922), t923), @tactics.conj_tac), t951), t952), @int.arith_tac), @tactics.all_tac])
  let t871 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t870 = @simp.rewrite_tac(@list.List([@realax.real_mul_assoc()]))
  let t869 = @simp.rewrite_tac(@list.List([@realarith.real_pow_2(), @realax.real_div(), @real.real_inv_mul()]))
  let t868 = @simp.rewrite_tac(@list.List([@equal.gsym(@calc_int.real_of_num_pow()), @real.real_pow_div()]))
  let t867 = @tactics.match_mp_tac(@real.real_le_rsqrt())
  let t866 = @tactics.disch_then(fn(x864 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_3 = x864
    @simp.rewrite_tac(@list.List([@equal.sym(th_3)]))
  })
  let t863 = @tactics.undisch_tac(@term_syntax.parse_term("(r : Num) - (p : Num) == (r2 : Num)"))
  let t862 = @tactics.repeat_tac(@tactics.strip_tac)
  let t861 = @simp.rewrite_tac(@list.List([@num_exp_theory.num_exp(), @float_theory.float(), @realax.real_mul_lid(), @equal.gsym(@realax.real_of_num_mul())]))
  let t860 = @tactics.repeat_tac(@tactics.pop_assum(fn(x857 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s858 = @tactics.mp_tac(x857)
    fn(x859 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s858(x859)
    }
  }))
  let t856 = @tactics.disch_then(fn(x854 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x854
    @simp.rewrite_tac(@list.List([@equal.sym(th_2)]))
  })
  let t853 = @tactics.undisch_tac(@term_syntax.parse_term("DIV((e : Num), 2) == (e2 : Num)"))
  let t852 = @tactics.undisch_tac(@term_syntax.parse_term("(e1 : Num) + ((e2 : Num) + DIV(min_exp, 2)) == (r : Num)"))
  let t851 = @tactics.disch_then(fn(x849 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x849
    @simp.rewrite_tac(@list.List([@equal.sym(th_1)]))
  })
  let t848 = @tactics.undisch_tac(@term_syntax.parse_term("(f1 : Num) * f1 == (f2 : Num)"))
  let t847 = @tactics.disch_then(fn(x845 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x845
    @simp.rewrite_tac(@list.List([@equal.sym(th)]))
  })
  let t844 = @tactics.undisch_tac(@term_syntax.parse_term("num_exp((m : Num), 2 * (p : Num)) == (x : Num)"))
  let t956 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.undisch_tac(@term_syntax.parse_term("(f2 : Num) <= (x : Num)"))), t844), t847), t848), t851), t852), t853), t856), t860), t861), t862), t863), t866), t867), t868), t869), t870), t871), @tactics.conj_tac), t953), t954), t955), @int.arith_tac)
  float_sqrt_even_lo_c.set(@tactics.prove(@term_syntax.parse_term("(f1 : Num) * f1 == (f2 : Num) && f2 <= (x : Num) && num_exp((m : Num), 2 * (p : Num)) == x && f1 == num_exp((n1 : Num), (e1 : Num)) && EVEN((e : Num)) && DIV(e, 2) == (e2 : Num) && e1 + (e2 + DIV(min_exp, 2)) == (r : Num) && p <= r && r - p == (r2 : Num) → float_num(false, n1, r2) <= sqrt(float_num(false, m, e))"), t956))
}

///|
let float_sqrt_even_lo_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_SQRT_EVEN_lo")

///|
/// `FLOAT_SQRT_EVEN_lo` (not in the signature of its module)
pub fn float_sqrt_even_lo() -> @kernel.Thm {
  float_sqrt_even_lo_c.get()
}

///|
/// FLOAT_SQRT_EVEN_hi
fn step_154() -> Unit raise {
  let t1074 = @tactics.match_mp_tac(@real.real_pow_le())
  let t1073 = @tactics.match_mp_tac(@real.real_le_inv())
  let t1071 = @tactics.match_mp_tac(@real.real_pow_le())
  let t1069 = @simp.rewrite_tac(@list.List([@real.real_of_num_lt(), @arith.exp_lt_0()]))
  let t1068 = @simp.asm_rewrite_tac(@list.List([@realax.real_of_num_mul(), @calc_int.real_of_num_pow(), @realax.real_of_num_le()]))
  let t1067 = @tactics.disch_then(@tactics.match_mp_tac)
  let t1065 = @equal.gsym(@calc_int.real_of_num_pow())
  let t1066 = @simp.rewrite_tac(@list.List([@num_exp_theory.num_exp(), @equal.gsym(@realax.real_of_num_mul()), t1065, @realax.real_mul_lid()]))
  let t1059 = @term_syntax.parse_term("real_of_num((m : Num))")
  let t1060 = @term_syntax.parse_term("real_of_num((f1 : Num) * f1)")
  let t1061 = @list.List([@term_syntax.parse_term("real_of_num(num_exp(1, 2 * (p : Num)))"), t1060, t1059])
  let t1064 = @tactics.disch_then(fn(x1063 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1056 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1057 = @tactics.mp_tac(x1056)
      fn(x1058 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1057(x1058)
      }
    })(((x1062 : @kernel.Thm) => @bool.specl(t1061, x1062))(x1063))
  })
  let t1054 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) → !(x == real_of_num(0))")), @realax.real_mul_linv(), @realarith.real_mul_rid()]))
  let t1053 = @tactics.disch_then(fn(x1050 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_9 = x1050
    let t1052 = @equal.gsym(@realax.real_mul_assoc())
    @simp.rewrite_tac(@list.List([@equal.sym(th_9), t1052]))
  })
  let t1049 = @simp.asm_rewrite_tac(@list.List([]))
  let t1046 = @term_syntax.parse_term("(x : Real)")
  let t1047 = @term_syntax.parse_term("(y : Real) * inv((x : Real))")
  let t1048 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(z : Real)"), t1047, t1046]), @real.real_le_rmul_eq()))
  let t1055 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1048), t1049), t1053), t1054), @tactics.all_tac])
  let t1070 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, ∀ z : Real, real_of_num(0) < x && z * x <= y → z <= y * inv(x)"), fn(x1043 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1044 = @tactics.mp_tac(x1043)
    fn(x1045 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1044(x1045)
    }
  }), t1055), t1064), t1066), t1067), t1068), t1069), @int.arith_tac), @tactics.all_tac])
  let t1042 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t1041 = @simp.rewrite_tac(@list.List([@realax.real_mul_assoc()]))
  let t1040 = @tactics.disch_then(fn(x1038 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_8 = x1038
    @simp.rewrite_tac(@list.List([@equal.sym(th_8)]))
  })
  let t1035 = @equal.gsym(@calc_int.real_of_num_pow())
  let t1036 = @equal.gsym(@realax.real_of_num_mul())
  let t1037 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_eq()), t1036, t1035]))
  let t1034 = @tactics.first_x_assum(fn(x1033 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1024 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1025 = @tactics.mp_tac(x1024)
      fn(x1026 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1025(x1026)
      }
    })(((x1032 : @kernel.Thm) => @lib.check(fn(x1027 : @kernel.Thm) -> Bool raise {
      let th_7 = x1027
      ((fn(x1030 : @kernel.Term) -> String raise {
        (fn(x1029 : @kernel.Term) -> String raise {
          (fn(x1028 : (String, @kernel.HolType)) -> String raise {
            x1028.0
          })(@kernel.dest_var(x1029))
        })(@equal.lhand(x1030))
      })((fn(x1031 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x1031)
      })(th_7)) == "f1")
    }, x1032))(x1033))
  })
  let t1023 = @tactics.disch_then(fn(x1021 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_6 = x1021
    @simp.simp_tac(@list.List([th_6, @real.real_mul_rinv(), @realax.real_mul_lid()]))
  })
  let t1019 = @equal.gsym(@realax.real_of_num_mul())
  let t1020 = @simp.rewrite_tac(@list.List([@num_exp_theory.num_exp(), @realax.real_mul_lid(), @equal.gsym(@calc_int.real_of_num_pow()), t1019]))
  let t1018 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.real_of_num_eq(), @num_exp_theory.num_exp_eq_0()])), @int.arith_tac), @tactics.all_tac])
  let t1017 = @tactics.subgoal_then(@term_syntax.parse_term("!(real_of_num(num_exp(1, min_exp)) == real_of_num(0))"), fn(x1014 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1015 = @tactics.mp_tac(x1014)
    fn(x1016 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1015(x1016)
    }
  })
  let t1013 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(n : Real) * n * ((e : Real) * e * ((x : Real) * (y : Real)) * (z : Real) * (u : Real)) == n * e * (n * e * (x * u * (z * y)))"))]))
  let t1012 = @simp.rewrite_tac(@list.List([@real.real_pow_add()]))
  let t1010 = @simp.asm_simp_tac(@list.List([div2_even_lemma()]))
  let t1009 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@float_theory.min_exp_def()])), @int.arith_tac), @tactics.all_tac])
  let t1008 = @tactics.subgoal_then(@term_syntax.parse_term("EVEN(min_exp)"), fn(x1005 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1006 = @tactics.assume_tac(x1005)
    fn(x1007 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1006(x1007)
    }
  })
  let t1004 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(b1 : Num) == (b2 : Num) && (c1 : Num) == (c2 : Num) → (a : Num) + (b1 + c1) == a + (b2 + c2)")))
  let t1003 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("2 * ((e1 : Num) + ((b : Num) + (c : Num))) == e1 + e1 + (2 * c + 2 * b)"))]))
  let t1011 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("r"), t1003), t1004), t1008), t1009), t1010), @tactics.all_tac])
  let t1002 = @tactics.subgoal_then(@term_syntax.parse_term("2 * (r : Num) == (e1 : Num) + e1 + (min_exp + (e : Num))"), fn(x1000 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_5 = x1000
    @simp.rewrite_tac(@list.List([th_5]))
  })
  let t999 = @tactics.disch_then(fn(x997 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_4 = x997
    @simp.rewrite_tac(@list.List([@equal.sym(th_4), @realax.real_div()]))
  })
  let t996 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(p : Num) <= (r : Num) → 2 * p <= 2 * r"))]))
  let t993 = @term_syntax.parse_term("2 * (p : Num)")
  let t994 = @term_syntax.parse_term("2 * (r : Num)")
  let t995 = @tactics.mp_tac(@bool.specl(@list.List([@kernel.mk_comb(@misc_vars.amp_op_real(), base_const()), t994, t993]), @real.real_div_pow2()))
  let t992 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(r : Num) - (p : Num) + (r - p) == 2 * r - 2 * p"))]))
  let t991 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_pow_add())]))
  let t1072 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * (b : Real) * a * b * (c : Real) == a * a * (b * b * c)"))])), t991), t992), t995), @tactics.ants_tac), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t996), t999), t1002), t1011), t1012), t1013), t1017), t1018), t1020), t1023), t1034), t1037), t1040), t1041), t1042), @tactics.conj_tac), t1070), t1071), @int.arith_tac), @tactics.all_tac])
  let t990 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t989 = @simp.rewrite_tac(@list.List([@realax.real_mul_assoc()]))
  let t988 = @simp.rewrite_tac(@list.List([@realarith.real_pow_2(), @realax.real_div(), @real.real_inv_mul()]))
  let t987 = @simp.rewrite_tac(@list.List([@equal.gsym(@calc_int.real_of_num_pow()), @real.real_pow_div()]))
  let t985 = @simp.rewrite_tac(@list.List([@realarith.real_pos()]))
  let t984 = @tactics.match_mp_tac(@real.real_le_inv())
  let t983 = @simp.rewrite_tac(@list.List([@realarith.real_pos()]))
  let t982 = @tactics.match_mp_tac(@realax.real_le_mul())
  let t986 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.real_of_num_mul(), @realax.real_div()])), t982), t983), t984), t985), @tactics.all_tac])
  let t981 = @tactics.repeat_tac(@tactics.conj_tac)
  let t980 = @tactics.match_mp_tac(@real.real_le_lsqrt())
  let t979 = @tactics.disch_then(fn(x977 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_3 = x977
    @simp.rewrite_tac(@list.List([@equal.sym(th_3)]))
  })
  let t976 = @tactics.undisch_tac(@term_syntax.parse_term("(r : Num) - (p : Num) == (r2 : Num)"))
  let t975 = @tactics.repeat_tac(@tactics.strip_tac)
  let t974 = @simp.rewrite_tac(@list.List([@num_exp_theory.num_exp(), @float_theory.float(), @realax.real_mul_lid(), @equal.gsym(@realax.real_of_num_mul())]))
  let t973 = @tactics.repeat_tac(@tactics.pop_assum(fn(x970 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s971 = @tactics.mp_tac(x970)
    fn(x972 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s971(x972)
    }
  }))
  let t969 = @tactics.disch_then(fn(x967 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x967
    @simp.rewrite_tac(@list.List([@equal.sym(th_2)]))
  })
  let t966 = @tactics.undisch_tac(@term_syntax.parse_term("DIV((e : Num), 2) == (e2 : Num)"))
  let t965 = @tactics.undisch_tac(@term_syntax.parse_term("(e1 : Num) + ((e2 : Num) + DIV(min_exp, 2)) == (r : Num)"))
  let t964 = @tactics.disch_then(fn(x962 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x962
    @simp.rewrite_tac(@list.List([@equal.sym(th_1)]))
  })
  let t961 = @tactics.undisch_tac(@term_syntax.parse_term("(f1 : Num) * f1 == (f2 : Num)"))
  let t960 = @tactics.disch_then(fn(x958 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x958
    @simp.rewrite_tac(@list.List([@equal.sym(th)]))
  })
  let t957 = @tactics.undisch_tac(@term_syntax.parse_term("num_exp((m : Num), 2 * (p : Num)) == (x : Num)"))
  let t1075 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.undisch_tac(@term_syntax.parse_term("(x : Num) <= (f2 : Num)"))), t957), t960), t961), t964), t965), t966), t969), t973), t974), t975), t976), t979), t980), t981), t986), t987), t988), t989), t990), @tactics.conj_tac), t1072), t1073), t1074), @int.arith_tac)
  float_sqrt_even_hi_c.set(@tactics.prove(@term_syntax.parse_term("(f1 : Num) * f1 == (f2 : Num) && (x : Num) <= f2 && num_exp((m : Num), 2 * (p : Num)) == x && f1 == num_exp((n1 : Num), (e1 : Num)) && EVEN((e : Num)) && DIV(e, 2) == (e2 : Num) && e1 + (e2 + DIV(min_exp, 2)) == (r : Num) && p <= r && r - p == (r2 : Num) → sqrt(float_num(false, m, e)) <= float_num(false, n1, r2)"), t1075))
}

///|
let float_sqrt_even_hi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_SQRT_EVEN_hi")

///|
/// `FLOAT_SQRT_EVEN_hi` (not in the signature of its module)
pub fn float_sqrt_even_hi() -> @kernel.Thm {
  float_sqrt_even_hi_c.get()
}

///|
/// transform
fn step_155() -> Unit raise {
  let t1082 = @simp.rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp()), @float_theory.min_exp_def()]))
  let t1079 = @equal.depth_conv(@calc_num.num_div_conv)
  let t1076 = @simp.pure_once_rewrite_rule(@list.List([@class.taut(@term_syntax.parse_term("EVEN((e : Num)) == (EVEN(e) == true)"))]))
  transform_v4_c.set(fn(x1083 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x1081 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x1078 : @kernel.Thm) -> @kernel.Thm raise {
        (fn(x1077 : @kernel.Thm) -> @kernel.Thm raise {
          @bool.undisch_all(t1076(x1077))
        })(@arith_nat.numerals_to_num(x1078))
      })(((x1080 : @kernel.Thm) => @equal.conv_rule(t1079, x1080))(x1081))
    })(t1082(x1083))
  })
}

///|
let transform_v4_c : @lib.Cell[(@kernel.Thm) -> @kernel.Thm raise] = @lib.Cell::new("transform")

///|
/// `transform`
pub fn transform_v4(x : @kernel.Thm) -> @kernel.Thm raise {
  (transform_v4_c.get())(x)
}

///|
/// FLOAT_SQRT_EVEN_lo'
fn step_156() -> Unit raise {
  float_sqrt_even_lo_p_c.set(transform_v4(float_sqrt_even_lo()))
}

///|
let float_sqrt_even_lo_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_SQRT_EVEN_lo'")

///|
/// `FLOAT_SQRT_EVEN_lo'` (not in the signature of its module)
pub fn float_sqrt_even_lo_p() -> @kernel.Thm {
  float_sqrt_even_lo_p_c.get()
}

///|
/// FLOAT_SQRT_EVEN_hi'
fn step_157() -> Unit raise {
  float_sqrt_even_hi_p_c.set(transform_v4(float_sqrt_even_hi()))
}

///|
let float_sqrt_even_hi_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_SQRT_EVEN_hi'")

///|
/// `FLOAT_SQRT_EVEN_hi'` (not in the signature of its module)
pub fn float_sqrt_even_hi_p() -> @kernel.Thm {
  float_sqrt_even_hi_p_c.get()
}

///|
/// FLOAT_PRE_EXP'
fn step_158() -> Unit raise {
  let t1086 = @simp.rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp()), @nums.numeral()]))
  let t1084 = @simp.pure_once_rewrite_rule(@list.List([@class.taut(@term_syntax.parse_term("!((e : Num) == _0) == ((e == _0) == false)"))]))
  float_pre_exp_p_c.set((fn(x1085 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch_all(t1084(x1085))
  })(t1086(float_pre_exp())))
}

///|
let float_pre_exp_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_PRE_EXP'")

///|
/// `FLOAT_PRE_EXP'` (not in the signature of its module)
pub fn float_pre_exp_p() -> @kernel.Thm {
  float_pre_exp_p_c.get()
}

///|
/// even_const
fn step_159() -> Unit raise {
  even_const_c.set(@term_syntax.parse_term("EVEN"))
}

///|
let even_const_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("even_const")

///|
/// `even_const` (not in the signature of its module)
pub fn even_const() -> @kernel.Term {
  even_const_c.get()
}

///|
/// pre_const
fn step_160() -> Unit raise {
  pre_const_c.set(@term_syntax.parse_term("PRE"))
}

///|
let pre_const_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("pre_const")

///|
/// `pre_const` (not in the signature of its module)
pub fn pre_const() -> @kernel.Term {
  pre_const_c.get()
}

///|
/// two_num
fn step_161() -> Unit raise {
  two_num_c.set(@kernel.rand(@arith_nat.mk_small_numeral_array(2L)))
}

///|
let two_num_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("two_num")

///|
/// `two_num` (not in the signature of its module)
pub fn two_num() -> @kernel.Term {
  two_num_c.get()
}

///|
/// min_exp_div2
fn step_162() -> Unit raise {
  min_exp_div2_c.set(@kernel.rand(@arith_nat.mk_small_numeral_array(@lib.div_int64(@float_theory.min_exp(), 2L))))
}

///|
let min_exp_div2_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("min_exp_div2")

///|
/// `min_exp_div2` (not in the signature of its module)
pub fn min_exp_div2() -> @kernel.Term {
  min_exp_div2_c.get()
}

///|
/// f2_var_num
fn step_163() -> Unit raise {
  f2_var_num_c.set(@term_syntax.parse_term("(f2 : Num)"))
}

///|
let f2_var_num_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("f2_var_num")

///|
/// `f2_var_num` (not in the signature of its module)
pub fn f2_var_num() -> @kernel.Term {
  f2_var_num_c.get()
}

///|
/// f1_var_num
fn step_164() -> Unit raise {
  f1_var_num_c.set(@term_syntax.parse_term("(f1 : Num)"))
}

///|
let f1_var_num_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("f1_var_num")

///|
/// `f1_var_num` (not in the signature of its module)
pub fn f1_var_num() -> @kernel.Term {
  f1_var_num_c.get()
}

///|
/// p_var_num
fn step_165() -> Unit raise {
  p_var_num_c.set(@term_syntax.parse_term("(p : Num)"))
}

///|
let p_var_num_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("p_var_num")

///|
/// `p_var_num` (not in the signature of its module)
pub fn p_var_num() -> @kernel.Term {
  p_var_num_c.get()
}

///|
/// `get_big_int_digits`
pub fn get_big_int_digits(x1087 : Int64, x1088 : @bigint.BigInt) -> @list.List[@bigint.BigInt] raise {
  let b = x1087
  let n = x1088
  let bb = @num.big_int_of_int(b)
  if @num.le_big_int(n, @num.zero_big_int) {
    @list.List([])
  } else {
    let (q, r) = @num.quomod_big_int(n, bb)
    get_big_int_digits(b, q).prepend(r)
  }
}

///|
/// `big_int_from_list`
pub fn big_int_from_list(x1089 : Int64, x1090 : @list.List[@bigint.BigInt]) -> @bigint.BigInt raise {
  let b = x1089
  let list = x1090
  fn proc(x1091 : @bigint.BigInt, x1092 : @list.List[@bigint.BigInt]) -> @bigint.BigInt raise {
    let acc = x1091
    let list_1 = x1092
    match list_1 {
      Empty => acc
      More(h, tail=t) => proc(@num.add_big_int(h, @num.mult_int_big_int(b, acc)), t)
    }
  }
  proc(@num.zero_big_int, list)
}

///|
/// `take`
pub fn[TA] take(x1093 : Int64, x1094 : @list.List[TA]) -> @list.List[TA] raise {
  let n = x1093
  let list = x1094
  match list {
    More(x, tail=xs) => {
      if (n > 0L) {
        take((n - 1L), xs).prepend(x)
      } else {
        @list.List([])
      }
    }
    Empty => @list.List([])
  }
}

///|
/// `big_int_round_lo`
pub fn big_int_round_lo(x1095 : Int64, x1096 : Int64, x1097 : @bigint.BigInt) -> @bigint.BigInt raise {
  let base = x1095
  let pp = x1096
  let n = x1097
  let digits = @lib.rev(get_big_int_digits(base, n))
  let n_digits = Int::to_int64(@lib.length(digits))
  if (n_digits <= pp) {
    n
  } else {
    let m = big_int_from_list(base, take(pp, digits))
    @num.mult_big_int(@num.power_int_positive_int(base, (n_digits - pp)), m)
  }
}

///|
/// `big_int_round_hi`
pub fn big_int_round_hi(x1098 : Int64, x1099 : Int64, x1100 : @bigint.BigInt) -> @bigint.BigInt raise {
  let base = x1098
  let pp = x1099
  let n = x1100
  let digits = @lib.rev(get_big_int_digits(base, n))
  let n_digits = Int::to_int64(@lib.length(digits))
  if (n_digits <= pp) {
    n
  } else {
    let (l1, l2) = @lib.chop_list(@lib.int64_to_int(pp), digits)
    if @lib.forall(fn(x1102 : @bigint.BigInt) -> Bool raise {
      ((x1101 : @bigint.BigInt) => @num.eq_big_int(@num.zero_big_int, x1101))(x1102)
    }, l2) {
      n
    } else {
      let m = @num.succ_big_int(big_int_from_list(base, l1))
      @num.mult_big_int(@num.power_int_positive_int(base, (n_digits - pp)), m)
    }
  }
}

///|
/// `float_sqrt_lo`
pub fn float_sqrt_lo(x1103 : Int64, x1104 : @kernel.Term) -> @kernel.Thm raise {
  let pp = x1103
  let tm = x1104
  let (s, m_tm, e_tm) = dest_float(tm)
  let p_tm = @kernel.rand(@arith_nat.mk_small_numeral_array(pp))
  if (s != "F") {
    raise Failure("float_sqrt_lo: negative argument")
  } else {
    let even_th = @arith_nat.raw_even_hash_conv(@kernel.mk_comb(even_const(), e_tm))
    if ((fn(x1107 : @kernel.Term) -> String raise {
      (fn(x1106 : @kernel.Term) -> String raise {
        (fn(x1105 : (String, @kernel.HolType)) -> String raise {
          x1105.0
        })(@kernel.dest_const(x1106))
      })(@kernel.rand(x1107))
    })((fn(x1108 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x1108)
    })(even_th)) != "T") {
      let pre_e = @arith_nat.raw_pre_hash_conv(@kernel.mk_comb(pre_const(), e_tm))
      let e_neq_0 = @arith_nat.raw_eq0_hash_conv(e_tm)
      let e1_tm = @kernel.rand(@kernel.concl(pre_e))
      let th0 = @kernel.inst_rule(@list.List([(e1_tm, @misc_vars.e1_var_num()), (e_tm, @misc_vars.e_var_num()), (m_tm, @misc_vars.m_var_num())]), float_pre_exp_p())
      let th1 = @misc_functions.my_prove_hyp(pre_e, @misc_functions.my_prove_hyp(e_neq_0, th0))
      let th2 = float_sqrt_lo(pp, @kernel.rand(@kernel.concl(th1)))
      let (ltm, rtm) = @kernel.dest_comb(@kernel.concl(th2))
      @kernel.eq_mp(@equal.sym(@equal.ap_term(ltm, @equal.ap_term(@kernel.rator(rtm), th1))), th2)
    } else {
      let p2_tm = @basics.mk_binop(@misc_vars.mul_op_num(), two_num(), p_tm)
      let p2_th = @arith_nat.raw_mul_conv_hash(p2_tm)
      let f1_1 = @equal.ap_term(@kernel.mk_comb(num_exp_const_v1(), m_tm), p2_th)
      let f1_2 = @kernel.trans(f1_1, denormalize(@kernel.rand(@kernel.concl(f1_1))))
      let x_tm = @kernel.rand(@kernel.concl(f1_2))
      let x = @arith_nat.raw_dest_hash(x_tm)
      let f1_p = @num.sqrt_big_int(@num.big_int_of_num(x))
      let f1 = @num.num_of_big_int(big_int_round_lo(@arith_num.arith_base(), pp, f1_p))
      let f1_tm = @kernel.rand(@arith_nat.mk_numeral_array(f1))
      let f1_num_exp = to_num_exp(f1_tm)
      let (n1_tm, e1_tm_1) = dest_num_exp(@kernel.rand(@kernel.concl(f1_num_exp)))
      let f1f1_eq_f2 = @arith_nat.raw_mul_conv_hash(@basics.mk_binop(@misc_vars.mul_op_num(), f1_tm, f1_tm))
      let f2_tm = @kernel.rand(@kernel.concl(f1f1_eq_f2))
      let f2_le_x = @bool.eqt_elim(@arith_nat.raw_le_hash_conv(@basics.mk_binop(@misc_vars.le_op_num(), f2_tm, x_tm)))
      let e_div2_eq_e2 = @arith_nat.raw_div_hash_conv(@basics.mk_binop(@misc_vars.div_op_num(), e_tm, two_num()))
      let e2_tm = @kernel.rand(@kernel.concl(e_div2_eq_e2))
      let r_th1 = @arith_nat.raw_add_conv_hash(@basics.mk_binop(@misc_vars.add_op_num(), e2_tm, min_exp_div2()))
      let r_th2 = @equal.ap_term(@kernel.mk_comb(@misc_vars.add_op_num(), e1_tm_1), r_th1)
      let r_th = @kernel.trans(r_th2, @arith_nat.raw_add_conv_hash(@kernel.rand(@kernel.concl(r_th2))))
      let r_tm = @kernel.rand(@kernel.concl(r_th))
      let (r_sub_p, p_le_r) = @arith_nat.raw_sub_and_le_hash_conv(p_tm)(r_tm)
      let r2_tm = @kernel.rand(@kernel.concl(r_sub_p))
      if (@kernel.rand(@kernel.concl(p_le_r)) != r_tm) {
        raise Failure("float_sqrt_lo: underflow")
      } else {
        let th0_1 = @kernel.inst_rule(@list.List([(f2_tm, f2_var_num()), (x_tm, @misc_vars.x_var_num()), (p_tm, p_var_num()), (r_tm, @misc_vars.r_var_num()), (f1_tm, f1_var_num()), (n1_tm, @misc_vars.n1_var_num()), (e1_tm_1, @misc_vars.e1_var_num()), (e2_tm, @misc_vars.e2_var_num()), (e_tm, @misc_vars.e_var_num()), (m_tm, @misc_vars.m_var_num()), (r2_tm, @misc_vars.r2_var_num())]), float_sqrt_even_lo_p())
        @misc_functions.my_prove_hyp(f1_2, @misc_functions.my_prove_hyp(e_div2_eq_e2, @misc_functions.my_prove_hyp(r_sub_p, @misc_functions.my_prove_hyp(r_th, @misc_functions.my_prove_hyp(f1f1_eq_f2, @misc_functions.my_prove_hyp(f1_num_exp, @misc_functions.my_prove_hyp(even_th, @misc_functions.my_prove_hyp(f2_le_x, @misc_functions.my_prove_hyp(p_le_r, th0_1)))))))))
      }
    }
  }
}

///|
/// `float_sqrt_hi`
pub fn float_sqrt_hi(x1109 : Int64, x1110 : @kernel.Term) -> @kernel.Thm raise {
  let pp = x1109
  let tm = x1110
  let (s, m_tm, e_tm) = dest_float(tm)
  let p_tm = @kernel.rand(@arith_nat.mk_small_numeral_array(pp))
  if (s != "F") {
    raise Failure("float_sqrt_lo: negative argument")
  } else {
    let even_th = @arith_nat.raw_even_hash_conv(@kernel.mk_comb(even_const(), e_tm))
    if ((fn(x1113 : @kernel.Term) -> String raise {
      (fn(x1112 : @kernel.Term) -> String raise {
        (fn(x1111 : (String, @kernel.HolType)) -> String raise {
          x1111.0
        })(@kernel.dest_const(x1112))
      })(@kernel.rand(x1113))
    })((fn(x1114 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x1114)
    })(even_th)) != "T") {
      let pre_e = @arith_nat.raw_pre_hash_conv(@kernel.mk_comb(pre_const(), e_tm))
      let e_neq_0 = @arith_nat.raw_eq0_hash_conv(e_tm)
      let e1_tm = @kernel.rand(@kernel.concl(pre_e))
      let th0 = @kernel.inst_rule(@list.List([(e1_tm, @misc_vars.e1_var_num()), (e_tm, @misc_vars.e_var_num()), (m_tm, @misc_vars.m_var_num())]), float_pre_exp_p())
      let th1 = @misc_functions.my_prove_hyp(pre_e, @misc_functions.my_prove_hyp(e_neq_0, th0))
      let th2 = float_sqrt_hi(pp, @kernel.rand(@kernel.concl(th1)))
      let (ltm, rtm) = @kernel.dest_comb(@kernel.concl(th2))
      let (ltm2, rtm2) = @kernel.dest_comb(ltm)
      let th3 = @equal.ap_thm(@equal.ap_term(ltm2, @equal.ap_term(@kernel.rator(rtm2), th1)), rtm)
      @kernel.eq_mp(@equal.sym(th3), th2)
    } else {
      let p2_tm = @basics.mk_binop(@misc_vars.mul_op_num(), two_num(), p_tm)
      let p2_th = @arith_nat.raw_mul_conv_hash(p2_tm)
      let f1_1 = @equal.ap_term(@kernel.mk_comb(num_exp_const_v1(), m_tm), p2_th)
      let f1_2 = @kernel.trans(f1_1, denormalize(@kernel.rand(@kernel.concl(f1_1))))
      let x_tm = @kernel.rand(@kernel.concl(f1_2))
      let x = @arith_nat.raw_dest_hash(x_tm)
      let x_p = @num.big_int_of_num(x)
      let f1_p = @num.sqrt_big_int(x_p)
      let t1117 = if @num.eq_big_int(@num.mult_big_int(f1_p, f1_p), x_p) {
        f1_p
      } else {
        @num.succ_big_int(f1_p)
      }
      let f1 = (fn(x1115 : @bigint.BigInt) -> @num.Num raise {
        @num.num_of_big_int(x1115)
      })(((x1116 : @bigint.BigInt) => big_int_round_hi(@arith_num.arith_base(), pp, x1116))(t1117))
      let f1_tm = @kernel.rand(@arith_nat.mk_numeral_array(f1))
      let f1_num_exp = to_num_exp(f1_tm)
      let (n1_tm, e1_tm_1) = dest_num_exp(@kernel.rand(@kernel.concl(f1_num_exp)))
      let f1f1_eq_f2 = @arith_nat.raw_mul_conv_hash(@basics.mk_binop(@misc_vars.mul_op_num(), f1_tm, f1_tm))
      let f2_tm = @kernel.rand(@kernel.concl(f1f1_eq_f2))
      let x_le_f2 = @bool.eqt_elim(@arith_nat.raw_le_hash_conv(@basics.mk_binop(@misc_vars.le_op_num(), x_tm, f2_tm)))
      let e_div2_eq_e2 = @arith_nat.raw_div_hash_conv(@basics.mk_binop(@misc_vars.div_op_num(), e_tm, two_num()))
      let e2_tm = @kernel.rand(@kernel.concl(e_div2_eq_e2))
      let r_th1 = @arith_nat.raw_add_conv_hash(@basics.mk_binop(@misc_vars.add_op_num(), e2_tm, min_exp_div2()))
      let r_th2 = @equal.ap_term(@kernel.mk_comb(@misc_vars.add_op_num(), e1_tm_1), r_th1)
      let r_th = @kernel.trans(r_th2, @arith_nat.raw_add_conv_hash(@kernel.rand(@kernel.concl(r_th2))))
      let r_tm = @kernel.rand(@kernel.concl(r_th))
      let (r_sub_p, p_le_r) = @arith_nat.raw_sub_and_le_hash_conv(p_tm)(r_tm)
      let r2_tm = @kernel.rand(@kernel.concl(r_sub_p))
      if (@kernel.rand(@kernel.concl(p_le_r)) != r_tm) {
        raise Failure("float_sqrt_lo: underflow")
      } else {
        let th0_1 = @kernel.inst_rule(@list.List([(f2_tm, f2_var_num()), (x_tm, @misc_vars.x_var_num()), (p_tm, p_var_num()), (r_tm, @misc_vars.r_var_num()), (f1_tm, f1_var_num()), (n1_tm, @misc_vars.n1_var_num()), (e1_tm_1, @misc_vars.e1_var_num()), (e2_tm, @misc_vars.e2_var_num()), (e_tm, @misc_vars.e_var_num()), (m_tm, @misc_vars.m_var_num()), (r2_tm, @misc_vars.r2_var_num())]), float_sqrt_even_hi_p())
        @misc_functions.my_prove_hyp(f1_2, @misc_functions.my_prove_hyp(e_div2_eq_e2, @misc_functions.my_prove_hyp(r_sub_p, @misc_functions.my_prove_hyp(r_th, @misc_functions.my_prove_hyp(f1f1_eq_f2, @misc_functions.my_prove_hyp(f1_num_exp, @misc_functions.my_prove_hyp(even_th, @misc_functions.my_prove_hyp(x_le_f2, @misc_functions.my_prove_hyp(p_le_r, th0_1)))))))))
      }
    }
  }
}

///|
/// `init_logs`
pub fn init_logs(x1118 : Unit) -> Unit raise {
  let _ = x1118
  if @arith_options.float_log().val {
    @log.open_log("mul_lo")
    @log.open_log("mul_hi")
    @log.open_log("div_lo")
    @log.open_log("div_hi")
    @log.open_log("add_lo")
    @log.open_log("add_hi")
    @log.open_log("sub_lo")
    @log.open_log("sub_hi")
  } else {
    ()
  }
}

///|
/// `float_to_log_string`
pub fn float_to_log_string(x1119 : @kernel.Term) -> String raise {
  let tm = x1119
  let (s, n_tm, e_tm) = dest_float(tm)
  let t1122 = @arith_nat.raw_dest_hash(n_tm)
  let n = (if (s == "T") {
    fn(x1120 : @num.Num) -> @num.Num raise {
      @num.minus_num(x1120)
    }
  } else {
    fn(x1121 : @num.Num) -> @num.Num raise {
      x1121
    }
  })(t1122)
  let t1123 = @num.num_of_int64(@float_theory.min_exp())
  let e = @num.sub_num(@arith_nat.raw_dest_hash(e_tm), t1123)
  let t1124 = ("," + @num.string_of_num(e))
  (@num.string_of_num(n) + t1124)
}

///|
/// `log_binop`
pub fn log_binop(x1125 : String, x1126 : Int64, x1127 : @kernel.Term, x1128 : @kernel.Term) -> Unit raise {
  let name = x1125
  let pp = x1126
  let tm1 = x1127
  let tm2 = x1128
  let str1 = float_to_log_string(tm1)
  let str2 = float_to_log_string(tm2)
  let t1129 = (":" + (str1 + (";" + str2)))
  let str = (Int64::to_string(pp) + t1129)
  @log.append_to_log(name)(str)
}

///|
/// lt0_c
fn step_166() -> Unit raise {
  lt0_c_c.set(Ref::{ val: 0L })
}

///|
let lt0_c_c : @lib.Cell[Ref[Int64]] = @lib.Cell::new("lt0_c")

///|
/// `lt0_c` (not in the signature of its module)
pub fn lt0_c() -> Ref[Int64] {
  lt0_c_c.get()
}

///|
/// gt0_c
fn step_167() -> Unit raise {
  gt0_c_c.set(Ref::{ val: 0L })
}

///|
let gt0_c_c : @lib.Cell[Ref[Int64]] = @lib.Cell::new("gt0_c")

///|
/// `gt0_c` (not in the signature of its module)
pub fn gt0_c() -> Ref[Int64] {
  gt0_c_c.get()
}

///|
/// lt_c
fn step_168() -> Unit raise {
  lt_c_c.set(Ref::{ val: 0L })
}

///|
let lt_c_c : @lib.Cell[Ref[Int64]] = @lib.Cell::new("lt_c")

///|
/// `lt_c` (not in the signature of its module)
pub fn lt_c() -> Ref[Int64] {
  lt_c_c.get()
}

///|
/// le0_c
fn step_169() -> Unit raise {
  le0_c_c.set(Ref::{ val: 0L })
}

///|
let le0_c_c : @lib.Cell[Ref[Int64]] = @lib.Cell::new("le0_c")

///|
/// `le0_c` (not in the signature of its module)
pub fn le0_c() -> Ref[Int64] {
  le0_c_c.get()
}

///|
/// ge0_c
fn step_170() -> Unit raise {
  ge0_c_c.set(Ref::{ val: 0L })
}

///|
let ge0_c_c : @lib.Cell[Ref[Int64]] = @lib.Cell::new("ge0_c")

///|
/// `ge0_c` (not in the signature of its module)
pub fn ge0_c() -> Ref[Int64] {
  ge0_c_c.get()
}

///|
/// le_c
fn step_171() -> Unit raise {
  le_c_c.set(Ref::{ val: 0L })
}

///|
let le_c_c : @lib.Cell[Ref[Int64]] = @lib.Cell::new("le_c")

///|
/// `le_c` (not in the signature of its module)
pub fn le_c() -> Ref[Int64] {
  le_c_c.get()
}

///|
/// min_c
fn step_172() -> Unit raise {
  min_c_c.set(Ref::{ val: 0L })
}

///|
let min_c_c : @lib.Cell[Ref[Int64]] = @lib.Cell::new("min_c")

///|
/// `min_c` (not in the signature of its module)
pub fn min_c() -> Ref[Int64] {
  min_c_c.get()
}

///|
/// max_c
fn step_173() -> Unit raise {
  max_c_c.set(Ref::{ val: 0L })
}

///|
let max_c_c : @lib.Cell[Ref[Int64]] = @lib.Cell::new("max_c")

///|
/// `max_c` (not in the signature of its module)
pub fn max_c() -> Ref[Int64] {
  max_c_c.get()
}

///|
/// min_max_c
fn step_174() -> Unit raise {
  min_max_c_c.set(Ref::{ val: 0L })
}

///|
let min_max_c_c : @lib.Cell[Ref[Int64]] = @lib.Cell::new("min_max_c")

///|
/// `min_max_c` (not in the signature of its module)
pub fn min_max_c() -> Ref[Int64] {
  min_max_c_c.get()
}

///|
/// mul_lo_c
fn step_175() -> Unit raise {
  mul_lo_c_c.set(Ref::{ val: 0L })
}

///|
let mul_lo_c_c : @lib.Cell[Ref[Int64]] = @lib.Cell::new("mul_lo_c")

///|
/// `mul_lo_c` (not in the signature of its module)
pub fn mul_lo_c() -> Ref[Int64] {
  mul_lo_c_c.get()
}

///|
/// mul_hi_c
fn step_176() -> Unit raise {
  mul_hi_c_c.set(Ref::{ val: 0L })
}

///|
let mul_hi_c_c : @lib.Cell[Ref[Int64]] = @lib.Cell::new("mul_hi_c")

///|
/// `mul_hi_c` (not in the signature of its module)
pub fn mul_hi_c() -> Ref[Int64] {
  mul_hi_c_c.get()
}

///|
/// div_lo_c
fn step_177() -> Unit raise {
  div_lo_c_c.set(Ref::{ val: 0L })
}

///|
let div_lo_c_c : @lib.Cell[Ref[Int64]] = @lib.Cell::new("div_lo_c")

///|
/// `div_lo_c` (not in the signature of its module)
pub fn div_lo_c() -> Ref[Int64] {
  div_lo_c_c.get()
}

///|
/// div_hi_c
fn step_178() -> Unit raise {
  div_hi_c_c.set(Ref::{ val: 0L })
}

///|
let div_hi_c_c : @lib.Cell[Ref[Int64]] = @lib.Cell::new("div_hi_c")

///|
/// `div_hi_c` (not in the signature of its module)
pub fn div_hi_c() -> Ref[Int64] {
  div_hi_c_c.get()
}

///|
/// add_lo_c
fn step_179() -> Unit raise {
  add_lo_c_c.set(Ref::{ val: 0L })
}

///|
let add_lo_c_c : @lib.Cell[Ref[Int64]] = @lib.Cell::new("add_lo_c")

///|
/// `add_lo_c` (not in the signature of its module)
pub fn add_lo_c() -> Ref[Int64] {
  add_lo_c_c.get()
}

///|
/// add_hi_c
fn step_180() -> Unit raise {
  add_hi_c_c.set(Ref::{ val: 0L })
}

///|
let add_hi_c_c : @lib.Cell[Ref[Int64]] = @lib.Cell::new("add_hi_c")

///|
/// `add_hi_c` (not in the signature of its module)
pub fn add_hi_c() -> Ref[Int64] {
  add_hi_c_c.get()
}

///|
/// sub_lo_c
fn step_181() -> Unit raise {
  sub_lo_c_c.set(Ref::{ val: 0L })
}

///|
let sub_lo_c_c : @lib.Cell[Ref[Int64]] = @lib.Cell::new("sub_lo_c")

///|
/// `sub_lo_c` (not in the signature of its module)
pub fn sub_lo_c() -> Ref[Int64] {
  sub_lo_c_c.get()
}

///|
/// sub_hi_c
fn step_182() -> Unit raise {
  sub_hi_c_c.set(Ref::{ val: 0L })
}

///|
let sub_hi_c_c : @lib.Cell[Ref[Int64]] = @lib.Cell::new("sub_hi_c")

///|
/// `sub_hi_c` (not in the signature of its module)
pub fn sub_hi_c() -> Ref[Int64] {
  sub_hi_c_c.get()
}

///|
/// sqrt_lo_c
fn step_183() -> Unit raise {
  sqrt_lo_c_c.set(Ref::{ val: 0L })
}

///|
let sqrt_lo_c_c : @lib.Cell[Ref[Int64]] = @lib.Cell::new("sqrt_lo_c")

///|
/// `sqrt_lo_c` (not in the signature of its module)
pub fn sqrt_lo_c() -> Ref[Int64] {
  sqrt_lo_c_c.get()
}

///|
/// sqrt_hi_c
fn step_184() -> Unit raise {
  sqrt_hi_c_c.set(Ref::{ val: 0L })
}

///|
let sqrt_hi_c_c : @lib.Cell[Ref[Int64]] = @lib.Cell::new("sqrt_hi_c")

///|
/// `sqrt_hi_c` (not in the signature of its module)
pub fn sqrt_hi_c() -> Ref[Int64] {
  sqrt_hi_c_c.get()
}

///|
/// cache_size
fn step_185() -> Unit raise {
  cache_size_c.set(if @arith_options.float_cached().val {
    @arith_options.init_cache_size().val
  } else {
    1L
  })
}

///|
let cache_size_c : @lib.Cell[Int64] = @lib.Cell::new("cache_size")

///|
/// `cache_size` (not in the signature of its module)
pub fn cache_size() -> Int64 {
  cache_size_c.get()
}

///|
/// `my_add`
pub fn[TA : Eq + @lib.OCompare + @lib.OHash, TB] my_add(x1130 : @lib.OHashtbl[TA, TB], x1131 : TA, x1132 : TB) -> Unit raise {
  let h = x1130
  let key = x1131
  let v = x1132
  let t1133 = @arith_options.max_cache_size().val
  if (Int::to_int64(@lib.hashtbl_length(h)) >= t1133) {
    @lib.hashtbl_clear(h)
  } else {
    ()
  }
  @lib.hashtbl_add(h, key, v)
}

///|
/// mul_table
fn step_186() -> Unit raise {
  mul_table_c.set(@lib.hashtbl_create(@lib.int64_to_int(cache_size())))
}

///|
let mul_table_c : @lib.Cell[@lib.OHashtbl[String, @kernel.Thm]] = @lib.Cell::new("mul_table")

///|
/// `mul_table` (not in the signature of its module)
pub fn mul_table() -> @lib.OHashtbl[String, @kernel.Thm] {
  mul_table_c.get()
}

///|
/// div_table
fn step_187() -> Unit raise {
  div_table_c.set(@lib.hashtbl_create(@lib.int64_to_int(cache_size())))
}

///|
let div_table_c : @lib.Cell[@lib.OHashtbl[String, @kernel.Thm]] = @lib.Cell::new("div_table")

///|
/// `div_table` (not in the signature of its module)
pub fn div_table() -> @lib.OHashtbl[String, @kernel.Thm] {
  div_table_c.get()
}

///|
/// add_table
fn step_188() -> Unit raise {
  add_table_c.set(@lib.hashtbl_create(@lib.int64_to_int(cache_size())))
}

///|
let add_table_c : @lib.Cell[@lib.OHashtbl[String, @kernel.Thm]] = @lib.Cell::new("add_table")

///|
/// `add_table` (not in the signature of its module)
pub fn add_table() -> @lib.OHashtbl[String, @kernel.Thm] {
  add_table_c.get()
}

///|
/// sub_table
fn step_189() -> Unit raise {
  sub_table_c.set(@lib.hashtbl_create(@lib.int64_to_int(cache_size())))
}

///|
let sub_table_c : @lib.Cell[@lib.OHashtbl[String, @kernel.Thm]] = @lib.Cell::new("sub_table")

///|
/// `sub_table` (not in the signature of its module)
pub fn sub_table() -> @lib.OHashtbl[String, @kernel.Thm] {
  sub_table_c.get()
}

///|
/// sqrt_table
fn step_190() -> Unit raise {
  sqrt_table_c.set(@lib.hashtbl_create(@lib.int64_to_int(cache_size())))
}

///|
let sqrt_table_c : @lib.Cell[@lib.OHashtbl[String, @kernel.Thm]] = @lib.Cell::new("sqrt_table")

///|
/// `sqrt_table` (not in the signature of its module)
pub fn sqrt_table() -> @lib.OHashtbl[String, @kernel.Thm] {
  sqrt_table_c.get()
}

///|
/// le_table
fn step_191() -> Unit raise {
  le_table_c.set(@lib.hashtbl_create(@lib.int64_to_int(cache_size())))
}

///|
let le_table_c : @lib.Cell[@lib.OHashtbl[String, @kernel.Thm]] = @lib.Cell::new("le_table")

///|
/// `le_table` (not in the signature of its module)
pub fn le_table() -> @lib.OHashtbl[String, @kernel.Thm] {
  le_table_c.get()
}

///|
/// max_table
fn step_192() -> Unit raise {
  max_table_c.set(@lib.hashtbl_create(@lib.int64_to_int(cache_size())))
}

///|
let max_table_c : @lib.Cell[@lib.OHashtbl[String, @kernel.Thm]] = @lib.Cell::new("max_table")

///|
/// `max_table` (not in the signature of its module)
pub fn max_table() -> @lib.OHashtbl[String, @kernel.Thm] {
  max_table_c.get()
}

///|
/// `reset_cache`
pub fn reset_cache(x1134 : Unit) -> Unit raise {
  let _ = x1134
  @lib.hashtbl_clear(mul_table())
  @lib.hashtbl_clear(div_table())
  @lib.hashtbl_clear(add_table())
  @lib.hashtbl_clear(sub_table())
  @lib.hashtbl_clear(sqrt_table())
  @lib.hashtbl_clear(le_table())
  @lib.hashtbl_clear(max_table())
}

///|
/// `reset_stat`
pub fn reset_stat(x1135 : Unit) -> Unit raise {
  let _ = x1135
  {
    lt0_c().val = 0L
    ()
  }
  {
    gt0_c().val = 0L
    ()
  }
  {
    lt_c().val = 0L
    ()
  }
  {
    le0_c().val = 0L
    ()
  }
  {
    ge0_c().val = 0L
    ()
  }
  {
    le_c().val = 0L
    ()
  }
  {
    min_c().val = 0L
    ()
  }
  {
    max_c().val = 0L
    ()
  }
  {
    min_max_c().val = 0L
    ()
  }
  {
    mul_lo_c().val = 0L
    ()
  }
  {
    mul_hi_c().val = 0L
    ()
  }
  {
    div_lo_c().val = 0L
    ()
  }
  {
    div_hi_c().val = 0L
    ()
  }
  {
    add_lo_c().val = 0L
    ()
  }
  {
    add_hi_c().val = 0L
    ()
  }
  {
    sub_lo_c().val = 0L
    ()
  }
  {
    sub_hi_c().val = 0L
    ()
  }
  {
    sqrt_lo_c().val = 0L
    ()
  }
  {
    sqrt_hi_c().val = 0L
    ()
  }
}

///|
/// `print_stat`
pub fn print_stat(x1136 : Unit) -> Unit raise {
  let _ = x1136
  let t1137 = lt_c().val
  let t1138 = gt0_c().val
  let cmp_str1 = (((((("lt0 = " + Int64::to_string(lt0_c().val)) + "\ngt0 = ") + Int64::to_string(t1138)) + "\nlt = ") + Int64::to_string(t1137)) + "\n")
  let t1139 = ge0_c().val
  let cmp_str2 = (((("le0 = " + Int64::to_string(le0_c().val)) + "\nge0 = ") + Int64::to_string(t1139)) + "\n")
  let t1140 = min_max_c().val
  let cmp_str3 = (((("min = " + Int64::to_string(min_c().val)) + "\nmin_max = ") + Int64::to_string(t1140)) + "\n")
  let t1141 = Int::to_int64(@lib.hashtbl_length(le_table()))
  let le_str = (((("le = " + Int64::to_string(le_c().val)) + " (le_hash = ") + Int64::to_string(t1141)) + ")\n")
  let t1142 = Int::to_int64(@lib.hashtbl_length(max_table()))
  let max_str = (((("max = " + Int64::to_string(max_c().val)) + " (max_hash = ") + Int64::to_string(t1142)) + ")\n")
  let t1143 = Int::to_int64(@lib.hashtbl_length(mul_table()))
  let t1144 = mul_hi_c().val
  let mul_str = (((((("mul_lo = " + Int64::to_string(mul_lo_c().val)) + ", mul_hi = ") + Int64::to_string(t1144)) + " (mul_hash = ") + Int64::to_string(t1143)) + ")\n")
  let t1145 = Int::to_int64(@lib.hashtbl_length(div_table()))
  let t1146 = div_hi_c().val
  let div_str = (((((("div_lo = " + Int64::to_string(div_lo_c().val)) + ", div_hi = ") + Int64::to_string(t1146)) + " (div_hash = ") + Int64::to_string(t1145)) + ")\n")
  let t1147 = Int::to_int64(@lib.hashtbl_length(add_table()))
  let t1148 = add_hi_c().val
  let add_str = (((((("add_lo = " + Int64::to_string(add_lo_c().val)) + ", add_hi = ") + Int64::to_string(t1148)) + " (add_hash = ") + Int64::to_string(t1147)) + ")\n")
  let t1149 = Int::to_int64(@lib.hashtbl_length(sub_table()))
  let t1150 = sub_hi_c().val
  let sub_str = (((((("sub_lo = " + Int64::to_string(sub_lo_c().val)) + ", sub_hi = ") + Int64::to_string(t1150)) + " (sub_hash = ") + Int64::to_string(t1149)) + ")\n")
  let t1151 = Int::to_int64(@lib.hashtbl_length(sqrt_table()))
  let t1152 = sqrt_hi_c().val
  let sqrt_str = (((((("sqrt_lo = " + Int64::to_string(sqrt_lo_c().val)) + ", sqrt_hi = ") + Int64::to_string(t1152)) + " (sqrt_hash = ") + Int64::to_string(t1151)) + ")\n")
  @pp.std_formatter.print_string((cmp_str1 + (cmp_str2 + (cmp_str3 + (le_str + (max_str + (mul_str + (div_str + (add_str + (sub_str + sqrt_str))))))))))
}

///|
/// float_lt0
fn step_193() -> Unit raise {
  float_lt0_v1_c.set(if @arith_options.float_cached().val {
    fn(x1153 : @kernel.Term) -> @kernel.Thm raise {
      let tm = x1153
      let _ = {
        lt0_c().val = (lt0_c().val + 1L)
        ()
      }
      float_lt0(tm)
    }
  } else {
    float_lt0
  })
}

///|
let float_lt0_v1_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("float_lt0")

///|
/// `float_lt0`
pub fn float_lt0_v1(x : @kernel.Term) -> @kernel.Thm raise {
  (float_lt0_v1_c.get())(x)
}

///|
/// float_gt0
fn step_194() -> Unit raise {
  float_gt0_v1_c.set(if @arith_options.float_cached().val {
    fn(x1154 : @kernel.Term) -> @kernel.Thm raise {
      let tm = x1154
      let _ = {
        gt0_c().val = (gt0_c().val + 1L)
        ()
      }
      float_gt0(tm)
    }
  } else {
    float_gt0
  })
}

///|
let float_gt0_v1_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("float_gt0")

///|
/// `float_gt0`
pub fn float_gt0_v1(x : @kernel.Term) -> @kernel.Thm raise {
  (float_gt0_v1_c.get())(x)
}

///|
/// float_lt
fn step_195() -> Unit raise {
  float_lt_v1_c.set(if @arith_options.float_cached().val {
    fn(x1155 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let tm1 = x1155
      fn(x1156 : @kernel.Term) -> @kernel.Thm raise {
        let tm2 = x1156
        let _ = {
          lt_c().val = (lt_c().val + 1L)
          ()
        }
        float_lt(tm1, tm2)
      }
    }
  } else {
    fn(x1157 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      fn(x1158 : @kernel.Term) -> @kernel.Thm raise {
        float_lt(x1157, x1158)
      }
    }
  })
}

///|
let float_lt_v1_c : @lib.Cell[(@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise] = @lib.Cell::new("float_lt")

///|
/// `float_lt`
pub fn float_lt_v1(x : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
  (float_lt_v1_c.get())(x)
}

///|
/// float_le0
fn step_196() -> Unit raise {
  float_le0_v1_c.set(if @arith_options.float_cached().val {
    fn(x1159 : @kernel.Term) -> @kernel.Thm raise {
      let tm = x1159
      let _ = {
        le0_c().val = (le0_c().val + 1L)
        ()
      }
      float_le0(tm)
    }
  } else {
    float_le0
  })
}

///|
let float_le0_v1_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("float_le0")

///|
/// `float_le0`
pub fn float_le0_v1(x : @kernel.Term) -> @kernel.Thm raise {
  (float_le0_v1_c.get())(x)
}

///|
/// float_ge0
fn step_197() -> Unit raise {
  float_ge0_v1_c.set(if @arith_options.float_cached().val {
    fn(x1160 : @kernel.Term) -> @kernel.Thm raise {
      let tm = x1160
      let _ = {
        ge0_c().val = (ge0_c().val + 1L)
        ()
      }
      float_ge0(tm)
    }
  } else {
    float_ge0
  })
}

///|
let float_ge0_v1_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("float_ge0")

///|
/// `float_ge0`
pub fn float_ge0_v1(x : @kernel.Term) -> @kernel.Thm raise {
  (float_ge0_v1_c.get())(x)
}

///|
/// float_min
fn step_198() -> Unit raise {
  float_min_v1_c.set(if @arith_options.float_cached().val {
    fn(x1161 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let tm1 = x1161
      fn(x1162 : @kernel.Term) -> @kernel.Thm raise {
        let tm2 = x1162
        let _ = {
          min_c().val = (min_c().val + 1L)
          ()
        }
        float_min(tm1, tm2)
      }
    }
  } else {
    fn(x1163 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      fn(x1164 : @kernel.Term) -> @kernel.Thm raise {
        float_min(x1163, x1164)
      }
    }
  })
}

///|
let float_min_v1_c : @lib.Cell[(@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise] = @lib.Cell::new("float_min")

///|
/// `float_min`
pub fn float_min_v1(x : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
  (float_min_v1_c.get())(x)
}

///|
/// float_min_max
fn step_199() -> Unit raise {
  float_min_max_v1_c.set(if @arith_options.float_cached().val {
    fn(x1165 : @kernel.Term) -> ((@kernel.Term) -> (@kernel.Thm, @kernel.Thm) raise) raise {
      let tm1 = x1165
      fn(x1166 : @kernel.Term) -> (@kernel.Thm, @kernel.Thm) raise {
        let tm2 = x1166
        let _ = {
          min_max_c().val = (min_max_c().val + 1L)
          ()
        }
        float_min_max(tm1, tm2)
      }
    }
  } else {
    fn(x1167 : @kernel.Term) -> ((@kernel.Term) -> (@kernel.Thm, @kernel.Thm) raise) raise {
      fn(x1168 : @kernel.Term) -> (@kernel.Thm, @kernel.Thm) raise {
        float_min_max(x1167, x1168)
      }
    }
  })
}

///|
let float_min_max_v1_c : @lib.Cell[(@kernel.Term) -> ((@kernel.Term) -> (@kernel.Thm, @kernel.Thm) raise) raise] = @lib.Cell::new("float_min_max")

///|
/// `float_min_max`
pub fn float_min_max_v1(x : @kernel.Term) -> ((@kernel.Term) -> (@kernel.Thm, @kernel.Thm) raise) raise {
  (float_min_max_v1_c.get())(x)
}

///|
/// `float_hash`
pub fn float_hash(x1169 : @kernel.Term) -> String raise {
  let tm = x1169
  let (s, n_tm, e_tm) = dest_float(tm)
  let t1170 = ("e" + @arith_cache.num_tm_hash(e_tm))
  (s + (@arith_cache.num_tm_hash(n_tm) + t1170))
}

///|
/// `float_op_hash`
pub fn float_op_hash(x1171 : Int64, x1172 : @kernel.Term, x1173 : @kernel.Term) -> String raise {
  let pp = x1171
  let tm1 = x1172
  let tm2 = x1173
  let t1174 = ("x" + float_hash(tm2))
  let t1175 = (float_hash(tm1) + t1174)
  (Int64::to_string(pp) + t1175)
}

///|
/// `float_op_hash1`
pub fn float_op_hash1(x1176 : Int64, x1177 : @kernel.Term) -> String raise {
  let pp = x1176
  let tm = x1177
  let t1178 = float_hash(tm)
  (Int64::to_string(pp) + t1178)
}

///|
/// float_le
fn step_200() -> Unit raise {
  float_le_v1_c.set(if @arith_options.float_cached().val {
    fn(x1179 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let tm1 = x1179
      fn(x1180 : @kernel.Term) -> @kernel.Thm raise {
        let tm2 = x1180
        let _ = {
          le_c().val = (le_c().val + 1L)
          ()
        }
        let hash = float_op_hash(0L, tm1, tm2)
        try {
          @lib.hashtbl_find(le_table(), hash)
        } catch {
          @lib.NotFound => {
            let result = float_le(tm1, tm2)
            let _ = my_add(le_table(), hash, result)
            result
          }
          e => raise e
        }
      }
    }
  } else {
    fn(x1181 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      fn(x1182 : @kernel.Term) -> @kernel.Thm raise {
        float_le(x1181, x1182)
      }
    }
  })
}

///|
let float_le_v1_c : @lib.Cell[(@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise] = @lib.Cell::new("float_le")

///|
/// `float_le`
pub fn float_le_v1(x : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
  (float_le_v1_c.get())(x)
}

///|
/// float_max
fn step_201() -> Unit raise {
  float_max_v1_c.set(if @arith_options.float_cached().val {
    fn(x1183 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let tm1 = x1183
      fn(x1184 : @kernel.Term) -> @kernel.Thm raise {
        let tm2 = x1184
        let _ = {
          max_c().val = (max_c().val + 1L)
          ()
        }
        let hash = float_op_hash(0L, tm1, tm2)
        try {
          @lib.hashtbl_find(max_table(), hash)
        } catch {
          @lib.NotFound => {
            let result = float_max(tm1, tm2)
            let _ = my_add(max_table(), hash, result)
            result
          }
          e => raise e
        }
      }
    }
  } else {
    fn(x1185 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      fn(x1186 : @kernel.Term) -> @kernel.Thm raise {
        float_max(x1185, x1186)
      }
    }
  })
}

///|
let float_max_v1_c : @lib.Cell[(@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise] = @lib.Cell::new("float_max")

///|
/// `float_max`
pub fn float_max_v1(x : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
  (float_max_v1_c.get())(x)
}

///|
/// float_mul_eq
fn step_202() -> Unit raise {
  float_mul_eq_v1_c.set(fn(x1187 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    fn(x1188 : @kernel.Term) -> @kernel.Thm raise {
      float_mul_eq(x1187, x1188)
    }
  })
}

///|
let float_mul_eq_v1_c : @lib.Cell[(@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise] = @lib.Cell::new("float_mul_eq")

///|
/// `float_mul_eq`
pub fn float_mul_eq_v1(x : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
  (float_mul_eq_v1_c.get())(x)
}

///|
/// float_mul_lo
fn step_203() -> Unit raise {
  float_mul_lo_v1_c.set(if @arith_options.float_cached().val {
    fn(x1189 : Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
      let pp = x1189
      fn(x1190 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let tm1 = x1190
        fn(x1191 : @kernel.Term) -> @kernel.Thm raise {
          let tm2 = x1191
          let _ = {
            mul_lo_c().val = (mul_lo_c().val + 1L)
            ()
          }
          let hash = ("lo" + float_op_hash(pp, tm1, tm2))
          try {
            @lib.hashtbl_find(mul_table(), hash)
          } catch {
            @lib.NotFound => {
              let result = float_mul_lo(pp, tm1, tm2)
              let _ = my_add(mul_table(), hash, result)
              let _ = if @arith_options.float_log().val {
                log_binop("mul_lo", pp, tm1, tm2)
              } else {
                ()
              }
              result
            }
            e => raise e
          }
        }
      }
    }
  } else {
    if @arith_options.float_log().val {
      fn(x1192 : Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
        let pp_1 = x1192
        fn(x1193 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let tm1_1 = x1193
          fn(x1194 : @kernel.Term) -> @kernel.Thm raise {
            let tm2_1 = x1194
            let _ = log_binop("mul_lo", pp_1, tm1_1, tm2_1)
            float_mul_lo(pp_1, tm1_1, tm2_1)
          }
        }
      }
    } else {
      fn(x1195 : Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
        fn(x1196 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          fn(x1197 : @kernel.Term) -> @kernel.Thm raise {
            float_mul_lo(x1195, x1196, x1197)
          }
        }
      }
    }
  })
}

///|
let float_mul_lo_v1_c : @lib.Cell[(Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise] = @lib.Cell::new("float_mul_lo")

///|
/// `float_mul_lo`
pub fn float_mul_lo_v1(x : Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
  (float_mul_lo_v1_c.get())(x)
}

///|
/// float_mul_hi
fn step_204() -> Unit raise {
  float_mul_hi_v1_c.set(if @arith_options.float_cached().val {
    fn(x1198 : Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
      let pp = x1198
      fn(x1199 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let tm1 = x1199
        fn(x1200 : @kernel.Term) -> @kernel.Thm raise {
          let tm2 = x1200
          let _ = {
            mul_hi_c().val = (mul_hi_c().val + 1L)
            ()
          }
          let hash = ("hi" + float_op_hash(pp, tm1, tm2))
          try {
            @lib.hashtbl_find(mul_table(), hash)
          } catch {
            @lib.NotFound => {
              let result = float_mul_hi(pp, tm1, tm2)
              let _ = my_add(mul_table(), hash, result)
              let _ = if @arith_options.float_log().val {
                log_binop("mul_hi", pp, tm1, tm2)
              } else {
                ()
              }
              result
            }
            e => raise e
          }
        }
      }
    }
  } else {
    if @arith_options.float_log().val {
      fn(x1201 : Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
        let pp_1 = x1201
        fn(x1202 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let tm1_1 = x1202
          fn(x1203 : @kernel.Term) -> @kernel.Thm raise {
            let tm2_1 = x1203
            let _ = log_binop("mul_hi", pp_1, tm1_1, tm2_1)
            float_mul_hi(pp_1, tm1_1, tm2_1)
          }
        }
      }
    } else {
      fn(x1204 : Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
        fn(x1205 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          fn(x1206 : @kernel.Term) -> @kernel.Thm raise {
            float_mul_hi(x1204, x1205, x1206)
          }
        }
      }
    }
  })
}

///|
let float_mul_hi_v1_c : @lib.Cell[(Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise] = @lib.Cell::new("float_mul_hi")

///|
/// `float_mul_hi`
pub fn float_mul_hi_v1(x : Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
  (float_mul_hi_v1_c.get())(x)
}

///|
/// float_div_lo
fn step_205() -> Unit raise {
  float_div_lo_v1_c.set(if @arith_options.float_cached().val {
    fn(x1207 : Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
      let pp = x1207
      fn(x1208 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let tm1 = x1208
        fn(x1209 : @kernel.Term) -> @kernel.Thm raise {
          let tm2 = x1209
          let _ = {
            div_lo_c().val = (div_lo_c().val + 1L)
            ()
          }
          let hash = ("lo" + float_op_hash(pp, tm1, tm2))
          try {
            @lib.hashtbl_find(div_table(), hash)
          } catch {
            @lib.NotFound => {
              let result = float_div_lo(pp, tm1, tm2)
              let _ = my_add(div_table(), hash, result)
              let _ = if @arith_options.float_log().val {
                log_binop("div_lo", pp, tm1, tm2)
              } else {
                ()
              }
              result
            }
            e => raise e
          }
        }
      }
    }
  } else {
    if @arith_options.float_log().val {
      fn(x1210 : Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
        let pp_1 = x1210
        fn(x1211 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let tm1_1 = x1211
          fn(x1212 : @kernel.Term) -> @kernel.Thm raise {
            let tm2_1 = x1212
            let _ = log_binop("div_lo", pp_1, tm1_1, tm2_1)
            float_div_lo(pp_1, tm1_1, tm2_1)
          }
        }
      }
    } else {
      fn(x1213 : Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
        fn(x1214 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          fn(x1215 : @kernel.Term) -> @kernel.Thm raise {
            float_div_lo(x1213, x1214, x1215)
          }
        }
      }
    }
  })
}

///|
let float_div_lo_v1_c : @lib.Cell[(Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise] = @lib.Cell::new("float_div_lo")

///|
/// `float_div_lo`
pub fn float_div_lo_v1(x : Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
  (float_div_lo_v1_c.get())(x)
}

///|
/// float_div_hi
fn step_206() -> Unit raise {
  float_div_hi_v1_c.set(if @arith_options.float_cached().val {
    fn(x1216 : Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
      let pp = x1216
      fn(x1217 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let tm1 = x1217
        fn(x1218 : @kernel.Term) -> @kernel.Thm raise {
          let tm2 = x1218
          let _ = {
            div_hi_c().val = (div_hi_c().val + 1L)
            ()
          }
          let hash = ("hi" + float_op_hash(pp, tm1, tm2))
          try {
            @lib.hashtbl_find(div_table(), hash)
          } catch {
            @lib.NotFound => {
              let result = float_div_hi(pp, tm1, tm2)
              let _ = my_add(div_table(), hash, result)
              let _ = if @arith_options.float_log().val {
                log_binop("div_hi", pp, tm1, tm2)
              } else {
                ()
              }
              result
            }
            e => raise e
          }
        }
      }
    }
  } else {
    if @arith_options.float_log().val {
      fn(x1219 : Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
        let pp_1 = x1219
        fn(x1220 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let tm1_1 = x1220
          fn(x1221 : @kernel.Term) -> @kernel.Thm raise {
            let tm2_1 = x1221
            let _ = log_binop("div_hi", pp_1, tm1_1, tm2_1)
            float_div_hi(pp_1, tm1_1, tm2_1)
          }
        }
      }
    } else {
      fn(x1222 : Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
        fn(x1223 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          fn(x1224 : @kernel.Term) -> @kernel.Thm raise {
            float_div_hi(x1222, x1223, x1224)
          }
        }
      }
    }
  })
}

///|
let float_div_hi_v1_c : @lib.Cell[(Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise] = @lib.Cell::new("float_div_hi")

///|
/// `float_div_hi`
pub fn float_div_hi_v1(x : Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
  (float_div_hi_v1_c.get())(x)
}

///|
/// float_add_lo
fn step_207() -> Unit raise {
  float_add_lo_v1_c.set(if @arith_options.float_cached().val {
    fn(x1225 : Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
      let pp = x1225
      fn(x1226 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let tm1 = x1226
        fn(x1227 : @kernel.Term) -> @kernel.Thm raise {
          let tm2 = x1227
          let _ = {
            add_lo_c().val = (add_lo_c().val + 1L)
            ()
          }
          let hash = ("lo" + float_op_hash(pp, tm1, tm2))
          try {
            @lib.hashtbl_find(add_table(), hash)
          } catch {
            @lib.NotFound => {
              let result = float_add_lo(pp, tm1, tm2)
              let _ = my_add(add_table(), hash, result)
              let _ = if @arith_options.float_log().val {
                log_binop("add_lo", pp, tm1, tm2)
              } else {
                ()
              }
              result
            }
            e => raise e
          }
        }
      }
    }
  } else {
    if @arith_options.float_log().val {
      fn(x1228 : Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
        let pp_1 = x1228
        fn(x1229 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let tm1_1 = x1229
          fn(x1230 : @kernel.Term) -> @kernel.Thm raise {
            let tm2_1 = x1230
            let _ = log_binop("add_lo", pp_1, tm1_1, tm2_1)
            float_add_lo(pp_1, tm1_1, tm2_1)
          }
        }
      }
    } else {
      fn(x1231 : Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
        fn(x1232 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          fn(x1233 : @kernel.Term) -> @kernel.Thm raise {
            float_add_lo(x1231, x1232, x1233)
          }
        }
      }
    }
  })
}

///|
let float_add_lo_v1_c : @lib.Cell[(Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise] = @lib.Cell::new("float_add_lo")

///|
/// `float_add_lo`
pub fn float_add_lo_v1(x : Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
  (float_add_lo_v1_c.get())(x)
}

///|
/// float_add_hi
fn step_208() -> Unit raise {
  float_add_hi_v1_c.set(if @arith_options.float_cached().val {
    fn(x1234 : Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
      let pp = x1234
      fn(x1235 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let tm1 = x1235
        fn(x1236 : @kernel.Term) -> @kernel.Thm raise {
          let tm2 = x1236
          let _ = {
            add_hi_c().val = (add_hi_c().val + 1L)
            ()
          }
          let hash = ("hi" + float_op_hash(pp, tm1, tm2))
          try {
            @lib.hashtbl_find(add_table(), hash)
          } catch {
            @lib.NotFound => {
              let result = float_add_hi(pp, tm1, tm2)
              let _ = my_add(add_table(), hash, result)
              let _ = if @arith_options.float_log().val {
                log_binop("add_hi", pp, tm1, tm2)
              } else {
                ()
              }
              result
            }
            e => raise e
          }
        }
      }
    }
  } else {
    if @arith_options.float_log().val {
      fn(x1237 : Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
        let pp_1 = x1237
        fn(x1238 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let tm1_1 = x1238
          fn(x1239 : @kernel.Term) -> @kernel.Thm raise {
            let tm2_1 = x1239
            let _ = log_binop("add_hi", pp_1, tm1_1, tm2_1)
            float_add_hi(pp_1, tm1_1, tm2_1)
          }
        }
      }
    } else {
      fn(x1240 : Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
        fn(x1241 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          fn(x1242 : @kernel.Term) -> @kernel.Thm raise {
            float_add_hi(x1240, x1241, x1242)
          }
        }
      }
    }
  })
}

///|
let float_add_hi_v1_c : @lib.Cell[(Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise] = @lib.Cell::new("float_add_hi")

///|
/// `float_add_hi`
pub fn float_add_hi_v1(x : Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
  (float_add_hi_v1_c.get())(x)
}

///|
/// float_sub_lo
fn step_209() -> Unit raise {
  float_sub_lo_v1_c.set(if @arith_options.float_cached().val {
    fn(x1243 : Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
      let pp = x1243
      fn(x1244 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let tm1 = x1244
        fn(x1245 : @kernel.Term) -> @kernel.Thm raise {
          let tm2 = x1245
          let _ = {
            sub_lo_c().val = (sub_lo_c().val + 1L)
            ()
          }
          let hash = ("lo" + float_op_hash(pp, tm1, tm2))
          try {
            @lib.hashtbl_find(sub_table(), hash)
          } catch {
            @lib.NotFound => {
              let result = float_sub_lo(pp, tm1, tm2)
              let _ = my_add(sub_table(), hash, result)
              let _ = if @arith_options.float_log().val {
                log_binop("sub_lo", pp, tm1, tm2)
              } else {
                ()
              }
              result
            }
            e => raise e
          }
        }
      }
    }
  } else {
    if @arith_options.float_log().val {
      fn(x1246 : Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
        let pp_1 = x1246
        fn(x1247 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let tm1_1 = x1247
          fn(x1248 : @kernel.Term) -> @kernel.Thm raise {
            let tm2_1 = x1248
            let _ = log_binop("sub_lo", pp_1, tm1_1, tm2_1)
            float_sub_lo(pp_1, tm1_1, tm2_1)
          }
        }
      }
    } else {
      fn(x1249 : Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
        fn(x1250 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          fn(x1251 : @kernel.Term) -> @kernel.Thm raise {
            float_sub_lo(x1249, x1250, x1251)
          }
        }
      }
    }
  })
}

///|
let float_sub_lo_v1_c : @lib.Cell[(Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise] = @lib.Cell::new("float_sub_lo")

///|
/// `float_sub_lo`
pub fn float_sub_lo_v1(x : Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
  (float_sub_lo_v1_c.get())(x)
}

///|
/// float_sub_hi
fn step_210() -> Unit raise {
  float_sub_hi_v1_c.set(if @arith_options.float_cached().val {
    fn(x1252 : Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
      let pp = x1252
      fn(x1253 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let tm1 = x1253
        fn(x1254 : @kernel.Term) -> @kernel.Thm raise {
          let tm2 = x1254
          let _ = {
            sub_hi_c().val = (sub_hi_c().val + 1L)
            ()
          }
          let hash = ("hi" + float_op_hash(pp, tm1, tm2))
          try {
            @lib.hashtbl_find(sub_table(), hash)
          } catch {
            @lib.NotFound => {
              let result = float_sub_hi(pp, tm1, tm2)
              let _ = my_add(sub_table(), hash, result)
              let _ = if @arith_options.float_log().val {
                log_binop("sub_hi", pp, tm1, tm2)
              } else {
                ()
              }
              result
            }
            e => raise e
          }
        }
      }
    }
  } else {
    if @arith_options.float_log().val {
      fn(x1255 : Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
        let pp_1 = x1255
        fn(x1256 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let tm1_1 = x1256
          fn(x1257 : @kernel.Term) -> @kernel.Thm raise {
            let tm2_1 = x1257
            let _ = log_binop("sub_hi", pp_1, tm1_1, tm2_1)
            float_sub_hi(pp_1, tm1_1, tm2_1)
          }
        }
      }
    } else {
      fn(x1258 : Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
        fn(x1259 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          fn(x1260 : @kernel.Term) -> @kernel.Thm raise {
            float_sub_hi(x1258, x1259, x1260)
          }
        }
      }
    }
  })
}

///|
let float_sub_hi_v1_c : @lib.Cell[(Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise] = @lib.Cell::new("float_sub_hi")

///|
/// `float_sub_hi`
pub fn float_sub_hi_v1(x : Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
  (float_sub_hi_v1_c.get())(x)
}

///|
/// float_sqrt_lo
fn step_211() -> Unit raise {
  float_sqrt_lo_v1_c.set(if @arith_options.float_cached().val {
    fn(x1261 : Int64) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let pp = x1261
      fn(x1262 : @kernel.Term) -> @kernel.Thm raise {
        let tm = x1262
        let _ = {
          sqrt_lo_c().val = (sqrt_lo_c().val + 1L)
          ()
        }
        let hash = ("lo" + float_op_hash1(pp, tm))
        try {
          @lib.hashtbl_find(sqrt_table(), hash)
        } catch {
          @lib.NotFound => {
            let result = float_sqrt_lo(pp, tm)
            let _ = my_add(sqrt_table(), hash, result)
            result
          }
          e => raise e
        }
      }
    }
  } else {
    fn(x1263 : Int64) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      fn(x1264 : @kernel.Term) -> @kernel.Thm raise {
        float_sqrt_lo(x1263, x1264)
      }
    }
  })
}

///|
let float_sqrt_lo_v1_c : @lib.Cell[(Int64) -> ((@kernel.Term) -> @kernel.Thm raise) raise] = @lib.Cell::new("float_sqrt_lo")

///|
/// `float_sqrt_lo`
pub fn float_sqrt_lo_v1(x : Int64) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
  (float_sqrt_lo_v1_c.get())(x)
}

///|
/// float_sqrt_hi
fn step_212() -> Unit raise {
  float_sqrt_hi_v1_c.set(if @arith_options.float_cached().val {
    fn(x1265 : Int64) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let pp = x1265
      fn(x1266 : @kernel.Term) -> @kernel.Thm raise {
        let tm = x1266
        let _ = {
          sqrt_hi_c().val = (sqrt_hi_c().val + 1L)
          ()
        }
        let hash = ("hi" + float_op_hash1(pp, tm))
        try {
          @lib.hashtbl_find(sqrt_table(), hash)
        } catch {
          @lib.NotFound => {
            let result = float_sqrt_hi(pp, tm)
            let _ = my_add(sqrt_table(), hash, result)
            result
          }
          e => raise e
        }
      }
    }
  } else {
    fn(x1267 : Int64) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      fn(x1268 : @kernel.Term) -> @kernel.Thm raise {
        float_sqrt_hi(x1267, x1268)
      }
    }
  })
}

///|
let float_sqrt_hi_v1_c : @lib.Cell[(Int64) -> ((@kernel.Term) -> @kernel.Thm raise) raise] = @lib.Cell::new("float_sqrt_hi")

///|
/// `float_sqrt_hi`
pub fn float_sqrt_hi_v1(x : Int64) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
  (float_sqrt_hi_v1_c.get())(x)
}

///|
/// `dest_float_raw`
pub fn dest_float_raw(x1269 : @kernel.Term) -> ((Bool, @num.Num, @num.Num)) raise {
  let f_tm = x1269
  let (s, n_tm, e_tm) = dest_float(f_tm)
  let sign = if (s == "T") {
    true
  } else {
    false
  }
  let t1270 = @arith_nat.raw_dest_hash(e_tm)
  (sign, @arith_nat.raw_dest_hash(n_tm), t1270)
}

///|
/// compare_floats_raw
fn step_213() -> Unit raise {
  let denorm : (@num.Num) -> ((@num.Num) -> @num.Num raise) raise = fn(x1271 : @num.Num) -> ((@num.Num) -> @num.Num raise) raise {
    let n = x1271
    fn(x1272 : @num.Num) -> @num.Num raise {
      let e = x1272
      @num.mult_num(n, @num.power_num(@num.num_of_int64(@arith_num.arith_base()), e))
    }
  }
  let cmp : (@num.Num) -> ((@num.Num) -> ((@num.Num) -> ((@num.Num) -> Int64 raise) raise) raise) raise = fn(x1273 : @num.Num) -> ((@num.Num) -> ((@num.Num) -> ((@num.Num) -> Int64 raise) raise) raise) raise {
    let n1 = x1273
    fn(x1274 : @num.Num) -> ((@num.Num) -> ((@num.Num) -> Int64 raise) raise) raise {
      let e1 = x1274
      fn(x1275 : @num.Num) -> ((@num.Num) -> Int64 raise) raise {
        let n2 = x1275
        fn(x1276 : @num.Num) -> Int64 raise {
          let e2 = x1276
          if (@lib.compare(e1, e2) <= 0) {
            let t1277 = @num.sub_num(e2, e1)
            Int::to_int64(@num.compare_num(n1, denorm(n2)(t1277)))
          } else {
            let t1278 = @num.sub_num(e1, e2)
            Int::to_int64(@num.compare_num(denorm(n1)(t1278), n2))
          }
        }
      }
    }
  }
  compare_floats_raw_c.set(fn(x1279 : @kernel.Term) -> ((@kernel.Term) -> Int64 raise) raise {
    let f1_tm = x1279
    fn(x1280 : @kernel.Term) -> Int64 raise {
      let f2_tm = x1280
      let (s1, n1_1, e1_1) = dest_float_raw(f1_tm)
      let (s2, n2_1, e2_1) = dest_float_raw(f2_tm)
      let n1_p = if s1 {
        @num.minus_num(n1_1)
      } else {
        n1_1
      }
      let n2_p = if s2 {
        @num.minus_num(n2_1)
      } else {
        n2_1
      }
      cmp(n1_p)(e1_1)(n2_p)(e2_1)
    }
  })
}

///|
let compare_floats_raw_c : @lib.Cell[(@kernel.Term) -> ((@kernel.Term) -> Int64 raise) raise] = @lib.Cell::new("compare_floats_raw")

///|
/// `compare_floats_raw`
pub fn compare_floats_raw(x : @kernel.Term) -> ((@kernel.Term) -> Int64 raise) raise {
  (compare_floats_raw_c.get())(x)
}

///|
/// `float_prove_le`
pub fn float_prove_le(x1281 : @kernel.Term, x1282 : @kernel.Term) -> ((Bool, @kernel.Thm)) raise {
  let f1_tm = x1281
  let f2_tm = x1282
  let le_th = float_le_v1(f1_tm)(f2_tm)
  let flag = ((fn(x1285 : @kernel.Term) -> String raise {
    (fn(x1284 : @kernel.Term) -> String raise {
      (fn(x1283 : (String, @kernel.HolType)) -> String raise {
        x1283.0
      })(@kernel.dest_const(x1284))
    })(@kernel.rand(x1285))
  })((fn(x1286 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x1286)
  })(le_th)) == "T")
  (flag, le_th)
}

///|
/// `float_prove_lt`
pub fn float_prove_lt(x1287 : @kernel.Term, x1288 : @kernel.Term) -> ((Bool, @kernel.Thm)) raise {
  let f1_tm = x1287
  let f2_tm = x1288
  let lt_th = float_lt_v1(f1_tm)(f2_tm)
  let flag = ((fn(x1291 : @kernel.Term) -> String raise {
    (fn(x1290 : @kernel.Term) -> String raise {
      (fn(x1289 : (String, @kernel.HolType)) -> String raise {
        x1289.0
      })(@kernel.dest_const(x1290))
    })(@kernel.rand(x1291))
  })((fn(x1292 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x1292)
  })(lt_th)) == "T")
  (flag, lt_th)
}

///|
/// float_prove_le_interval
fn step_214() -> Unit raise {
  let t1294 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), @calc_rat.real_arith_tac)
  let t1295 = (@term_syntax.parse_term("interval_arith((x : Real), ((a : Real), (b : Real))) → ((y : Real) <= a) == true → y <= x"), t1294)
  let le_interval = @bool.undisch_all((fn(x1293 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x1293.0, x1293.1)
  })(t1295))
  float_prove_le_interval_c.set(fn(x1296 : @kernel.Term) -> ((@kernel.Thm) -> (Bool, @kernel.Thm) raise) raise {
    let y_tm = x1296
    fn(x1297 : @kernel.Thm) -> (Bool, @kernel.Thm) raise {
      let x_th = x1297
      let (x_tm, bounds) = @interval_arith.dest_interval_arith(@kernel.concl(x_th))
      let (ltm, b_tm) = @kernel.dest_comb(bounds)
      let a_tm = @kernel.rand(ltm)
      let (flag, le_th) = float_prove_le(y_tm, a_tm)
      if flag {
        let th0 = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (y_tm, @misc_vars.y_var_real()), (a_tm, @misc_vars.a_var_real()), (b_tm, @misc_vars.b_var_real())]), le_interval)
        (true, @misc_functions.my_prove_hyp(x_th, @misc_functions.my_prove_hyp(le_th, th0)))
      } else {
        (false, le_th)
      }
    }
  })
}

///|
let float_prove_le_interval_c : @lib.Cell[(@kernel.Term) -> ((@kernel.Thm) -> (Bool, @kernel.Thm) raise) raise] = @lib.Cell::new("float_prove_le_interval")

///|
/// `float_prove_le_interval`
pub fn float_prove_le_interval(x : @kernel.Term) -> ((@kernel.Thm) -> (Bool, @kernel.Thm) raise) raise {
  (float_prove_le_interval_c.get())(x)
}

///|
/// float_prove_ge_interval
fn step_215() -> Unit raise {
  let t1299 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), @calc_rat.real_arith_tac)
  let t1300 = (@term_syntax.parse_term("interval_arith((x : Real), ((a : Real), (b : Real))) → (b <= (y : Real)) == true → x <= y"), t1299)
  let ge_interval = @bool.undisch_all((fn(x1298 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x1298.0, x1298.1)
  })(t1300))
  float_prove_ge_interval_c.set(fn(x1301 : @kernel.Term) -> ((@kernel.Thm) -> (Bool, @kernel.Thm) raise) raise {
    let y_tm = x1301
    fn(x1302 : @kernel.Thm) -> (Bool, @kernel.Thm) raise {
      let x_th = x1302
      let (x_tm, bounds) = @interval_arith.dest_interval_arith(@kernel.concl(x_th))
      let (ltm, b_tm) = @kernel.dest_comb(bounds)
      let a_tm = @kernel.rand(ltm)
      let (flag, le_th) = float_prove_le(b_tm, y_tm)
      if flag {
        let th0 = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (y_tm, @misc_vars.y_var_real()), (a_tm, @misc_vars.a_var_real()), (b_tm, @misc_vars.b_var_real())]), ge_interval)
        (true, @misc_functions.my_prove_hyp(x_th, @misc_functions.my_prove_hyp(le_th, th0)))
      } else {
        (false, le_th)
      }
    }
  })
}

///|
let float_prove_ge_interval_c : @lib.Cell[(@kernel.Term) -> ((@kernel.Thm) -> (Bool, @kernel.Thm) raise) raise] = @lib.Cell::new("float_prove_ge_interval")

///|
/// `float_prove_ge_interval`
pub fn float_prove_ge_interval(x : @kernel.Term) -> ((@kernel.Thm) -> (Bool, @kernel.Thm) raise) raise {
  (float_prove_ge_interval_c.get())(x)
}

///|
/// float_prove_lt_interval
fn step_216() -> Unit raise {
  let t1304 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), @calc_rat.real_arith_tac)
  let t1305 = (@term_syntax.parse_term("interval_arith((x : Real), ((a : Real), (b : Real))) → ((y : Real) < a) == true → y < x"), t1304)
  let lt_interval = @bool.undisch_all((fn(x1303 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x1303.0, x1303.1)
  })(t1305))
  float_prove_lt_interval_c.set(fn(x1306 : @kernel.Term) -> ((@kernel.Thm) -> (Bool, @kernel.Thm) raise) raise {
    let y_tm = x1306
    fn(x1307 : @kernel.Thm) -> (Bool, @kernel.Thm) raise {
      let x_th = x1307
      let (x_tm, bounds) = @interval_arith.dest_interval_arith(@kernel.concl(x_th))
      let (ltm, b_tm) = @kernel.dest_comb(bounds)
      let a_tm = @kernel.rand(ltm)
      let (flag, lt_th) = float_prove_lt(y_tm, a_tm)
      if flag {
        let th0 = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (y_tm, @misc_vars.y_var_real()), (a_tm, @misc_vars.a_var_real()), (b_tm, @misc_vars.b_var_real())]), lt_interval)
        (true, @misc_functions.my_prove_hyp(x_th, @misc_functions.my_prove_hyp(lt_th, th0)))
      } else {
        (false, lt_th)
      }
    }
  })
}

///|
let float_prove_lt_interval_c : @lib.Cell[(@kernel.Term) -> ((@kernel.Thm) -> (Bool, @kernel.Thm) raise) raise] = @lib.Cell::new("float_prove_lt_interval")

///|
/// `float_prove_lt_interval`
pub fn float_prove_lt_interval(x : @kernel.Term) -> ((@kernel.Thm) -> (Bool, @kernel.Thm) raise) raise {
  (float_prove_lt_interval_c.get())(x)
}

///|
/// float_prove_gt_interval
fn step_217() -> Unit raise {
  let t1309 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), @calc_rat.real_arith_tac)
  let t1310 = (@term_syntax.parse_term("interval_arith((x : Real), ((a : Real), (b : Real))) → (b < (y : Real)) == true → x < y"), t1309)
  let gt_interval = @bool.undisch_all((fn(x1308 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x1308.0, x1308.1)
  })(t1310))
  float_prove_gt_interval_c.set(fn(x1311 : @kernel.Term) -> ((@kernel.Thm) -> (Bool, @kernel.Thm) raise) raise {
    let y_tm = x1311
    fn(x1312 : @kernel.Thm) -> (Bool, @kernel.Thm) raise {
      let x_th = x1312
      let (x_tm, bounds) = @interval_arith.dest_interval_arith(@kernel.concl(x_th))
      let (ltm, b_tm) = @kernel.dest_comb(bounds)
      let a_tm = @kernel.rand(ltm)
      let (flag, lt_th) = float_prove_lt(b_tm, y_tm)
      if flag {
        let th0 = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (y_tm, @misc_vars.y_var_real()), (a_tm, @misc_vars.a_var_real()), (b_tm, @misc_vars.b_var_real())]), gt_interval)
        (true, @misc_functions.my_prove_hyp(x_th, @misc_functions.my_prove_hyp(lt_th, th0)))
      } else {
        (false, lt_th)
      }
    }
  })
}

///|
let float_prove_gt_interval_c : @lib.Cell[(@kernel.Term) -> ((@kernel.Thm) -> (Bool, @kernel.Thm) raise) raise] = @lib.Cell::new("float_prove_gt_interval")

///|
/// `float_prove_gt_interval`
pub fn float_prove_gt_interval(x : @kernel.Term) -> ((@kernel.Thm) -> (Bool, @kernel.Thm) raise) raise {
  (float_prove_gt_interval_c.get())(x)
}

///|
/// float_compare_interval
fn step_218() -> Unit raise {
  let t1314 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), @calc_rat.real_arith_tac)
  let t1315 = (@term_syntax.parse_term("interval_arith((x : Real), ((a : Real), (b : Real))) → ((y : Real) <= a) == true → y <= x"), t1314)
  let le_interval = @bool.undisch_all((fn(x1313 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x1313.0, x1313.1)
  })(t1315))
  let t1317 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), @calc_rat.real_arith_tac)
  let t1318 = (@term_syntax.parse_term("interval_arith((x : Real), ((a : Real), (b : Real))) → (b <= (y : Real)) == true → x <= y"), t1317)
  let ge_interval = @bool.undisch_all((fn(x1316 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x1316.0, x1316.1)
  })(t1318))
  float_compare_interval_c.set(fn(x1319 : @kernel.Term) -> ((@kernel.Thm) -> (Int64, @kernel.Thm) raise) raise {
    let y_tm = x1319
    fn(x1320 : @kernel.Thm) -> (Int64, @kernel.Thm) raise {
      let x_th = x1320
      let (x_tm, bounds) = @interval_arith.dest_interval_arith(@kernel.concl(x_th))
      let (ltm, b_tm) = @kernel.dest_comb(bounds)
      let a_tm = @kernel.rand(ltm)
      let inst : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = fn(x1321 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
        let th = x1321
        fn(x1322 : @kernel.Thm) -> @kernel.Thm raise {
          let le_th = x1322
          let th0 = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (y_tm, @misc_vars.y_var_real()), (a_tm, @misc_vars.a_var_real()), (b_tm, @misc_vars.b_var_real())]), th)
          @misc_functions.my_prove_hyp(x_th, @misc_functions.my_prove_hyp(le_th, th0))
        }
      }
      let (flag, le_th_1) = float_prove_le(y_tm, a_tm)
      if flag {
        ((-1L), inst(le_interval)(le_th_1))
      } else {
        let (flag_1, le_th_2) = float_prove_le(b_tm, y_tm)
        if flag_1 {
          (1L, inst(ge_interval)(le_th_2))
        } else {
          (0L, @bool.truth())
        }
      }
    }
  })
}

///|
let float_compare_interval_c : @lib.Cell[(@kernel.Term) -> ((@kernel.Thm) -> (Int64, @kernel.Thm) raise) raise] = @lib.Cell::new("float_compare_interval")

///|
/// `float_compare_interval`
pub fn float_compare_interval(x : @kernel.Term) -> ((@kernel.Thm) -> (Int64, @kernel.Thm) raise) raise {
  (float_compare_interval_c.get())(x)
}

///|
/// FLOAT_OF_NUM'
fn step_219() -> Unit raise {
  let t1323 = @simp.rewrite_rule(@list.List([@float_theory.min_exp_def()]))
  float_of_num_p_c.set(@bool.spec_all(t1323(@float_theory.float_of_num())))
}

///|
let float_of_num_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_OF_NUM'")

///|
/// `FLOAT_OF_NUM'` (not in the signature of its module)
pub fn float_of_num_p() -> @kernel.Thm {
  float_of_num_p_c.get()
}

///|
/// FLOAT_INTERVAL_OF_NUM
fn step_220() -> Unit raise {
  let t1327 = @simp.rewrite_tac(@list.List([@float_theory.float_of_num(), @interval_arith.const_interval()]))
  let t1328 = (@term_syntax.parse_term("interval_arith(real_of_num((n : Num)), (float_num(false, n, min_exp), float_num(false, n, min_exp)))"), t1327)
  let t1324 = @simp.rewrite_rule(@list.List([@float_theory.min_exp_def()]))
  float_interval_of_num_c.set((fn(x1325 : @kernel.Thm) -> @kernel.Thm raise {
    @arith_nat.numerals_to_num(t1324(x1325))
  })((fn(x1326 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x1326.0, x1326.1)
  })(t1328)))
}

///|
let float_interval_of_num_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_INTERVAL_OF_NUM")

///|
/// `FLOAT_INTERVAL_OF_NUM` (not in the signature of its module)
pub fn float_interval_of_num() -> @kernel.Thm {
  float_interval_of_num_c.get()
}

///|
/// FLOAT_F_bound'
fn step_221() -> Unit raise {
  float_f_bound_p_c.set(@bool.undisch_all(@bool.spec_all(@float_theory.float_f_bound())))
}

///|
let float_f_bound_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_F_bound'")

///|
/// `FLOAT_F_bound'` (not in the signature of its module)
pub fn float_f_bound_p() -> @kernel.Thm {
  float_f_bound_p_c.get()
}

///|
/// FLOAT_T_bound'
fn step_222() -> Unit raise {
  float_t_bound_p_c.set(@bool.undisch_all(@bool.spec_all(@float_theory.float_t_bound())))
}

///|
let float_t_bound_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_T_bound'")

///|
/// `FLOAT_T_bound'` (not in the signature of its module)
pub fn float_t_bound_p() -> @kernel.Thm {
  float_t_bound_p_c.get()
}

///|
/// `dest_float_interval`
pub fn dest_float_interval(x1329 : @kernel.Term) -> ((@kernel.Term, @kernel.Term, @kernel.Term)) raise {
  let tm = x1329
  let (ltm, rtm) = @kernel.dest_comb(tm)
  let (f1, f2) = @pair.dest_pair(rtm)
  (@kernel.rand(ltm), f1, f2)
}

///|
/// `mk_float_interval_small_num`
pub fn mk_float_interval_small_num(x1330 : Int64) -> @kernel.Thm raise {
  let n = x1330
  let n_tm0 = @nums.mk_small_numeral(n)
  let n_th = @arith_nat.numeral_to_num_conv(n_tm0)
  let n_tm = @kernel.rand(@kernel.rand(@kernel.concl(n_th)))
  let n_th1 = @kernel.trans(n_th, @kernel.inst_rule(@list.List([(n_tm, @misc_vars.n_var_num())]), num_remove()))
  let th1 = @equal.ap_term(@misc_vars.amp_op_real(), n_th1)
  let int_th = @kernel.inst_rule(@list.List([(n_tm, @misc_vars.n_var_num())]), float_interval_of_num())
  let rtm = @kernel.rand(@kernel.concl(int_th))
  @kernel.eq_mp(@equal.sym(@equal.ap_thm(@equal.ap_term(interval_const(), th1), rtm)), int_th)
}

///|
/// `mk_float_interval_num`
pub fn mk_float_interval_num(x1331 : @num.Num) -> @kernel.Thm raise {
  let n = x1331
  let n_tm0 = @nums.mk_numeral(n)
  let n_th = @arith_nat.numeral_to_num_conv(n_tm0)
  let n_tm = @kernel.rand(@kernel.rand(@kernel.concl(n_th)))
  let n_th1 = @kernel.trans(n_th, @kernel.inst_rule(@list.List([(n_tm, @misc_vars.n_var_num())]), num_remove()))
  let th1 = @equal.ap_term(@misc_vars.amp_op_real(), n_th1)
  let int_th = @kernel.inst_rule(@list.List([(n_tm, @misc_vars.n_var_num())]), float_interval_of_num())
  let rtm = @kernel.rand(@kernel.concl(int_th))
  @kernel.eq_mp(@equal.sym(@equal.ap_thm(@equal.ap_term(interval_const(), th1), rtm)), int_th)
}

///|
/// `float_lo`
pub fn float_lo(x1332 : Int64, x1333 : @kernel.Term) -> @kernel.Thm raise {
  let p = x1332
  let tm = x1333
  let (s, n_tm, e_tm) = dest_float(tm)
  if (s == "F") {
    let num_exp_tm = mk_num_exp(n_tm, e_tm)
    let th0 = num_exp_lo(p, num_exp_tm)
    let (ltm, e1_tm) = @kernel.dest_comb(@equal.lhand(@kernel.concl(th0)))
    let n1_tm = @kernel.rand(ltm)
    let th1 = @kernel.inst_rule(@list.List([(n1_tm, @misc_vars.n1_var_num()), (e1_tm, @misc_vars.e1_var_num()), (n_tm, @misc_vars.n2_var_num()), (e_tm, @misc_vars.e2_var_num())]), float_f_bound_p())
    @misc_functions.my_prove_hyp(th0, th1)
  } else {
    let num_exp_tm_1 = mk_num_exp(n_tm, e_tm)
    let th0_1 = num_exp_hi(p, num_exp_tm_1)
    let (ltm_1, e1_tm_1) = @kernel.dest_comb(@kernel.rand(@kernel.concl(th0_1)))
    let n1_tm_1 = @kernel.rand(ltm_1)
    let th1_1 = @kernel.inst_rule(@list.List([(n_tm, @misc_vars.n1_var_num()), (e_tm, @misc_vars.e1_var_num()), (n1_tm_1, @misc_vars.n2_var_num()), (e1_tm_1, @misc_vars.e2_var_num())]), float_t_bound_p())
    @misc_functions.my_prove_hyp(th0_1, th1_1)
  }
}

///|
/// `float_hi`
pub fn float_hi(x1334 : Int64, x1335 : @kernel.Term) -> @kernel.Thm raise {
  let p = x1334
  let tm = x1335
  let (s, n_tm, e_tm) = dest_float(tm)
  if (s == "F") {
    let num_exp_tm = mk_num_exp(n_tm, e_tm)
    let th0 = num_exp_hi(p, num_exp_tm)
    let (ltm, e2_tm) = @kernel.dest_comb(@kernel.rand(@kernel.concl(th0)))
    let n2_tm = @kernel.rand(ltm)
    let th1 = @kernel.inst_rule(@list.List([(n_tm, @misc_vars.n1_var_num()), (e_tm, @misc_vars.e1_var_num()), (n2_tm, @misc_vars.n2_var_num()), (e2_tm, @misc_vars.e2_var_num())]), float_f_bound_p())
    @misc_functions.my_prove_hyp(th0, th1)
  } else {
    let num_exp_tm_1 = mk_num_exp(n_tm, e_tm)
    let th0_1 = num_exp_lo(p, num_exp_tm_1)
    let (ltm_1, e1_tm) = @kernel.dest_comb(@equal.lhand(@kernel.concl(th0_1)))
    let n1_tm = @kernel.rand(ltm_1)
    let th1_1 = @kernel.inst_rule(@list.List([(n1_tm, @misc_vars.n1_var_num()), (e1_tm, @misc_vars.e1_var_num()), (n_tm, @misc_vars.n2_var_num()), (e_tm, @misc_vars.e2_var_num())]), float_t_bound_p())
    @misc_functions.my_prove_hyp(th0_1, th1_1)
  }
}

///|
/// `float_interval_round`
pub fn float_interval_round(x1336 : Int64, x1337 : @kernel.Thm) -> @kernel.Thm raise {
  let p = x1336
  let th = x1337
  let (x_tm, f1, f2) = dest_float_interval(@kernel.concl(th))
  let lo_th = float_lo(p, f1)
  let hi_th = float_hi(p, f2)
  let lo_tm = @equal.lhand(@kernel.concl(lo_th))
  let hi_tm = @kernel.rand(@kernel.concl(hi_th))
  let th0 = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (f1, @misc_vars.lo_var_real()), (f2, @misc_vars.hi_var_real()), (lo_tm, @misc_vars.a_var_real()), (hi_tm, @misc_vars.b_var_real())]), approx_interval_p())
  @misc_functions.my_prove_hyp(lo_th, @misc_functions.my_prove_hyp(hi_th, @misc_functions.my_prove_hyp(th, th0)))
}

///|
/// RULE
fn step_223() -> Unit raise {
  let t1339 = @simp.pure_rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp()), @float_theory.min_exp_def()]))
  rule_c.set(fn(x1340 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x1338 : @kernel.Thm) -> @kernel.Thm raise {
      @bool.undisch_all(@arith_nat.numerals_to_num(x1338))
    })(t1339(x1340))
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
/// float_interval_abs_ft
fn step_224() -> Unit raise {
  let t1347 = @simp.rewrite_tac(@list.List([@float_theory.float_0(), @interval_arith.interval_arith()]))
  let t1345 = @drule.match_mp(@float_theory.float_interval_ft_imp_0())
  let t1348 = @tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x1346 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1342 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1343 = @tactics.mp_tac(x1342)
      fn(x1344 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1343(x1344)
      }
    })(t1345(x1346))
  }), t1347), @calc_rat.real_arith_tac)
  let t1349 = (@term_syntax.parse_term("interval_arith((x : Real), (float_num(false, (n1 : Num), (e1 : Num)), float_num(true, (n2 : Num), (e2 : Num)))) → interval_arith(abs(x), (float_num(false, 0, min_exp), float_num(false, 0, min_exp)))"), t1348)
  float_interval_abs_ft_c.set(rule((fn(x1341 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x1341.0, x1341.1)
  })(t1349)))
}

///|
let float_interval_abs_ft_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("float_interval_abs_ft")

///|
/// `float_interval_abs_ft` (not in the signature of its module)
pub fn float_interval_abs_ft() -> @kernel.Thm {
  float_interval_abs_ft_c.get()
}

///|
/// float_interval_abs_ff
fn step_225() -> Unit raise {
  let t1352 = @simp.rewrite_tac(@list.List([@interval_arith.interval_arith()]))
  let t1351 = @term_syntax.parse_term("(e1 : Num)")
  let t1353 = @tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n1 : Num)"), t1351]), @float_theory.float_f_pos())), t1352), @calc_rat.real_arith_tac)
  let t1354 = (@term_syntax.parse_term("interval_arith((x : Real), (float_num(false, (n1 : Num), (e1 : Num)), float_num(false, (n2 : Num), (e2 : Num)))) → interval_arith(abs(x), (float_num(false, n1, e1), float_num(false, n2, e2)))"), t1353)
  float_interval_abs_ff_c.set(rule((fn(x1350 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x1350.0, x1350.1)
  })(t1354)))
}

///|
let float_interval_abs_ff_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("float_interval_abs_ff")

///|
/// `float_interval_abs_ff` (not in the signature of its module)
pub fn float_interval_abs_ff() -> @kernel.Thm {
  float_interval_abs_ff_c.get()
}

///|
/// float_interval_abs_tt
fn step_226() -> Unit raise {
  let t1361 = @simp.rewrite_tac(@list.List([@interval_arith.interval_arith()]))
  let t1359 = @term_syntax.parse_term("(e2 : Num)")
  let t1360 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n2 : Num)"), t1359]), @float_theory.float_t_neg()))
  let t1358 = @simp.simp_tac(@list.List([]))
  let t1356 = @term_syntax.parse_term("true")
  let t1362 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@equal.gsym(((x1357 : @kernel.Thm) => @bool.spec(t1356, x1357))(@float_theory.float_neg()))), t1358), @tactics.disch_tac), t1360), t1361), @calc_rat.real_arith_tac)
  let t1363 = (@term_syntax.parse_term("interval_arith((x : Real), (float_num(true, (n1 : Num), (e1 : Num)), float_num(true, (n2 : Num), (e2 : Num)))) → interval_arith(abs(x), (float_num(false, n2, e2), float_num(false, n1, e1)))"), t1362)
  float_interval_abs_tt_c.set(rule((fn(x1355 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x1355.0, x1355.1)
  })(t1363)))
}

///|
let float_interval_abs_tt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("float_interval_abs_tt")

///|
/// `float_interval_abs_tt` (not in the signature of its module)
pub fn float_interval_abs_tt() -> @kernel.Thm {
  float_interval_abs_tt_c.get()
}

///|
/// float_interval_abs_tf
fn step_227() -> Unit raise {
  let t1368 = @simp.rewrite_tac(@list.List([@interval_arith.interval_arith(), @float_theory.float_0()]))
  let t1367 = @simp.simp_tac(@list.List([]))
  let t1365 = @term_syntax.parse_term("false")
  let t1369 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@equal.gsym(((x1366 : @kernel.Thm) => @bool.spec(t1365, x1366))(@float_theory.float_neg()))), t1367), @tactics.disch_tac), t1368), @calc_rat.real_arith_tac)
  let t1370 = (@term_syntax.parse_term("interval_arith((x : Real), (float_num(true, (n1 : Num), (e1 : Num)), float_num(false, (n2 : Num), (e2 : Num)))) && max(float_num(false, n1, e1), float_num(false, n2, e2)) == (t : Real) → interval_arith(abs(x), (float_num(false, 0, min_exp), t))"), t1369)
  float_interval_abs_tf_c.set(rule((fn(x1364 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x1364.0, x1364.1)
  })(t1370)))
}

///|
let float_interval_abs_tf_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("float_interval_abs_tf")

///|
/// `float_interval_abs_tf` (not in the signature of its module)
pub fn float_interval_abs_tf() -> @kernel.Thm {
  float_interval_abs_tf_c.get()
}

///|
/// `float_interval_abs`
pub fn float_interval_abs(x1371 : @kernel.Thm) -> @kernel.Thm raise {
  let th = x1371
  let (x, lo, hi) = dest_float_interval(@kernel.concl(th))
  let (s1, n1, e1) = dest_float(lo)
  let (s2, n2, e2) = dest_float(hi)
  let inst : (@kernel.Thm) -> @kernel.Thm raise = (x1372 : @kernel.Thm) => @kernel.inst_rule(@list.List([(x, @misc_vars.x_var_real()), (n1, @misc_vars.n1_var_num()), (e1, @misc_vars.e1_var_num()), (n2, @misc_vars.n2_var_num()), (e2, @misc_vars.e2_var_num())]), x1372)
  if (s1 == s2) {
    if (s1 == "F") {
      @misc_functions.my_prove_hyp(th, inst(float_interval_abs_ff()))
    } else {
      @misc_functions.my_prove_hyp(th, inst(float_interval_abs_tt()))
    }
  } else {
    if (s1 == "F") {
      @misc_functions.my_prove_hyp(th, inst(float_interval_abs_ft()))
    } else {
      let max_th = float_max_v1(make_float("F")(n1)(e1))(hi)
      let t_tm = @kernel.rand(@kernel.concl(max_th))
      let th0 = @kernel.inst_rule(@list.List([(x, @misc_vars.x_var_real()), (t_tm, @misc_vars.t_var_real()), (n1, @misc_vars.n1_var_num()), (e1, @misc_vars.e1_var_num()), (n2, @misc_vars.n2_var_num()), (e2, @misc_vars.e2_var_num())]), float_interval_abs_tf())
      @misc_functions.my_prove_hyp(max_th, @misc_functions.my_prove_hyp(th, th0))
    }
  }
}

///|
/// FLOAT_INTERVAL_LT
fn step_228() -> Unit raise {
  let t1373 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), @calc_rat.real_arith_tac)
  float_interval_lt_c.set(@tactics.prove(@term_syntax.parse_term("interval_arith((x : Real), ((lo1 : Real), (hi1 : Real))) && interval_arith((y : Real), ((lo2 : Real), (hi2 : Real))) && hi1 < lo2 → x < y"), t1373))
}

///|
let float_interval_lt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_INTERVAL_LT")

///|
/// `FLOAT_INTERVAL_LT` (not in the signature of its module)
pub fn float_interval_lt() -> @kernel.Thm {
  float_interval_lt_c.get()
}

///|
/// FLOAT_INTERVAL_NEG
fn step_229() -> Unit raise {
  let t1377 = @simp.simp_tac(@list.List([@float_theory.float_neg()]))
  let t1376 = @tactics.disch_then(fn(x1374 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1374
    @tactics.mp_tac(@drule.match_mp(@interval_arith.interval_neg_v1())(th))
  })
  let t1378 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1376), t1377)
  float_interval_neg_c.set(@tactics.prove(@term_syntax.parse_term("∀ s1 : Bool, ∀ s2 : Bool, interval_arith((x : Real), (float_num(s1, (n1 : Num), (e1 : Num)), float_num(s2, (n2 : Num), (e2 : Num)))) → interval_arith(-x, (float_num(!s2, n2, e2), float_num(!s1, n1, e1)))"), t1378))
}

///|
let float_interval_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_INTERVAL_NEG")

///|
/// `FLOAT_INTERVAL_NEG` (not in the signature of its module)
pub fn float_interval_neg() -> @kernel.Thm {
  float_interval_neg_c.get()
}

///|
/// FLOAT_INTERVAL_NEG_FF
fn step_230() -> Unit raise {
  let t1381 = @term_syntax.parse_term("false")
  let t1382 = @list.List([@term_syntax.parse_term("false"), t1381])
  let t1379 = @simp.rewrite_rule(@list.List([]))
  float_interval_neg_ff_c.set((fn(x1380 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch_all(t1379(x1380))
  })(((x1383 : @kernel.Thm) => @bool.specl(t1382, x1383))(float_interval_neg())))
}

///|
let float_interval_neg_ff_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_INTERVAL_NEG_FF")

///|
/// `FLOAT_INTERVAL_NEG_FF` (not in the signature of its module)
pub fn float_interval_neg_ff() -> @kernel.Thm {
  float_interval_neg_ff_c.get()
}

///|
/// FLOAT_INTERVAL_NEG_FT
fn step_231() -> Unit raise {
  let t1386 = @term_syntax.parse_term("true")
  let t1387 = @list.List([@term_syntax.parse_term("false"), t1386])
  let t1384 = @simp.rewrite_rule(@list.List([]))
  float_interval_neg_ft_c.set((fn(x1385 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch_all(t1384(x1385))
  })(((x1388 : @kernel.Thm) => @bool.specl(t1387, x1388))(float_interval_neg())))
}

///|
let float_interval_neg_ft_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_INTERVAL_NEG_FT")

///|
/// `FLOAT_INTERVAL_NEG_FT` (not in the signature of its module)
pub fn float_interval_neg_ft() -> @kernel.Thm {
  float_interval_neg_ft_c.get()
}

///|
/// FLOAT_INTERVAL_NEG_TF
fn step_232() -> Unit raise {
  let t1391 = @term_syntax.parse_term("false")
  let t1392 = @list.List([@term_syntax.parse_term("true"), t1391])
  let t1389 = @simp.rewrite_rule(@list.List([]))
  float_interval_neg_tf_c.set((fn(x1390 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch_all(t1389(x1390))
  })(((x1393 : @kernel.Thm) => @bool.specl(t1392, x1393))(float_interval_neg())))
}

///|
let float_interval_neg_tf_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_INTERVAL_NEG_TF")

///|
/// `FLOAT_INTERVAL_NEG_TF` (not in the signature of its module)
pub fn float_interval_neg_tf() -> @kernel.Thm {
  float_interval_neg_tf_c.get()
}

///|
/// FLOAT_INTERVAL_NEG_TT
fn step_233() -> Unit raise {
  let t1396 = @term_syntax.parse_term("true")
  let t1397 = @list.List([@term_syntax.parse_term("true"), t1396])
  let t1394 = @simp.rewrite_rule(@list.List([]))
  float_interval_neg_tt_c.set((fn(x1395 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch_all(t1394(x1395))
  })(((x1398 : @kernel.Thm) => @bool.specl(t1397, x1398))(float_interval_neg())))
}

///|
let float_interval_neg_tt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_INTERVAL_NEG_TT")

///|
/// `FLOAT_INTERVAL_NEG_TT` (not in the signature of its module)
pub fn float_interval_neg_tt() -> @kernel.Thm {
  float_interval_neg_tt_c.get()
}

///|
/// `float_interval_neg`
pub fn float_interval_neg_v1(x1399 : @kernel.Thm) -> @kernel.Thm raise {
  let th = x1399
  let (x_tm, f1, f2) = dest_float_interval(@kernel.concl(th))
  let (s1, n1_tm, e1_tm) = dest_float(f1)
  let (s2, n2_tm, e2_tm) = dest_float(f2)
  let inst : (@kernel.Thm) -> @kernel.Thm raise = (x1400 : @kernel.Thm) => @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (n1_tm, @misc_vars.n1_var_num()), (e1_tm, @misc_vars.e1_var_num()), (n2_tm, @misc_vars.n2_var_num()), (e2_tm, @misc_vars.e2_var_num())]), x1400)
  let th0 = if (s1 == "F") {
    if (s2 == "F") {
      inst(float_interval_neg_ff())
    } else {
      inst(float_interval_neg_ft())
    }
  } else {
    if (s2 == "F") {
      inst(float_interval_neg_tf())
    } else {
      inst(float_interval_neg_tt())
    }
  }
  @misc_functions.my_prove_hyp(th, th0)
}

///|
/// f1_1_var
fn step_234() -> Unit raise {
  f1_1_var_c.set(@term_syntax.parse_term("(f1_1 : Real)"))
}

///|
let f1_1_var_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("f1_1_var")

///|
/// `f1_1_var` (not in the signature of its module)
pub fn f1_1_var() -> @kernel.Term {
  f1_1_var_c.get()
}

///|
/// f1_2_var
fn step_235() -> Unit raise {
  f1_2_var_c.set(@term_syntax.parse_term("(f1_2 : Real)"))
}

///|
let f1_2_var_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("f1_2_var")

///|
/// `f1_2_var` (not in the signature of its module)
pub fn f1_2_var() -> @kernel.Term {
  f1_2_var_c.get()
}

///|
/// f2_1_var
fn step_236() -> Unit raise {
  f2_1_var_c.set(@term_syntax.parse_term("(f2_1 : Real)"))
}

///|
let f2_1_var_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("f2_1_var")

///|
/// `f2_1_var` (not in the signature of its module)
pub fn f2_1_var() -> @kernel.Term {
  f2_1_var_c.get()
}

///|
/// f2_2_var
fn step_237() -> Unit raise {
  f2_2_var_c.set(@term_syntax.parse_term("(f2_2 : Real)"))
}

///|
let f2_2_var_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("f2_2_var")

///|
/// `f2_2_var` (not in the signature of its module)
pub fn f2_2_var() -> @kernel.Term {
  f2_2_var_c.get()
}

///|
/// FLOAT_INTERVAL_MUL_FT_xx
fn step_238() -> Unit raise {
  let t1410 = @simp.simp_tac(@list.List([@realax.real_le_refl()]))
  let t1408 = @term_syntax.parse_term("0")
  let t1409 = @tactics.mp_tac(@bool.gen_all(@bool.specl(@list.List([@term_syntax.parse_term("(s : Bool)"), t1408]), @float_theory.float_eq_0())))
  let t1407 = @simp.rewrite_tac(@list.List([@calc_int.real_mul_lzero(), @interval_arith.interval_arith()]))
  let t1411 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.first_x_assum(fn(x1405 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1405
    @simp.rewrite_tac(@list.List([@drule.match_mp(@float_theory.float_interval_ft_imp_0())(th)]))
  })), t1407), t1409), t1410)
  let t1412 = (@term_syntax.parse_term("interval_arith((x : Real), (float_num(false, (n1 : Num), (e1 : Num)), float_num(true, (n2 : Num), (e2 : Num)))) → interval_arith(x * (y : Real), (float_num(false, 0, min_exp), float_num(false, 0, min_exp)))"), t1411)
  let t1402 = @simp.rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp()), @float_theory.min_exp_def()]))
  float_interval_mul_ft_xx_c.set((fn(x1403 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x1401 : @kernel.Thm) -> @kernel.Thm raise {
      @bool.undisch_all(@arith_nat.numerals_to_num(x1401))
    })(t1402(x1403))
  })((fn(x1404 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x1404.0, x1404.1)
  })(t1412)))
}

///|
let float_interval_mul_ft_xx_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_INTERVAL_MUL_FT_xx")

///|
/// `FLOAT_INTERVAL_MUL_FT_xx` (not in the signature of its module)
pub fn float_interval_mul_ft_xx() -> @kernel.Thm {
  float_interval_mul_ft_xx_c.get()
}

///|
/// FLOAT_INTERVAL_MUL_xx_FT
fn step_239() -> Unit raise {
  let t1422 = @simp.simp_tac(@list.List([@realax.real_le_refl()]))
  let t1420 = @term_syntax.parse_term("0")
  let t1421 = @tactics.mp_tac(@bool.gen_all(@bool.specl(@list.List([@term_syntax.parse_term("(s : Bool)"), t1420]), @float_theory.float_eq_0())))
  let t1419 = @simp.rewrite_tac(@list.List([@calc_int.real_mul_rzero(), @interval_arith.interval_arith()]))
  let t1423 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.first_x_assum(fn(x1417 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1417
    @simp.rewrite_tac(@list.List([@drule.match_mp(@float_theory.float_interval_ft_imp_0())(th)]))
  })), t1419), t1421), t1422)
  let t1424 = (@term_syntax.parse_term("interval_arith((y : Real), (float_num(false, (m1 : Num), (r1 : Num)), float_num(true, (m2 : Num), (r2 : Num)))) → interval_arith((x : Real) * y, (float_num(false, 0, min_exp), float_num(false, 0, min_exp)))"), t1423)
  let t1414 = @simp.rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp()), @float_theory.min_exp_def()]))
  float_interval_mul_xx_ft_c.set((fn(x1415 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x1413 : @kernel.Thm) -> @kernel.Thm raise {
      @bool.undisch_all(@arith_nat.numerals_to_num(x1413))
    })(t1414(x1415))
  })((fn(x1416 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x1416.0, x1416.1)
  })(t1424)))
}

///|
let float_interval_mul_xx_ft_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_INTERVAL_MUL_xx_FT")

///|
/// `FLOAT_INTERVAL_MUL_xx_FT` (not in the signature of its module)
pub fn float_interval_mul_xx_ft() -> @kernel.Thm {
  float_interval_mul_xx_ft_c.get()
}

///|
/// FLOAT_INTERVAL_MUL_FF_FF
fn step_240() -> Unit raise {
  let t1455 = @simp.asm_rewrite_tac(@list.List([]))
  let t1456 = @tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(c : Real)")), t1455)
  let t1454 = @simp.asm_rewrite_tac(@list.List([]))
  let t1457 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(a : Real)")), t1454), t1456])
  let t1453 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t1452 = @simp.asm_rewrite_tac(@list.List([]))
  let t1451 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t1450 = @simp.asm_rewrite_tac(@list.List([]))
  let t1449 = @tactics.exists_tac(@term_syntax.parse_term("(b : Real) * (d : Real)"))
  let t1458 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t1449), t1450), t1451), t1452), @tactics.conj_tac), t1453), t1457)
  let t1448 = @simp.asm_rewrite_tac(@list.List([]))
  let t1447 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t1446 = @simp.asm_rewrite_tac(@list.List([]))
  let t1445 = @tactics.exists_tac(@term_syntax.parse_term("(a : Real) * (c : Real)"))
  let t1459 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t1445), t1446), t1447), t1448), t1458])
  let t1444 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1443 = @simp.rewrite_tac(@list.List([@interval_arith.interval_arith()]))
  let t1442 = @tactics.repeat_tac(@tactics.pop_assum(fn(x1440 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1440
    @tactics.all_tac
  }))
  let t1438 = @simp.rewrite_tac(@list.List([@float_theory.float_f_pos()]))
  let t1439 = @list.List([@tactics.then_tac(@tactics.map_every(fn(x1435 : String) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1436 = @simp.expand_tac(x1435)
    fn(x1437 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1436(x1437)
    }
  }, @list.List(["a", "b", "c", "d"])), t1438), @tactics.all_tac])
  let t1434 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (a : Real) && real_of_num(0) <= (b : Real) && real_of_num(0) <= (c : Real) && real_of_num(0) <= (d : Real)"), fn(x1431 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1432 = @tactics.mp_tac(x1431)
    fn(x1433 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1432(x1433)
    }
  })
  let t1428 = @term_syntax.parse_term("(d : Real) == float_num(false, (m2 : Num), (r2 : Num))")
  let t1429 = @term_syntax.parse_term("(c : Real) == float_num(false, (m1 : Num), (r1 : Num))")
  let t1430 = @term_syntax.parse_term("(b : Real) == float_num(false, (n2 : Num), (e2 : Num))")
  let t1460 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.map_every(@simp.abbrev_tac, @list.List([@term_syntax.parse_term("(a : Real) == float_num(false, (n1 : Num), (e1 : Num))"), t1430, t1429, t1428])), t1434), t1439), t1442), t1443), t1444), t1459)
  let t1461 = (@term_syntax.parse_term("interval_arith((x : Real), (float_num(false, (n1 : Num), (e1 : Num)), float_num(false, (n2 : Num), (e2 : Num)))) && interval_arith((y : Real), (float_num(false, (m1 : Num), (r1 : Num)), float_num(false, (m2 : Num), (r2 : Num)))) && (f1 : Real) <= float_num(false, n1, e1) * float_num(false, m1, r1) && float_num(false, n2, e2) * float_num(false, m2, r2) <= (f2 : Real) → interval_arith(x * y, (f1, f2))"), t1460)
  let t1425 = @simp.rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp())]))
  float_interval_mul_ff_ff_c.set((fn(x1426 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch_all(t1425(x1426))
  })((fn(x1427 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x1427.0, x1427.1)
  })(t1461)))
}

///|
let float_interval_mul_ff_ff_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_INTERVAL_MUL_FF_FF")

///|
/// `FLOAT_INTERVAL_MUL_FF_FF` (not in the signature of its module)
pub fn float_interval_mul_ff_ff() -> @kernel.Thm {
  float_interval_mul_ff_ff_c.get()
}

///|
/// FLOAT_INTERVAL_MUL_TT_TT
fn step_241() -> Unit raise {
  let t1496 = @simp.asm_rewrite_tac(@list.List([]))
  let t1497 = @tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(d : Real)")), t1496)
  let t1495 = @simp.asm_rewrite_tac(@list.List([]))
  let t1498 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(b : Real)")), t1495), t1497])
  let t1494 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1493 = @tactics.assume_tac(@calc_rat.real_arith(@term_syntax.parse_term("∀ b : Real, ∀ x : Real, real_of_num(0) <= b && x <= -b → real_of_num(0) <= -x")))
  let t1492 = @simp.asm_rewrite_tac(@list.List([]))
  let t1491 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-(x : Real) <= (c : Real)) == (-c <= x)"))]))
  let t1490 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t1489 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) * (y : Real) <= (a : Real)) == (-x * -y <= a)"))]))
  let t1488 = @simp.asm_rewrite_tac(@list.List([]))
  let t1487 = @tactics.exists_tac(@term_syntax.parse_term("(a : Real) * (c : Real)"))
  let t1499 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t1487), t1488), t1489), t1490), t1491), t1492), t1493), @tactics.conj_tac), t1494), t1498)
  let t1486 = @simp.asm_rewrite_tac(@list.List([]))
  let t1485 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((b : Real) <= -(x : Real)) == (x <= -b)"))]))
  let t1484 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t1483 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) <= (x : Real) * (y : Real)) == (a <= -x * -y)"))]))
  let t1482 = @simp.asm_rewrite_tac(@list.List([]))
  let t1481 = @tactics.exists_tac(@term_syntax.parse_term("(b : Real) * (d : Real)"))
  let t1500 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t1481), t1482), t1483), t1484), t1485), t1486), t1499])
  let t1480 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1479 = @simp.rewrite_tac(@list.List([@real.real_neg_mul2()]))
  let t1477 = @simp.rewrite_tac(@list.List([@float_theory.float_f_pos()]))
  let t1478 = @list.List([@tactics.then_tac(@tactics.map_every(fn(x1474 : String) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1475 = @simp.expand_tac(x1474)
    fn(x1476 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1475(x1476)
    }
  }, @list.List(["a", "b", "c", "d"])), t1477), @tactics.all_tac])
  let t1473 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (a : Real) && real_of_num(0) <= (b : Real) && real_of_num(0) <= (c : Real) && real_of_num(0) <= (d : Real)"), fn(x1470 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1471 = @tactics.mp_tac(x1470)
    fn(x1472 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1471(x1472)
    }
  })
  let t1466 = @term_syntax.parse_term("(d : Real) == float_num(false, (m2 : Num), (r2 : Num))")
  let t1467 = @term_syntax.parse_term("(c : Real) == float_num(false, (m1 : Num), (r1 : Num))")
  let t1468 = @term_syntax.parse_term("(b : Real) == float_num(false, (n2 : Num), (e2 : Num))")
  let t1469 = @tactics.map_every(@simp.abbrev_tac, @list.List([@term_syntax.parse_term("(a : Real) == float_num(false, (n1 : Num), (e1 : Num))"), t1468, t1467, t1466]))
  let t1465 = @simp.rewrite_tac(@list.List([@interval_arith.interval_arith()]))
  let t1501 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@float_theory.float_neg_t()])), t1465), t1469), t1473), t1478), t1479), t1480), t1500)
  let t1502 = (@term_syntax.parse_term("interval_arith((x : Real), (float_num(true, (n1 : Num), (e1 : Num)), float_num(true, (n2 : Num), (e2 : Num)))) && interval_arith((y : Real), (float_num(true, (m1 : Num), (r1 : Num)), float_num(true, (m2 : Num), (r2 : Num)))) && (f1 : Real) <= float_num(true, n2, e2) * float_num(true, m2, r2) && float_num(true, n1, e1) * float_num(true, m1, r1) <= (f2 : Real) → interval_arith(x * y, (f1, f2))"), t1501)
  let t1462 = @simp.rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp())]))
  float_interval_mul_tt_tt_c.set((fn(x1463 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch_all(t1462(x1463))
  })((fn(x1464 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x1464.0, x1464.1)
  })(t1502)))
}

///|
let float_interval_mul_tt_tt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_INTERVAL_MUL_TT_TT")

///|
/// `FLOAT_INTERVAL_MUL_TT_TT` (not in the signature of its module)
pub fn float_interval_mul_tt_tt() -> @kernel.Thm {
  float_interval_mul_tt_tt_c.get()
}

///|
/// FLOAT_INTERVAL_MUL_FF_TT
fn step_242() -> Unit raise {
  let t1538 = @simp.asm_rewrite_tac(@list.List([]))
  let t1537 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((d : Real) <= -(y : Real)) == (y <= -d)"))]))
  let t1536 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t1535 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) * (y : Real) <= (a : Real) * -(d : Real)) == (a * d <= x * -y)"))]))
  let t1534 = @simp.asm_rewrite_tac(@list.List([]))
  let t1533 = @tactics.exists_tac(@term_syntax.parse_term("(a : Real) * -(d : Real)"))
  let t1539 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t1533), t1534), t1535), t1536), t1537), t1538)
  let t1530 = @simp.asm_rewrite_tac(@list.List([]))
  let t1529 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((d : Real) <= -(y : Real)) == (y <= -d)"))]))
  let t1531 = @tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(d : Real)")), t1529), t1530)
  let t1528 = @simp.asm_rewrite_tac(@list.List([]))
  let t1532 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(a : Real)")), t1528), t1531])
  let t1527 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t1526 = @simp.asm_rewrite_tac(@list.List([]))
  let t1525 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-(y : Real) <= (c : Real)) == (-c <= y)"))]))
  let t1524 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t1523 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((b : Real) * -(c : Real) <= (x : Real) * (y : Real)) == (x * -y <= b * c)"))]))
  let t1522 = @simp.asm_rewrite_tac(@list.List([]))
  let t1521 = @tactics.exists_tac(@term_syntax.parse_term("(b : Real) * -(c : Real)"))
  let t1540 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t1521), t1522), t1523), t1524), t1525), t1526), @tactics.conj_tac), t1527), t1532), t1539])
  let t1520 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1518 = @simp.rewrite_tac(@list.List([@float_theory.float_f_pos()]))
  let t1519 = @list.List([@tactics.then_tac(@tactics.map_every(fn(x1515 : String) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1516 = @simp.expand_tac(x1515)
    fn(x1517 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1516(x1517)
    }
  }, @list.List(["a", "b", "c", "d"])), t1518), @tactics.all_tac])
  let t1514 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (a : Real) && real_of_num(0) <= (b : Real) && real_of_num(0) <= (c : Real) && real_of_num(0) <= (d : Real)"), fn(x1511 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1512 = @tactics.mp_tac(x1511)
    fn(x1513 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1512(x1513)
    }
  })
  let t1507 = @term_syntax.parse_term("(d : Real) == float_num(false, (m2 : Num), (r2 : Num))")
  let t1508 = @term_syntax.parse_term("(c : Real) == float_num(false, (m1 : Num), (r1 : Num))")
  let t1509 = @term_syntax.parse_term("(b : Real) == float_num(false, (n2 : Num), (e2 : Num))")
  let t1510 = @tactics.map_every(@simp.abbrev_tac, @list.List([@term_syntax.parse_term("(a : Real) == float_num(false, (n1 : Num), (e1 : Num))"), t1509, t1508, t1507]))
  let t1506 = @simp.rewrite_tac(@list.List([@interval_arith.interval_arith()]))
  let t1541 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@float_theory.float_neg_t()])), t1506), t1510), t1514), t1519), t1520), t1540)
  let t1542 = (@term_syntax.parse_term("interval_arith((x : Real), (float_num(false, (n1 : Num), (e1 : Num)), float_num(false, (n2 : Num), (e2 : Num)))) && interval_arith((y : Real), (float_num(true, (m1 : Num), (r1 : Num)), float_num(true, (m2 : Num), (r2 : Num)))) && (f1 : Real) <= float_num(false, n2, e2) * float_num(true, m1, r1) && float_num(false, n1, e1) * float_num(true, m2, r2) <= (f2 : Real) → interval_arith(x * y, (f1, f2))"), t1541)
  let t1503 = @simp.rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp())]))
  float_interval_mul_ff_tt_c.set((fn(x1504 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch_all(t1503(x1504))
  })((fn(x1505 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x1505.0, x1505.1)
  })(t1542)))
}

///|
let float_interval_mul_ff_tt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_INTERVAL_MUL_FF_TT")

///|
/// `FLOAT_INTERVAL_MUL_FF_TT` (not in the signature of its module)
pub fn float_interval_mul_ff_tt() -> @kernel.Thm {
  float_interval_mul_ff_tt_c.get()
}

///|
/// FLOAT_INTERVAL_MUL_TT_FF
fn step_243() -> Unit raise {
  let t1574 = @simp.simp_tac(@list.List([@real.real_mul_ac()]))
  let t1573 = @tactics.repeat_tac(@tactics.pop_assum(fn(x1570 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1571 = @tactics.mp_tac(x1570)
    fn(x1572 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1571(x1572)
    }
  }))
  let t1563 = @term_syntax.parse_term("(f2 : Real)")
  let t1564 = @term_syntax.parse_term("(f1 : Real)")
  let t1565 = @term_syntax.parse_term("(x : Real)")
  let t1566 = @list.List([@term_syntax.parse_term("(y : Real)"), t1565, t1564, t1563])
  let t1569 = @tactics.disch_then(fn(x1568 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1560 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1561 = @tactics.mp_tac(x1560)
      fn(x1562 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1561(x1562)
      }
    })(((x1567 : @kernel.Thm) => @bool.specl(t1566, x1567))(x1568))
  })
  let t1549 = @term_syntax.parse_term("(r2 : Num)")
  let t1550 = @term_syntax.parse_term("(m2 : Num)")
  let t1551 = @term_syntax.parse_term("(r1 : Num)")
  let t1552 = @term_syntax.parse_term("(m1 : Num)")
  let t1553 = @term_syntax.parse_term("(e2 : Num)")
  let t1554 = @term_syntax.parse_term("(n2 : Num)")
  let t1555 = @term_syntax.parse_term("(e1 : Num)")
  let t1556 = @list.List([@term_syntax.parse_term("(n1 : Num)"), t1555, t1554, t1553, t1552, t1551, t1550, t1549])
  let t1559 = @tactics.disch_then(fn(x1558 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1546 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1547 = @tactics.mp_tac(x1546)
      fn(x1548 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1547(x1548)
      }
    })(((x1557 : @kernel.Thm) => @bool.specl(t1556, x1557))(x1558))
  })
  let t1575 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.mp_tac(@bool.gen_all(@bool.disch_all(float_interval_mul_ff_tt())))), t1559), t1569), t1573), t1574)
  let t1576 = (@term_syntax.parse_term("interval_arith((x : Real), (float_num(true, (n1 : Num), (e1 : Num)), float_num(true, (n2 : Num), (e2 : Num)))) && interval_arith((y : Real), (float_num(false, (m1 : Num), (r1 : Num)), float_num(false, (m2 : Num), (r2 : Num)))) && (f1 : Real) <= float_num(true, n1, e1) * float_num(false, m2, r2) && float_num(true, n2, e2) * float_num(false, m1, r1) <= (f2 : Real) → interval_arith(x * y, (f1, f2))"), t1575)
  let t1543 = @simp.rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp())]))
  float_interval_mul_tt_ff_c.set((fn(x1544 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch_all(t1543(x1544))
  })((fn(x1545 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x1545.0, x1545.1)
  })(t1576)))
}

///|
let float_interval_mul_tt_ff_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_INTERVAL_MUL_TT_FF")

///|
/// `FLOAT_INTERVAL_MUL_TT_FF` (not in the signature of its module)
pub fn float_interval_mul_tt_ff() -> @kernel.Thm {
  float_interval_mul_tt_ff_c.get()
}

///|
/// FLOAT_INTERVAL_MUL_TF_FF
fn step_244() -> Unit raise {
  let t1631 = @simp.asm_rewrite_tac(@list.List([]))
  let t1630 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t1629 = @simp.asm_rewrite_tac(@list.List([]))
  let t1628 = @tactics.exists_tac(@term_syntax.parse_term("(b : Real) * (d : Real)"))
  let t1627 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t1623 = @simp.asm_rewrite_tac(@list.List([]))
  let t1622 = @tactics.match_mp_tac(@realax.real_le_mul())
  let t1621 = @simp.asm_rewrite_tac(@list.List([]))
  let t1620 = @tactics.exists_tac(@term_syntax.parse_term("(b : Real) * (d : Real)"))
  let t1624 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t1620), t1621), t1622), t1623)
  let t1619 = @simp.asm_rewrite_tac(@list.List([]))
  let t1618 = @tactics.match_mp_tac(@realax.real_le_mul())
  let t1625 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) * (y : Real) <= real_of_num(0)) == (real_of_num(0) <= -x * y)"))])), t1618), t1619), t1624])
  let t1617 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(0)"))
  let t1626 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t1617), @tactics.conj_tac), t1625), @tactics.all_tac])
  let t1632 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.disj_cases_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= -(x : Real) || real_of_num(0) <= x"))), t1626), t1627), t1628), t1629), t1630), t1631)
  let t1616 = @simp.asm_rewrite_tac(@list.List([]))
  let t1615 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-(x : Real) <= (a : Real)) == (-a <= x)"))]))
  let t1614 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t1613 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-(a : Real) * (d : Real) <= (x : Real) * (y : Real)) == (-x * y <= a * d)"))]))
  let t1612 = @simp.asm_rewrite_tac(@list.List([]))
  let t1611 = @tactics.exists_tac(@term_syntax.parse_term("-(a : Real) * (d : Real)"))
  let t1610 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t1606 = @simp.asm_rewrite_tac(@list.List([]))
  let t1607 = @tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_mul()), t1606)
  let t1605 = @simp.asm_rewrite_tac(@list.List([]))
  let t1604 = @tactics.match_mp_tac(@realax.real_le_mul())
  let t1603 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-(a : Real) * (d : Real) <= real_of_num(0)) == (real_of_num(0) <= a * d)"))]))
  let t1602 = @tactics.exists_tac(@term_syntax.parse_term("-(a : Real) * (d : Real)"))
  let t1608 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t1602), t1603), t1604), t1605), t1607])
  let t1601 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(0)"))
  let t1609 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t1601), @tactics.conj_tac), t1608), @tactics.all_tac])
  let t1633 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.disj_cases_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) || real_of_num(0) <= -x"))), t1609), t1610), t1611), t1612), t1613), t1614), t1615), t1616), t1632])
  let t1599 = @simp.asm_rewrite_tac(@list.List([]))
  let t1598 = @tactics.exists_tac(@term_syntax.parse_term("(c : Real)"))
  let t1600 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t1598), t1599), @tactics.all_tac])
  let t1597 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (y : Real)"), fn(x1594 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1595 = @tactics.assume_tac(x1594)
    fn(x1596 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1595(x1596)
    }
  })
  let t1592 = @simp.rewrite_tac(@list.List([@float_theory.float_f_pos()]))
  let t1593 = @list.List([@tactics.then_tac(@tactics.map_every(fn(x1589 : String) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1590 = @simp.expand_tac(x1589)
    fn(x1591 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1590(x1591)
    }
  }, @list.List(["a", "b", "c", "d"])), t1592), @tactics.all_tac])
  let t1588 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (a : Real) && real_of_num(0) <= (b : Real) && real_of_num(0) <= (c : Real) && real_of_num(0) <= (d : Real)"), fn(x1585 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1586 = @tactics.assume_tac(x1585)
    fn(x1587 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1586(x1587)
    }
  })
  let t1581 = @term_syntax.parse_term("(d : Real) == float_num(false, (m2 : Num), (r2 : Num))")
  let t1582 = @term_syntax.parse_term("(c : Real) == float_num(false, (m1 : Num), (r1 : Num))")
  let t1583 = @term_syntax.parse_term("(b : Real) == float_num(false, (n2 : Num), (e2 : Num))")
  let t1584 = @tactics.map_every(@simp.abbrev_tac, @list.List([@term_syntax.parse_term("(a : Real) == float_num(false, (n1 : Num), (e1 : Num))"), t1583, t1582, t1581]))
  let t1580 = @simp.rewrite_tac(@list.List([@interval_arith.interval_arith()]))
  let t1634 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@float_theory.float_neg_t()])), t1580), t1584), @tactics.strip_tac), t1588), t1593), t1597), t1600), @tactics.conj_tac), t1633)
  let t1635 = (@term_syntax.parse_term("interval_arith((x : Real), (float_num(true, (n1 : Num), (e1 : Num)), float_num(false, (n2 : Num), (e2 : Num)))) && interval_arith((y : Real), (float_num(false, (m1 : Num), (r1 : Num)), float_num(false, (m2 : Num), (r2 : Num)))) && (f1 : Real) <= float_num(true, n1, e1) * float_num(false, m2, r2) && float_num(false, n2, e2) * float_num(false, m2, r2) <= (f2 : Real) → interval_arith(x * y, (f1, f2))"), t1634)
  let t1577 = @simp.rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp())]))
  float_interval_mul_tf_ff_c.set((fn(x1578 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch_all(t1577(x1578))
  })((fn(x1579 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x1579.0, x1579.1)
  })(t1635)))
}

///|
let float_interval_mul_tf_ff_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_INTERVAL_MUL_TF_FF")

///|
/// `FLOAT_INTERVAL_MUL_TF_FF` (not in the signature of its module)
pub fn float_interval_mul_tf_ff() -> @kernel.Thm {
  float_interval_mul_tf_ff_c.get()
}

///|
/// FLOAT_INTERVAL_MUL_TF_TT
fn step_245() -> Unit raise {
  let t1694 = @simp.asm_rewrite_tac(@list.List([]))
  let t1693 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-(x : Real) <= (a : Real)) == (-a <= x)"))]))
  let t1692 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t1691 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) * (y : Real) <= (a : Real) * (c : Real)) == (-x * -y <= a * c)"))]))
  let t1690 = @simp.asm_rewrite_tac(@list.List([@real.real_neg_mul2()]))
  let t1689 = @tactics.exists_tac(@term_syntax.parse_term("-(a : Real) * -(c : Real)"))
  let t1688 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t1684 = @simp.asm_rewrite_tac(@list.List([]))
  let t1683 = @tactics.match_mp_tac(@realax.real_le_mul())
  let t1682 = @simp.asm_rewrite_tac(@list.List([@real.real_neg_mul2()]))
  let t1681 = @tactics.exists_tac(@term_syntax.parse_term("-(a : Real) * -(c : Real)"))
  let t1685 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t1681), t1682), t1683), t1684)
  let t1680 = @simp.asm_rewrite_tac(@list.List([]))
  let t1679 = @tactics.match_mp_tac(@realax.real_le_mul())
  let t1686 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) * (y : Real) <= real_of_num(0)) == (real_of_num(0) <= x * -y)"))])), t1679), t1680), t1685])
  let t1678 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(0)"))
  let t1687 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t1678), @tactics.conj_tac), t1686), @tactics.all_tac])
  let t1695 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.disj_cases_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) || real_of_num(0) <= -x"))), t1687), t1688), t1689), t1690), t1691), t1692), t1693), t1694)
  let t1677 = @simp.asm_rewrite_tac(@list.List([]))
  let t1676 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-(y : Real) <= (c : Real)) == (-c <= y)"))]))
  let t1675 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t1674 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((b : Real) * -(c : Real) <= (x : Real) * (y : Real)) == (x * -y <= b * c)"))]))
  let t1673 = @simp.asm_rewrite_tac(@list.List([]))
  let t1672 = @tactics.exists_tac(@term_syntax.parse_term("(b : Real) * -(c : Real)"))
  let t1671 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t1667 = @simp.asm_rewrite_tac(@list.List([]))
  let t1666 = @tactics.match_mp_tac(@realax.real_le_mul())
  let t1668 = @tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) * (y : Real) == -x * -y"))])), t1666), t1667)
  let t1665 = @simp.asm_rewrite_tac(@list.List([]))
  let t1664 = @tactics.match_mp_tac(@realax.real_le_mul())
  let t1663 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((b : Real) * -(c : Real) <= real_of_num(0)) == (real_of_num(0) <= b * c)"))]))
  let t1662 = @tactics.exists_tac(@term_syntax.parse_term("(b : Real) * -(c : Real)"))
  let t1669 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t1662), t1663), t1664), t1665), t1668])
  let t1661 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(0)"))
  let t1670 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t1661), @tactics.conj_tac), t1669), @tactics.all_tac])
  let t1696 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.disj_cases_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= -(x : Real) || real_of_num(0) <= x"))), t1670), t1671), t1672), t1673), t1674), t1675), t1676), t1677), t1695])
  let t1659 = @simp.asm_rewrite_tac(@list.List([]))
  let t1658 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((d : Real) <= -(y : Real)) == (y <= -d)"))]))
  let t1657 = @tactics.exists_tac(@term_syntax.parse_term("(d : Real)"))
  let t1660 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t1657), t1658), t1659), @tactics.all_tac])
  let t1656 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= -(y : Real)"), fn(x1653 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1654 = @tactics.assume_tac(x1653)
    fn(x1655 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1654(x1655)
    }
  })
  let t1651 = @simp.rewrite_tac(@list.List([@float_theory.float_f_pos()]))
  let t1652 = @list.List([@tactics.then_tac(@tactics.map_every(fn(x1648 : String) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1649 = @simp.expand_tac(x1648)
    fn(x1650 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1649(x1650)
    }
  }, @list.List(["a", "b", "c", "d"])), t1651), @tactics.all_tac])
  let t1647 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (a : Real) && real_of_num(0) <= (b : Real) && real_of_num(0) <= (c : Real) && real_of_num(0) <= (d : Real)"), fn(x1644 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1645 = @tactics.assume_tac(x1644)
    fn(x1646 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1645(x1646)
    }
  })
  let t1640 = @term_syntax.parse_term("(d : Real) == float_num(false, (m2 : Num), (r2 : Num))")
  let t1641 = @term_syntax.parse_term("(c : Real) == float_num(false, (m1 : Num), (r1 : Num))")
  let t1642 = @term_syntax.parse_term("(b : Real) == float_num(false, (n2 : Num), (e2 : Num))")
  let t1643 = @tactics.map_every(@simp.abbrev_tac, @list.List([@term_syntax.parse_term("(a : Real) == float_num(false, (n1 : Num), (e1 : Num))"), t1642, t1641, t1640]))
  let t1639 = @simp.rewrite_tac(@list.List([@interval_arith.interval_arith()]))
  let t1697 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@float_theory.float_neg_t()])), t1639), t1643), @tactics.strip_tac), t1647), t1652), t1656), t1660), @tactics.conj_tac), t1696)
  let t1698 = (@term_syntax.parse_term("interval_arith((x : Real), (float_num(true, (n1 : Num), (e1 : Num)), float_num(false, (n2 : Num), (e2 : Num)))) && interval_arith((y : Real), (float_num(true, (m1 : Num), (r1 : Num)), float_num(true, (m2 : Num), (r2 : Num)))) && (f1 : Real) <= float_num(false, n2, e2) * float_num(true, m1, r1) && float_num(true, n1, e1) * float_num(true, m1, r1) <= (f2 : Real) → interval_arith(x * y, (f1, f2))"), t1697)
  let t1636 = @simp.rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp())]))
  float_interval_mul_tf_tt_c.set((fn(x1637 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch_all(t1636(x1637))
  })((fn(x1638 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x1638.0, x1638.1)
  })(t1698)))
}

///|
let float_interval_mul_tf_tt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_INTERVAL_MUL_TF_TT")

///|
/// `FLOAT_INTERVAL_MUL_TF_TT` (not in the signature of its module)
pub fn float_interval_mul_tf_tt() -> @kernel.Thm {
  float_interval_mul_tf_tt_c.get()
}

///|
/// FLOAT_INTERVAL_MUL_FF_TF
fn step_246() -> Unit raise {
  let t1721 = @tactics.pop_assum(fn(x1718 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1719 = @tactics.mp_tac(x1718)
    fn(x1720 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1719(x1720)
    }
  })
  let t1717 = @tactics.disch_then(@tactics.match_mp_tac)
  let t1716 = @simp.asm_rewrite_tac(@list.List([@realax.real_mul_sym()]))
  let t1702 = @term_syntax.parse_term("(f2 : Real)")
  let t1703 = @term_syntax.parse_term("(f1 : Real)")
  let t1704 = @term_syntax.parse_term("(x : Real)")
  let t1705 = @term_syntax.parse_term("(y : Real)")
  let t1706 = @term_syntax.parse_term("(r2 : Num)")
  let t1707 = @term_syntax.parse_term("(m2 : Num)")
  let t1708 = @term_syntax.parse_term("(r1 : Num)")
  let t1709 = @term_syntax.parse_term("(m1 : Num)")
  let t1710 = @term_syntax.parse_term("(e2 : Num)")
  let t1711 = @term_syntax.parse_term("(n2 : Num)")
  let t1712 = @term_syntax.parse_term("(e1 : Num)")
  let t1713 = @list.List([@term_syntax.parse_term("(n1 : Num)"), t1712, t1711, t1710, t1709, t1708, t1707, t1706, t1705, t1704, t1703, t1702])
  let t1722 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.mp_tac((fn(x1715 : @kernel.Thm) -> @kernel.Thm raise {
    ((x1714 : @kernel.Thm) => @bool.specl(t1713, x1714))(@bool.gen_all(x1715))
  })(@bool.disch_all(float_interval_mul_tf_ff())))), t1716), t1717), t1721), @calc_rat.real_arith_tac)
  let t1723 = (@term_syntax.parse_term("interval_arith((x : Real), (float_num(false, (n1 : Num), (e1 : Num)), float_num(false, (n2 : Num), (e2 : Num)))) && interval_arith((y : Real), (float_num(true, (m1 : Num), (r1 : Num)), float_num(false, (m2 : Num), (r2 : Num)))) && (f1 : Real) <= float_num(false, n2, e2) * float_num(true, m1, r1) && float_num(false, n2, e2) * float_num(false, m2, r2) <= (f2 : Real) → interval_arith(x * y, (f1, f2))"), t1722)
  let t1699 = @simp.rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp())]))
  float_interval_mul_ff_tf_c.set((fn(x1700 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch_all(t1699(x1700))
  })((fn(x1701 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x1701.0, x1701.1)
  })(t1723)))
}

///|
let float_interval_mul_ff_tf_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_INTERVAL_MUL_FF_TF")

///|
/// `FLOAT_INTERVAL_MUL_FF_TF` (not in the signature of its module)
pub fn float_interval_mul_ff_tf() -> @kernel.Thm {
  float_interval_mul_ff_tf_c.get()
}

///|
/// FLOAT_INTERVAL_MUL_TT_TF
fn step_247() -> Unit raise {
  let t1750 = @simp.simp_tac(@list.List([@realax.real_mul_sym()]))
  let t1749 = @tactics.pop_assum(fn(x1746 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1747 = @tactics.mp_tac(x1746)
    fn(x1748 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1747(x1748)
    }
  })
  let t1745 = @tactics.pop_assum(fn(x1742 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1743 = @tactics.mp_tac(x1742)
    fn(x1744 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1743(x1744)
    }
  })
  let t1741 = @simp.asm_rewrite_tac(@list.List([@realax.real_mul_sym()]))
  let t1727 = @term_syntax.parse_term("(f2 : Real)")
  let t1728 = @term_syntax.parse_term("(f1 : Real)")
  let t1729 = @term_syntax.parse_term("(x : Real)")
  let t1730 = @term_syntax.parse_term("(y : Real)")
  let t1731 = @term_syntax.parse_term("(r2 : Num)")
  let t1732 = @term_syntax.parse_term("(m2 : Num)")
  let t1733 = @term_syntax.parse_term("(r1 : Num)")
  let t1734 = @term_syntax.parse_term("(m1 : Num)")
  let t1735 = @term_syntax.parse_term("(e2 : Num)")
  let t1736 = @term_syntax.parse_term("(n2 : Num)")
  let t1737 = @term_syntax.parse_term("(e1 : Num)")
  let t1738 = @list.List([@term_syntax.parse_term("(n1 : Num)"), t1737, t1736, t1735, t1734, t1733, t1732, t1731, t1730, t1729, t1728, t1727])
  let t1751 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.mp_tac((fn(x1740 : @kernel.Thm) -> @kernel.Thm raise {
    ((x1739 : @kernel.Thm) => @bool.specl(t1738, x1739))(@bool.gen_all(x1740))
  })(@bool.disch_all(float_interval_mul_tf_tt())))), t1741), t1745), t1749), t1750)
  let t1752 = (@term_syntax.parse_term("interval_arith((x : Real), (float_num(true, (n1 : Num), (e1 : Num)), float_num(true, (n2 : Num), (e2 : Num)))) && interval_arith((y : Real), (float_num(true, (m1 : Num), (r1 : Num)), float_num(false, (m2 : Num), (r2 : Num)))) && (f1 : Real) <= float_num(true, n1, e1) * float_num(false, m2, r2) && float_num(true, n1, e1) * float_num(true, m1, r1) <= (f2 : Real) → interval_arith(x * y, (f1, f2))"), t1751)
  let t1724 = @simp.rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp())]))
  float_interval_mul_tt_tf_c.set((fn(x1725 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch_all(t1724(x1725))
  })((fn(x1726 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x1726.0, x1726.1)
  })(t1752)))
}

///|
let float_interval_mul_tt_tf_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_INTERVAL_MUL_TT_TF")

///|
/// `FLOAT_INTERVAL_MUL_TT_TF` (not in the signature of its module)
pub fn float_interval_mul_tt_tf() -> @kernel.Thm {
  float_interval_mul_tt_tf_c.get()
}

///|
/// FLOAT_INTERVAL_MUL_TF_TF
fn step_248() -> Unit raise {
  let t1860 = @simp.asm_rewrite_tac(@list.List([@real.real_max_max()]))
  let t1859 = @tactics.exists_tac(@term_syntax.parse_term("(f2_1 : Real)"))
  let t1858 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t1856 = @simp.asm_rewrite_tac(@list.List([]))
  let t1855 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-(x : Real) <= (a : Real)) == (-a <= x)"))]))
  let t1854 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t1853 = @simp.rewrite_tac(@list.List([@calc_int.real_neg_neg()]))
  let t1857 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@real.real_neg_mul2())])), t1853), t1854), t1855), t1856), @tactics.all_tac])
  let t1852 = @tactics.exists_tac(@term_syntax.parse_term("-(a : Real) * -(c : Real)"))
  let t1851 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t1849 = @simp.asm_rewrite_tac(@list.List([]))
  let t1848 = @tactics.match_mp_tac(@realax.real_le_mul())
  let t1847 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@real.real_neg_mul2())]))
  let t1845 = @simp.asm_rewrite_tac(@list.List([]))
  let t1844 = @tactics.match_mp_tac(@realax.real_le_mul())
  let t1843 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-(a : Real) * (d : Real) <= real_of_num(0)) == (real_of_num(0) <= a * d)"))]))
  let t1842 = @tactics.exists_tac(@term_syntax.parse_term("-(a : Real) * (d : Real)"))
  let t1841 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t1840 = @simp.asm_rewrite_tac(@list.List([@real.real_min_min()]))
  let t1839 = @tactics.exists_tac(@term_syntax.parse_term("(f1_1 : Real)"))
  let t1846 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t1839), t1840), t1841), t1842), t1843), t1844), t1845), @tactics.all_tac])
  let t1838 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(0)"))
  let t1850 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t1838), @tactics.conj_tac), t1846), t1847), t1848), t1849), @tactics.all_tac])
  let t1836 = @simp.asm_rewrite_tac(@list.List([]))
  let t1835 = @tactics.match_mp_tac(@realax.real_le_mul())
  let t1834 = @simp.asm_rewrite_tac(@list.List([]))
  let t1833 = @tactics.exists_tac(@term_syntax.parse_term("(b : Real) * (d : Real)"))
  let t1832 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t1831 = @simp.asm_rewrite_tac(@list.List([@real.real_max_max()]))
  let t1830 = @tactics.exists_tac(@term_syntax.parse_term("(f2_2 : Real)"))
  let t1829 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t1827 = @simp.asm_rewrite_tac(@list.List([]))
  let t1826 = @tactics.match_mp_tac(@realax.real_le_mul())
  let t1828 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) * (y : Real) <= real_of_num(0)) == (real_of_num(0) <= -x * y)"))])), t1826), t1827), @tactics.all_tac])
  let t1825 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(0)"))
  let t1824 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t1823 = @simp.asm_rewrite_tac(@list.List([]))
  let t1822 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-(x : Real) <= (a : Real)) == (-a <= x)"))]))
  let t1821 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t1820 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-(a : Real) * (d : Real) <= (x : Real) * (y : Real)) == (-x * y <= a * d)"))]))
  let t1819 = @simp.asm_rewrite_tac(@list.List([]))
  let t1818 = @tactics.exists_tac(@term_syntax.parse_term("-(a : Real) * (d : Real)"))
  let t1817 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t1816 = @simp.asm_rewrite_tac(@list.List([@real.real_min_min()]))
  let t1815 = @tactics.exists_tac(@term_syntax.parse_term("(f1_1 : Real)"))
  let t1837 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t1815), t1816), t1817), t1818), t1819), t1820), t1821), t1822), t1823), @tactics.all_tac])), t1824), t1825), @tactics.conj_tac), t1828), t1829), t1830), t1831), t1832), t1833), t1834), t1835), t1836), @tactics.all_tac])
  let t1814 = @tactics.disj_cases_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (y : Real) || real_of_num(0) <= -y")))
  let t1812 = @simp.asm_rewrite_tac(@list.List([]))
  let t1811 = @tactics.match_mp_tac(@realax.real_le_mul())
  let t1810 = @simp.asm_rewrite_tac(@list.List([]))
  let t1809 = @tactics.exists_tac(@term_syntax.parse_term("(b : Real) * (d : Real)"))
  let t1808 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t1807 = @simp.asm_rewrite_tac(@list.List([@real.real_max_max()]))
  let t1806 = @tactics.exists_tac(@term_syntax.parse_term("(f2_2 : Real)"))
  let t1805 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t1803 = @simp.asm_rewrite_tac(@list.List([]))
  let t1802 = @tactics.match_mp_tac(@realax.real_le_mul())
  let t1804 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) * (y : Real) <= real_of_num(0)) == (real_of_num(0) <= x * -y)"))])), t1802), t1803), @tactics.all_tac])
  let t1801 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(0)"))
  let t1800 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t1798 = @simp.asm_rewrite_tac(@list.List([]))
  let t1797 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-(y : Real) <= (c : Real)) == (-c <= y)"))]))
  let t1796 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t1795 = @simp.asm_rewrite_tac(@list.List([]))
  let t1794 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((b : Real) * -(c : Real) <= (x : Real) * (y : Real)) == (x * -y <= b * c)"))]))
  let t1793 = @tactics.exists_tac(@term_syntax.parse_term("(b : Real) * -(c : Real)"))
  let t1792 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t1791 = @simp.asm_rewrite_tac(@list.List([@real.real_min_min()]))
  let t1790 = @tactics.exists_tac(@term_syntax.parse_term("(f1_2 : Real)"))
  let t1799 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t1790), t1791), t1792), t1793), t1794), t1795), t1796), t1797), t1798), @tactics.all_tac])
  let t1788 = @simp.asm_rewrite_tac(@list.List([@real.real_max_max()]))
  let t1787 = @tactics.exists_tac(@term_syntax.parse_term("(f2_2 : Real)"))
  let t1786 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t1784 = @simp.asm_rewrite_tac(@list.List([]))
  let t1785 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.real_le_mul2()), t1784), @tactics.all_tac])
  let t1783 = @tactics.exists_tac(@term_syntax.parse_term("(b : Real) * (d : Real)"))
  let t1782 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t1781 = @simp.asm_rewrite_tac(@list.List([]))
  let t1780 = @tactics.match_mp_tac(@realax.real_le_mul())
  let t1778 = @simp.asm_rewrite_tac(@list.List([]))
  let t1777 = @tactics.match_mp_tac(@realax.real_le_mul())
  let t1776 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-(a : Real) * (d : Real) <= real_of_num(0)) == (real_of_num(0) <= a * d)"))]))
  let t1775 = @tactics.exists_tac(@term_syntax.parse_term("-(a : Real) * (d : Real)"))
  let t1774 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t1773 = @simp.asm_rewrite_tac(@list.List([@real.real_min_min()]))
  let t1772 = @tactics.exists_tac(@term_syntax.parse_term("(f1_1 : Real)"))
  let t1779 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t1772), t1773), t1774), t1775), t1776), t1777), t1778), @tactics.all_tac])
  let t1771 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(0)"))
  let t1789 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t1771), @tactics.conj_tac), t1779), t1780), t1781), @tactics.all_tac])), t1782), t1783), @tactics.conj_tac), t1785), t1786), t1787), t1788), @tactics.all_tac])
  let t1813 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.disj_cases_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (y : Real) || real_of_num(0) <= -y"))), t1789), @tactics.conj_tac), t1799), t1800), t1801), @tactics.conj_tac), t1804), t1805), t1806), t1807), t1808), t1809), t1810), t1811), t1812), @tactics.all_tac])
  let t1770 = @tactics.disj_cases_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) || real_of_num(0) <= -x")))
  let t1768 = @simp.rewrite_tac(@list.List([@float_theory.float_f_pos()]))
  let t1769 = @list.List([@tactics.then_tac(@tactics.map_every(fn(x1765 : String) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1766 = @simp.expand_tac(x1765)
    fn(x1767 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1766(x1767)
    }
  }, @list.List(["a", "b", "c", "d"])), t1768), @tactics.all_tac])
  let t1764 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (a : Real) && real_of_num(0) <= (b : Real) && real_of_num(0) <= (c : Real) && real_of_num(0) <= (d : Real)"), fn(x1761 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1762 = @tactics.assume_tac(x1761)
    fn(x1763 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1762(x1763)
    }
  })
  let t1757 = @term_syntax.parse_term("(d : Real) == float_num(false, (m2 : Num), (r2 : Num))")
  let t1758 = @term_syntax.parse_term("(c : Real) == float_num(false, (m1 : Num), (r1 : Num))")
  let t1759 = @term_syntax.parse_term("(b : Real) == float_num(false, (n2 : Num), (e2 : Num))")
  let t1760 = @tactics.map_every(@simp.abbrev_tac, @list.List([@term_syntax.parse_term("(a : Real) == float_num(false, (n1 : Num), (e1 : Num))"), t1759, t1758, t1757]))
  let t1756 = @simp.rewrite_tac(@list.List([@interval_arith.interval_arith()]))
  let t1861 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.eq_sym_eq(), @float_theory.float_neg_t()])), t1756), t1760), @tactics.strip_tac), t1764), t1769), t1770), t1813), t1814), t1837), @tactics.conj_tac), t1850), t1851), t1852), @tactics.conj_tac), t1857), t1858), t1859), t1860)
  let t1862 = (@term_syntax.parse_term("interval_arith((x : Real), (float_num(true, (n1 : Num), (e1 : Num)), float_num(false, (n2 : Num), (e2 : Num)))) && interval_arith((y : Real), (float_num(true, (m1 : Num), (r1 : Num)), float_num(false, (m2 : Num), (r2 : Num)))) && (f1_1 : Real) <= float_num(true, n1, e1) * float_num(false, m2, r2) && (f1_2 : Real) <= float_num(false, n2, e2) * float_num(true, m1, r1) && min(f1_1, f1_2) == (f1 : Real) && float_num(true, n1, e1) * float_num(true, m1, r1) <= (f2_1 : Real) && float_num(false, n2, e2) * float_num(false, m2, r2) <= (f2_2 : Real) && max(f2_1, f2_2) == (f2 : Real) → interval_arith(x * y, (f1, f2))"), t1861)
  let t1753 = @simp.rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp())]))
  float_interval_mul_tf_tf_c.set((fn(x1754 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch_all(t1753(x1754))
  })((fn(x1755 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x1755.0, x1755.1)
  })(t1862)))
}

///|
let float_interval_mul_tf_tf_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_INTERVAL_MUL_TF_TF")

///|
/// `FLOAT_INTERVAL_MUL_TF_TF` (not in the signature of its module)
pub fn float_interval_mul_tf_tf() -> @kernel.Thm {
  float_interval_mul_tf_tf_c.get()
}

///|
/// float_interval_mul
fn step_249() -> Unit raise {
  let mul_ft_xx : (@kernel.Thm) -> ((@kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise) raise) raise) raise) raise = fn(x1863 : @kernel.Thm) -> ((@kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise) raise) raise) raise) raise {
    let th1 = x1863
    fn(x1864 : @kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise) raise) raise) raise {
      let x = x1864
      fn(x1865 : @kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise) raise) raise {
        let y = x1865
        fn(x1866 : @kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise) raise {
          let n1 = x1866
          fn(x1867 : @kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
            let e1 = x1867
            fn(x1868 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
              let n2 = x1868
              fn(x1869 : @kernel.Term) -> @kernel.Thm raise {
                let e2 = x1869
                let th0 = @kernel.inst_rule(@list.List([(x, @misc_vars.x_var_real()), (y, @misc_vars.y_var_real()), (n1, @misc_vars.n1_var_num()), (e1, @misc_vars.e1_var_num()), (n2, @misc_vars.n2_var_num()), (e2, @misc_vars.e2_var_num())]), float_interval_mul_ft_xx())
                @misc_functions.my_prove_hyp(th1, th0)
              }
            }
          }
        }
      }
    }
  }
  let mul_xx_ft : (@kernel.Thm) -> ((@kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise) raise) raise) raise) raise = fn(x1870 : @kernel.Thm) -> ((@kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise) raise) raise) raise) raise {
    let th2 = x1870
    fn(x1871 : @kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise) raise) raise) raise {
      let x_1 = x1871
      fn(x1872 : @kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise) raise) raise {
        let y_1 = x1872
        fn(x1873 : @kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise) raise {
          let m1 = x1873
          fn(x1874 : @kernel.Term) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
            let r1 = x1874
            fn(x1875 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
              let m2 = x1875
              fn(x1876 : @kernel.Term) -> @kernel.Thm raise {
                let r2 = x1876
                let th0_1 = @kernel.inst_rule(@list.List([(x_1, @misc_vars.x_var_real()), (y_1, @misc_vars.y_var_real()), (m1, @misc_vars.m1_var_num()), (r1, @misc_vars.r1_var_num()), (m2, @misc_vars.m2_var_num()), (r2, @misc_vars.r2_var_num())]), float_interval_mul_xx_ft())
                @misc_functions.my_prove_hyp(th2, th0_1)
              }
            }
          }
        }
      }
    }
  }
  float_interval_mul_c.set(fn(x1877 : Int64) -> ((@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise) raise {
    let pp = x1877
    fn(x1878 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
      let th1_1 = x1878
      fn(x1879 : @kernel.Thm) -> @kernel.Thm raise {
        let th2_1 = x1879
        let (x_2, l_lo, l_hi) = dest_float_interval(@kernel.concl(th1_1))
        let (y_2, r_lo, r_hi) = dest_float_interval(@kernel.concl(th2_1))
        let (s1, n1_1, e1_1) = dest_float(l_lo)
        let (s2, n2_1, e2_1) = dest_float(l_hi)
        let (s3, m1_1, r1_1) = dest_float(r_lo)
        let (s4, m2_1, r2_1) = dest_float(r_hi)
        if ((s1 != s2) && (s1 == "F")) {
          mul_ft_xx(th1_1)(x_2)(y_2)(n1_1)(e1_1)(n2_1)(e2_1)
        } else {
          if ((s3 != s4) && (s3 == "F")) {
            mul_xx_ft(th2_1)(x_2)(y_2)(m1_1)(r1_1)(m2_1)(r2_1)
          } else {
            if ((s1 != s2) && (s3 != s4)) {
              let t1880 = float_mul_lo_v1(pp)(l_hi)(r_lo)
              let (lo1, lo2) = (float_mul_lo_v1(pp)(l_lo)(r_hi), t1880)
              let t1881 = float_mul_hi_v1(pp)(l_hi)(r_hi)
              let (hi1, hi2) = (float_mul_hi_v1(pp)(l_lo)(r_lo), t1881)
              let f1_1 = @equal.lhand((fn(x1882 : @kernel.Thm) -> @kernel.Term raise {
                @kernel.concl(x1882)
              })(lo1))
              let f1_2 = @equal.lhand((fn(x1883 : @kernel.Thm) -> @kernel.Term raise {
                @kernel.concl(x1883)
              })(lo2))
              let f2_1 = @kernel.rand((fn(x1884 : @kernel.Thm) -> @kernel.Term raise {
                @kernel.concl(x1884)
              })(hi1))
              let f2_2 = @kernel.rand((fn(x1885 : @kernel.Thm) -> @kernel.Term raise {
                @kernel.concl(x1885)
              })(hi2))
              let min_th = float_min_v1(f1_1)(f1_2)
              let max_th = float_max_v1(f2_1)(f2_2)
              let f1_tm = @kernel.rand((fn(x1886 : @kernel.Thm) -> @kernel.Term raise {
                @kernel.concl(x1886)
              })(min_th))
              let f2_tm = @kernel.rand((fn(x1887 : @kernel.Thm) -> @kernel.Term raise {
                @kernel.concl(x1887)
              })(max_th))
              let th0_2 = @kernel.inst_rule(@list.List([(x_2, @misc_vars.x_var_real()), (n1_1, @misc_vars.n1_var_num()), (e1_1, @misc_vars.e1_var_num()), (y_2, @misc_vars.y_var_real()), (n2_1, @misc_vars.n2_var_num()), (e2_1, @misc_vars.e2_var_num()), (m1_1, @misc_vars.m1_var_num()), (r1_1, @misc_vars.r1_var_num()), (m2_1, @misc_vars.m2_var_num()), (r2_1, @misc_vars.r2_var_num()), (f1_tm, @misc_vars.f1_var_real()), (f2_tm, @misc_vars.f2_var_real()), (f1_1, f1_1_var()), (f1_2, f1_2_var()), (f2_1, f2_1_var()), (f2_2, f2_2_var())]), float_interval_mul_tf_tf())
              (fn(x1900 : @kernel.Thm) -> @kernel.Thm raise {
                (fn(x1898 : @kernel.Thm) -> @kernel.Thm raise {
                  (fn(x1896 : @kernel.Thm) -> @kernel.Thm raise {
                    (fn(x1894 : @kernel.Thm) -> @kernel.Thm raise {
                      (fn(x1892 : @kernel.Thm) -> @kernel.Thm raise {
                        (fn(x1890 : @kernel.Thm) -> @kernel.Thm raise {
                          ((x1888 : @kernel.Thm) => @misc_functions.my_prove_hyp(min_th, x1888))(((x1889 : @kernel.Thm) => @misc_functions.my_prove_hyp(max_th, x1889))(x1890))
                        })(((x1891 : @kernel.Thm) => @misc_functions.my_prove_hyp(lo1, x1891))(x1892))
                      })(((x1893 : @kernel.Thm) => @misc_functions.my_prove_hyp(lo2, x1893))(x1894))
                    })(((x1895 : @kernel.Thm) => @misc_functions.my_prove_hyp(hi1, x1895))(x1896))
                  })(((x1897 : @kernel.Thm) => @misc_functions.my_prove_hyp(hi2, x1897))(x1898))
                })(((x1899 : @kernel.Thm) => @misc_functions.my_prove_hyp(th1_1, x1899))(x1900))
              })(((x1901 : @kernel.Thm) => @misc_functions.my_prove_hyp(th2_1, x1901))(th0_2))
            } else {
              let (lo_th, hi_th, th0_3) = if (s1 != s2) {
                if (s3 == "F") {
                  let t1902 = float_mul_hi_v1(pp)(l_hi)(r_hi)
                  (float_mul_lo_v1(pp)(l_lo)(r_hi), t1902, float_interval_mul_tf_ff())
                } else {
                  let t1903 = float_mul_hi_v1(pp)(l_lo)(r_lo)
                  (float_mul_lo_v1(pp)(l_hi)(r_lo), t1903, float_interval_mul_tf_tt())
                }
              } else {
                if (s3 != s4) {
                  if (s1 == "F") {
                    let t1904 = float_mul_hi_v1(pp)(l_hi)(r_hi)
                    (float_mul_lo_v1(pp)(l_hi)(r_lo), t1904, float_interval_mul_ff_tf())
                  } else {
                    let t1905 = float_mul_hi_v1(pp)(l_lo)(r_lo)
                    (float_mul_lo_v1(pp)(l_lo)(r_hi), t1905, float_interval_mul_tt_tf())
                  }
                } else {
                  if (s1 == "F") {
                    if (s3 == "F") {
                      let t1906 = float_mul_hi_v1(pp)(l_hi)(r_hi)
                      (float_mul_lo_v1(pp)(l_lo)(r_lo), t1906, float_interval_mul_ff_ff())
                    } else {
                      let t1907 = float_mul_hi_v1(pp)(l_lo)(r_hi)
                      (float_mul_lo_v1(pp)(l_hi)(r_lo), t1907, float_interval_mul_ff_tt())
                    }
                  } else {
                    if (s3 == "F") {
                      let t1908 = float_mul_hi_v1(pp)(l_hi)(r_lo)
                      (float_mul_lo_v1(pp)(l_lo)(r_hi), t1908, float_interval_mul_tt_ff())
                    } else {
                      let t1909 = float_mul_hi_v1(pp)(l_lo)(r_lo)
                      (float_mul_lo_v1(pp)(l_hi)(r_hi), t1909, float_interval_mul_tt_tt())
                    }
                  }
                }
              }
              let f1_tm_1 = @equal.lhand(@kernel.concl(lo_th))
              let f2_tm_1 = @kernel.rand(@kernel.concl(hi_th))
              let th = @kernel.inst_rule(@list.List([(x_2, @misc_vars.x_var_real()), (n1_1, @misc_vars.n1_var_num()), (e1_1, @misc_vars.e1_var_num()), (y_2, @misc_vars.y_var_real()), (n2_1, @misc_vars.n2_var_num()), (e2_1, @misc_vars.e2_var_num()), (m1_1, @misc_vars.m1_var_num()), (r1_1, @misc_vars.r1_var_num()), (m2_1, @misc_vars.m2_var_num()), (r2_1, @misc_vars.r2_var_num()), (f1_tm_1, @misc_vars.f1_var_real()), (f2_tm_1, @misc_vars.f2_var_real())]), th0_3)
              @misc_functions.my_prove_hyp(lo_th, @misc_functions.my_prove_hyp(hi_th, @misc_functions.my_prove_hyp(th1_1, @misc_functions.my_prove_hyp(th2_1, th))))
            }
          }
        }
      }
    }
  })
}

///|
let float_interval_mul_c : @lib.Cell[(Int64) -> ((@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise) raise] = @lib.Cell::new("float_interval_mul")

///|
/// `float_interval_mul`
pub fn float_interval_mul(x : Int64) -> ((@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise) raise {
  (float_interval_mul_c.get())(x)
}

///|
/// FLOAT_INTERVAL_DIV_FT_xx
fn step_250() -> Unit raise {
  let t1919 = @simp.simp_tac(@list.List([@realax.real_le_refl()]))
  let t1917 = @term_syntax.parse_term("0")
  let t1918 = @tactics.mp_tac(@bool.gen_all(@bool.specl(@list.List([@term_syntax.parse_term("(s : Bool)"), t1917]), @float_theory.float_eq_0())))
  let t1916 = @simp.simp_tac(@list.List([@calc_int.real_mul_lzero(), @interval_arith.interval_arith()]))
  let t1913 = @drule.match_mp(@float_theory.float_interval_ft_imp_0())
  let t1915 = @tactics.disch_then(fn(x1914 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1910 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1911 = @tactics.mp_tac(x1910)
      fn(x1912 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1911(x1912)
      }
    })(t1913(x1914))
  })
  let t1920 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.real_div()])), t1915), t1916), t1918), t1919)
  float_interval_div_ft_xx_c.set(@tactics.prove(@term_syntax.parse_term("interval_arith((x : Real), (float_num(false, (n1 : Num), (e1 : Num)), float_num(true, (n2 : Num), (e2 : Num)))) → interval_arith(x / (y : Real), (float_num(false, 0, min_exp), float_num(false, 0, min_exp)))"), t1920))
}

///|
let float_interval_div_ft_xx_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_INTERVAL_DIV_FT_xx")

///|
/// `FLOAT_INTERVAL_DIV_FT_xx` (not in the signature of its module)
pub fn float_interval_div_ft_xx() -> @kernel.Thm {
  float_interval_div_ft_xx_c.get()
}

///|
/// FLOAT_INTERVAL_DIV_FF_FF
fn step_251() -> Unit raise {
  let t1978 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < (c : Real)) == (!(c == real_of_num(0)) && real_of_num(0) <= c)"))]))
  let t1977 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t1974 = @simp.asm_rewrite_tac(@list.List([]))
  let t1973 = @tactics.exists_tac(@term_syntax.parse_term("(c : Real)"))
  let t1975 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t1973), t1974)
  let t1972 = @simp.asm_rewrite_tac(@list.List([]))
  let t1971 = @tactics.exists_tac(@term_syntax.parse_term("(a : Real)"))
  let t1976 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t1971), t1972), t1975, @tactics.all_tac])
  let t1970 = @tactics.repeat_tac(@tactics.conj_tac)
  let t1969 = @simp.asm_rewrite_tac(@list.List([@real.real_le_inv_eq()]))
  let t1968 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t1967 = @simp.asm_rewrite_tac(@list.List([]))
  let t1966 = @tactics.exists_tac(@term_syntax.parse_term("(b : Real) * inv((c : Real))"))
  let t1979 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t1966), t1967), t1968), t1969), t1970), t1976), t1977), t1978)
  let t1965 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < (c : Real)) == (!(c == real_of_num(0)) && real_of_num(0) <= c)"))]))
  let t1964 = @tactics.exists_tac(@term_syntax.parse_term("(c : Real)"))
  let t1963 = @tactics.match_mp_tac(@realarith.real_lte_trans())
  let t1962 = @simp.asm_rewrite_tac(@list.List([]))
  let t1961 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t1960 = @simp.asm_rewrite_tac(@list.List([@real.real_le_inv_eq()]))
  let t1959 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t1958 = @simp.asm_rewrite_tac(@list.List([]))
  let t1957 = @tactics.exists_tac(@term_syntax.parse_term("(a : Real) * inv((d : Real))"))
  let t1980 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t1957), t1958), t1959), t1960), t1961), t1962), t1963), t1964), t1965), t1979])
  let t1956 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1955 = @simp.rewrite_tac(@list.List([@interval_arith.interval_arith()]))
  let t1954 = @tactics.repeat_tac(@tactics.pop_assum(fn(x1952 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1952
    @tactics.all_tac
  }))
  let t1951 = @tactics.replicate_tac(10, @tactics.pop_assum(fn(x1948 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1949 = @tactics.mp_tac(x1948)
    fn(x1950 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1949(x1950)
    }
  }))
  let t1946 = @simp.rewrite_tac(@list.List([@interval_arith.interval_arith()]))
  let t1945 = @tactics.undisch_tac(@term_syntax.parse_term("interval_arith((y : Real), ((c : Real), (d : Real)))"))
  let t1944 = @simp.asm_rewrite_tac(@list.List([]))
  let t1947 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("!((c : Real) == real_of_num(0)) && real_of_num(0) <= c && c <= (d : Real) → !(d == real_of_num(0))"))), t1944), t1945), t1946), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1943 = @tactics.subgoal_then(@term_syntax.parse_term("!((d : Real) == real_of_num(0))"), fn(x1940 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1941 = @tactics.mp_tac(x1940)
    fn(x1942 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1941(x1942)
    }
  })
  let t1938 = @simp.asm_rewrite_tac(@list.List([@float_theory.float_eq_0()]))
  let t1939 = @list.List([@tactics.then_tac(@simp.expand_tac("c"), t1938), @tactics.all_tac])
  let t1937 = @tactics.subgoal_then(@term_syntax.parse_term("!((c : Real) == real_of_num(0))"), fn(x1934 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1935 = @tactics.assume_tac(x1934)
    fn(x1936 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1935(x1936)
    }
  })
  let t1932 = @simp.rewrite_tac(@list.List([@float_theory.float_f_pos()]))
  let t1933 = @list.List([@tactics.then_tac(@tactics.map_every(fn(x1929 : String) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1930 = @simp.expand_tac(x1929)
    fn(x1931 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1930(x1931)
    }
  }, @list.List(["a", "b", "c", "d"])), t1932), @tactics.all_tac])
  let t1928 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (a : Real) && real_of_num(0) <= (b : Real) && real_of_num(0) <= (c : Real) && real_of_num(0) <= (d : Real)"), fn(x1925 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1926 = @tactics.mp_tac(x1925)
    fn(x1927 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1926(x1927)
    }
  })
  let t1924 = @simp.rewrite_tac(@list.List([@realax.real_div()]))
  let t1921 = @term_syntax.parse_term("(d : Real) == float_num(false, (m2 : Num), (r2 : Num))")
  let t1922 = @term_syntax.parse_term("(c : Real) == float_num(false, (m1 : Num), (r1 : Num))")
  let t1923 = @term_syntax.parse_term("(b : Real) == float_num(false, (n2 : Num), (e2 : Num))")
  let t1981 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@simp.abbrev_tac, @list.List([@term_syntax.parse_term("(a : Real) == float_num(false, (n1 : Num), (e1 : Num))"), t1923, t1922, t1921])), t1924), @tactics.strip_tac), t1928), t1933), t1937), t1939), @tactics.strip_tac), t1943), t1947), t1951), t1954), t1955), t1956), t1980)
  float_interval_div_ff_ff_c.set(@tactics.prove(@term_syntax.parse_term("!((m1 : Num) == 0) && interval_arith((x : Real), (float_num(false, (n1 : Num), (e1 : Num)), float_num(false, (n2 : Num), (e2 : Num)))) && interval_arith((y : Real), (float_num(false, m1, (r1 : Num)), float_num(false, (m2 : Num), (r2 : Num)))) && (f1 : Real) <= float_num(false, n1, e1) / float_num(false, m2, r2) && float_num(false, n2, e2) / float_num(false, m1, r1) <= (f2 : Real) → interval_arith(x / y, (f1, f2))"), t1981))
}

///|
let float_interval_div_ff_ff_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_INTERVAL_DIV_FF_FF")

///|
/// `FLOAT_INTERVAL_DIV_FF_FF` (not in the signature of its module)
pub fn float_interval_div_ff_ff() -> @kernel.Thm {
  float_interval_div_ff_ff_c.get()
}

///|
/// FLOAT_INTERVAL_DIV_TT_TT
fn step_252() -> Unit raise {
  let t2014 = @simp.asm_rewrite_tac(@list.List([]))
  let t2013 = @tactics.disch_then(@tactics.match_mp_tac)
  let t2012 = @simp.rewrite_tac(@list.List([@realax.real_div(), @real.real_inv_neg(), @real.real_neg_mul2()]))
  let t2000 = @term_syntax.parse_term("-(y : Real)")
  let t2001 = @term_syntax.parse_term("-(x : Real)")
  let t2002 = @term_syntax.parse_term("(r2 : Num)")
  let t2003 = @term_syntax.parse_term("(m2 : Num)")
  let t2004 = @term_syntax.parse_term("(e1 : Num)")
  let t2005 = @term_syntax.parse_term("(n1 : Num)")
  let t2006 = @term_syntax.parse_term("(r1 : Num)")
  let t2007 = @term_syntax.parse_term("(m1 : Num)")
  let t2008 = @term_syntax.parse_term("(e2 : Num)")
  let t2009 = @list.List([@term_syntax.parse_term("(n2 : Num)"), t2008, t2007, t2006, t2005, t2004, t2003, t2002, t2001, t2000])
  let t2011 = @tactics.mp_tac(((x2010 : @kernel.Thm) => @bool.specl(t2009, x2010))(@bool.gen_all(float_interval_div_ff_ff())))
  let t1999 = @simp.gen_rewrite_tac(fn(x1998 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x1992 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s1993 = @equal.land_conv(x1992)
      fn(x1994 : @kernel.Term) -> @kernel.Thm raise {
        s1993(x1994)
      }
    })((fn(x1995 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s1996 = @equal.depth_conv(x1995)
      fn(x1997 : @kernel.Term) -> @kernel.Thm raise {
        s1996(x1997)
      }
    })(x1998))
  }, @list.List([@equal.gsym(@interval_arith.interval_arith())]))
  let t1991 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-(a : Real) <= (x : Real) && x <= -(b : Real)) == (b <= -x && -x <= a)"))]))
  let t1990 = @simp.gen_rewrite_tac(fn(x1989 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x1983 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s1984 = @equal.land_conv(x1983)
      fn(x1985 : @kernel.Term) -> @kernel.Thm raise {
        s1984(x1985)
      }
    })((fn(x1986 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s1987 = @equal.depth_conv(x1986)
      fn(x1988 : @kernel.Term) -> @kernel.Thm raise {
        s1987(x1988)
      }
    })(x1989))
  }, @list.List([@interval_arith.interval_arith()]))
  let t1982 = @simp.rewrite_tac(@list.List([@realax.real_div(), @real.real_inv_neg(), @real.real_neg_mul2()]))
  let t2015 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@float_theory.float_neg_t()])), t1982), t1990), t1991), t1999), @tactics.strip_tac), t2011), t2012), t2013), t2014)
  float_interval_div_tt_tt_c.set(@tactics.prove(@term_syntax.parse_term("!((m2 : Num) == 0) && interval_arith((x : Real), (float_num(true, (n1 : Num), (e1 : Num)), float_num(true, (n2 : Num), (e2 : Num)))) && interval_arith((y : Real), (float_num(true, (m1 : Num), (r1 : Num)), float_num(true, m2, (r2 : Num)))) && (f1 : Real) <= float_num(true, n2, e2) / float_num(true, m1, r1) && float_num(true, n1, e1) / float_num(true, m2, r2) <= (f2 : Real) → interval_arith(x / y, (f1, f2))"), t2015))
}

///|
let float_interval_div_tt_tt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_INTERVAL_DIV_TT_TT")

///|
/// `FLOAT_INTERVAL_DIV_TT_TT` (not in the signature of its module)
pub fn float_interval_div_tt_tt() -> @kernel.Thm {
  float_interval_div_tt_tt_c.get()
}

///|
/// FLOAT_INTERVAL_DIV_FF_TT
fn step_253() -> Unit raise {
  let t2051 = @simp.rewrite_tac(@list.List([@realax.real_div(), @real.real_inv_neg(), @interval_arith.interval_arith()]))
  let t2050 = @list.List([@simp.asm_rewrite_tac(@list.List([@realax.real_div()])), @tactics.all_tac])
  let t2036 = @term_syntax.parse_term("-(f1 : Real)")
  let t2037 = @term_syntax.parse_term("-(f2 : Real)")
  let t2038 = @term_syntax.parse_term("-(y : Real)")
  let t2039 = @term_syntax.parse_term("(x : Real)")
  let t2040 = @term_syntax.parse_term("(r2 : Num)")
  let t2041 = @term_syntax.parse_term("(m2 : Num)")
  let t2042 = @term_syntax.parse_term("(e2 : Num)")
  let t2043 = @term_syntax.parse_term("(n2 : Num)")
  let t2044 = @term_syntax.parse_term("(r1 : Num)")
  let t2045 = @term_syntax.parse_term("(m1 : Num)")
  let t2046 = @term_syntax.parse_term("(e1 : Num)")
  let t2047 = @list.List([@term_syntax.parse_term("(n1 : Num)"), t2046, t2045, t2044, t2043, t2042, t2041, t2040, t2039, t2038, t2037, t2036])
  let t2049 = @tactics.mp_tac(((x2048 : @kernel.Thm) => @bool.specl(t2047, x2048))(@bool.gen_all(float_interval_div_ff_ff())))
  let t2035 = @simp.gen_rewrite_tac(fn(x2034 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x2028 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s2029 = @equal.land_conv(x2028)
      fn(x2030 : @kernel.Term) -> @kernel.Thm raise {
        s2029(x2030)
      }
    })((fn(x2031 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s2032 = @equal.depth_conv(x2031)
      fn(x2033 : @kernel.Term) -> @kernel.Thm raise {
        s2032(x2033)
      }
    })(x2034))
  }, @list.List([@equal.gsym(@interval_arith.interval_arith())]))
  let t2027 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-(a : Real) <= (x : Real) && x <= -(b : Real)) == (b <= -x && -x <= a)"))]))
  let t2026 = @simp.gen_rewrite_tac(fn(x2025 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x2019 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s2020 = @equal.land_conv(x2019)
      fn(x2021 : @kernel.Term) -> @kernel.Thm raise {
        s2020(x2021)
      }
    })((fn(x2022 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s2023 = @equal.depth_conv(x2022)
      fn(x2024 : @kernel.Term) -> @kernel.Thm raise {
        s2023(x2024)
      }
    })(x2025))
  }, @list.List([@interval_arith.interval_arith()]))
  let t2018 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((c : Real) <= (a : Real) * -(b : Real)) == (a * b <= -c)"))]))
  let t2017 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) * -(b : Real) <= (c : Real)) == (-c <= a * b)"))]))
  let t2016 = @simp.rewrite_tac(@list.List([@realax.real_div(), @real.real_inv_neg()]))
  let t2052 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@float_theory.float_neg_t()])), t2016), t2017), t2018), t2026), t2027), t2035), @tactics.strip_tac), t2049), @tactics.ants_tac), t2050), t2051), @calc_rat.real_arith_tac)
  float_interval_div_ff_tt_c.set(@tactics.prove(@term_syntax.parse_term("!((m2 : Num) == 0) && interval_arith((x : Real), (float_num(false, (n1 : Num), (e1 : Num)), float_num(false, (n2 : Num), (e2 : Num)))) && interval_arith((y : Real), (float_num(true, (m1 : Num), (r1 : Num)), float_num(true, m2, (r2 : Num)))) && (f1 : Real) <= float_num(false, n2, e2) / float_num(true, m2, r2) && float_num(false, n1, e1) / float_num(true, m1, r1) <= (f2 : Real) → interval_arith(x / y, (f1, f2))"), t2052))
}

///|
let float_interval_div_ff_tt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_INTERVAL_DIV_FF_TT")

///|
/// `FLOAT_INTERVAL_DIV_FF_TT` (not in the signature of its module)
pub fn float_interval_div_ff_tt() -> @kernel.Thm {
  float_interval_div_ff_tt_c.get()
}

///|
/// FLOAT_INTERVAL_DIV_TT_FF
fn step_254() -> Unit raise {
  let t2088 = @simp.rewrite_tac(@list.List([@realax.real_div(), @real.real_inv_neg(), @interval_arith.interval_arith()]))
  let t2087 = @list.List([@simp.asm_rewrite_tac(@list.List([@realax.real_div()])), @tactics.all_tac])
  let t2073 = @term_syntax.parse_term("-(f1 : Real)")
  let t2074 = @term_syntax.parse_term("-(f2 : Real)")
  let t2075 = @term_syntax.parse_term("(y : Real)")
  let t2076 = @term_syntax.parse_term("-(x : Real)")
  let t2077 = @term_syntax.parse_term("(r1 : Num)")
  let t2078 = @term_syntax.parse_term("(m1 : Num)")
  let t2079 = @term_syntax.parse_term("(e1 : Num)")
  let t2080 = @term_syntax.parse_term("(n1 : Num)")
  let t2081 = @term_syntax.parse_term("(r2 : Num)")
  let t2082 = @term_syntax.parse_term("(m2 : Num)")
  let t2083 = @term_syntax.parse_term("(e2 : Num)")
  let t2084 = @list.List([@term_syntax.parse_term("(n2 : Num)"), t2083, t2082, t2081, t2080, t2079, t2078, t2077, t2076, t2075, t2074, t2073])
  let t2086 = @tactics.mp_tac(((x2085 : @kernel.Thm) => @bool.specl(t2084, x2085))(@bool.gen_all(float_interval_div_ff_ff())))
  let t2072 = @simp.gen_rewrite_tac(fn(x2071 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x2065 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s2066 = @equal.land_conv(x2065)
      fn(x2067 : @kernel.Term) -> @kernel.Thm raise {
        s2066(x2067)
      }
    })((fn(x2068 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s2069 = @equal.depth_conv(x2068)
      fn(x2070 : @kernel.Term) -> @kernel.Thm raise {
        s2069(x2070)
      }
    })(x2071))
  }, @list.List([@equal.gsym(@interval_arith.interval_arith())]))
  let t2064 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-(a : Real) <= (x : Real) && x <= -(b : Real)) == (b <= -x && -x <= a)"))]))
  let t2063 = @simp.gen_rewrite_tac(fn(x2062 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x2056 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s2057 = @equal.land_conv(x2056)
      fn(x2058 : @kernel.Term) -> @kernel.Thm raise {
        s2057(x2058)
      }
    })((fn(x2059 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s2060 = @equal.depth_conv(x2059)
      fn(x2061 : @kernel.Term) -> @kernel.Thm raise {
        s2060(x2061)
      }
    })(x2062))
  }, @list.List([@interval_arith.interval_arith()]))
  let t2055 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((c : Real) <= -(a : Real) * (b : Real)) == (a * b <= -c)"))]))
  let t2054 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-(a : Real) * (b : Real) <= (c : Real)) == (-c <= a * b)"))]))
  let t2053 = @simp.rewrite_tac(@list.List([@realax.real_div(), @real.real_inv_neg()]))
  let t2089 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@float_theory.float_neg_t()])), t2053), t2054), t2055), t2063), t2064), t2072), @tactics.strip_tac), t2086), @tactics.ants_tac), t2087), t2088), @calc_rat.real_arith_tac)
  float_interval_div_tt_ff_c.set(@tactics.prove(@term_syntax.parse_term("!((m1 : Num) == 0) && interval_arith((x : Real), (float_num(true, (n1 : Num), (e1 : Num)), float_num(true, (n2 : Num), (e2 : Num)))) && interval_arith((y : Real), (float_num(false, m1, (r1 : Num)), float_num(false, (m2 : Num), (r2 : Num)))) && (f1 : Real) <= float_num(true, n1, e1) / float_num(false, m1, r1) && float_num(true, n2, e2) / float_num(false, m2, r2) <= (f2 : Real) → interval_arith(x / y, (f1, f2))"), t2089))
}

///|
let float_interval_div_tt_ff_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_INTERVAL_DIV_TT_FF")

///|
/// `FLOAT_INTERVAL_DIV_TT_FF` (not in the signature of its module)
pub fn float_interval_div_tt_ff() -> @kernel.Thm {
  float_interval_div_tt_ff_c.get()
}

///|
/// FLOAT_INTERVAL_DIV_TF_FF
fn step_255() -> Unit raise {
  let t2156 = @simp.asm_rewrite_tac(@list.List([]))
  let t2155 = @tactics.match_mp_tac(@real.real_le_div())
  let t2154 = @simp.asm_rewrite_tac(@list.List([]))
  let t2153 = @tactics.exists_tac(@term_syntax.parse_term("(b : Real) / (c : Real)"))
  let t2152 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t2151 = @list.List([@simp.rewrite_tac(@list.List([@float_theory.float_0(), @calc_int.real_mul_lzero(), @realax.real_le_refl()])), @tactics.all_tac])
  let t2150 = @simp.rewrite_tac(@list.List([@realax.real_div()]))
  let t2149 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(0)"))
  let t2148 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t2147 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@float_theory.float_neg_t())]))
  let t2146 = @tactics.disch_then(@tactics.match_mp_tac)
  let t2145 = @simp.asm_rewrite_tac(@list.List([@float_theory.float_neg_t()]))
  let t2142 = @term_syntax.parse_term("(e2 : Num)")
  let t2143 = (@term_syntax.parse_term("0"), t2142)
  let t2141 = @term_syntax.parse_term("(n2 : Num)")
  let t2144 = @tactics.mp_tac(@kernel.inst_rule(@list.List([(@term_syntax.parse_term("0"), t2141), t2143]), float_interval_div_tt_ff()))
  let t2139 = @simp.rewrite_tac(@list.List([@interval_arith.interval_arith(), @float_theory.float_0()]))
  let t2138 = @tactics.pop_assum(fn(x2135 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2136 = @tactics.mp_tac(x2135)
    fn(x2137 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2136(x2137)
    }
  })
  let t2140 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("interval_arith((x : Real), (-(a : Real), (b : Real)))")), t2138), t2139), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t2134 = @tactics.subgoal_then(@term_syntax.parse_term("interval_arith((x : Real), (-(a : Real), float_num(true, 0, 0)))"), fn(x2131 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2132 = @tactics.assume_tac(x2131)
    fn(x2133 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2132(x2133)
    }
  })
  let t2129 = @simp.asm_rewrite_tac(@list.List([@real.real_le_inv_eq(), @float_theory.float_f_pos()]))
  let t2128 = @tactics.match_mp_tac(@realax.real_le_mul())
  let t2126 = @simp.asm_rewrite_tac(@list.List([@real.real_le_inv_eq()]))
  let t2125 = @tactics.match_mp_tac(@realax.real_le_mul())
  let t2124 = @simp.asm_rewrite_tac(@list.List([@realax.real_div(), @int.arith_rule(@term_syntax.parse_term("(-(a : Real) * (b : Real) <= real_of_num(0)) == (real_of_num(0) <= a * b)"))]))
  let t2123 = @tactics.exists_tac(@term_syntax.parse_term("-(a : Real) / (c : Real)"))
  let t2127 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t2123), t2124), t2125), t2126), @tactics.all_tac])
  let t2122 = @simp.rewrite_tac(@list.List([@realax.real_div()]))
  let t2121 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(0)"))
  let t2120 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t2119 = @tactics.disch_then(@tactics.match_mp_tac)
  let t2118 = @simp.asm_rewrite_tac(@list.List([]))
  let t2113 = @term_syntax.parse_term("0")
  let t2114 = @list.List([@term_syntax.parse_term("0"), t2113])
  let t2117 = @tactics.mp_tac((fn(x2116 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.spec_all(((x2115 : @kernel.Thm) => @bool.specl(t2114, x2115))(x2116))
  })(@bool.gen_all(float_interval_div_ff_ff())))
  let t2111 = @simp.rewrite_tac(@list.List([@interval_arith.interval_arith(), @float_theory.float_0()]))
  let t2110 = @tactics.pop_assum(fn(x2107 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2108 = @tactics.mp_tac(x2107)
    fn(x2109 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2108(x2109)
    }
  })
  let t2112 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("interval_arith((x : Real), (-(a : Real), (b : Real)))")), t2110), t2111), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t2130 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("interval_arith((x : Real), (float_num(false, 0, 0), (b : Real)))"), fn(x2104 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2105 = @tactics.assume_tac(x2104)
    fn(x2106 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2105(x2106)
    }
  }), t2112), t2117), t2118), t2119), t2120), t2121), t2122), @tactics.conj_tac), t2127), t2128), t2129), @tactics.all_tac])
  let t2103 = @tactics.disj_cases_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) || x <= real_of_num(0)")))
  let t2101 = @simp.rewrite_tac(@list.List([@float_theory.float_f_pos()]))
  let t2102 = @list.List([@tactics.then_tac(@tactics.map_every(fn(x2098 : String) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2099 = @simp.expand_tac(x2098)
    fn(x2100 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2099(x2100)
    }
  }, @list.List(["a", "b", "c", "d"])), t2101), @tactics.all_tac])
  let t2097 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (a : Real) && real_of_num(0) <= (b : Real) && real_of_num(0) <= (c : Real) && real_of_num(0) <= (d : Real)"), fn(x2094 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2095 = @tactics.assume_tac(x2094)
    fn(x2096 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2095(x2096)
    }
  })
  let t2090 = @term_syntax.parse_term("(d : Real) == float_num(false, (m2 : Num), (r2 : Num))")
  let t2091 = @term_syntax.parse_term("(c : Real) == float_num(false, (m1 : Num), (r1 : Num))")
  let t2092 = @term_syntax.parse_term("(b : Real) == float_num(false, (n2 : Num), (e2 : Num))")
  let t2093 = @tactics.map_every(@simp.abbrev_tac, @list.List([@term_syntax.parse_term("(a : Real) == float_num(false, (n1 : Num), (e1 : Num))"), t2092, t2091, t2090]))
  let t2157 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@float_theory.float_neg_t()])), @tactics.strip_tac), t2093), t2097), t2102), t2103), t2130), t2134), t2140), t2144), t2145), t2146), t2147), t2148), t2149), t2150), @tactics.conj_tac), t2151), t2152), t2153), t2154), t2155), t2156)
  float_interval_div_tf_ff_c.set(@tactics.prove(@term_syntax.parse_term("!((m1 : Num) == 0) && interval_arith((x : Real), (float_num(true, (n1 : Num), (e1 : Num)), float_num(false, (n2 : Num), (e2 : Num)))) && interval_arith((y : Real), (float_num(false, m1, (r1 : Num)), float_num(false, (m2 : Num), (r2 : Num)))) && (f1 : Real) <= float_num(true, n1, e1) / float_num(false, m1, r1) && float_num(false, n2, e2) / float_num(false, m1, r1) <= (f2 : Real) → interval_arith(x / y, (f1, f2))"), t2157))
}

///|
let float_interval_div_tf_ff_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_INTERVAL_DIV_TF_FF")

///|
/// `FLOAT_INTERVAL_DIV_TF_FF` (not in the signature of its module)
pub fn float_interval_div_tf_ff() -> @kernel.Thm {
  float_interval_div_tf_ff_c.get()
}

///|
/// FLOAT_INTERVAL_DIV_TF_TT
fn step_256() -> Unit raise {
  let t2225 = @simp.asm_rewrite_tac(@list.List([@real.real_le_inv_eq()]))
  let t2224 = @tactics.match_mp_tac(@realax.real_le_mul())
  let t2223 = @simp.rewrite_tac(@list.List([@realax.real_div(), @real.real_inv_neg(), @real.real_neg_mul2()]))
  let t2222 = @simp.asm_rewrite_tac(@list.List([]))
  let t2221 = @tactics.exists_tac(@term_syntax.parse_term("-(a : Real) / -(d : Real)"))
  let t2220 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t2219 = @list.List([@simp.rewrite_tac(@list.List([@float_theory.float_0(), @calc_int.real_mul_lzero(), @realax.real_le_refl()])), @tactics.all_tac])
  let t2218 = @simp.rewrite_tac(@list.List([@realax.real_div()]))
  let t2217 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(0)"))
  let t2216 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t2215 = @tactics.disch_then(@tactics.match_mp_tac)
  let t2214 = @simp.asm_rewrite_tac(@list.List([@float_theory.float_neg_t()]))
  let t2211 = @term_syntax.parse_term("(e1 : Num)")
  let t2212 = (@term_syntax.parse_term("0"), t2211)
  let t2210 = @term_syntax.parse_term("(n1 : Num)")
  let t2213 = @tactics.mp_tac(@kernel.inst_rule(@list.List([(@term_syntax.parse_term("0"), t2210), t2212]), float_interval_div_ff_tt()))
  let t2208 = @simp.rewrite_tac(@list.List([@interval_arith.interval_arith(), @float_theory.float_0()]))
  let t2207 = @tactics.pop_assum(fn(x2204 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2205 = @tactics.mp_tac(x2204)
    fn(x2206 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2205(x2206)
    }
  })
  let t2209 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("interval_arith((x : Real), (-(a : Real), (b : Real)))")), t2207), t2208), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t2203 = @tactics.subgoal_then(@term_syntax.parse_term("interval_arith((x : Real), (float_num(false, 0, 0), (b : Real)))"), fn(x2200 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2201 = @tactics.assume_tac(x2200)
    fn(x2202 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2201(x2202)
    }
  })
  let t2198 = @simp.rewrite_tac(@list.List([@float_theory.float_0(), @calc_int.real_mul_lzero(), @realax.real_le_refl()]))
  let t2196 = @simp.asm_rewrite_tac(@list.List([@real.real_le_inv_eq()]))
  let t2195 = @tactics.match_mp_tac(@realax.real_le_mul())
  let t2194 = @simp.asm_rewrite_tac(@list.List([@realax.real_div(), @real.real_inv_neg(), @calc_rat.real_arith(@term_syntax.parse_term("((b : Real) * -(d : Real) <= real_of_num(0)) == (real_of_num(0) <= b * d)"))]))
  let t2193 = @tactics.exists_tac(@term_syntax.parse_term("(b : Real) / -(d : Real)"))
  let t2197 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t2193), t2194), t2195), t2196), @tactics.all_tac])
  let t2192 = @simp.rewrite_tac(@list.List([@realax.real_div()]))
  let t2191 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(0)"))
  let t2190 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t2189 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@float_theory.float_neg_t())]))
  let t2188 = @simp.asm_rewrite_tac(@list.List([@float_theory.float_neg_t()]))
  let t2187 = @tactics.disch_then(@tactics.match_mp_tac)
  let t2186 = @simp.asm_rewrite_tac(@list.List([]))
  let t2181 = @term_syntax.parse_term("0")
  let t2182 = @list.List([@term_syntax.parse_term("0"), t2181])
  let t2185 = @tactics.mp_tac((fn(x2184 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.spec_all(((x2183 : @kernel.Thm) => @bool.specl(t2182, x2183))(x2184))
  })(@bool.gen_all(float_interval_div_tt_tt())))
  let t2179 = @simp.rewrite_tac(@list.List([@interval_arith.interval_arith(), @float_theory.float_0()]))
  let t2178 = @tactics.pop_assum(fn(x2175 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2176 = @tactics.mp_tac(x2175)
    fn(x2177 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2176(x2177)
    }
  })
  let t2180 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("interval_arith((x : Real), (-(a : Real), (b : Real)))")), t2178), t2179), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t2199 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("interval_arith((x : Real), (-(a : Real), float_num(true, 0, 0)))"), fn(x2172 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2173 = @tactics.assume_tac(x2172)
    fn(x2174 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2173(x2174)
    }
  }), t2180), t2185), t2186), t2187), t2188), t2189), t2190), t2191), t2192), @tactics.conj_tac), t2197), t2198), @tactics.all_tac])
  let t2171 = @tactics.disj_cases_tac(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) <= real_of_num(0) || real_of_num(0) <= x")))
  let t2169 = @simp.rewrite_tac(@list.List([@float_theory.float_f_pos()]))
  let t2170 = @list.List([@tactics.then_tac(@tactics.map_every(fn(x2166 : String) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2167 = @simp.expand_tac(x2166)
    fn(x2168 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2167(x2168)
    }
  }, @list.List(["a", "b", "c", "d"])), t2169), @tactics.all_tac])
  let t2165 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (a : Real) && real_of_num(0) <= (b : Real) && real_of_num(0) <= (c : Real) && real_of_num(0) <= (d : Real)"), fn(x2162 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2163 = @tactics.assume_tac(x2162)
    fn(x2164 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2163(x2164)
    }
  })
  let t2158 = @term_syntax.parse_term("(d : Real) == float_num(false, (m2 : Num), (r2 : Num))")
  let t2159 = @term_syntax.parse_term("(c : Real) == float_num(false, (m1 : Num), (r1 : Num))")
  let t2160 = @term_syntax.parse_term("(b : Real) == float_num(false, (n2 : Num), (e2 : Num))")
  let t2161 = @tactics.map_every(@simp.abbrev_tac, @list.List([@term_syntax.parse_term("(a : Real) == float_num(false, (n1 : Num), (e1 : Num))"), t2160, t2159, t2158]))
  let t2226 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@float_theory.float_neg_t()])), @tactics.strip_tac), t2161), t2165), t2170), t2171), t2199), t2203), t2209), t2213), t2214), t2215), t2216), t2217), t2218), @tactics.conj_tac), t2219), t2220), t2221), t2222), t2223), t2224), t2225)
  float_interval_div_tf_tt_c.set(@tactics.prove(@term_syntax.parse_term("!((m2 : Num) == 0) && interval_arith((x : Real), (float_num(true, (n1 : Num), (e1 : Num)), float_num(false, (n2 : Num), (e2 : Num)))) && interval_arith((y : Real), (float_num(true, (m1 : Num), (r1 : Num)), float_num(true, m2, (r2 : Num)))) && (f1 : Real) <= float_num(false, n2, e2) / float_num(true, m2, r2) && float_num(true, n1, e1) / float_num(true, m2, r2) <= (f2 : Real) → interval_arith(x / y, (f1, f2))"), t2226))
}

///|
let float_interval_div_tf_tt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_INTERVAL_DIV_TF_TT")

///|
/// `FLOAT_INTERVAL_DIV_TF_TT` (not in the signature of its module)
pub fn float_interval_div_tf_tt() -> @kernel.Thm {
  float_interval_div_tf_tt_c.get()
}

///|
/// transform
fn step_257() -> Unit raise {
  let t2230 = @simp.rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp()), @float_theory.min_exp_def()]))
  let t2227 = @simp.pure_rewrite_rule(@list.List([@class.taut(@term_syntax.parse_term("!(P : Bool) == (P == false)"))]))
  transform_v5_c.set(fn(x2231 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x2229 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x2228 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.undisch_all(t2227(x2228))
      })(@arith_nat.numerals_to_num(x2229))
    })(t2230(x2231))
  })
}

///|
let transform_v5_c : @lib.Cell[(@kernel.Thm) -> @kernel.Thm raise] = @lib.Cell::new("transform")

///|
/// `transform`
pub fn transform_v5(x : @kernel.Thm) -> @kernel.Thm raise {
  (transform_v5_c.get())(x)
}

///|
/// FLOAT_INTERVAL_DIV_FT_xx'
fn step_258() -> Unit raise {
  float_interval_div_ft_xx_p_c.set(transform_v5(float_interval_div_ft_xx()))
}

///|
let float_interval_div_ft_xx_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_INTERVAL_DIV_FT_xx'")

///|
/// `FLOAT_INTERVAL_DIV_FT_xx'` (not in the signature of its module)
pub fn float_interval_div_ft_xx_p() -> @kernel.Thm {
  float_interval_div_ft_xx_p_c.get()
}

///|
/// FLOAT_INTERVAL_DIV_FF_FF'
fn step_259() -> Unit raise {
  float_interval_div_ff_ff_p_c.set(transform_v5(float_interval_div_ff_ff()))
}

///|
let float_interval_div_ff_ff_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_INTERVAL_DIV_FF_FF'")

///|
/// `FLOAT_INTERVAL_DIV_FF_FF'` (not in the signature of its module)
pub fn float_interval_div_ff_ff_p() -> @kernel.Thm {
  float_interval_div_ff_ff_p_c.get()
}

///|
/// FLOAT_INTERVAL_DIV_TT_TT'
fn step_260() -> Unit raise {
  float_interval_div_tt_tt_p_c.set(transform_v5(float_interval_div_tt_tt()))
}

///|
let float_interval_div_tt_tt_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_INTERVAL_DIV_TT_TT'")

///|
/// `FLOAT_INTERVAL_DIV_TT_TT'` (not in the signature of its module)
pub fn float_interval_div_tt_tt_p() -> @kernel.Thm {
  float_interval_div_tt_tt_p_c.get()
}

///|
/// FLOAT_INTERVAL_DIV_FF_TT'
fn step_261() -> Unit raise {
  float_interval_div_ff_tt_p_c.set(transform_v5(float_interval_div_ff_tt()))
}

///|
let float_interval_div_ff_tt_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_INTERVAL_DIV_FF_TT'")

///|
/// `FLOAT_INTERVAL_DIV_FF_TT'` (not in the signature of its module)
pub fn float_interval_div_ff_tt_p() -> @kernel.Thm {
  float_interval_div_ff_tt_p_c.get()
}

///|
/// FLOAT_INTERVAL_DIV_TT_FF'
fn step_262() -> Unit raise {
  float_interval_div_tt_ff_p_c.set(transform_v5(float_interval_div_tt_ff()))
}

///|
let float_interval_div_tt_ff_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_INTERVAL_DIV_TT_FF'")

///|
/// `FLOAT_INTERVAL_DIV_TT_FF'` (not in the signature of its module)
pub fn float_interval_div_tt_ff_p() -> @kernel.Thm {
  float_interval_div_tt_ff_p_c.get()
}

///|
/// FLOAT_INTERVAL_DIV_TF_FF'
fn step_263() -> Unit raise {
  float_interval_div_tf_ff_p_c.set(transform_v5(float_interval_div_tf_ff()))
}

///|
let float_interval_div_tf_ff_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_INTERVAL_DIV_TF_FF'")

///|
/// `FLOAT_INTERVAL_DIV_TF_FF'` (not in the signature of its module)
pub fn float_interval_div_tf_ff_p() -> @kernel.Thm {
  float_interval_div_tf_ff_p_c.get()
}

///|
/// FLOAT_INTERVAL_DIV_TF_TT'
fn step_264() -> Unit raise {
  float_interval_div_tf_tt_p_c.set(transform_v5(float_interval_div_tf_tt()))
}

///|
let float_interval_div_tf_tt_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_INTERVAL_DIV_TF_TT'")

///|
/// `FLOAT_INTERVAL_DIV_TF_TT'` (not in the signature of its module)
pub fn float_interval_div_tf_tt_p() -> @kernel.Thm {
  float_interval_div_tf_tt_p_c.get()
}

///|
/// `float_interval_div`
pub fn float_interval_div(x2232 : Int64, x2233 : @kernel.Thm, x2234 : @kernel.Thm) -> @kernel.Thm raise {
  let pp = x2232
  let th1 = x2233
  let th2 = x2234
  let (x, l_lo, l_hi) = dest_float_interval(@kernel.concl(th1))
  let (y, r_lo, r_hi) = dest_float_interval(@kernel.concl(th2))
  let (s1, n1, e1) = dest_float(l_lo)
  let (s2, n2, e2) = dest_float(l_hi)
  let (s3, m1, r1) = dest_float(r_lo)
  let (s4, m2, r2) = dest_float(r_hi)
  if ((s1 != s2) && (s1 == "F")) {
    let th0 = @kernel.inst_rule(@list.List([(x, @misc_vars.x_var_real()), (y, @misc_vars.y_var_real()), (n1, @misc_vars.n1_var_num()), (e1, @misc_vars.e1_var_num()), (n2, @misc_vars.n2_var_num()), (e2, @misc_vars.e2_var_num())]), float_interval_div_ft_xx_p())
    @misc_functions.my_prove_hyp(th1, th0)
  } else {
    if (s3 != s4) {
      raise Failure("float_interval_div: division by an interval containing 0")
    } else {
      let (lo_th, hi_th, th0_1, zero_th) = if (s1 == s2) {
        if (s1 == "F") {
          if (s3 == "F") {
            let t2235 = @arith_nat.raw_eq0_hash_conv(m1)
            let t2236 = float_div_hi_v1(pp)(l_hi)(r_lo)
            (float_div_lo_v1(pp)(l_lo)(r_hi), t2236, float_interval_div_ff_ff_p(), t2235)
          } else {
            let t2237 = @arith_nat.raw_eq0_hash_conv(m2)
            let t2238 = float_div_hi_v1(pp)(l_lo)(r_lo)
            (float_div_lo_v1(pp)(l_hi)(r_hi), t2238, float_interval_div_ff_tt_p(), t2237)
          }
        } else {
          if (s3 == "F") {
            let t2239 = @arith_nat.raw_eq0_hash_conv(m1)
            let t2240 = float_div_hi_v1(pp)(l_hi)(r_hi)
            (float_div_lo_v1(pp)(l_lo)(r_lo), t2240, float_interval_div_tt_ff_p(), t2239)
          } else {
            let t2241 = @arith_nat.raw_eq0_hash_conv(m2)
            let t2242 = float_div_hi_v1(pp)(l_lo)(r_hi)
            (float_div_lo_v1(pp)(l_hi)(r_lo), t2242, float_interval_div_tt_tt_p(), t2241)
          }
        }
      } else {
        if (s3 == "F") {
          let t2243 = @arith_nat.raw_eq0_hash_conv(m1)
          let t2244 = float_div_hi_v1(pp)(l_hi)(r_lo)
          (float_div_lo_v1(pp)(l_lo)(r_lo), t2244, float_interval_div_tf_ff_p(), t2243)
        } else {
          let t2245 = @arith_nat.raw_eq0_hash_conv(m2)
          let t2246 = float_div_hi_v1(pp)(l_lo)(r_hi)
          (float_div_lo_v1(pp)(l_hi)(r_hi), t2246, float_interval_div_tf_tt_p(), t2245)
        }
      }
      let f1_tm = @equal.lhand(@kernel.concl(lo_th))
      let f2_tm = @kernel.rand(@kernel.concl(hi_th))
      let th = @kernel.inst_rule(@list.List([(x, @misc_vars.x_var_real()), (n1, @misc_vars.n1_var_num()), (e1, @misc_vars.e1_var_num()), (y, @misc_vars.y_var_real()), (n2, @misc_vars.n2_var_num()), (e2, @misc_vars.e2_var_num()), (m1, @misc_vars.m1_var_num()), (r1, @misc_vars.r1_var_num()), (m2, @misc_vars.m2_var_num()), (r2, @misc_vars.r2_var_num()), (f1_tm, @misc_vars.f1_var_real()), (f2_tm, @misc_vars.f2_var_real())]), th0_1)
      (fn(x2253 : @kernel.Thm) -> @kernel.Thm raise {
        (fn(x2251 : @kernel.Thm) -> @kernel.Thm raise {
          (fn(x2249 : @kernel.Thm) -> @kernel.Thm raise {
            ((x2247 : @kernel.Thm) => @misc_functions.my_prove_hyp(lo_th, x2247))(((x2248 : @kernel.Thm) => @misc_functions.my_prove_hyp(hi_th, x2248))(x2249))
          })(((x2250 : @kernel.Thm) => @misc_functions.my_prove_hyp(th1, x2250))(x2251))
        })(((x2252 : @kernel.Thm) => @misc_functions.my_prove_hyp(th2, x2252))(x2253))
      })(((x2254 : @kernel.Thm) => @misc_functions.my_prove_hyp(zero_th, x2254))(th))
    }
  }
}

///|
/// n1_var_real
fn step_265() -> Unit raise {
  n1_var_real_c.set(@term_syntax.parse_term("(n1 : Real)"))
}

///|
let n1_var_real_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("n1_var_real")

///|
/// `n1_var_real` (not in the signature of its module)
pub fn n1_var_real() -> @kernel.Term {
  n1_var_real_c.get()
}

///|
/// n2_var_real
fn step_266() -> Unit raise {
  n2_var_real_c.set(@term_syntax.parse_term("(n2 : Real)"))
}

///|
let n2_var_real_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("n2_var_real")

///|
/// `n2_var_real` (not in the signature of its module)
pub fn n2_var_real() -> @kernel.Term {
  n2_var_real_c.get()
}

///|
/// m1_var_real
fn step_267() -> Unit raise {
  m1_var_real_c.set(@term_syntax.parse_term("(m1 : Real)"))
}

///|
let m1_var_real_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("m1_var_real")

///|
/// `m1_var_real` (not in the signature of its module)
pub fn m1_var_real() -> @kernel.Term {
  m1_var_real_c.get()
}

///|
/// m2_var_real
fn step_268() -> Unit raise {
  m2_var_real_c.set(@term_syntax.parse_term("(m2 : Real)"))
}

///|
let m2_var_real_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("m2_var_real")

///|
/// `m2_var_real` (not in the signature of its module)
pub fn m2_var_real() -> @kernel.Term {
  m2_var_real_c.get()
}

///|
/// n_var_real
fn step_269() -> Unit raise {
  n_var_real_c.set(@term_syntax.parse_term("(n : Real)"))
}

///|
let n_var_real_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("n_var_real")

///|
/// `n_var_real` (not in the signature of its module)
pub fn n_var_real() -> @kernel.Term {
  n_var_real_c.get()
}

///|
/// m_var_real
fn step_270() -> Unit raise {
  m_var_real_c.set(@term_syntax.parse_term("(m : Real)"))
}

///|
let m_var_real_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("m_var_real")

///|
/// `m_var_real` (not in the signature of its module)
pub fn m_var_real() -> @kernel.Term {
  m_var_real_c.get()
}

///|
/// INTERVAL_ADD
fn step_271() -> Unit raise {
  let t2258 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), @calc_rat.real_arith_tac)
  let t2259 = (@term_syntax.parse_term("interval_arith((x : Real), ((n1 : Real), (m1 : Real))) && interval_arith((y : Real), ((n2 : Real), (m2 : Real))) && (n : Real) <= n1 + n2 && m1 + m2 <= (m : Real) → interval_arith(x + y, (n, m))"), t2258)
  let t2255 = @simp.rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp())]))
  interval_add_c.set((fn(x2256 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch_all(t2255(x2256))
  })((fn(x2257 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x2257.0, x2257.1)
  })(t2259)))
}

///|
let interval_add_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("INTERVAL_ADD")

///|
/// `INTERVAL_ADD` (not in the signature of its module)
pub fn interval_add() -> @kernel.Thm {
  interval_add_c.get()
}

///|
/// INTERVAL_SUB
fn step_272() -> Unit raise {
  let t2263 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), @calc_rat.real_arith_tac)
  let t2264 = (@term_syntax.parse_term("interval_arith((x : Real), ((n1 : Real), (m1 : Real))) && interval_arith((y : Real), ((n2 : Real), (m2 : Real))) && (n : Real) <= n1 - m2 && m1 - n2 <= (m : Real) → interval_arith(x - y, (n, m))"), t2263)
  let t2260 = @simp.rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp())]))
  interval_sub_c.set((fn(x2261 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.undisch_all(t2260(x2261))
  })((fn(x2262 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x2262.0, x2262.1)
  })(t2264)))
}

///|
let interval_sub_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("INTERVAL_SUB")

///|
/// `INTERVAL_SUB` (not in the signature of its module)
pub fn interval_sub() -> @kernel.Thm {
  interval_sub_c.get()
}

///|
/// `float_interval_add`
pub fn float_interval_add(x2265 : Int64, x2266 : @kernel.Thm, x2267 : @kernel.Thm) -> @kernel.Thm raise {
  let pp = x2265
  let th1 = x2266
  let th2 = x2267
  let (x, n1, m1) = dest_float_interval(@kernel.concl(th1))
  let (y, n2, m2) = dest_float_interval(@kernel.concl(th2))
  let lo_th = float_add_lo_v1(pp)(n1)(n2)
  let hi_th = float_add_hi_v1(pp)(m1)(m2)
  let n_tm = @equal.lhand(@kernel.concl(lo_th))
  let m_tm = @kernel.rand(@kernel.concl(hi_th))
  let th0 = @kernel.inst_rule(@list.List([(x, @misc_vars.x_var_real()), (n1, n1_var_real()), (m1, m1_var_real()), (y, @misc_vars.y_var_real()), (n2, n2_var_real()), (m2, m2_var_real()), (n_tm, n_var_real()), (m_tm, m_var_real())]), interval_add())
  @misc_functions.my_prove_hyp(lo_th, @misc_functions.my_prove_hyp(hi_th, @misc_functions.my_prove_hyp(th2, @misc_functions.my_prove_hyp(th1, th0))))
}

///|
/// `float_interval_sub`
pub fn float_interval_sub(x2268 : Int64, x2269 : @kernel.Thm, x2270 : @kernel.Thm) -> @kernel.Thm raise {
  let pp = x2268
  let th1 = x2269
  let th2 = x2270
  let (x, n1, m1) = dest_float_interval(@kernel.concl(th1))
  let (y, n2, m2) = dest_float_interval(@kernel.concl(th2))
  let lo_th = float_sub_lo_v1(pp)(n1)(m2)
  let hi_th = float_sub_hi_v1(pp)(m1)(n2)
  let n_tm = @equal.lhand(@kernel.concl(lo_th))
  let m_tm = @kernel.rand(@kernel.concl(hi_th))
  let th0 = @kernel.inst_rule(@list.List([(x, @misc_vars.x_var_real()), (n1, n1_var_real()), (m1, m1_var_real()), (y, @misc_vars.y_var_real()), (n2, n2_var_real()), (m2, m2_var_real()), (n_tm, n_var_real()), (m_tm, m_var_real())]), interval_sub())
  @misc_functions.my_prove_hyp(lo_th, @misc_functions.my_prove_hyp(hi_th, @misc_functions.my_prove_hyp(th2, @misc_functions.my_prove_hyp(th1, th0))))
}

///|
/// s_var_bool
fn step_273() -> Unit raise {
  s_var_bool_c.set(@term_syntax.parse_term("(s : Bool)"))
}

///|
let s_var_bool_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("s_var_bool")

///|
/// `s_var_bool` (not in the signature of its module)
pub fn s_var_bool() -> @kernel.Term {
  s_var_bool_c.get()
}

///|
/// `float_abs`
pub fn float_abs(x2271 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x2271
  let (ltm, rtm) = @kernel.dest_comb(tm)
  if ((fn(x2272 : (String, @kernel.HolType)) -> String raise {
    x2272.0
  })(@kernel.dest_const(ltm)) != "real_abs") {
    raise Failure("float_abs: no abs")
  } else {
    let (ltm_1, e_tm) = @kernel.dest_comb(rtm)
    let (ltm_2, n_tm) = @kernel.dest_comb(ltm_1)
    let s_tm = @kernel.rand(ltm_2)
    @kernel.inst_rule(@list.List([(s_tm, s_var_bool()), (n_tm, @misc_vars.n_var_num()), (e_tm, @misc_vars.e_var_num())]), @float_theory.float_abs())
  }
}

///|
/// FLOAT_INTERVAL_SQRT
fn step_274() -> Unit raise {
  let t2298 = @simp.asm_rewrite_tac(@list.List([@real.sqrt_mono_le_eq()]))
  let t2297 = @tactics.exists_tac(@term_syntax.parse_term("sqrt((hi : Real))"))
  let t2299 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t2297), t2298)
  let t2296 = @simp.asm_rewrite_tac(@list.List([@real.sqrt_mono_le_eq()]))
  let t2295 = @tactics.exists_tac(@term_syntax.parse_term("sqrt((lo : Real))"))
  let t2300 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t2295), t2296), t2299])
  let t2293 = @simp.asm_rewrite_tac(@list.List([]))
  let t2292 = @tactics.exists_tac(@term_syntax.parse_term("(lo : Real)"))
  let t2294 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t2292), t2293), @tactics.all_tac])
  let t2291 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"), fn(x2288 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2289 = @tactics.assume_tac(x2288)
    fn(x2290 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2289(x2290)
    }
  })
  let t2286 = @simp.rewrite_tac(@list.List([@float_theory.float_f_pos()]))
  let t2285 = @simp.expand_tac("lo")
  let t2284 = @simp.asm_rewrite_tac(@list.List([]))
  let t2283 = @tactics.exists_tac(@term_syntax.parse_term("(lo : Real)"))
  let t2282 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t2281 = @simp.asm_rewrite_tac(@list.List([]))
  let t2280 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real)"))
  let t2279 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t2278 = @simp.rewrite_tac(@list.List([@float_theory.float_f_pos()]))
  let t2287 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("lo"), t2278), t2279), t2280), t2281), t2282), t2283), t2284), t2285), t2286), @tactics.all_tac])
  let t2277 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (lo : Real) && real_of_num(0) <= (hi : Real)"), fn(x2274 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s2275 = @tactics.assume_tac(x2274)
    fn(x2276 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2275(x2276)
    }
  })
  let t2273 = @simp.rewrite_tac(@list.List([@interval_arith.interval_arith()]))
  let t2301 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.abbrev_tac(@term_syntax.parse_term("(lo : Real) == float_num(false, (n1 : Num), (e1 : Num))")), t2273), @tactics.strip_tac), t2277), t2287), t2291), t2294), @tactics.conj_tac), t2300)
  float_interval_sqrt_c.set(@tactics.prove(@term_syntax.parse_term("interval_arith((x : Real), (float_num(false, (n1 : Num), (e1 : Num)), (hi : Real))) && (f1 : Real) <= sqrt(float_num(false, n1, e1)) && sqrt(hi) <= (f2 : Real) → interval_arith(sqrt(x), (f1, f2))"), t2301))
}

///|
let float_interval_sqrt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_INTERVAL_SQRT")

///|
/// `FLOAT_INTERVAL_SQRT` (not in the signature of its module)
pub fn float_interval_sqrt() -> @kernel.Thm {
  float_interval_sqrt_c.get()
}

///|
/// FLOAT_INTERVAL_SQRT'
fn step_275() -> Unit raise {
  let t2302 = @simp.rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp())]))
  float_interval_sqrt_p_c.set(@bool.undisch_all(t2302(float_interval_sqrt())))
}

///|
let float_interval_sqrt_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FLOAT_INTERVAL_SQRT'")

///|
/// `FLOAT_INTERVAL_SQRT'` (not in the signature of its module)
pub fn float_interval_sqrt_p() -> @kernel.Thm {
  float_interval_sqrt_p_c.get()
}

///|
/// `float_interval_sqrt`
pub fn float_interval_sqrt_v1(x2303 : Int64, x2304 : @kernel.Thm) -> @kernel.Thm raise {
  let pp = x2303
  let th = x2304
  let (x_tm, lo_tm, hi_tm) = dest_float_interval(@kernel.concl(th))
  let (s1, n1_tm, e1_tm) = dest_float(lo_tm)
  if (s1 != "F") {
    raise Failure("float_interval_sqrt: negative low bound")
  } else {
    let lo_th = float_sqrt_lo_v1(pp)(lo_tm)
    let hi_th = float_sqrt_hi_v1(pp)(hi_tm)
    let f1_tm = @equal.lhand(@kernel.concl(lo_th))
    let f2_tm = @kernel.rand(@kernel.concl(hi_th))
    let th0 = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (n1_tm, @misc_vars.n1_var_num()), (e1_tm, @misc_vars.e1_var_num()), (hi_tm, @misc_vars.hi_var_real()), (f1_tm, @misc_vars.f1_var_real()), (f2_tm, @misc_vars.f2_var_real())]), float_interval_sqrt_p())
    @misc_functions.my_prove_hyp(lo_th, @misc_functions.my_prove_hyp(hi_th, @misc_functions.my_prove_hyp(th, th0)))
  }
}

///|
/// `FLOAT_TO_NUM_CONV`
pub fn float_to_num_conv(x2305 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x2305
  let (ltm, e_tm) = @kernel.dest_comb(tm)
  let (f_tm, n_tm) = @kernel.dest_comb(ltm)
  if ((fn(x2307 : @kernel.Term) -> String raise {
    (fn(x2306 : (String, @kernel.HolType)) -> String raise {
      x2306.0
    })(@kernel.dest_const(x2307))
  })(@kernel.rator(f_tm)) != "float_num") {
    raise Failure("FLOAT_TO_NUM_CONV")
  } else {
    let n_th_p = @equal.sym(@kernel.inst_rule(@list.List([(n_tm, @misc_vars.n_var_num())]), @arith_num.num_thm()))
    let e_th_p = @equal.sym(@kernel.inst_rule(@list.List([(e_tm, @misc_vars.n_var_num())]), @arith_num.num_thm()))
    let n_th = @kernel.trans(n_th_p, @arith_nat.num_to_numeral_conv(@kernel.mk_comb(@arith_num.num_const(), n_tm)))
    let e_th = @kernel.trans(e_th_p, @arith_nat.num_to_numeral_conv(@kernel.mk_comb(@arith_num.num_const(), e_tm)))
    let th0 = @kernel.mk_comb_rule(@equal.ap_term(f_tm, n_th), e_th)
    let tm0 = @kernel.rand(@kernel.concl(th0))
    let th1 = @equal.thenc(@equal.thenc(@simp.rewrite_conv(@list.List([@float_theory.float_alt(), @float_theory.arith_base_def(), @float_theory.min_exp_def()])), @calc_num.num_reduce_conv), @calc_rat.real_rat_reduce_conv)(tm0)
    @kernel.trans(th0, th1)
  }
}

///|
/// `print_float`
pub fn print_float(x2308 : @pp.Formatter, x2309 : @kernel.Term) -> Unit raise {
  let fmt = x2308
  let tm = x2309
  try {
    let (s, m_tm, e_tm) = dest_float(tm)
    let m = @arith_num.raw_dest_hash(m_tm)
    let t2310 = @num.num_of_int64(@float_theory.min_exp())
    let e = @num.sub_num(@arith_num.raw_dest_hash(e_tm), t2310)
    let s_str = if (s == "T") {
      "-"
    } else {
      ""
    }
    let m_str = @num.string_of_num(m)
    let e_str = if (e == @num.num_0) {
      ""
    } else {
      let t2311 = ("^" + @num.string_of_num(e))
      ("*" + (Int64::to_string(@arith_num.arith_base()) + t2311))
    }
    let str = ("##" + (s_str + (m_str + e_str)))
    @pp.Formatter::print_string(fmt, str)
  } catch {
    _ => raise Failure("print_float")
  }
}

///|
/// Formal_ineqs/arith/arith_float.hl:4192
fn step_276() -> Unit raise {
  @printer.install_user_printer("float_num", print_float)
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
  step_45()
  step_46()
  step_47()
  step_48()
  step_49()
  step_50()
  step_51()
  step_52()
  step_53()
  step_54()
  step_55()
  step_56()
  step_57()
  step_58()
  step_59()
  step_60()
  step_61()
  step_62()
  step_63()
  step_64()
  step_65()
  step_66()
  step_67()
  step_68()
  step_69()
  step_70()
  step_71()
  step_72()
  step_73()
  step_74()
  step_75()
  step_76()
  step_77()
  step_78()
  step_79()
  step_80()
  step_81()
  step_82()
  step_83()
  step_84()
  step_85()
  step_86()
  step_87()
  step_88()
  step_89()
  step_90()
  step_91()
  step_92()
  step_93()
  step_94()
  step_95()
  step_96()
  step_97()
  step_98()
  step_99()
  step_100()
  step_101()
  step_102()
  step_103()
  step_104()
  step_105()
  step_106()
  step_107()
  step_108()
  step_109()
  step_110()
  step_111()
  step_112()
  step_113()
  step_114()
  step_115()
  step_116()
  step_117()
  step_118()
  step_119()
  step_120()
  step_121()
  step_122()
  step_123()
  step_124()
  step_125()
  step_126()
  step_127()
  step_128()
  step_129()
  step_130()
  step_131()
  step_132()
  step_133()
  step_134()
  step_135()
  step_136()
  step_137()
  step_138()
  step_139()
  step_140()
  step_141()
  step_142()
  step_143()
  step_144()
  step_145()
  step_146()
  step_147()
  step_148()
  step_149()
  step_150()
  step_151()
  step_152()
  step_153()
  step_154()
  step_155()
  step_156()
  step_157()
  step_158()
  step_159()
  step_160()
  step_161()
  step_162()
  step_163()
  step_164()
  step_165()
  step_166()
  step_167()
  step_168()
  step_169()
  step_170()
  step_171()
  step_172()
  step_173()
  step_174()
  step_175()
  step_176()
  step_177()
  step_178()
  step_179()
  step_180()
  step_181()
  step_182()
  step_183()
  step_184()
  step_185()
  step_186()
  step_187()
  step_188()
  step_189()
  step_190()
  step_191()
  step_192()
  step_193()
  step_194()
  step_195()
  step_196()
  step_197()
  step_198()
  step_199()
  step_200()
  step_201()
  step_202()
  step_203()
  step_204()
  step_205()
  step_206()
  step_207()
  step_208()
  step_209()
  step_210()
  step_211()
  step_212()
  step_213()
  step_214()
  step_215()
  step_216()
  step_217()
  step_218()
  step_219()
  step_220()
  step_221()
  step_222()
  step_223()
  step_224()
  step_225()
  step_226()
  step_227()
  step_228()
  step_229()
  step_230()
  step_231()
  step_232()
  step_233()
  step_234()
  step_235()
  step_236()
  step_237()
  step_238()
  step_239()
  step_240()
  step_241()
  step_242()
  step_243()
  step_244()
  step_245()
  step_246()
  step_247()
  step_248()
  step_249()
  step_250()
  step_251()
  step_252()
  step_253()
  step_254()
  step_255()
  step_256()
  step_257()
  step_258()
  step_259()
  step_260()
  step_261()
  step_262()
  step_263()
  step_264()
  step_265()
  step_266()
  step_267()
  step_268()
  step_269()
  step_270()
  step_271()
  step_272()
  step_273()
  step_274()
  step_275()
  step_276()
}
