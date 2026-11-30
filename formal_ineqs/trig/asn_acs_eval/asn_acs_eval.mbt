// Translated from upstream Formal_ineqs/trig/asn_acs_eval.hl; edit this file directly.

///|
/// Formal_ineqs/trig/asn_acs_eval.hl:40
fn step_1() -> Unit raise {
  @realax.prioritize_real(())
}

///|
/// neg_one_float
fn step_2() -> Unit raise {
  neg_one_float_c.set(@equal.lhand(@kernel.concl(@more_float.float_neg(@more_float.one_float()))))
}

///|
let neg_one_float_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("neg_one_float")

///|
/// `neg_one_float` (not in the signature of its module)
pub fn neg_one_float() -> @kernel.Term {
  neg_one_float_c.get()
}

///|
/// float_neg1_eq
fn step_3() -> Unit raise {
  float_neg1_eq_c.set(@arith_float.float_to_num_conv(neg_one_float()))
}

///|
let float_neg1_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("float_neg1_eq")

///|
/// `float_neg1_eq` (not in the signature of its module)
pub fn float_neg1_eq() -> @kernel.Thm {
  float_neg1_eq_c.get()
}

///|
/// th_rule
fn step_4() -> Unit raise {
  let t3 = @equal.gsym(float_neg1_eq())
  let t4 = @equal.gsym(@more_float.float1_eq())
  let t5 = @simp.pure_rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp()), t4, t3]))
  let t1 = @simp.pure_rewrite_rule(@list.List([@poly.real_zero()]))
  th_rule_c.set(fn(x7 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x6 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x2 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.undisch_all(t1(x2))
      })(t5(x6))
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
/// asn_pos_hi_th
fn step_5() -> Unit raise {
  let t40 = @tactics.match_mp_tac(@real.sqrt_mono_le())
  let t39 = @simp.asm_rewrite_tac(@list.List([]))
  let t38 = @tactics.exists_tac(@term_syntax.parse_term("sqrt((c : Real))"))
  let t37 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t36 = @simp.asm_rewrite_tac(@list.List([]))
  let t35 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t34 = @simp.asm_rewrite_tac(@list.List([]))
  let t33 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t32 = @simp.asm_rewrite_tac(@list.List([@realax.real_div()]))
  let t31 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real) / (r : Real)"))
  let t30 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t29 = @simp.asm_rewrite_tac(@list.List([@transcendentals.atn_mono_le_eq()]))
  let t28 = @tactics.exists_tac(@term_syntax.parse_term("atn((t : Real))"))
  let t27 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t26 = @simp.asm_simp_tac(@list.List([@transcendentals.asn_atn()]))
  let t24 = @list.List([@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@real.sqrt_lt_0())])), @int.asm_arith_tac), @tactics.all_tac])
  let t23 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (c : Real)"), fn(x20 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s21 = @tactics.mp_tac(x20)
    fn(x22 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s21(x22)
    }
  })
  let t19 = @simp.asm_rewrite_tac(@list.List([]))
  let t18 = @tactics.exists_tac(@term_syntax.parse_term("(b : Real)"))
  let t17 = @tactics.match_mp_tac(@realarith.real_let_trans())
  let t16 = @simp.rewrite_tac(@list.List([@real.real_lt_square_abs(), @calc_rat.real_arith(@term_syntax.parse_term("pow(real_of_num(1), 2) == real_of_num(1)"))]))
  let t25 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-real_of_num(1) < (x : Real) && x < real_of_num(1)) == (abs(x) < abs(real_of_num(1)))"))])), t16), t17), t18), t19), t23), t24), @int.asm_arith_tac), @tactics.all_tac])
  let t15 = @tactics.subgoal_then(@term_syntax.parse_term("-real_of_num(1) < (x : Real) && x < real_of_num(1)"), fn(x12 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s13 = @tactics.assume_tac(x12)
    fn(x14 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s13(x14)
    }
  })
  let t11 = @simp.abbrev_tac(@term_syntax.parse_term("(x : Real) == float_num(false, (n : Num), (e : Num))"))
  let t9 = @term_syntax.parse_term("(e : Num)")
  let t10 = @tactics.assume_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num)"), t9]), @float_theory.float_f_pos()))
  let t41 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@poly.real_zero()])), @tactics.strip_tac), t10), t11), t15), t25), t26), t27), t28), t29), t30), t31), t32), t33), t34), t35), t36), t37), t38), t39), t40), @int.asm_arith_tac)
  let t42 = (@term_syntax.parse_term("pow(float_num(false, (n : Num), (e : Num)), 2) <= (b : Real) && (c : Real) <= real_of_num(1) - b && (r : Real) <= sqrt(c) && (real_zero < r) == true && float_num(false, n, e) / r <= (t : Real) && atn(t) <= (hi : Real) → asn(float_num(false, n, e)) <= hi"), t41)
  asn_pos_hi_th_c.set(th_rule((fn(x8 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x8.0, x8.1)
  })(t42)))
}

///|
let asn_pos_hi_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("asn_pos_hi_th")

///|
/// `asn_pos_hi_th` (not in the signature of its module)
pub fn asn_pos_hi_th() -> @kernel.Thm {
  asn_pos_hi_th_c.get()
}

///|
/// asn_pos_lo_th
fn step_6() -> Unit raise {
  let t66 = @tactics.match_mp_tac(@real.sqrt_mono_le())
  let t65 = @simp.asm_rewrite_tac(@list.List([]))
  let t64 = @tactics.exists_tac(@term_syntax.parse_term("sqrt((c : Real))"))
  let t63 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t62 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < real_of_num(1) - (a : Real)) == (a < real_of_num(1))")), @misc.abs_square_lt_1()])), @int.asm_arith_tac), @tactics.all_tac])
  let t61 = @simp.asm_rewrite_tac(@list.List([@real.sqrt_lt_0()]))
  let t60 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t59 = @simp.asm_rewrite_tac(@list.List([]))
  let t58 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t57 = @simp.asm_rewrite_tac(@list.List([@realax.real_div()]))
  let t56 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real) / (r : Real)"))
  let t55 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t54 = @simp.asm_rewrite_tac(@list.List([@transcendentals.atn_mono_le_eq()]))
  let t53 = @tactics.exists_tac(@term_syntax.parse_term("atn((t : Real))"))
  let t52 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t51 = @simp.asm_simp_tac(@list.List([@transcendentals.asn_atn(), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && x < real_of_num(1) → -real_of_num(1) < x && x < real_of_num(1)"))]))
  let t50 = @tactics.subgoal_then(@term_syntax.parse_term("-real_of_num(1) < (x : Real) && x < real_of_num(1)"), fn(x47 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s48 = @tactics.assume_tac(x47)
    fn(x49 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s48(x49)
    }
  })
  let t46 = @simp.abbrev_tac(@term_syntax.parse_term("(x : Real) == float_num(false, (n : Num), (e : Num))"))
  let t44 = @term_syntax.parse_term("(e : Num)")
  let t45 = @tactics.assume_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num)"), t44]), @float_theory.float_f_pos()))
  let t67 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([])), @tactics.strip_tac), t45), t46), t50), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t51), t52), t53), t54), t55), t56), t57), t58), t59), t60), t61), @tactics.conj_tac), t62), t63), t64), t65), t66), @int.asm_arith_tac)
  let t68 = (@term_syntax.parse_term("(b : Real) <= pow(float_num(false, (n : Num), (e : Num)), 2) && real_of_num(1) - b <= (c : Real) && sqrt(c) <= (r : Real) && (float_num(false, n, e) < real_of_num(1)) == true && (t : Real) <= float_num(false, n, e) / r && (lo : Real) <= atn(t) → lo <= asn(float_num(false, n, e))"), t67)
  asn_pos_lo_th_c.set(th_rule((fn(x43 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x43.0, x43.1)
  })(t68)))
}

///|
let asn_pos_lo_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("asn_pos_lo_th")

///|
/// `asn_pos_lo_th` (not in the signature of its module)
pub fn asn_pos_lo_th() -> @kernel.Thm {
  asn_pos_lo_th_c.get()
}

///|
/// asn_neg_hi_th
fn step_7() -> Unit raise {
  let t89 = @tactics.match_mp_tac(@real.sqrt_mono_le())
  let t88 = @simp.asm_rewrite_tac(@list.List([]))
  let t87 = @tactics.exists_tac(@term_syntax.parse_term("sqrt((c : Real))"))
  let t86 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t85 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < real_of_num(1) - (a : Real)) == (a < real_of_num(1))")), @misc.abs_square_lt_1()])), @int.asm_arith_tac), @tactics.all_tac])
  let t84 = @simp.asm_rewrite_tac(@list.List([@real.sqrt_lt_0()]))
  let t83 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t82 = @simp.asm_rewrite_tac(@list.List([]))
  let t81 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t80 = @simp.rewrite_tac(@list.List([@calc_int.real_mul_lneg(), @calc_int.real_le_neg2(), @calc_int.real_pow_neg(), @int.arith_rule(@term_syntax.parse_term("EVEN(2)"))]))
  let t79 = @simp.asm_rewrite_tac(@list.List([@realax.real_div()]))
  let t78 = @tactics.exists_tac(@term_syntax.parse_term("-(x : Real) / (r : Real)"))
  let t77 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t76 = @simp.asm_rewrite_tac(@list.List([@transcendentals.atn_mono_le_eq()]))
  let t75 = @tactics.exists_tac(@term_syntax.parse_term("atn((t : Real))"))
  let t74 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t73 = @simp.asm_simp_tac(@list.List([@transcendentals.asn_atn(), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && -real_of_num(1) < -x → -real_of_num(1) < -x && -x < real_of_num(1)"))]))
  let t72 = @simp.abbrev_tac(@term_syntax.parse_term("(x : Real) == float_num(false, (n : Num), (e : Num))"))
  let t70 = @term_syntax.parse_term("(e : Num)")
  let t71 = @tactics.assume_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num)"), t70]), @float_theory.float_f_pos()))
  let t90 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith(), @float_theory.float_neg_t(), @calc_int.real_pow_neg(), @int.arith_rule(@term_syntax.parse_term("EVEN(2)"))])), @tactics.strip_tac), t71), t72), t73), t74), t75), t76), t77), t78), t79), t80), t81), t82), t83), t84), @tactics.conj_tac), t85), t86), t87), t88), t89), @int.asm_arith_tac)
  let t91 = (@term_syntax.parse_term("(b : Real) <= pow(float_num(true, (n : Num), (e : Num)), 2) && real_of_num(1) - b <= (c : Real) && sqrt(c) <= (r : Real) && (-real_of_num(1) < float_num(true, n, e)) == true && float_num(true, n, e) / r <= (t : Real) && atn(t) <= (hi : Real) → asn(float_num(true, n, e)) <= hi"), t90)
  asn_neg_hi_th_c.set(th_rule((fn(x69 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x69.0, x69.1)
  })(t91)))
}

///|
let asn_neg_hi_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("asn_neg_hi_th")

///|
/// `asn_neg_hi_th` (not in the signature of its module)
pub fn asn_neg_hi_th() -> @kernel.Thm {
  asn_neg_hi_th_c.get()
}

///|
/// asn_neg_lo_th
fn step_8() -> Unit raise {
  let t125 = @tactics.match_mp_tac(@real.sqrt_mono_le())
  let t124 = @simp.asm_rewrite_tac(@list.List([]))
  let t123 = @tactics.exists_tac(@term_syntax.parse_term("sqrt((c : Real))"))
  let t122 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t121 = @simp.asm_rewrite_tac(@list.List([]))
  let t120 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t119 = @simp.asm_rewrite_tac(@list.List([]))
  let t118 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t117 = @simp.rewrite_tac(@list.List([@calc_int.real_mul_lneg(), @calc_int.real_le_neg2(), @calc_int.real_pow_neg(), @int.arith_rule(@term_syntax.parse_term("EVEN(2)"))]))
  let t116 = @simp.asm_rewrite_tac(@list.List([@realax.real_div()]))
  let t115 = @tactics.exists_tac(@term_syntax.parse_term("-(x : Real) / (r : Real)"))
  let t114 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t113 = @simp.asm_rewrite_tac(@list.List([@transcendentals.atn_mono_le_eq()]))
  let t112 = @tactics.exists_tac(@term_syntax.parse_term("atn((t : Real))"))
  let t111 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t110 = @simp.asm_simp_tac(@list.List([@transcendentals.asn_atn()]))
  let t108 = @list.List([@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@real.sqrt_lt_0())])), @int.asm_arith_tac), @tactics.all_tac])
  let t107 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (c : Real)"), fn(x104 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s105 = @tactics.mp_tac(x104)
    fn(x106 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s105(x106)
    }
  })
  let t103 = @simp.asm_rewrite_tac(@list.List([]))
  let t102 = @tactics.exists_tac(@term_syntax.parse_term("(b : Real)"))
  let t101 = @tactics.match_mp_tac(@realarith.real_let_trans())
  let t100 = @simp.rewrite_tac(@list.List([@real.real_lt_square_abs(), @calc_rat.real_arith(@term_syntax.parse_term("pow(real_of_num(1), 2) == real_of_num(1)"))]))
  let t109 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-real_of_num(1) < -(x : Real) && -x < real_of_num(1)) == (abs(x) < abs(real_of_num(1)))"))])), t100), t101), t102), t103), t107), t108), @int.asm_arith_tac), @tactics.all_tac])
  let t99 = @tactics.subgoal_then(@term_syntax.parse_term("-real_of_num(1) < -(x : Real) && -x < real_of_num(1)"), fn(x96 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s97 = @tactics.assume_tac(x96)
    fn(x98 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s97(x98)
    }
  })
  let t95 = @simp.abbrev_tac(@term_syntax.parse_term("(x : Real) == float_num(false, (n : Num), (e : Num))"))
  let t93 = @term_syntax.parse_term("(e : Num)")
  let t94 = @tactics.assume_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num)"), t93]), @float_theory.float_f_pos()))
  let t126 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@poly.real_zero(), @float_theory.float_neg_t(), @calc_int.real_pow_neg(), @int.arith_rule(@term_syntax.parse_term("EVEN(2)"))])), @tactics.strip_tac), t94), t95), t99), t109), t110), t111), t112), t113), t114), t115), t116), t117), t118), t119), t120), t121), t122), t123), t124), t125), @int.asm_arith_tac)
  let t127 = (@term_syntax.parse_term("pow(float_num(true, (n : Num), (e : Num)), 2) <= (b : Real) && (c : Real) <= real_of_num(1) - b && (r : Real) <= sqrt(c) && (real_zero < r) == true && (t : Real) <= float_num(true, n, e) / r && (lo : Real) <= atn(t) → lo <= asn(float_num(true, n, e))"), t126)
  asn_neg_lo_th_c.set(th_rule((fn(x92 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x92.0, x92.1)
  })(t127)))
}

///|
let asn_neg_lo_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("asn_neg_lo_th")

///|
/// `asn_neg_lo_th` (not in the signature of its module)
pub fn asn_neg_lo_th() -> @kernel.Thm {
  asn_neg_lo_th_c.get()
}

///|
/// acs_hi_th
fn step_9() -> Unit raise {
  let t129 = @simp.asm_simp_tac(@list.List([@transcendentals.acs_asn()]))
  let t130 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), @tactics.strip_tac), t129), @int.asm_arith_tac)
  let t131 = (@term_syntax.parse_term("((x : Real) <= real_of_num(1)) == true && (-real_of_num(1) <= x) == true && interval_arith(pi / real_of_num(2), ((a : Real), (b : Real))) && (c : Real) <= asn(x) && b - c <= (hi : Real) → acs(x) <= hi"), t130)
  acs_hi_th_c.set(th_rule((fn(x128 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x128.0, x128.1)
  })(t131)))
}

///|
let acs_hi_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("acs_hi_th")

///|
/// `acs_hi_th` (not in the signature of its module)
pub fn acs_hi_th() -> @kernel.Thm {
  acs_hi_th_c.get()
}

///|
/// acs_lo_th
fn step_10() -> Unit raise {
  let t133 = @simp.asm_simp_tac(@list.List([@transcendentals.acs_asn()]))
  let t134 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), @tactics.strip_tac), t133), @int.asm_arith_tac)
  let t135 = (@term_syntax.parse_term("((x : Real) <= real_of_num(1)) == true && (-real_of_num(1) <= x) == true && interval_arith(pi / real_of_num(2), ((a : Real), (b : Real))) && asn(x) <= (c : Real) && (lo : Real) <= a - c → lo <= acs(x)"), t134)
  acs_lo_th_c.set(th_rule((fn(x132 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x132.0, x132.1)
  })(t135)))
}

///|
let acs_lo_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("acs_lo_th")

///|
/// `acs_lo_th` (not in the signature of its module)
pub fn acs_lo_th() -> @kernel.Thm {
  acs_lo_th_c.get()
}

///|
/// asn_interval
fn step_11() -> Unit raise {
  let t142 = @tactics.match_mp_tac(@transcendentals.asn_mono_le())
  let t141 = @simp.asm_rewrite_tac(@list.List([]))
  let t140 = @tactics.exists_tac(@term_syntax.parse_term("asn((b : Real))"))
  let t143 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t140), t141), t142), @int.asm_arith_tac)
  let t139 = @tactics.match_mp_tac(@transcendentals.asn_mono_le())
  let t138 = @simp.asm_rewrite_tac(@list.List([]))
  let t137 = @tactics.exists_tac(@term_syntax.parse_term("asn((a : Real))"))
  let t144 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t137), t138), t139), @int.asm_arith_tac), t143])
  let t145 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), @tactics.strip_tac), @tactics.conj_tac), t144)
  let t146 = (@term_syntax.parse_term("interval_arith((x : Real), ((a : Real), (b : Real))) && (-real_of_num(1) <= a) == true && (b <= real_of_num(1)) == true && (lo : Real) <= asn(a) && asn(b) <= (hi : Real) → interval_arith(asn(x), (lo, hi))"), t145)
  asn_interval_c.set(th_rule((fn(x136 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x136.0, x136.1)
  })(t146)))
}

///|
let asn_interval_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("asn_interval")

///|
/// `asn_interval` (not in the signature of its module)
pub fn asn_interval() -> @kernel.Thm {
  asn_interval_c.get()
}

///|
/// acs_interval
fn step_12() -> Unit raise {
  let t153 = @tactics.match_mp_tac(@transcendentals.acs_mono_le())
  let t152 = @simp.asm_rewrite_tac(@list.List([]))
  let t151 = @tactics.exists_tac(@term_syntax.parse_term("acs((a : Real))"))
  let t154 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t151), t152), t153), @int.asm_arith_tac)
  let t150 = @tactics.match_mp_tac(@transcendentals.acs_mono_le())
  let t149 = @simp.asm_rewrite_tac(@list.List([]))
  let t148 = @tactics.exists_tac(@term_syntax.parse_term("acs((b : Real))"))
  let t155 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t148), t149), t150), @int.asm_arith_tac), t154])
  let t156 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), @tactics.strip_tac), @tactics.conj_tac), t155)
  let t157 = (@term_syntax.parse_term("interval_arith((x : Real), ((a : Real), (b : Real))) && (-real_of_num(1) <= a) == true && (b <= real_of_num(1)) == true && (lo : Real) <= acs(b) && acs(a) <= (hi : Real) → interval_arith(acs(x), (lo, hi))"), t156)
  acs_interval_c.set(th_rule((fn(x147 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x147.0, x147.1)
  })(t157)))
}

///|
let acs_interval_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("acs_interval")

///|
/// `acs_interval` (not in the signature of its module)
pub fn acs_interval() -> @kernel.Thm {
  acs_interval_c.get()
}

///|
/// acs_interval2
fn step_13() -> Unit raise {
  let t181 = @simp.asm_rewrite_tac(@list.List([]))
  let t180 = @tactics.match_mp_tac(@transcendentals.asn_mono_le())
  let t179 = @simp.asm_rewrite_tac(@list.List([]))
  let t178 = @tactics.exists_tac(@term_syntax.parse_term("asn((a : Real))"))
  let t177 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t176 = @simp.asm_rewrite_tac(@list.List([@calc_int.real_le_neg2()]))
  let t175 = @tactics.match_mp_tac(@real.real_le_add2())
  let t174 = @simp.asm_rewrite_tac(@list.List([@realax.real_sub()]))
  let t173 = @tactics.exists_tac(@term_syntax.parse_term("(high : Real) - (r : Real)"))
  let t182 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t173), t174), t175), t176), t177), t178), t179), t180), t181)
  let t172 = @simp.asm_rewrite_tac(@list.List([]))
  let t171 = @tactics.match_mp_tac(@transcendentals.asn_mono_le())
  let t170 = @simp.asm_rewrite_tac(@list.List([]))
  let t169 = @tactics.exists_tac(@term_syntax.parse_term("asn((b : Real))"))
  let t168 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t167 = @simp.asm_rewrite_tac(@list.List([@calc_int.real_le_neg2()]))
  let t166 = @tactics.match_mp_tac(@real.real_le_add2())
  let t165 = @simp.asm_rewrite_tac(@list.List([@realax.real_sub()]))
  let t164 = @tactics.exists_tac(@term_syntax.parse_term("(low : Real) - (t : Real)"))
  let t183 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t164), t165), t166), t167), t168), t169), t170), t171), t172), t182])
  let t163 = @simp.asm_simp_tac(@list.List([@transcendentals.acs_asn()]))
  let t162 = @tactics.subgoal_then(@term_syntax.parse_term("-real_of_num(1) <= (x : Real) && x <= real_of_num(1)"), fn(x159 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s160 = @tactics.assume_tac(x159)
    fn(x161 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s160(x161)
    }
  })
  let t184 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), @tactics.strip_tac), t162), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t163), @tactics.conj_tac), t183)
  let t185 = (@term_syntax.parse_term("interval_arith((x : Real), ((a : Real), (b : Real))) && (-real_of_num(1) <= a) == true && (b <= real_of_num(1)) == true && interval_arith(pi / real_of_num(2), ((low : Real), (high : Real))) && asn(b) <= (t : Real) && (lo : Real) <= low - t && (r : Real) <= asn(a) && high - r <= (hi : Real) → interval_arith(acs(x), (lo, hi))"), t184)
  acs_interval2_c.set(th_rule((fn(x158 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x158.0, x158.1)
  })(t185)))
}

///|
let acs_interval2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("acs_interval2")

///|
/// `acs_interval2` (not in the signature of its module)
pub fn acs_interval2() -> @kernel.Thm {
  acs_interval2_c.get()
}

///|
/// `float_asn_hi`
pub fn float_asn_hi(x186 : Int64, x187 : @kernel.Term) -> @kernel.Thm raise {
  let pp = x186
  let x_tm = x187
  let (s, n_tm, e_tm) = @arith_float.dest_float(x_tm)
  if (s == "F") {
    let x_pow2 = @float_pow.float_pow_hi(pp, 2L, x_tm)
    let b_tm = @kernel.rand(@kernel.concl(x_pow2))
    let b1 = @arith_float.float_sub_lo_v1(pp)(@more_float.one_float())(b_tm)
    let c_tm = @equal.lhand(@kernel.concl(b1))
    let sqrt_c = @arith_float.float_sqrt_lo_v1(pp)(c_tm)
    let r_tm = @equal.lhand(@kernel.concl(sqrt_c))
    let x_div_r = @arith_float.float_div_hi_v1(pp)(x_tm)(r_tm)
    let t_tm = @kernel.rand(@kernel.concl(x_div_r))
    let atn_t = @atn_eval.float_atn_hi(pp, t_tm)
    let hi_tm = @kernel.rand(@kernel.concl(atn_t))
    let cmp = @arith_float.float_gt0_v1(r_tm)
    if (@kernel.dest_const(@kernel.rand(@kernel.concl(cmp))).0 == "F") {
      raise Failure(("float_asn_hi: r <= 0: " + @printer.string_of_term(x_tm)))
    } else {
      let th0 = @kernel.inst_rule(@list.List([(n_tm, @misc_vars.n_var_num()), (e_tm, @misc_vars.e_var_num()), (hi_tm, @misc_vars.hi_var_real()), (b_tm, @misc_vars.b_var_real()), (c_tm, @misc_vars.c_var_real()), (r_tm, @misc_vars.r_var_real()), (t_tm, @misc_vars.t_var_real())]), asn_pos_hi_th())
      @lib.itlist(@misc_functions.my_prove_hyp, @list.List([x_pow2, b1, sqrt_c, x_div_r, atn_t, cmp]), th0)
    }
  } else {
    let x_pow2_1 = @float_pow.float_pow_lo(pp, 2L, x_tm)
    let b_tm_1 = @equal.lhand(@kernel.concl(x_pow2_1))
    let b1_1 = @arith_float.float_sub_hi_v1(pp)(@more_float.one_float())(b_tm_1)
    let c_tm_1 = @kernel.rand(@kernel.concl(b1_1))
    let sqrt_c_1 = @arith_float.float_sqrt_hi_v1(pp)(c_tm_1)
    let r_tm_1 = @kernel.rand(@kernel.concl(sqrt_c_1))
    let x_div_r_1 = @arith_float.float_div_hi_v1(pp)(x_tm)(r_tm_1)
    let t_tm_1 = @kernel.rand(@kernel.concl(x_div_r_1))
    let atn_t_1 = @atn_eval.float_atn_hi(pp, t_tm_1)
    let hi_tm_1 = @kernel.rand(@kernel.concl(atn_t_1))
    let cmp_1 = @arith_float.float_lt_v1(neg_one_float())(x_tm)
    if (@kernel.dest_const(@kernel.rand(@kernel.concl(cmp_1))).0 == "F") {
      raise Failure(("float_asn_hi: x <= -1: " + @printer.string_of_term(x_tm)))
    } else {
      let th0_1 = @kernel.inst_rule(@list.List([(n_tm, @misc_vars.n_var_num()), (e_tm, @misc_vars.e_var_num()), (hi_tm_1, @misc_vars.hi_var_real()), (b_tm_1, @misc_vars.b_var_real()), (c_tm_1, @misc_vars.c_var_real()), (r_tm_1, @misc_vars.r_var_real()), (t_tm_1, @misc_vars.t_var_real())]), asn_neg_hi_th())
      @lib.itlist(@misc_functions.my_prove_hyp, @list.List([x_pow2_1, b1_1, sqrt_c_1, x_div_r_1, atn_t_1, cmp_1]), th0_1)
    }
  }
}

///|
/// `float_asn_lo`
pub fn float_asn_lo(x188 : Int64, x189 : @kernel.Term) -> @kernel.Thm raise {
  let pp = x188
  let x_tm = x189
  let (s, n_tm, e_tm) = @arith_float.dest_float(x_tm)
  if (s == "T") {
    let x_pow2 = @float_pow.float_pow_hi(pp, 2L, x_tm)
    let b_tm = @kernel.rand(@kernel.concl(x_pow2))
    let b1 = @arith_float.float_sub_lo_v1(pp)(@more_float.one_float())(b_tm)
    let c_tm = @equal.lhand(@kernel.concl(b1))
    let sqrt_c = @arith_float.float_sqrt_lo_v1(pp)(c_tm)
    let r_tm = @equal.lhand(@kernel.concl(sqrt_c))
    let x_div_r = @arith_float.float_div_lo_v1(pp)(x_tm)(r_tm)
    let t_tm = @equal.lhand(@kernel.concl(x_div_r))
    let atn_t = @atn_eval.float_atn_lo(pp, t_tm)
    let lo_tm = @equal.lhand(@kernel.concl(atn_t))
    let cmp = @arith_float.float_gt0_v1(r_tm)
    if (@kernel.dest_const(@kernel.rand(@kernel.concl(cmp))).0 == "F") {
      raise Failure(("float_asn_lo: r <= 0: " + @printer.string_of_term(x_tm)))
    } else {
      let th0 = @kernel.inst_rule(@list.List([(n_tm, @misc_vars.n_var_num()), (e_tm, @misc_vars.e_var_num()), (lo_tm, @misc_vars.lo_var_real()), (b_tm, @misc_vars.b_var_real()), (c_tm, @misc_vars.c_var_real()), (r_tm, @misc_vars.r_var_real()), (t_tm, @misc_vars.t_var_real())]), asn_neg_lo_th())
      @lib.itlist(@misc_functions.my_prove_hyp, @list.List([x_pow2, b1, sqrt_c, x_div_r, atn_t, cmp]), th0)
    }
  } else {
    let x_pow2_1 = @float_pow.float_pow_lo(pp, 2L, x_tm)
    let b_tm_1 = @equal.lhand(@kernel.concl(x_pow2_1))
    let b1_1 = @arith_float.float_sub_hi_v1(pp)(@more_float.one_float())(b_tm_1)
    let c_tm_1 = @kernel.rand(@kernel.concl(b1_1))
    let sqrt_c_1 = @arith_float.float_sqrt_hi_v1(pp)(c_tm_1)
    let r_tm_1 = @kernel.rand(@kernel.concl(sqrt_c_1))
    let x_div_r_1 = @arith_float.float_div_lo_v1(pp)(x_tm)(r_tm_1)
    let t_tm_1 = @equal.lhand(@kernel.concl(x_div_r_1))
    let atn_t_1 = @atn_eval.float_atn_lo(pp, t_tm_1)
    let lo_tm_1 = @equal.lhand(@kernel.concl(atn_t_1))
    let cmp_1 = @arith_float.float_lt_v1(x_tm)(@more_float.one_float())
    if (@kernel.dest_const(@kernel.rand(@kernel.concl(cmp_1))).0 == "F") {
      raise Failure(("float_asn_hi: 1 <= x: " + @printer.string_of_term(x_tm)))
    } else {
      let th0_1 = @kernel.inst_rule(@list.List([(n_tm, @misc_vars.n_var_num()), (e_tm, @misc_vars.e_var_num()), (lo_tm_1, @misc_vars.lo_var_real()), (b_tm_1, @misc_vars.b_var_real()), (c_tm_1, @misc_vars.c_var_real()), (r_tm_1, @misc_vars.r_var_real()), (t_tm_1, @misc_vars.t_var_real())]), asn_pos_lo_th())
      @lib.itlist(@misc_functions.my_prove_hyp, @list.List([x_pow2_1, b1_1, sqrt_c_1, x_div_r_1, atn_t_1, cmp_1]), th0_1)
    }
  }
}

///|
/// `float_acs_hi`
pub fn float_acs_hi(x190 : Int64, x191 : @kernel.Term) -> @kernel.Thm raise {
  let pp = x190
  let x_tm = x191
  let (flag1, cmp1) = @arith_float.float_prove_le(x_tm, @more_float.one_float())
  let (flag2, cmp2) = @arith_float.float_prove_le(neg_one_float(), x_tm)
  if (flag1 && flag2) {
    let pi2 = @lib.array_get(@atn_eval.pi2_approx_array(), @lib.int64_to_int(pp))
    let bounds = @kernel.rand(@kernel.concl(pi2))
    let (ltm, b_tm) = @kernel.dest_comb(bounds)
    let a_tm = @kernel.rand(ltm)
    let asn_x = float_asn_lo(pp, x_tm)
    let c_tm = @equal.lhand(@kernel.concl(asn_x))
    let sub = @arith_float.float_sub_hi_v1(pp)(b_tm)(c_tm)
    let hi_tm = @kernel.rand(@kernel.concl(sub))
    let th0 = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (a_tm, @misc_vars.a_var_real()), (b_tm, @misc_vars.b_var_real()), (c_tm, @misc_vars.c_var_real()), (hi_tm, @misc_vars.hi_var_real())]), acs_hi_th())
    @lib.itlist(@misc_functions.my_prove_hyp, @list.List([cmp1, cmp2, pi2, asn_x, sub]), th0)
  } else {
    raise Failure(("float_acs_hi: x < -1 or x > 1: " + @printer.string_of_term(x_tm)))
  }
}

///|
/// `float_acs_lo`
pub fn float_acs_lo(x192 : Int64, x193 : @kernel.Term) -> @kernel.Thm raise {
  let pp = x192
  let x_tm = x193
  let (flag1, cmp1) = @arith_float.float_prove_le(x_tm, @more_float.one_float())
  let (flag2, cmp2) = @arith_float.float_prove_le(neg_one_float(), x_tm)
  if (flag1 && flag2) {
    let pi2 = @lib.array_get(@atn_eval.pi2_approx_array(), @lib.int64_to_int(pp))
    let bounds = @kernel.rand(@kernel.concl(pi2))
    let (ltm, b_tm) = @kernel.dest_comb(bounds)
    let a_tm = @kernel.rand(ltm)
    let asn_x = float_asn_hi(pp, x_tm)
    let c_tm = @kernel.rand(@kernel.concl(asn_x))
    let sub = @arith_float.float_sub_lo_v1(pp)(a_tm)(c_tm)
    let lo_tm = @equal.lhand(@kernel.concl(sub))
    let th0 = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (a_tm, @misc_vars.a_var_real()), (b_tm, @misc_vars.b_var_real()), (c_tm, @misc_vars.c_var_real()), (lo_tm, @misc_vars.lo_var_real())]), acs_lo_th())
    @lib.itlist(@misc_functions.my_prove_hyp, @list.List([cmp1, cmp2, pi2, asn_x, sub]), th0)
  } else {
    raise Failure(("float_acs_lo: x < -1 or x > 1: " + @printer.string_of_term(x_tm)))
  }
}

///|
/// `float_interval_asn`
pub fn float_interval_asn(x194 : Int64, x195 : @kernel.Thm) -> @kernel.Thm raise {
  let pp = x194
  let x_th = x195
  let (x_tm, bounds) = @interval_arith.dest_interval_arith(@kernel.concl(x_th))
  let (ltm, b_tm) = @kernel.dest_comb(bounds)
  let a_tm = @kernel.rand(ltm)
  let (flag1, cmp1) = @arith_float.float_prove_le(neg_one_float(), a_tm)
  let (flag2, cmp2) = @arith_float.float_prove_le(b_tm, @more_float.one_float())
  if (flag1 && flag2) {
    let asn_a = float_asn_lo(pp, a_tm)
    let asn_b = float_asn_hi(pp, b_tm)
    let lo_tm = @equal.lhand(@kernel.concl(asn_a))
    let hi_tm = @kernel.rand(@kernel.concl(asn_b))
    let th0 = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (a_tm, @misc_vars.a_var_real()), (b_tm, @misc_vars.b_var_real()), (lo_tm, @misc_vars.lo_var_real()), (hi_tm, @misc_vars.hi_var_real())]), asn_interval())
    @lib.itlist(@misc_functions.my_prove_hyp, @list.List([x_th, cmp1, cmp2, asn_a, asn_b]), th0)
  } else {
    raise Failure(("float_interval_asn: x < -1 or x > 1: " + @printer.string_of_term(@kernel.concl(x_th))))
  }
}

///|
/// `float_interval_acs`
pub fn float_interval_acs(x196 : Int64, x197 : @kernel.Thm) -> @kernel.Thm raise {
  let pp = x196
  let x_th = x197
  let (x_tm, bounds) = @interval_arith.dest_interval_arith(@kernel.concl(x_th))
  let (ltm, b_tm) = @kernel.dest_comb(bounds)
  let a_tm = @kernel.rand(ltm)
  let (flag1, cmp1) = @arith_float.float_prove_le(neg_one_float(), a_tm)
  let (flag2, cmp2) = @arith_float.float_prove_le(b_tm, @more_float.one_float())
  if (flag1 && flag2) {
    let acs_a = float_acs_hi(pp, a_tm)
    let acs_b = float_acs_lo(pp, b_tm)
    let lo_tm = @equal.lhand(@kernel.concl(acs_b))
    let hi_tm = @kernel.rand(@kernel.concl(acs_a))
    let th0 = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (a_tm, @misc_vars.a_var_real()), (b_tm, @misc_vars.b_var_real()), (lo_tm, @misc_vars.lo_var_real()), (hi_tm, @misc_vars.hi_var_real())]), acs_interval())
    @lib.itlist(@misc_functions.my_prove_hyp, @list.List([x_th, cmp1, cmp2, acs_a, acs_b]), th0)
  } else {
    raise Failure(("float_interval_acs: x < -1 or x > 1: " + @printer.string_of_term(@kernel.concl(x_th))))
  }
}

///|
/// `float_interval_acs2`
pub fn float_interval_acs2(x198 : Int64, x199 : @kernel.Thm) -> @kernel.Thm raise {
  let pp = x198
  let x_th = x199
  let (x_tm, bounds) = @interval_arith.dest_interval_arith(@kernel.concl(x_th))
  let (ltm, b_tm) = @kernel.dest_comb(bounds)
  let a_tm = @kernel.rand(ltm)
  let (flag1, cmp1) = @arith_float.float_prove_le(neg_one_float(), a_tm)
  let (flag2, cmp2) = @arith_float.float_prove_le(b_tm, @more_float.one_float())
  if (flag1 && flag2) {
    let asn_a = float_asn_lo(pp, a_tm)
    let asn_b = float_asn_hi(pp, b_tm)
    let pi2 = @lib.array_get(@atn_eval.pi2_approx_array(), @lib.int64_to_int(pp))
    let bounds_1 = @kernel.rand(@kernel.concl(pi2))
    let (ltm_1, high_tm) = @kernel.dest_comb(bounds_1)
    let low_tm = @kernel.rand(ltm_1)
    let t_tm = @kernel.rand(@kernel.concl(asn_b))
    let r_tm = @equal.lhand(@kernel.concl(asn_a))
    let sub_lo = @arith_float.float_sub_lo_v1(pp)(low_tm)(t_tm)
    let sub_hi = @arith_float.float_sub_hi_v1(pp)(high_tm)(r_tm)
    let lo_tm = @equal.lhand(@kernel.concl(sub_lo))
    let hi_tm = @kernel.rand(@kernel.concl(sub_hi))
    let th0 = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (a_tm, @misc_vars.a_var_real()), (b_tm, @misc_vars.b_var_real()), (low_tm, @misc_vars.low_var_real()), (high_tm, @misc_vars.high_var_real()), (t_tm, @misc_vars.t_var_real()), (r_tm, @misc_vars.r_var_real()), (lo_tm, @misc_vars.lo_var_real()), (hi_tm, @misc_vars.hi_var_real())]), acs_interval2())
    @lib.itlist(@misc_functions.my_prove_hyp, @list.List([x_th, cmp1, cmp2, pi2, asn_a, asn_b, sub_lo, sub_hi]), th0)
  } else {
    raise Failure(("float_interval_acs: x < -1 or x > 1: " + @printer.string_of_term(@kernel.concl(x_th))))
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
