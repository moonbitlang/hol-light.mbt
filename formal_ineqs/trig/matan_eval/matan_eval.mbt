// Translated from upstream Formal_ineqs/trig/matan_eval.hl; edit this file directly.

///|
/// Formal_ineqs/trig/matan_eval.hl:36
fn step_1() -> Unit raise {
  @realax.prioritize_real(())
}

///|
/// mk_float_interval_decimal
fn step_2() -> Unit raise {
  let decimal_p = @bool.spec_all(@calc_rat.decimal())
  mk_float_interval_decimal_c.set(fn(x1 : Int64) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let pp = x1
    fn(x2 : @kernel.Term) -> @kernel.Thm raise {
      let decimal_tm = x2
      let (n_tm, d_tm) = @basics.dest_binary("DECIMAL", decimal_tm)
      let t3 = @basics.dest_numeral(d_tm)
      let (n, d) = (@basics.dest_numeral(n_tm), t3)
      let t4 = @arith_float.mk_float_interval_num(d)
      let (n_int, d_int) = (@arith_float.mk_float_interval_num(n), t4)
      let int = @arith_float.float_interval_div(pp, n_int, d_int)
      let eq_th = @kernel.inst_rule(@list.List([(n_tm, @misc_vars.x_var_num()), (d_tm, @misc_vars.y_var_num())]), decimal_p)
      @more_float.norm_interval(int, eq_th)
    }
  })
}

///|
let mk_float_interval_decimal_c : @lib.Cell[(Int64) -> ((@kernel.Term) -> @kernel.Thm raise) raise] = @lib.Cell::new("mk_float_interval_decimal")

///|
/// `mk_float_interval_decimal`
pub fn mk_float_interval_decimal(x : Int64) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
  (mk_float_interval_decimal_c.get())(x)
}

///|
/// th_rule
fn step_3() -> Unit raise {
  let t5 = @simp.pure_rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp())]))
  th_rule_c.set(fn(x7 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x6 : @kernel.Thm) -> @kernel.Thm raise {
      @bool.undisch_all(t5(x6))
    })(@bool.spec_all(x7))
  })
}

///|
let th_rule_c : @lib.Cell[(@kernel.Thm) -> @kernel.Thm raise] = @lib.Cell::new("th_rule")

///|
/// `th_rule`
pub fn th_rule(x : @kernel.Thm) -> @kernel.Thm raise {
  (th_rule_c.get())(x)
}

///|
/// one_interval
fn step_4() -> Unit raise {
  one_interval_c.set(@arith_float.mk_float_interval_small_num(1L))
}

///|
let one_interval_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("one_interval")

///|
/// `one_interval` (not in the signature of its module)
pub fn one_interval() -> @kernel.Thm {
  one_interval_c.get()
}

///|
/// three_interval
fn step_5() -> Unit raise {
  three_interval_c.set(@arith_float.mk_float_interval_small_num(3L))
}

///|
let three_interval_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("three_interval")

///|
/// `three_interval` (not in the signature of its module)
pub fn three_interval() -> @kernel.Thm {
  three_interval_c.get()
}

///|
/// five_interval
fn step_6() -> Unit raise {
  five_interval_c.set(@arith_float.mk_float_interval_small_num(5L))
}

///|
let five_interval_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("five_interval")

///|
/// `five_interval` (not in the signature of its module)
pub fn five_interval() -> @kernel.Thm {
  five_interval_c.get()
}

///|
/// seven_float
fn step_7() -> Unit raise {
  seven_float_c.set(@arith_float.mk_float(7L)(0L))
}

///|
let seven_float_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("seven_float")

///|
/// `seven_float` (not in the signature of its module)
pub fn seven_float() -> @kernel.Term {
  seven_float_c.get()
}

///|
/// two_float
fn step_8() -> Unit raise {
  two_float_c.set(@arith_float.mk_float(2L)(0L))
}

///|
let two_float_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("two_float")

///|
/// `two_float` (not in the signature of its module)
pub fn two_float() -> @kernel.Term {
  two_float_c.get()
}

///|
/// one_float
fn step_9() -> Unit raise {
  one_float_c.set(@arith_float.mk_float(1L)(0L))
}

///|
let one_float_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("one_float")

///|
/// `one_float` (not in the signature of its module)
pub fn one_float() -> @kernel.Term {
  one_float_c.get()
}

///|
/// interval_neg_02
fn step_10() -> Unit raise {
  let t8 = @term_syntax.parse_term("DECIMAL(2, 10)")
  interval_neg_02_c.set(@arith_float.float_interval_neg_v1(mk_float_interval_decimal(10L)(t8)))
}

///|
let interval_neg_02_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("interval_neg_02")

///|
/// `interval_neg_02` (not in the signature of its module)
pub fn interval_neg_02() -> @kernel.Thm {
  interval_neg_02_c.get()
}

///|
/// interval_09
fn step_11() -> Unit raise {
  let t9 = @term_syntax.parse_term("DECIMAL(9, 10)")
  interval_09_c.set(mk_float_interval_decimal(10L)(t9))
}

///|
let interval_09_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("interval_09")

///|
/// `interval_09` (not in the signature of its module)
pub fn interval_09() -> @kernel.Thm {
  interval_09_c.get()
}

///|
/// interval_1e8
fn step_12() -> Unit raise {
  let t10 = @term_syntax.parse_term("DECIMAL(1, 100000000)")
  interval_1e8_c.set(mk_float_interval_decimal(10L)(t10))
}

///|
let interval_1e8_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("interval_1e8")

///|
/// `interval_1e8` (not in the signature of its module)
pub fn interval_1e8() -> @kernel.Thm {
  interval_1e8_c.get()
}

///|
/// float_1e8
fn step_13() -> Unit raise {
  float_1e8_c.set((fn(x15 : @kernel.Term) -> @kernel.Term raise {
    (fn(x14 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
      (fn(x12 : @kernel.Term) -> @kernel.Term raise {
        (fn(x11 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
          x11.0
        })(@pair.dest_pair(x12))
      })((fn(x13 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
        x13.1
      })(x14))
    })(@interval_arith.dest_interval_arith(x15))
  })((fn(x16 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x16)
  })(interval_1e8())))
}

///|
let float_1e8_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("float_1e8")

///|
/// `float_1e8` (not in the signature of its module)
pub fn float_1e8() -> @kernel.Term {
  float_1e8_c.get()
}

///|
/// matan_gt0
fn step_14() -> Unit raise {
  let t27 = @simp.asm_rewrite_tac(@list.List([]))
  let t26 = @list.List([@tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum(fn(x23 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s24 = @tactics.mp_tac(x23)
    fn(x25 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s24(x25)
    }
  })), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t22 = @tactics.subgoal_then(@term_syntax.parse_term("!((x : Real) == real_of_num(0)) && x > real_of_num(0)"), fn(x19 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s20 = @tactics.assume_tac(x19)
    fn(x21 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s20(x21)
    }
  })
  let t18 = @tactics.repeat_tac(@tactics.strip_tac)
  let t28 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith(), @matan.matan()])), t18), t22), t26), t27)
  let t29 = (@term_syntax.parse_term("∀ x : Real, interval_arith(x, ((lo : Real), (hi : Real))) && (real_of_num(0) < lo) == true && interval_arith(atn(sqrt(x)) / sqrt(x), (bounds : (Real, Real))) → interval_arith(matan(x), bounds)"), t28)
  matan_gt0_c.set(th_rule((fn(x17 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x17.0, x17.1)
  })(t29)))
}

///|
let matan_gt0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("matan_gt0")

///|
/// `matan_gt0` (not in the signature of its module)
pub fn matan_gt0() -> @kernel.Thm {
  matan_gt0_c.get()
}

///|
/// matan_abs1
fn step_15() -> Unit raise {
  let t31 = @term_syntax.parse_term("(r1 : Real) <= real_of_num(1) - (u : Real)")
  let t32 = @simp.rewrite_conv(@list.List([@arith_num.num_thm()]))
  let t30 = @equal.depth_conv(@arith_nat.numeral_to_num_conv)
  let aux_th = @equal.thenc(@equal.thenc(@simp.rewrite_conv(@list.List([@float_theory.float_of_num(), @float_theory.min_exp_def()])), t30), t32)(t31)
  let t110 = @tactics.repeat_tac(@tactics.pop_assum(fn(x107 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s108 = @tactics.mp_tac(x107)
    fn(x109 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s108(x109)
    }
  }))
  let t105 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(1) - (u : Real) <= real_of_num(1) - (x : Real)) == (x <= u)"))]))
  let t104 = @simp.asm_rewrite_tac(@list.List([]))
  let t103 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1) - (u : Real)"))
  let t102 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t101 = @tactics.try_tac(@calc_rat.real_arith_tac)
  let t100 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t99 = @simp.asm_rewrite_tac(@list.List([]))
  let t98 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(7) * (r1 : Real)"))
  let t97 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t93 = @simp.asm_rewrite_tac(@list.List([]))
  let t94 = @tactics.then_tac(@tactics.match_mp_tac(@realarith.real_lt_imp_le()), t93)
  let t92 = @tactics.repeat_tac(@tactics.pop_assum(fn(x89 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s90 = @tactics.mp_tac(x89)
    fn(x91 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s90(x91)
    }
  }))
  let t87 = @equal.gsym(@real.real_le_square_abs())
  let t88 = @simp.rewrite_tac(@list.List([@equal.gsym(@realarith.real_pow_2()), t87]))
  let t86 = @simp.asm_rewrite_tac(@list.List([]))
  let t85 = @tactics.exists_tac(@term_syntax.parse_term("(u : Real) * u"))
  let t84 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t83 = @simp.asm_rewrite_tac(@list.List([@real.real_abs_pos(), @real.real_le_pow_2()]))
  let t82 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t80 = @calc_rat.real_arith(@term_syntax.parse_term("(u2 : Real) * (u : Real) == u * u2"))
  let t81 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("3 == SUC(2)")), @realax.real_pow(), t80]))
  let t79 = @simp.asm_rewrite_tac(@list.List([]))
  let t78 = @tactics.exists_tac(@term_syntax.parse_term("(u2 : Real) * (u : Real)"))
  let t95 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t78), t79), t81), t82), t83), t84), t85), t86), t88), t92), @calc_rat.real_arith_tac)
  let t96 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.real_pow_le()), @calc_rat.real_arith_tac), t95, t94, @tactics.all_tac])
  let t77 = @tactics.repeat_tac(@tactics.conj_tac)
  let t76 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t75 = @simp.asm_simp_tac(@list.List([@calc_rat.rat_lemma4()]))
  let t73 = @tactics.repeat_tac(@tactics.pop_assum(fn(x70 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s71 = @tactics.mp_tac(x70)
    fn(x72 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s71(x72)
    }
  }))
  let t74 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.real_lt_mul()), t73), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t69 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < real_of_num(7) * (real_of_num(1) - abs((x : Real)))"), fn(x66 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s67 = @tactics.assume_tac(x66)
    fn(x68 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s67(x68)
    }
  })
  let t65 = @simp.expand_tac("e2")
  let t64 = @simp.asm_rewrite_tac(@list.List([]))
  let t63 = @tactics.exists_tac(@term_syntax.parse_term("(u3 : Real) / (r2 : Real)"))
  let t106 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t63), t64), t65), t69), t74), t75), t76), t77), t96), t97), t98), t99), t100), @tactics.conj_tac), t101), t102), t103), t104), t105), @tactics.all_tac])
  let t62 = @tactics.subgoal_then(@term_syntax.parse_term("(e2 : Real) <= (e : Real)"), fn(x59 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s60 = @tactics.assume_tac(x59)
    fn(x61 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s60(x61)
    }
  })
  let t58 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) + -real_of_num(1) / real_of_num(3) * (x : Real) + real_of_num(1) / real_of_num(5) * (x * x) == real_of_num(1) - x / real_of_num(3) + x * x / real_of_num(5)"))]))
  let t57 = @simp.abbrev_tac(@term_syntax.parse_term("(e2 : Real) == pow(abs((x : Real)), 3) / (real_of_num(7) * (real_of_num(1) - abs(x)))"))
  let t56 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(low : Real) <= (s : Real) - (r : Real) && s + r <= (high : Real) → abs((m : Real) - s) <= r → low <= m && m <= high")))
  let t55 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t54 = @simp.rewrite_tac(@list.List([@realax.real_pow(), @real.real_pow_1(), @realarith.real_pow_2()]))
  let t53 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t52 = @simp.rewrite_tac(@list.List([@arith.two(), @arith.one(), @iterate.sum_clauses_numseg()]))
  let t51 = @list.List([@tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum(fn(x48 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s49 = @tactics.mp_tac(x48)
    fn(x50 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s49(x50)
    }
  })), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t46 = @term_syntax.parse_term("(x : Real)")
  let t47 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("2"), t46]), @matan.matan_abs1_bound()))
  let t45 = @list.List([@tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum(fn(x42 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s43 = @tactics.mp_tac(x42)
    fn(x44 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s43(x44)
    }
  })), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t41 = @tactics.subgoal_then(@term_syntax.parse_term("abs((x : Real)) <= (u : Real)"), fn(x38 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s39 = ((x37 : @kernel.Thm) => @tactics.label_tac("u", x37))(x38)
    fn(x40 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s39(x40)
    }
  })
  let t36 = @tactics.repeat_tac(@tactics.disch_tac)
  let t111 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith(), @equal.gsym(@theorems.imp_imp()), @interval_arith.iabs()])), @tactics.gen_tac), t36), t41), t45), t47), @tactics.ants_tac), t51), t52), t53), t54), t55), t56), t57), t58), t62), t106), t110), @calc_rat.real_arith_tac)
  let t112 = (@term_syntax.parse_term("∀ x : Real, interval_arith(x, ((lo : Real), (hi : Real))) && interval_arith(real_of_num(1) - x / real_of_num(3) + x * x / real_of_num(5), ((a : Real), (b : Real))) && iabs((lo, hi)) == (u : Real) && u <= DECIMAL(9, 10) && u * u <= (u2 : Real) && u2 * u <= (u3 : Real) && (r1 : Real) <= real_of_num(1) - u && (r2 : Real) <= real_of_num(7) * r1 && (real_of_num(0) < r2) == true && u3 / r2 <= (e : Real) && (low : Real) <= a - e && b + e <= (high : Real) → interval_arith(matan(x), (low, high))"), t111)
  let t33 = @simp.pure_rewrite_rule(@list.List([@equal.sym(@arith_float.float_to_num_conv(seven_float())), aux_th]))
  matan_abs1_c.set((fn(x34 : @kernel.Thm) -> @kernel.Thm raise {
    th_rule(t33(x34))
  })((fn(x35 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x35.0, x35.1)
  })(t112)))
}

///|
let matan_abs1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("matan_abs1")

///|
/// `matan_abs1` (not in the signature of its module)
pub fn matan_abs1() -> @kernel.Thm {
  matan_abs1_c.get()
}

///|
/// dmatan_gt0
fn step_16() -> Unit raise {
  let t123 = @simp.asm_simp_tac(@list.List([@matan.matan_real_derivative_gt0(), @realax.real_mul_assoc()]))
  let t122 = @list.List([@tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum(fn(x119 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s120 = @tactics.mp_tac(x119)
    fn(x121 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s120(x121)
    }
  })), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t118 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (x : Real)"), fn(x115 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s116 = @tactics.assume_tac(x115)
    fn(x117 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s116(x117)
    }
  })
  let t114 = @tactics.repeat_tac(@tactics.strip_tac)
  let t124 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith(), @matan.dmatan()])), t114), t118), t122), t123)
  let t125 = (@term_syntax.parse_term("∀ x : Real, interval_arith(x, ((lo : Real), (hi : Real))) && (real_of_num(0) < lo) == true && interval_arith(inv(real_of_num(2) * x * (x + real_of_num(1))) - atn(sqrt(x)) / (real_of_num(2) * x * sqrt(x)), (bounds : (Real, Real))) → interval_arith(dmatan(x), bounds)"), t124)
  dmatan_gt0_c.set(th_rule((fn(x113 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x113.0, x113.1)
  })(t125)))
}

///|
let dmatan_gt0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("dmatan_gt0")

///|
/// `dmatan_gt0` (not in the signature of its module)
pub fn dmatan_gt0() -> @kernel.Thm {
  dmatan_gt0_c.get()
}

///|
/// dmatan_abs1
fn step_17() -> Unit raise {
  let t127 = @simp.rewrite_conv(@list.List([@arith_num.num_thm()]))
  let t126 = @equal.depth_conv(@arith_nat.numeral_to_num_conv)
  let aux_conv : (@kernel.Term) -> @kernel.Thm raise = @equal.thenc(@equal.thenc(@simp.rewrite_conv(@list.List([@float_theory.float_of_num(), @float_theory.min_exp_def()])), t126), t127)
  let aux1 = aux_conv(@term_syntax.parse_term("(r1 : Real) <= real_of_num(1) - (u : Real)"))
  let aux2 = aux_conv(@term_syntax.parse_term("(r2 : Real) <= real_of_num(2) * (r1 : Real)"))
  let t194 = @tactics.repeat_tac(@tactics.pop_assum(fn(x191 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s192 = @tactics.mp_tac(x191)
    fn(x193 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s192(x193)
    }
  }))
  let t189 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(1) - (u : Real) <= real_of_num(1) - (x : Real)) == (x <= u)"))]))
  let t188 = @simp.asm_rewrite_tac(@list.List([]))
  let t187 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1) - (u : Real)"))
  let t186 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t185 = @tactics.try_tac(@calc_rat.real_arith_tac)
  let t184 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t183 = @simp.asm_rewrite_tac(@list.List([]))
  let t182 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(2) * (r1 : Real)"))
  let t181 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t177 = @simp.asm_rewrite_tac(@list.List([]))
  let t178 = @tactics.then_tac(@tactics.match_mp_tac(@realarith.real_lt_imp_le()), t177)
  let t176 = @simp.asm_rewrite_tac(@list.List([@real.real_abs_pos()]))
  let t175 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t174 = @simp.asm_rewrite_tac(@list.List([]))
  let t173 = @tactics.exists_tac(@term_syntax.parse_term("(u : Real) * u"))
  let t179 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t173), t174), t175), t176)
  let t180 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_mul()), @calc_rat.real_arith_tac), t179, t178, @tactics.all_tac])
  let t172 = @tactics.repeat_tac(@tactics.conj_tac)
  let t171 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t170 = @simp.asm_simp_tac(@list.List([@calc_rat.rat_lemma4()]))
  let t168 = @tactics.repeat_tac(@tactics.pop_assum(fn(x165 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s166 = @tactics.mp_tac(x165)
    fn(x167 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s166(x167)
    }
  }))
  let t169 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.real_lt_mul()), t168), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t164 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < real_of_num(2) * (real_of_num(1) - abs((x : Real)))"), fn(x161 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s162 = @tactics.assume_tac(x161)
    fn(x163 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s162(x163)
    }
  })
  let t160 = @simp.expand_tac("e2")
  let t159 = @simp.asm_rewrite_tac(@list.List([]))
  let t158 = @tactics.exists_tac(@term_syntax.parse_term("(u2 : Real) / (r2 : Real)"))
  let t190 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t158), t159), t160), t164), t169), t170), t171), t172), t180), t181), t182), t183), t184), @tactics.conj_tac), t185), t186), t187), t188), t189), @tactics.all_tac])
  let t157 = @tactics.subgoal_then(@term_syntax.parse_term("(e2 : Real) <= (e : Real)"), fn(x154 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s155 = @tactics.assume_tac(x154)
    fn(x156 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s155(x156)
    }
  })
  let t153 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("-real_of_num(1) / real_of_num(3) + real_of_num(2) / real_of_num(5) * (x : Real) == real_of_num(2) * (x / real_of_num(5)) - real_of_num(1) / real_of_num(3)"))]))
  let t152 = @simp.abbrev_tac(@term_syntax.parse_term("(e2 : Real) == abs((x : Real)) * abs(x) / (real_of_num(2) * (real_of_num(1) - abs(x)))"))
  let t151 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(low : Real) <= (s : Real) - (r : Real) && s + r <= (high : Real) → abs((m : Real) - s) <= r → low <= m && m <= high")))
  let t150 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t149 = @simp.rewrite_tac(@list.List([@realax.real_pow(), @real.real_pow_1(), @realarith.real_pow_2()]))
  let t148 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t147 = @simp.rewrite_tac(@list.List([@arith.one(), @iterate.sum_clauses_numseg()]))
  let t146 = @list.List([@tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum(fn(x143 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s144 = @tactics.mp_tac(x143)
    fn(x145 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s144(x145)
    }
  })), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t141 = @term_syntax.parse_term("1")
  let t142 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(x : Real)"), t141]), @matan.matan_real_derivative_abs1_bound()))
  let t140 = @list.List([@tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum(fn(x137 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s138 = @tactics.mp_tac(x137)
    fn(x139 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s138(x139)
    }
  })), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t136 = @tactics.subgoal_then(@term_syntax.parse_term("abs((x : Real)) <= (u : Real)"), fn(x133 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s134 = ((x132 : @kernel.Thm) => @tactics.label_tac("u", x132))(x133)
    fn(x135 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s134(x135)
    }
  })
  let t131 = @tactics.repeat_tac(@tactics.disch_tac)
  let t195 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith(), @equal.gsym(@theorems.imp_imp()), @interval_arith.iabs(), @matan.dmatan()])), @tactics.gen_tac), t131), t136), t140), t142), @tactics.ants_tac), t146), t147), t148), t149), t150), t151), t152), t153), t157), t190), t194), @calc_rat.real_arith_tac)
  let t196 = (@term_syntax.parse_term("∀ x : Real, interval_arith(x, ((lo : Real), (hi : Real))) && interval_arith(real_of_num(2) * (x / real_of_num(5)) - real_of_num(1) / real_of_num(3), ((a : Real), (b : Real))) && iabs((lo, hi)) == (u : Real) && u <= DECIMAL(9, 10) && u * u <= (u2 : Real) && (r1 : Real) <= real_of_num(1) - u && (r2 : Real) <= real_of_num(2) * r1 && (real_of_num(0) < r2) == true && u2 / r2 <= (e : Real) && (low : Real) <= a - e && b + e <= (high : Real) → interval_arith(dmatan(x), (low, high))"), t195)
  let t128 = @simp.pure_rewrite_rule(@list.List([aux1, aux2]))
  dmatan_abs1_c.set((fn(x129 : @kernel.Thm) -> @kernel.Thm raise {
    th_rule(t128(x129))
  })((fn(x130 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x130.0, x130.1)
  })(t196)))
}

///|
let dmatan_abs1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("dmatan_abs1")

///|
/// `dmatan_abs1` (not in the signature of its module)
pub fn dmatan_abs1() -> @kernel.Thm {
  dmatan_abs1_c.get()
}

///|
/// ddmatan_ge_neg02
fn step_18() -> Unit raise {
  let t211 = @tactics.repeat_tac(@tactics.pop_assum(fn(x208 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s209 = @tactics.mp_tac(x208)
    fn(x210 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s209(x210)
    }
  }))
  let t207 = @simp.asm_rewrite_tac(@list.List([]))
  let t206 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), @matan.matan_d2_bound()))
  let t205 = @list.List([@tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum(fn(x202 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s203 = @tactics.mp_tac(x202)
    fn(x204 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s203(x204)
    }
  })), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t201 = @tactics.subgoal_then(@term_syntax.parse_term("-DECIMAL(2, 10) <= (x : Real)"), fn(x198 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s199 = @tactics.assume_tac(x198)
    fn(x200 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s199(x200)
    }
  })
  let t212 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith(), @matan.ddmatan()])), @tactics.gen_tac), @tactics.strip_tac), t201), t205), t206), t207), t211), @calc_rat.real_arith_tac)
  let t213 = (@term_syntax.parse_term("∀ x : Real, interval_arith(x, ((lo : Real), (hi : Real))) && -DECIMAL(2, 10) <= lo && interval_arith(DECIMAL(65, 100), ((a : Real), (b : Real))) && (b2 : Real) == -b → interval_arith(ddmatan(x), (b2, b))"), t212)
  ddmatan_ge_neg02_c.set(th_rule((fn(x197 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x197.0, x197.1)
  })(t213)))
}

///|
let ddmatan_ge_neg02_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ddmatan_ge_neg02")

///|
/// `ddmatan_ge_neg02` (not in the signature of its module)
pub fn ddmatan_ge_neg02() -> @kernel.Thm {
  ddmatan_ge_neg02_c.get()
}

///|
/// float_interval_matan
fn step_19() -> Unit raise {
  let e_var_real = @term_syntax.parse_term("(e : Real)")
  let u_var_real = @term_syntax.parse_term("(u : Real)")
  let u2_var_real = @term_syntax.parse_term("(u2 : Real)")
  let u3_var_real = @term_syntax.parse_term("(u3 : Real)")
  let r1_var_real = @term_syntax.parse_term("(r1 : Real)")
  let r2_var_real = @term_syntax.parse_term("(r2 : Real)")
  float_interval_matan_c.set(fn(x214 : Int64) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
    let pp = x214
    fn(x215 : @kernel.Thm) -> @kernel.Thm raise {
      let x_th = x215
      let (x_tm, bounds) = @interval_arith.dest_interval_arith(@kernel.concl(x_th))
      let (ltm, hi_tm) = @kernel.dest_comb(bounds)
      let lo_tm = @kernel.rand(ltm)
      let (flag, _) = @arith_float.float_prove_le(lo_tm, float_1e8())
      if flag {
        let u_eq = @more_float.float_iabs(bounds)
        let u_tm = @kernel.rand(@kernel.concl(u_eq))
        let (flag_1, u_le_09) = @arith_float.float_prove_le_interval(u_tm)(interval_09())
        if !flag_1 {
          raise Failure("float_interval_matan: the argument is out of range")
        } else {
          let op_star : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = @arith_float.float_interval_mul(pp)
          let op_slash : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = fn(x218 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
            fn(x219 : @kernel.Thm) -> @kernel.Thm raise {
              ((x216 : @kernel.Thm, x217 : @kernel.Thm) => @arith_float.float_interval_div(pp, x216, x217))(x218, x219)
            }
          }
          let op_plus : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = fn(x222 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
            fn(x223 : @kernel.Thm) -> @kernel.Thm raise {
              ((x220 : @kernel.Thm, x221 : @kernel.Thm) => @arith_float.float_interval_add(pp, x220, x221))(x222, x223)
            }
          }
          let op_minus : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = fn(x226 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
            fn(x227 : @kernel.Thm) -> @kernel.Thm raise {
              ((x224 : @kernel.Thm, x225 : @kernel.Thm) => @arith_float.float_interval_sub(pp, x224, x225))(x226, x227)
            }
          }
          let t229 = op_slash(op_star(x_th)(x_th))(five_interval())
          let t228 = op_slash(x_th)(three_interval())
          let s_th = op_plus(op_minus(one_interval())(t228))(t229)
          let (a_tm, b_tm) = @pair.dest_pair(@kernel.rand(@kernel.concl(s_th)))
          let uu_le_u2 = @arith_float.float_mul_hi_v1(pp)(u_tm)(u_tm)
          let u2_tm = @kernel.rand(@kernel.concl(uu_le_u2))
          let u2u_le_u3 = @arith_float.float_mul_hi_v1(pp)(u2_tm)(u_tm)
          let u3_tm = @kernel.rand(@kernel.concl(u2u_le_u3))
          let r1_le_1u = @arith_float.float_sub_lo_v1(pp)(one_float())(u_tm)
          let r1_tm = @kernel.rand(@kernel.rator(@kernel.concl(r1_le_1u)))
          let r2_le_7r1 = @arith_float.float_mul_lo_v1(pp)(seven_float())(r1_tm)
          let r2_tm = @kernel.rand(@kernel.rator(@kernel.concl(r2_le_7r1)))
          let u3r2_le_e = @arith_float.float_div_hi_v1(pp)(u3_tm)(r2_tm)
          let e_tm = @kernel.rand(@kernel.concl(u3r2_le_e))
          let low_le = @arith_float.float_sub_lo_v1(pp)(a_tm)(e_tm)
          let high_ge = @arith_float.float_add_hi_v1(pp)(b_tm)(e_tm)
          let low_tm = @kernel.rand(@kernel.rator(@kernel.concl(low_le)))
          let high_tm = @kernel.rand(@kernel.concl(high_ge))
          let r2_gt0 = @arith_float.float_gt0_v1(r2_tm)
          let th0 = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (lo_tm, @misc_vars.lo_var_real()), (hi_tm, @misc_vars.hi_var_real()), (a_tm, @misc_vars.a_var_real()), (b_tm, @misc_vars.b_var_real()), (e_tm, e_var_real), (u_tm, u_var_real), (u2_tm, u2_var_real), (u3_tm, u3_var_real), (r1_tm, r1_var_real), (r2_tm, r2_var_real), (low_tm, @misc_vars.low_var_real()), (high_tm, @misc_vars.high_var_real())]), matan_abs1())
          @lib.itlist(@misc_functions.my_prove_hyp, @list.List([x_th, s_th, u_eq, u_le_09, uu_le_u2, u2u_le_u3, r1_le_1u, r2_le_7r1, u3r2_le_e, low_le, high_ge, r2_gt0]), th0)
        }
      } else {
        let lo_gt0 = @arith_float.float_gt0_v1(lo_tm)
        let r = @arith_float.float_interval_sqrt_v1(pp, x_th)
        let atn_r = @atn_eval.float_interval_atn(pp, r)
        let th1 = @arith_float.float_interval_div(pp, atn_r, r)
        let bounds_tm = @kernel.rand(@kernel.concl(th1))
        let th0_1 = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (lo_tm, @misc_vars.lo_var_real()), (hi_tm, @misc_vars.hi_var_real()), (bounds_tm, @misc_vars.bounds_var())]), matan_gt0())
        @lib.itlist(@misc_functions.my_prove_hyp, @list.List([x_th, lo_gt0, th1]), th0_1)
      }
    }
  })
}

///|
let float_interval_matan_c : @lib.Cell[(Int64) -> ((@kernel.Thm) -> @kernel.Thm raise) raise] = @lib.Cell::new("float_interval_matan")

///|
/// `float_interval_matan`
pub fn float_interval_matan(x : Int64) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
  (float_interval_matan_c.get())(x)
}

///|
/// float_interval_dmatan
fn step_20() -> Unit raise {
  let e_var_real = @term_syntax.parse_term("(e : Real)")
  let u_var_real = @term_syntax.parse_term("(u : Real)")
  let u2_var_real = @term_syntax.parse_term("(u2 : Real)")
  let r1_var_real = @term_syntax.parse_term("(r1 : Real)")
  let r2_var_real = @term_syntax.parse_term("(r2 : Real)")
  float_interval_dmatan_c.set(fn(x230 : Int64) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
    let pp = x230
    fn(x231 : @kernel.Thm) -> @kernel.Thm raise {
      let x_th = x231
      let (x_tm, bounds) = @interval_arith.dest_interval_arith(@kernel.concl(x_th))
      let (ltm, hi_tm) = @kernel.dest_comb(bounds)
      let lo_tm = @kernel.rand(ltm)
      let (flag, _) = @arith_float.float_prove_le(lo_tm, float_1e8())
      if flag {
        let u_eq = @more_float.float_iabs(bounds)
        let u_tm = @kernel.rand(@kernel.concl(u_eq))
        let (flag_1, u_le_09) = @arith_float.float_prove_le_interval(u_tm)(interval_09())
        if !flag_1 {
          raise Failure("float_interval_dmatan: the argument is out of range")
        } else {
          let op_star : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = @arith_float.float_interval_mul(pp)
          let op_slash : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = fn(x234 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
            fn(x235 : @kernel.Thm) -> @kernel.Thm raise {
              ((x232 : @kernel.Thm, x233 : @kernel.Thm) => @arith_float.float_interval_div(pp, x232, x233))(x234, x235)
            }
          }
          let op_minus : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = fn(x238 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
            fn(x239 : @kernel.Thm) -> @kernel.Thm raise {
              ((x236 : @kernel.Thm, x237 : @kernel.Thm) => @arith_float.float_interval_sub(pp, x236, x237))(x238, x239)
            }
          }
          let t241 = op_slash(one_interval())(three_interval())
          let t240 = op_slash(x_th)(five_interval())
          let s_th = op_minus(op_star(@more_float.two_interval())(t240))(t241)
          let (a_tm, b_tm) = @pair.dest_pair(@kernel.rand(@kernel.concl(s_th)))
          let uu_le_u2 = @arith_float.float_mul_hi_v1(pp)(u_tm)(u_tm)
          let u2_tm = @kernel.rand(@kernel.concl(uu_le_u2))
          let r1_le_1u = @arith_float.float_sub_lo_v1(pp)(one_float())(u_tm)
          let r1_tm = @kernel.rand(@kernel.rator(@kernel.concl(r1_le_1u)))
          let r2_le_2r1 = @arith_float.float_mul_lo_v1(pp)(two_float())(r1_tm)
          let r2_tm = @kernel.rand(@kernel.rator(@kernel.concl(r2_le_2r1)))
          let u2r2_le_e = @arith_float.float_div_hi_v1(pp)(u2_tm)(r2_tm)
          let e_tm = @kernel.rand(@kernel.concl(u2r2_le_e))
          let low_le = @arith_float.float_sub_lo_v1(pp)(a_tm)(e_tm)
          let high_ge = @arith_float.float_add_hi_v1(pp)(b_tm)(e_tm)
          let low_tm = @kernel.rand(@kernel.rator(@kernel.concl(low_le)))
          let high_tm = @kernel.rand(@kernel.concl(high_ge))
          let r2_gt0 = @arith_float.float_gt0_v1(r2_tm)
          let th0 = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (lo_tm, @misc_vars.lo_var_real()), (hi_tm, @misc_vars.hi_var_real()), (a_tm, @misc_vars.a_var_real()), (b_tm, @misc_vars.b_var_real()), (e_tm, e_var_real), (u_tm, u_var_real), (u2_tm, u2_var_real), (r1_tm, r1_var_real), (r2_tm, r2_var_real), (low_tm, @misc_vars.low_var_real()), (high_tm, @misc_vars.high_var_real())]), dmatan_abs1())
          @lib.itlist(@misc_functions.my_prove_hyp, @list.List([x_th, s_th, u_eq, u_le_09, uu_le_u2, r1_le_1u, r2_le_2r1, u2r2_le_e, low_le, high_ge, r2_gt0]), th0)
        }
      } else {
        let lo_gt0 = @arith_float.float_gt0_v1(lo_tm)
        let r = @arith_float.float_interval_sqrt_v1(pp, x_th)
        let op_star_1 : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = @arith_float.float_interval_mul(pp)
        let op_slash_1 : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = fn(x244 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
          fn(x245 : @kernel.Thm) -> @kernel.Thm raise {
            ((x242 : @kernel.Thm, x243 : @kernel.Thm) => @arith_float.float_interval_div(pp, x242, x243))(x244, x245)
          }
        }
        let op_plus : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = fn(x248 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
          fn(x249 : @kernel.Thm) -> @kernel.Thm raise {
            ((x246 : @kernel.Thm, x247 : @kernel.Thm) => @arith_float.float_interval_add(pp, x246, x247))(x248, x249)
          }
        }
        let op_minus_1 : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = fn(x252 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
          fn(x253 : @kernel.Thm) -> @kernel.Thm raise {
            ((x250 : @kernel.Thm, x251 : @kernel.Thm) => @arith_float.float_interval_sub(pp, x250, x251))(x252, x253)
          }
        }
        let atn : (@kernel.Thm) -> @kernel.Thm raise = (x254 : @kernel.Thm) => @atn_eval.float_interval_atn(pp, x254)
        let inv : (@kernel.Thm) -> @kernel.Thm raise = @more_float.float_interval_inv(pp)
        let two_x = op_star_1(@more_float.two_interval())(x_th)
        let t256 = op_star_1(two_x)(r)
        let t257 = op_slash_1(atn(r))(t256)
        let t255 = op_plus(x_th)(one_interval())
        let th1 = op_minus_1(inv(op_star_1(two_x)(t255)))(t257)
        let bounds_tm = @kernel.rand(@kernel.concl(th1))
        let th0_1 = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (lo_tm, @misc_vars.lo_var_real()), (hi_tm, @misc_vars.hi_var_real()), (bounds_tm, @misc_vars.bounds_var())]), dmatan_gt0())
        @lib.itlist(@misc_functions.my_prove_hyp, @list.List([x_th, lo_gt0, th1]), th0_1)
      }
    }
  })
}

///|
let float_interval_dmatan_c : @lib.Cell[(Int64) -> ((@kernel.Thm) -> @kernel.Thm raise) raise] = @lib.Cell::new("float_interval_dmatan")

///|
/// `float_interval_dmatan`
pub fn float_interval_dmatan(x : Int64) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
  (float_interval_dmatan_c.get())(x)
}

///|
/// array_065
fn step_21() -> Unit raise {
  let t258 = @term_syntax.parse_term("DECIMAL(65, 100)")
  let interval = mk_float_interval_decimal(20L)(t258)
  array_065_c.set(@lib.array_init(20L, fn(x259 : Int64) -> @kernel.Thm raise {
    let i = x259
    @arith_float.float_interval_round(i, interval)
  }))
}

///|
let array_065_c : @lib.Cell[FixedArray[@kernel.Thm]] = @lib.Cell::new("array_065")

///|
/// `array_065` (not in the signature of its module)
pub fn array_065() -> FixedArray[@kernel.Thm] {
  array_065_c.get()
}

///|
/// `float_interval_ddmatan`
pub fn float_interval_ddmatan(x260 : Int64, x261 : @kernel.Thm) -> @kernel.Thm raise {
  let pp = x260
  let x_th = x261
  let (x_tm, bounds) = @interval_arith.dest_interval_arith(@kernel.concl(x_th))
  let (ltm, hi_tm) = @kernel.dest_comb(bounds)
  let lo_tm = @kernel.rand(ltm)
  let (flag, lo_ge) = @arith_float.float_prove_ge_interval(lo_tm)(interval_neg_02())
  if !flag {
    raise Failure("float_interval_ddmatan: the argument is out of range")
  } else {
    let int065 = @lib.array_get(array_065(), @lib.int64_to_int(pp))
    let (a_tm, b_tm) = @pair.dest_pair(@kernel.rand(@kernel.concl(int065)))
    let b2_eq = @more_float.float_neg(b_tm)
    let b2_tm = @kernel.rand(@kernel.rator(@kernel.concl(b2_eq)))
    let th0 = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (lo_tm, @misc_vars.lo_var_real()), (hi_tm, @misc_vars.hi_var_real()), (a_tm, @misc_vars.a_var_real()), (b_tm, @misc_vars.b_var_real()), (b2_tm, @misc_vars.b2_var_real())]), ddmatan_ge_neg02())
    @lib.itlist(@misc_functions.my_prove_hyp, @list.List([x_th, lo_ge, int065, b2_eq]), th0)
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
  step_14()
  step_15()
  step_16()
  step_17()
  step_18()
  step_19()
  step_20()
  step_21()
}
