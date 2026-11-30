// Translated from upstream Formal_ineqs/trig/atn_eval.hl; edit this file directly.

///|
/// Formal_ineqs/trig/atn_eval.hl:39
fn step_1() -> Unit raise {
  @realax.prioritize_real(())
}

///|
/// th_rule
fn step_2() -> Unit raise {
  let t3 = @equal.gsym(@more_float.float1_eq())
  let t4 = @simp.pure_rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp()), t3, @nums.numeral()]))
  let t1 = @simp.pure_rewrite_rule(@list.List([@poly.real_zero()]))
  th_rule_c.set(fn(x6 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x5 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x2 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.undisch_all(t1(x2))
      })(t4(x5))
    })(@bool.spec_all(x6))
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
/// halfatn_pos_hi_th
fn step_3() -> Unit raise {
  let t32 = @simp.asm_rewrite_tac(@list.List([@real.real_le_ladd(), @realarith.real_pow_2()]))
  let t31 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1) + (a : Real)"))
  let t30 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t29 = @simp.asm_rewrite_tac(@list.List([@real.sqrt_mono_le_eq()]))
  let t28 = @tactics.exists_tac(@term_syntax.parse_term("sqrt((b : Real))"))
  let t27 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t26 = @simp.asm_rewrite_tac(@list.List([@real.real_le_radd()]))
  let t25 = @tactics.exists_tac(@term_syntax.parse_term("(c : Real) + real_of_num(1)"))
  let t24 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t23 = @simp.asm_rewrite_tac(@list.List([@float_theory.float_f_pos()]))
  let t22 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t21 = @simp.asm_simp_tac(@list.List([@atn.halfatn(), @atn.pos_lemma2(), @calc_rat.rat_lemma4()]))
  let t20 = @list.List([@simp.asm_rewrite_tac(@list.List([@realarith.real_lt_le(), @float_theory.float_eq_0(), @theorems.eq_sym_eq(), @float_theory.float_f_pos()])), @tactics.all_tac])
  let t19 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < float_num(false, (n1 : Num), (e1 : Num))"), fn(x16 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s17 = @tactics.assume_tac(x16)
    fn(x18 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s17(x18)
    }
  })
  let t15 = @tactics.exists_tac(@term_syntax.parse_term("(t : Real) / float_num(false, (n1 : Num), (e1 : Num))"))
  let t14 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t13 = @simp.asm_simp_tac(@list.List([@atn.halfatn_mono()]))
  let t12 = @tactics.exists_tac(@term_syntax.parse_term("halfatn((t : Real))"))
  let t11 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t9 = @simp.asm_rewrite_tac(@list.List([]))
  let t10 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@atn.halfatn_pos()), t9), @tactics.all_tac])
  let t8 = @tactics.repeat_tac(@tactics.strip_tac)
  let t33 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@poly.real_zero(), @interval_arith.interval_arith()])), t8), t10), t11), t12), t13), t14), t15), t19), t20), t21), t22), t23), @tactics.conj_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t24), t25), t26), t27), t28), t29), t30), t31), t32)
  let t34 = (@term_syntax.parse_term("interval_arith((x : Real), (real_zero, (t : Real))) && (a : Real) <= t * t && (b : Real) <= real_of_num(1) + a && (c : Real) <= sqrt(b) && float_num(false, (n1 : Num), (e1 : Num)) <= c + real_of_num(1) && (n1 == 0) == false && t / float_num(false, n1, e1) <= (hi : Real) → interval_arith(halfatn(x), (real_zero, hi))"), t33)
  halfatn_pos_hi_th_c.set(th_rule((fn(x7 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x7.0, x7.1)
  })(t34)))
}

///|
let halfatn_pos_hi_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("halfatn_pos_hi_th")

///|
/// `halfatn_pos_hi_th` (not in the signature of its module)
pub fn halfatn_pos_hi_th() -> @kernel.Thm {
  halfatn_pos_hi_th_c.get()
}

///|
/// halfatn_pos_lo_th
fn step_4() -> Unit raise {
  let t65 = @simp.asm_rewrite_tac(@list.List([@real.real_le_ladd(), @realarith.real_pow_2()]))
  let t64 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1) + (a : Real)"))
  let t63 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t62 = @simp.asm_rewrite_tac(@list.List([@real.sqrt_mono_le_eq()]))
  let t61 = @tactics.exists_tac(@term_syntax.parse_term("sqrt((b : Real))"))
  let t60 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t59 = @simp.asm_rewrite_tac(@list.List([@real.real_le_radd()]))
  let t58 = @tactics.exists_tac(@term_syntax.parse_term("(c : Real) + real_of_num(1)"))
  let t57 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t56 = @simp.asm_rewrite_tac(@list.List([]))
  let t55 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t54 = @simp.asm_simp_tac(@list.List([@atn.halfatn(), @atn.pos_lemma2(), @calc_rat.rat_lemma4()]))
  let t51 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(t : Real)"), @realarith.real_le_square()))
  let t50 = @simp.asm_rewrite_tac(@list.List([@real.sqrt_le_0()]))
  let t49 = @tactics.exists_tac(@term_syntax.parse_term("sqrt((b : Real))"))
  let t52 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t49), t50), t51), @int.asm_arith_tac), @tactics.all_tac])
  let t53 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (c : Real)"), fn(x46 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s47 = @tactics.mp_tac(x46)
    fn(x48 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s47(x48)
    }
  }), t52), @int.asm_arith_tac), @tactics.all_tac])
  let t45 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (r : Real)"), fn(x42 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s43 = @tactics.assume_tac(x42)
    fn(x44 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s43(x44)
    }
  })
  let t41 = @tactics.exists_tac(@term_syntax.parse_term("(t : Real) / (r : Real)"))
  let t40 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t39 = @simp.asm_simp_tac(@list.List([@atn.halfatn_mono()]))
  let t38 = @tactics.exists_tac(@term_syntax.parse_term("halfatn((t : Real))"))
  let t37 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t36 = @tactics.repeat_tac(@tactics.strip_tac)
  let t66 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@poly.real_zero(), @interval_arith.interval_arith(), @float_theory.float_f_pos()])), t36), t37), t38), t39), t40), t41), t45), t53), t54), t55), t56), t57), t58), t59), t60), t61), t62), t63), t64), t65)
  let t67 = (@term_syntax.parse_term("interval_arith((t : Real), (real_zero, (x : Real))) && t * t <= (a : Real) && real_of_num(1) + a <= (b : Real) && sqrt(b) <= (c : Real) && c + real_of_num(1) <= (r : Real) && float_num(false, (n : Num), (e : Num)) <= t / r → interval_arith(float_num(false, n, e), (real_zero, halfatn(x)))"), t66)
  halfatn_pos_lo_th_c.set(th_rule((fn(x35 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x35.0, x35.1)
  })(t67)))
}

///|
let halfatn_pos_lo_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("halfatn_pos_lo_th")

///|
/// `halfatn_pos_lo_th` (not in the signature of its module)
pub fn halfatn_pos_lo_th() -> @kernel.Thm {
  halfatn_pos_lo_th_c.get()
}

///|
/// halfatn4_eq
fn step_5() -> Unit raise {
  let t68 = @simp.rewrite_tac(@list.List([@atn.halfatn4(), @trivia.o_thm()]))
  halfatn4_eq_c.set(@tactics.prove(@term_syntax.parse_term("halfatn(halfatn(halfatn(halfatn((x : Real))))) == halfatn4(x)"), t68))
}

///|
let halfatn4_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("halfatn4_eq")

///|
/// `halfatn4_eq` (not in the signature of its module)
pub fn halfatn4_eq() -> @kernel.Thm {
  halfatn4_eq_c.get()
}

///|
/// float16
fn step_6() -> Unit raise {
  float16_c.set(@arith_float.mk_float(16L)(0L))
}

///|
let float16_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("float16")

///|
/// `float16` (not in the signature of its module)
pub fn float16() -> @kernel.Term {
  float16_c.get()
}

///|
/// float16_eq
fn step_7() -> Unit raise {
  float16_eq_c.set(@arith_float.float_to_num_conv(float16()))
}

///|
let float16_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("float16_eq")

///|
/// `float16_eq` (not in the signature of its module)
pub fn float16_eq() -> @kernel.Thm {
  float16_eq_c.get()
}

///|
/// atn_high0
fn step_8() -> Unit raise {
  let t72 = @simp.simp_tac(@list.List([@poly.real_zero(), @transcendentals.atn_0(), @realax.real_le_refl()]))
  let t73 = (@term_syntax.parse_term("((x : Real) == real_zero) == true → atn(x) <= real_of_num(0)"), t72)
  let t69 = @simp.pure_rewrite_rule(@list.List([@equal.sym(@more_float.float0_eq())]))
  atn_high0_c.set((fn(x70 : @kernel.Thm) -> @kernel.Thm raise {
    th_rule(t69(x70))
  })((fn(x71 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x71.0, x71.1)
  })(t73)))
}

///|
let atn_high0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("atn_high0")

///|
/// `atn_high0` (not in the signature of its module)
pub fn atn_high0() -> @kernel.Thm {
  atn_high0_c.get()
}

///|
/// atn_low0
fn step_9() -> Unit raise {
  let t77 = @simp.simp_tac(@list.List([@poly.real_zero(), @transcendentals.atn_0(), @realax.real_le_refl()]))
  let t78 = (@term_syntax.parse_term("((x : Real) == real_zero) == true → real_of_num(0) <= atn(x)"), t77)
  let t74 = @simp.pure_rewrite_rule(@list.List([@equal.sym(@more_float.float0_eq())]))
  atn_low0_c.set((fn(x75 : @kernel.Thm) -> @kernel.Thm raise {
    th_rule(t74(x75))
  })((fn(x76 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x76.0, x76.1)
  })(t78)))
}

///|
let atn_low0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("atn_low0")

///|
/// `atn_low0` (not in the signature of its module)
pub fn atn_low0() -> @kernel.Thm {
  atn_low0_c.get()
}

///|
/// atn_neg_high
fn step_10() -> Unit raise {
  let t83 = @simp.rewrite_tac(@list.List([@transcendentals.atn_neg()]))
  let t82 = @simp.simp_tac(@list.List([]))
  let t80 = @term_syntax.parse_term("false")
  let t84 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@equal.gsym(((x81 : @kernel.Thm) => @bool.spec(t80, x81))(@float_theory.float_neg()))), t82), @tactics.disch_tac), t83), @calc_rat.real_arith_tac)
  let t85 = (@term_syntax.parse_term("(lo : Real) <= atn(float_num(false, (n : Num), (e : Num))) && (hi : Real) == -lo → atn(float_num(true, n, e)) <= hi"), t84)
  atn_neg_high_c.set(th_rule((fn(x79 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x79.0, x79.1)
  })(t85)))
}

///|
let atn_neg_high_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("atn_neg_high")

///|
/// `atn_neg_high` (not in the signature of its module)
pub fn atn_neg_high() -> @kernel.Thm {
  atn_neg_high_c.get()
}

///|
/// atn_neg_low
fn step_11() -> Unit raise {
  let t90 = @simp.rewrite_tac(@list.List([@transcendentals.atn_neg()]))
  let t89 = @simp.simp_tac(@list.List([]))
  let t87 = @term_syntax.parse_term("false")
  let t91 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@equal.gsym(((x88 : @kernel.Thm) => @bool.spec(t87, x88))(@float_theory.float_neg()))), t89), @tactics.disch_tac), t90), @calc_rat.real_arith_tac)
  let t92 = (@term_syntax.parse_term("atn(float_num(false, (n : Num), (e : Num))) <= (hi : Real) && (lo : Real) == -hi → lo <= atn(float_num(true, n, e))"), t91)
  atn_neg_low_c.set(th_rule((fn(x86 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x86.0, x86.1)
  })(t92)))
}

///|
let atn_neg_low_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("atn_neg_low")

///|
/// `atn_neg_low` (not in the signature of its module)
pub fn atn_neg_low() -> @kernel.Thm {
  atn_neg_low_c.get()
}

///|
/// atn_interval_th
fn step_12() -> Unit raise {
  let t98 = @simp.asm_rewrite_tac(@list.List([@transcendentals.atn_mono_le_eq()]))
  let t97 = @tactics.exists_tac(@term_syntax.parse_term("atn((b : Real))"))
  let t99 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t97), t98)
  let t96 = @simp.asm_rewrite_tac(@list.List([@transcendentals.atn_mono_le_eq()]))
  let t95 = @tactics.exists_tac(@term_syntax.parse_term("atn((a : Real))"))
  let t100 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t95), t96), t99])
  let t94 = @tactics.repeat_tac(@tactics.strip_tac)
  let t101 = @tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), t94), t100)
  let t102 = (@term_syntax.parse_term("interval_arith((x : Real), ((a : Real), (b : Real))) && (lo : Real) <= atn(a) && atn(b) <= (hi : Real) → interval_arith(atn(x), (lo, hi))"), t101)
  atn_interval_th_c.set(th_rule((fn(x93 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x93.0, x93.1)
  })(t102)))
}

///|
let atn_interval_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("atn_interval_th")

///|
/// `atn_interval_th` (not in the signature of its module)
pub fn atn_interval_th() -> @kernel.Thm {
  atn_interval_th_c.get()
}

///|
/// bound_high_transformation
fn step_13() -> Unit raise {
  let t148 = @simp.asm_rewrite_tac(@list.List([]))
  let t147 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t146 = @simp.asm_rewrite_tac(@list.List([]))
  let t145 = @tactics.exists_tac(@term_syntax.parse_term("(m : Real) * (b : Real)"))
  let t144 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t143 = @simp.asm_rewrite_tac(@list.List([]))
  let t142 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(p1 : Real) <= (a : Real) && (n : Real) <= (x : Real) → p1 - x <= a - n")))
  let t141 = @simp.asm_rewrite_tac(@list.List([]))
  let t140 = @tactics.exists_tac(@term_syntax.parse_term("(a : Real) - (n : Real)"))
  let t139 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t138 = @simp.asm_rewrite_tac(@list.List([]))
  let t137 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t136 = @simp.asm_simp_tac(@list.List([]))
  let t135 = @tactics.exists_tac(@term_syntax.parse_term("(t : Real) * ((p1 : Real) - pow(t, 2) * (p2 : Real))"))
  let t134 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t133 = @simp.asm_rewrite_tac(@list.List([]))
  let t132 = @tactics.exists_tac(@term_syntax.parse_term("(t : Real) * (c : Real)"))
  let t131 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t130 = @simp.asm_rewrite_tac(@list.List([@transcendentals.atn_mono_le_eq()]))
  let t129 = @tactics.exists_tac(@term_syntax.parse_term("atn((t : Real))"))
  let t128 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t127 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= real_of_num(16)"))]))
  let t126 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t125 = @simp.asm_rewrite_tac(@list.List([]))
  let t124 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(16) * (r : Real)"))
  let t123 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t122 = @simp.once_rewrite_tac(@list.List([@atn.atn_halfatn4()]))
  let t120 = @simp.asm_rewrite_tac(@list.List([@atn.halfatn4_pos_eq()]))
  let t119 = @tactics.exists_tac(@term_syntax.parse_term("halfatn4((x : Real))"))
  let t121 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t119), t120), @tactics.all_tac])
  let t118 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (t : Real)"), fn(x115 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s116 = @tactics.assume_tac(x115)
    fn(x117 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s116(x117)
    }
  })
  let t114 = @tactics.repeat_tac(@tactics.strip_tac)
  let t149 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith(), @atn.halfatn4_pos_eq()])), t114), t118), t121), t122), t123), t124), t125), t126), t127), t128), t129), t130), t131), t132), t133), t134), t135), t136), t137), t138), t139), t140), t141), t142), t143), t144), t145), t146), t147), t148)
  let t150 = (@term_syntax.parse_term("(real_of_num(0) <= (t : Real) && t < real_of_num(1) → atn(t) <= t * ((p1 : Real) - pow(t, 2) * (p2 : Real))) → interval_arith(halfatn4((x : Real)), (real_of_num(0), t)) && (t < real_of_num(1)) == true && interval_arith(p1, (real_of_num(0), (a : Real))) && interval_arith((b : Real), (real_of_num(0), p2)) && interval_arith((m : Real), (real_of_num(0), pow(t, 2))) && (n : Real) <= m * b && a - n <= (c : Real) && t * c <= (r : Real) && real_of_num(16) * r <= (hi : Real) → atn(x) <= hi"), t149)
  let t110 = @simp.gen_rewrite_rule(fn(x109 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x103 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s104 = @equal.rand_conv(x103)
      fn(x105 : @kernel.Term) -> @kernel.Thm raise {
        s104(x105)
      }
    })((fn(x106 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s107 = @equal.once_depth_conv(x106)
      fn(x108 : @kernel.Term) -> @kernel.Thm raise {
        s107(x108)
      }
    })(x109))
  }, @list.List([@equal.sym(@more_float.float1_eq())]))
  let t111 = @simp.pure_rewrite_rule(@list.List([@equal.sym(float16_eq())]))
  bound_high_transformation_c.set((fn(x112 : @kernel.Thm) -> @kernel.Thm raise {
    t111(t110(x112))
  })((fn(x113 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x113.0, x113.1)
  })(t150)))
}

///|
let bound_high_transformation_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("bound_high_transformation")

///|
/// `bound_high_transformation` (not in the signature of its module)
pub fn bound_high_transformation() -> @kernel.Thm {
  bound_high_transformation_c.get()
}

///|
/// bound_low_transformation
fn step_14() -> Unit raise {
  let t189 = @simp.asm_rewrite_tac(@list.List([]))
  let t188 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t187 = @simp.asm_rewrite_tac(@list.List([]))
  let t186 = @tactics.exists_tac(@term_syntax.parse_term("(m : Real) * (b : Real)"))
  let t185 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t184 = @simp.asm_rewrite_tac(@list.List([]))
  let t183 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= (p1 : Real) && (x : Real) <= (n : Real) → a - n <= p1 - x")))
  let t182 = @simp.asm_rewrite_tac(@list.List([]))
  let t181 = @tactics.exists_tac(@term_syntax.parse_term("(a : Real) - (n : Real)"))
  let t180 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t179 = @simp.asm_rewrite_tac(@list.List([]))
  let t178 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t177 = @simp.asm_simp_tac(@list.List([]))
  let t176 = @tactics.exists_tac(@term_syntax.parse_term("(t : Real) * ((p1 : Real) - pow(t, 2) * (p2 : Real))"))
  let t175 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t174 = @simp.asm_rewrite_tac(@list.List([]))
  let t173 = @tactics.exists_tac(@term_syntax.parse_term("(t : Real) * (c : Real)"))
  let t172 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t171 = @simp.asm_rewrite_tac(@list.List([@transcendentals.atn_mono_le_eq()]))
  let t170 = @tactics.exists_tac(@term_syntax.parse_term("atn((t : Real))"))
  let t169 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t168 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= real_of_num(16)"))]))
  let t167 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t166 = @simp.asm_rewrite_tac(@list.List([]))
  let t165 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(16) * (r : Real)"))
  let t164 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t163 = @simp.once_rewrite_tac(@list.List([@atn.atn_halfatn4()]))
  let t162 = @tactics.repeat_tac(@tactics.strip_tac)
  let t190 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), t162), t163), t164), t165), t166), t167), t168), t169), t170), t171), t172), t173), t174), t175), t176), t177), t178), t179), t180), t181), t182), t183), t184), t185), t186), t187), t188), t189)
  let t191 = (@term_syntax.parse_term("(real_of_num(0) <= (t : Real) && t < real_of_num(1) → t * ((p1 : Real) - pow(t, 2) * (p2 : Real)) <= atn(t)) → interval_arith(t, (real_of_num(0), halfatn4((x : Real)))) && (t < real_of_num(1)) == true && interval_arith((a : Real), (real_of_num(0), p1)) && interval_arith(p2, (real_of_num(0), (b : Real))) && interval_arith(pow(t, 2), (real_of_num(0), (m : Real))) && m * b <= (n : Real) && (c : Real) <= a - n && (r : Real) <= t * c && (lo : Real) <= real_of_num(16) * r → lo <= atn(x)"), t190)
  let t158 = @simp.gen_rewrite_rule(fn(x157 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x151 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s152 = @equal.rand_conv(x151)
      fn(x153 : @kernel.Term) -> @kernel.Thm raise {
        s152(x153)
      }
    })((fn(x154 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s155 = @equal.once_depth_conv(x154)
      fn(x156 : @kernel.Term) -> @kernel.Thm raise {
        s155(x156)
      }
    })(x157))
  }, @list.List([@equal.sym(@more_float.float1_eq())]))
  let t159 = @simp.pure_rewrite_rule(@list.List([@equal.sym(float16_eq())]))
  bound_low_transformation_c.set((fn(x160 : @kernel.Thm) -> @kernel.Thm raise {
    t159(t158(x160))
  })((fn(x161 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x161.0, x161.1)
  })(t191)))
}

///|
let bound_low_transformation_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("bound_low_transformation")

///|
/// `bound_low_transformation` (not in the signature of its module)
pub fn bound_low_transformation() -> @kernel.Thm {
  bound_low_transformation_c.get()
}

///|
/// atn_low_trivial
fn step_15() -> Unit raise {
  let t201 = @simp.rewrite_tac(@list.List([@atn.halfatn4_pos_eq(), @transcendentals.atn_pos_le()]))
  let t198 = @drule.match_mp(@realax.real_le_trans())
  let t200 = @tactics.disch_then(fn(x199 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x195 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s196 = @tactics.mp_tac(x195)
      fn(x197 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s196(x197)
      }
    })(t198(x199))
  })
  let t202 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith(), @poly.real_zero()])), t200), t201)
  let t203 = (@term_syntax.parse_term("interval_arith((t : Real), (real_zero, halfatn4((x : Real)))) → real_of_num(0) <= atn(x)"), t202)
  let t192 = @simp.pure_rewrite_rule(@list.List([@equal.sym(@more_float.float0_eq())]))
  atn_low_trivial_c.set((fn(x193 : @kernel.Thm) -> @kernel.Thm raise {
    th_rule(t192(x193))
  })((fn(x194 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x194.0, x194.1)
  })(t203)))
}

///|
let atn_low_trivial_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("atn_low_trivial")

///|
/// `atn_low_trivial` (not in the signature of its module)
pub fn atn_low_trivial() -> @kernel.Thm {
  atn_low_trivial_c.get()
}

///|
/// interval_pos_th
fn step_16() -> Unit raise {
  let t204 = @simp.rewrite_tac(@list.List([@interval_arith.interval_arith(), @float_theory.float_f_pos(), @realax.real_le_refl()]))
  interval_pos_th_c.set(@tactics.prove(@term_syntax.parse_term("interval_arith(float_num(false, (n : Num), (e : Num)), (real_of_num(0), float_num(false, n, e)))"), t204))
}

///|
let interval_pos_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("interval_pos_th")

///|
/// `interval_pos_th` (not in the signature of its module)
pub fn interval_pos_th() -> @kernel.Thm {
  interval_pos_th_c.get()
}

///|
/// `eval_halfatn_pos_hi`
pub fn eval_halfatn_pos_hi(x205 : Int64, x206 : @kernel.Thm) -> @kernel.Thm raise {
  let pp = x205
  let x_th = x206
  let (x_tm, bounds) = @interval_arith.dest_interval_arith(@kernel.concl(x_th))
  let t_tm = @kernel.rand(bounds)
  let tt_th = @arith_float.float_mul_lo_v1(pp)(t_tm)(t_tm)
  let a_tm = @equal.lhand(@kernel.concl(tt_th))
  let a1_th = @arith_float.float_add_lo_v1(pp)(@more_float.one_float())(a_tm)
  let b_tm = @equal.lhand(@kernel.concl(a1_th))
  let sqrt_th = @arith_float.float_sqrt_lo_v1(pp)(b_tm)
  let c_tm = @equal.lhand(@kernel.concl(sqrt_th))
  let c1_th = @arith_float.float_add_lo_v1(pp)(c_tm)(@more_float.one_float())
  let f_tm = @equal.lhand(@kernel.concl(c1_th))
  let (s, n1_tm, e1_tm) = @arith_float.dest_float(f_tm)
  let _ = if (s != "F") {
    raise Failure(("eval_halfatn_pos_hi: s <> F: " + @printer.string_of_term(@kernel.concl(x_th))))
  } else {
    ()
  }
  let div_th = @arith_float.float_div_hi_v1(pp)(t_tm)(f_tm)
  let hi_tm = @kernel.rand(@kernel.concl(div_th))
  let n1_not0 = @arith_nat.raw_eq0_hash_conv(n1_tm)
  let _ = if (@kernel.dest_const(@kernel.rand(@kernel.concl(n1_not0))).0 == "T") {
    raise Failure(("eval_halfatn_pos_hi: n1 = 0: " + @printer.string_of_term(@kernel.concl(x_th))))
  } else {
    ()
  }
  let th0 = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (t_tm, @misc_vars.t_var_real()), (hi_tm, @misc_vars.hi_var_real()), (a_tm, @misc_vars.a_var_real()), (b_tm, @misc_vars.b_var_real()), (c_tm, @misc_vars.c_var_real()), (n1_tm, @misc_vars.n1_var_num()), (e1_tm, @misc_vars.e1_var_num())]), halfatn_pos_hi_th())
  @lib.itlist(@misc_functions.my_prove_hyp, @list.List([tt_th, a1_th, sqrt_th, c1_th, n1_not0, div_th, x_th]), th0)
}

///|
/// `eval_halfatn_pos_lo`
pub fn eval_halfatn_pos_lo(x207 : Int64, x208 : @kernel.Thm) -> @kernel.Thm raise {
  let pp = x207
  let x_th = x208
  let (t_tm, bounds) = @interval_arith.dest_interval_arith(@kernel.concl(x_th))
  let x_tm = @kernel.rand(bounds)
  let tt_th = @arith_float.float_mul_hi_v1(pp)(t_tm)(t_tm)
  let a_tm = @kernel.rand(@kernel.concl(tt_th))
  let a1_th = @arith_float.float_add_hi_v1(pp)(@more_float.one_float())(a_tm)
  let b_tm = @kernel.rand(@kernel.concl(a1_th))
  let sqrt_th = @arith_float.float_sqrt_hi_v1(pp)(b_tm)
  let c_tm = @kernel.rand(@kernel.concl(sqrt_th))
  let c1_th = @arith_float.float_add_hi_v1(pp)(c_tm)(@more_float.one_float())
  let r_tm = @kernel.rand(@kernel.concl(c1_th))
  let div_th = @arith_float.float_div_lo_v1(pp)(t_tm)(r_tm)
  let lo_tm = @equal.lhand(@kernel.concl(div_th))
  let (s, n_tm, e_tm) = @arith_float.dest_float(lo_tm)
  let _ = if (s != "F") {
    raise Failure(("eval_halfatn_pos_lo: s <> F: " + @printer.string_of_term(@kernel.concl(x_th))))
  } else {
    ()
  }
  let th0 = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (t_tm, @misc_vars.t_var_real()), (r_tm, @misc_vars.r_var_real()), (a_tm, @misc_vars.a_var_real()), (b_tm, @misc_vars.b_var_real()), (c_tm, @misc_vars.c_var_real()), (n_tm, @misc_vars.n_var_num()), (e_tm, @misc_vars.e_var_num())]), halfatn_pos_lo_th())
  @lib.itlist(@misc_functions.my_prove_hyp, @list.List([tt_th, a1_th, sqrt_th, c1_th, div_th, x_th]), th0)
}

///|
/// `eval_halfatn4_pos_hi`
pub fn eval_halfatn4_pos_hi(x209 : Int64, x210 : @kernel.Thm) -> @kernel.Thm raise {
  let pp = x209
  let x_th = x210
  let x_tm = (fn(x211 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rator(x211))
  })((fn(x212 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x212)
  })(x_th))
  let f : (@kernel.Thm) -> @kernel.Thm raise = (x213 : @kernel.Thm) => eval_halfatn_pos_hi(pp, x213)
  let th0 = f(f(f(f(x_th))))
  let eq_th = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real())]), halfatn4_eq())
  let (ltm, bounds) = @kernel.dest_comb(@kernel.concl(th0))
  @kernel.eq_mp(@equal.ap_thm(@equal.ap_term(@kernel.rator(ltm), eq_th), bounds), th0)
}

///|
/// `eval_halfatn4_pos_lo`
pub fn eval_halfatn4_pos_lo(x214 : Int64, x215 : @kernel.Thm) -> @kernel.Thm raise {
  let pp = x214
  let x_th = x215
  let x_tm = (fn(x216 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rand(x216))
  })((fn(x217 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x217)
  })(x_th))
  let f : (@kernel.Thm) -> @kernel.Thm raise = (x218 : @kernel.Thm) => eval_halfatn_pos_lo(pp, x218)
  let th0 = f(f(f(f(x_th))))
  let eq_th = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real())]), halfatn4_eq())
  let (ltm, bounds) = @kernel.dest_comb(@kernel.concl(th0))
  @kernel.eq_mp(@equal.ap_term(ltm, @equal.ap_term(@kernel.rator(bounds), eq_th)), th0)
}

///|
/// `mk_bound_tables`
pub fn mk_bound_tables(x219 : @kernel.Thm) -> ((Int64) -> ((Int64) -> (@kernel.Thm, @list.List[(@kernel.Term, @list.List[@poly_eval.PolyCoeff])]) raise) raise) raise {
  let bound_th = x219
  let t223 = @simp.rewrite_rule(@list.List([@poly.alt_sum_eq_poly_f_even(), @poly.alt_sum_eq_poly_f_odd(), @realax.real_div()]))
  let t221 = @simp.rewrite_rule(@list.List([@poly.poly_f_even(), @poly.poly_f_odd(), @equal.gsym(@realarith.real_pow_2()), @real.real_pow_pow()]))
  let bound = (fn(x222 : @kernel.Thm) -> @kernel.Thm raise {
    @bool.spec_all(t221(x222))
  })(t223(bound_th))
  let t224 = @equal.depth_conv(@equal.first_conv(@list.List([@calc_num.num_suc_conv, @calc_num.num_add_conv, @calc_num.num_mult_conv])))
  let reduce_rule : (@kernel.Thm) -> @kernel.Thm raise = (x225 : @kernel.Thm) => @equal.conv_rule(t224, x225)
  let find_poly_f : (@kernel.Term) -> @list.List[@kernel.Term] raise = fn(x230 : @kernel.Term) -> @list.List[@kernel.Term] raise {
    (fn(x226 : @list.List[@kernel.Term]) -> @list.List[@kernel.Term] raise {
      @lib.rev(x226)
    })(((x229 : @kernel.Term) => @basics.find_terms(fn(x227 : @kernel.Term) -> Bool raise {
      let tm = x227
      try {
        let t228 = @term_syntax.parse_term("poly_f")
        (@kernel.rator(@kernel.rator(tm)) == t228)
      } catch {
        Failure(_) => false
        e => raise e
      }
    }, x229))(x230))
  }
  fn(x231 : Int64) -> ((Int64) -> (@kernel.Thm, @list.List[(@kernel.Term, @list.List[@poly_eval.PolyCoeff])]) raise) raise {
    let pp = x231
    fn(x232 : Int64) -> (@kernel.Thm, @list.List[(@kernel.Term, @list.List[@poly_eval.PolyCoeff])]) raise {
      let n = x232
      let n_tm = @nums.mk_small_numeral(n)
      let th0 = @kernel.inst_rule(@list.List([(n_tm, @misc_vars.n_var_num())]), bound)
      let th1 = @equal.conv_rule(@calc_num.num_reduce_conv, th0)
      let poly_tms0 = find_poly_f(@kernel.concl(th1))
      let t233 = @equal.redepth_conv(@calc_num.num_conv)
      let ns_th = @lib.map(fn(x236 : @kernel.Term) -> @kernel.Thm raise {
        (fn(x235 : @kernel.Term) -> @kernel.Thm raise {
          (fn(x234 : @kernel.Term) -> @kernel.Thm raise {
            t233(@kernel.rand(x234))
          })(@kernel.rand(x235))
        })(@kernel.rator(x236))
      }, poly_tms0)
      let th2 = @simp.rewrite_rule(ns_th.concat(@list.List([@more_list.table_suc(), @more_list.table_0(), @lists.append()])))(th1)
      let t237 = @simp.rewrite_rule(@list.List([@real.real_inv_1()]))
      let bound_th_1 = t237(reduce_rule(th2))
      let poly_tms = find_poly_f(@kernel.concl(bound_th_1))
      let cs_tms = @lib.map(fn(x238 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rand(@kernel.rator(x238))
      }, poly_tms)
      let cs_lists = @lib.map(@poly_eval.mk_poly_coeffs(pp), cs_tms)
      (bound_th_1, @lib.zip(cs_tms, cs_lists))
    }
  }
}

///|
/// `n_of_p_atn`
pub fn n_of_p_atn(x239 : Double, x240 : Int64, x241 : (Int64) -> Bool raise) -> Int64 raise {
  let x = x239
  let pp = x240
  let cond = x241
  let t242 = Int64::to_double(((-(pp)) - 1L))
  let t = @lib.float_pow(Int64::to_double(@arith_num.arith_base()), t242)
  fn try_i(x243 : Int64) -> Int64 raise {
    let i = x243
    let _ = if (i > 50L) {
      raise Failure("n_of_p_atn: cannot find i")
    } else {
      ()
    }
    if cond(i) {
      let d = Int64::to_double(((2L * i) + 1L))
      let r = (@lib.float_pow(x, d) / d)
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
/// `mk_atn_upper`
pub fn mk_atn_upper(x244 : Int64) -> ((@kernel.Thm, (@kernel.Term, @list.List[@poly_eval.PolyCoeff]), (@kernel.Term, @list.List[@poly_eval.PolyCoeff]))) raise {
  let pp = x244
  let n = n_of_p_atn(0.125, pp, fn(x245 : Int64) -> Bool raise {
    let i = x245
    ((i & 1L) == 0L)
  })
  let t246 = (pp + 1L)
  let (bound_th0, css) = mk_bound_tables(@atn.atn_poly_pos_upper_bound())(t246)(n)
  let (cs1, cs2) = @misc_functions.pair_of_list(css)
  let t247 = @simp.pure_rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp())]))
  let rule2 : (@kernel.Thm) -> @kernel.Thm raise = fn(x249 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x248 : @kernel.Thm) -> @kernel.Thm raise {
      @bool.undisch_all(t247(x248))
    })(@bool.spec_all(x249))
  }
  let bound_th1 = @kernel.inst_rule(@list.List([(@misc_vars.t_var_real(), @misc_vars.x_var_real())]), bound_th0)
  let bound_th = rule2(@drule.match_mp(bound_high_transformation())(bound_th1))
  (bound_th, cs1, cs2)
}

///|
/// `mk_atn_lower`
pub fn mk_atn_lower(x250 : Int64) -> ((@kernel.Thm, (@kernel.Term, @list.List[@poly_eval.PolyCoeff]), (@kernel.Term, @list.List[@poly_eval.PolyCoeff]))) raise {
  let pp = x250
  let n = n_of_p_atn(0.125, pp, fn(x251 : Int64) -> Bool raise {
    let i = x251
    ((i & 1L) == 1L)
  })
  let t252 = (pp + 1L)
  let (bound_th0, css) = mk_bound_tables(@atn.atn_poly_pos_lower_bound())(t252)(n)
  let (cs1, cs2) = @misc_functions.pair_of_list(css)
  let t253 = @simp.pure_rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp())]))
  let rule2 : (@kernel.Thm) -> @kernel.Thm raise = fn(x255 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x254 : @kernel.Thm) -> @kernel.Thm raise {
      @bool.undisch_all(t253(x254))
    })(@bool.spec_all(x255))
  }
  let bound_th1 = @kernel.inst_rule(@list.List([(@misc_vars.t_var_real(), @misc_vars.x_var_real())]), bound_th0)
  let bound_th = rule2(@drule.match_mp(bound_low_transformation())(bound_th1))
  (bound_th, cs1, cs2)
}

///|
/// float_atn_pos_high
fn step_17() -> Unit raise {
  let atn_upper_table = @lib.array_init(21L, mk_atn_upper)
  float_atn_pos_high_c.set(fn(x256 : Int64) -> ((@kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) raise) raise {
    let pp = x256
    fn(x257 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
      let x_tm = x257
      fn(x258 : @kernel.Thm) -> @kernel.Thm raise {
        let x_th = x258
        let (bound_th, cs1, cs2) = @lib.array_get(atn_upper_table, @lib.int64_to_int(pp))
        let pp_1 = (pp + 1L)
        let h4 = eval_halfatn4_pos_hi(pp_1, x_th)
        let t_tm = @kernel.rand(@kernel.rand(@kernel.concl(h4)))
        let t_pow4_high = @poly_eval.eval_pow4_high(pp_1)(t_tm)
        let (t_pow2_low, t_pow4_low) = @poly_eval.eval_pow2_pow4_low(pp_1)(t_tm)
        let p1_high = @poly_eval.eval_high_poly_f_pos_pos(pp_1)(cs1)(t_pow4_high)
        let p2_low = @poly_eval.eval_low_poly_f_pos_pos(pp_1)(cs2)(t_pow4_low)
        let a_tm = @kernel.rand(@kernel.rand(@kernel.concl(p1_high)))
        let b_tm = @kernel.rand(@kernel.rator(@kernel.concl(p2_low)))
        let m_tm = @kernel.rand(@kernel.rator(@kernel.concl(t_pow2_low)))
        let n_le_mb = @arith_float.float_mul_lo_v1(pp_1)(m_tm)(b_tm)
        let n_tm = @kernel.rand(@kernel.rator(@kernel.concl(n_le_mb)))
        let an_le_c = @arith_float.float_sub_hi_v1(pp_1)(a_tm)(n_tm)
        let c_tm = @kernel.rand(@kernel.concl(an_le_c))
        let tc_le_r = @arith_float.float_mul_hi_v1(pp_1)(t_tm)(c_tm)
        let r_tm = @kernel.rand(@kernel.concl(tc_le_r))
        let r16_le_hi = @arith_float.float_mul_hi_v1(pp_1)(float16())(r_tm)
        let hi_tm = @kernel.rand(@kernel.concl(r16_le_hi))
        let cmp_1 = @arith_float.float_lt_v1(t_tm)(@more_float.one_float())
        if ((fn(x261 : @kernel.Term) -> String raise {
          (fn(x260 : @kernel.Term) -> String raise {
            (fn(x259 : (String, @kernel.HolType)) -> String raise {
              x259.0
            })(@kernel.dest_const(x260))
          })(@kernel.rand(x261))
        })((fn(x262 : @kernel.Thm) -> @kernel.Term raise {
          @kernel.concl(x262)
        })(cmp_1)) == "F") {
          raise Failure(("float_atn_pos_high: t >= 1: " + @printer.string_of_term(x_tm)))
        } else {
          let th0 = @kernel.inst_rule(@list.List([(a_tm, @misc_vars.a_var_real()), (b_tm, @misc_vars.b_var_real()), (c_tm, @misc_vars.c_var_real()), (n_tm, @misc_vars.n_var_real()), (m_tm, @misc_vars.m_var_real()), (r_tm, @misc_vars.r_var_real()), (x_tm, @misc_vars.x_var_real()), (t_tm, @misc_vars.t_var_real()), (hi_tm, @misc_vars.hi_var_real())]), bound_th)
          @lib.itlist(@misc_functions.my_prove_hyp, @list.List([p1_high, p2_low, t_pow2_low, n_le_mb, an_le_c, tc_le_r, r16_le_hi, cmp_1, h4]), th0)
        }
      }
    }
  })
}

///|
let float_atn_pos_high_c : @lib.Cell[(Int64) -> ((@kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) raise) raise] = @lib.Cell::new("float_atn_pos_high")

///|
/// `float_atn_pos_high`
pub fn float_atn_pos_high(x : Int64) -> ((@kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) raise) raise {
  (float_atn_pos_high_c.get())(x)
}

///|
/// float_atn_pos_low
fn step_18() -> Unit raise {
  let atn_lower_table = @lib.array_init(21L, mk_atn_lower)
  float_atn_pos_low_c.set(fn(x263 : Int64) -> ((@kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) raise) raise {
    let pp = x263
    fn(x264 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
      let x_tm = x264
      fn(x265 : @kernel.Thm) -> @kernel.Thm raise {
        let x_th = x265
        let (bound_th, cs1, cs2) = @lib.array_get(atn_lower_table, @lib.int64_to_int(pp))
        let pp_1 = (pp + 1L)
        let h4 = eval_halfatn4_pos_lo(pp_1, x_th)
        let t_tm = @kernel.rand(@kernel.rator(@kernel.concl(h4)))
        let t_pow4_low = @poly_eval.eval_pow4_low(pp_1)(t_tm)
        let (t_pow2_high, t_pow4_high) = @poly_eval.eval_pow2_pow4_high(pp_1)(t_tm)
        let p1_low = @poly_eval.eval_low_poly_f_pos_pos(pp_1)(cs1)(t_pow4_low)
        let p2_high = @poly_eval.eval_high_poly_f_pos_pos(pp_1)(cs2)(t_pow4_high)
        let a_tm = @kernel.rand(@kernel.rator(@kernel.concl(p1_low)))
        let b_tm = @kernel.rand(@kernel.rand(@kernel.concl(p2_high)))
        let m_tm = @kernel.rand(@kernel.rand(@kernel.concl(t_pow2_high)))
        let mb_le_n = @arith_float.float_mul_hi_v1(pp_1)(m_tm)(b_tm)
        let n_tm = @kernel.rand(@kernel.concl(mb_le_n))
        let c_le_an = @arith_float.float_sub_lo_v1(pp_1)(a_tm)(n_tm)
        let c_tm = @kernel.rand(@kernel.rator(@kernel.concl(c_le_an)))
        let r_le_tc = @arith_float.float_mul_lo_v1(pp_1)(t_tm)(c_tm)
        let r_tm = @kernel.rand(@kernel.rator(@kernel.concl(r_le_tc)))
        let lo_le_r16 = @arith_float.float_mul_lo_v1(pp_1)(float16())(r_tm)
        let lo_tm = @kernel.rand(@kernel.rator(@kernel.concl(lo_le_r16)))
        if ((fn(x269 : @kernel.Term) -> String raise {
          (fn(x268 : @kernel.Term) -> String raise {
            (fn(x267 : @kernel.Term) -> String raise {
              (fn(x266 : (String, @kernel.HolType)) -> String raise {
                x266.0
              })(@kernel.dest_const(x267))
            })(@kernel.rand(x268))
          })(@kernel.rator(x269))
        })(@kernel.rator(lo_tm)) == "T") {
          let th0 = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (t_tm, @misc_vars.t_var_real())]), atn_low_trivial())
          @misc_functions.my_prove_hyp(h4, th0)
        } else {
          let cmp_1 = @arith_float.float_lt_v1(t_tm)(@more_float.one_float())
          if ((fn(x272 : @kernel.Term) -> String raise {
            (fn(x271 : @kernel.Term) -> String raise {
              (fn(x270 : (String, @kernel.HolType)) -> String raise {
                x270.0
              })(@kernel.dest_const(x271))
            })(@kernel.rand(x272))
          })((fn(x273 : @kernel.Thm) -> @kernel.Term raise {
            @kernel.concl(x273)
          })(cmp_1)) == "F") {
            raise Failure(("float_atn_pos_low: t >= 1: " + @printer.string_of_term(x_tm)))
          } else {
            let th0_1 = @kernel.inst_rule(@list.List([(a_tm, @misc_vars.a_var_real()), (b_tm, @misc_vars.b_var_real()), (c_tm, @misc_vars.c_var_real()), (n_tm, @misc_vars.n_var_real()), (m_tm, @misc_vars.m_var_real()), (r_tm, @misc_vars.r_var_real()), (x_tm, @misc_vars.x_var_real()), (t_tm, @misc_vars.t_var_real()), (lo_tm, @misc_vars.lo_var_real())]), bound_th)
            @lib.itlist(@misc_functions.my_prove_hyp, @list.List([p1_low, p2_high, t_pow2_high, mb_le_n, c_le_an, r_le_tc, lo_le_r16, cmp_1, h4]), th0_1)
          }
        }
      }
    }
  })
}

///|
let float_atn_pos_low_c : @lib.Cell[(Int64) -> ((@kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) raise) raise] = @lib.Cell::new("float_atn_pos_low")

///|
/// `float_atn_pos_low`
pub fn float_atn_pos_low(x : Int64) -> ((@kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) raise) raise {
  (float_atn_pos_low_c.get())(x)
}

///|
/// `float_atn_hi`
pub fn float_atn_hi(x274 : Int64, x275 : @kernel.Term) -> @kernel.Thm raise {
  let pp = x274
  let x_tm = x275
  let (s, n_tm, e_tm) = @arith_float.dest_float(x_tm)
  let x_th = @kernel.inst_rule(@list.List([(n_tm, @misc_vars.n_var_num()), (e_tm, @misc_vars.e_var_num())]), interval_pos_th())
  if (s == "F") {
    float_atn_pos_high(pp)(x_tm)(x_th)
  } else {
    let x_pos_tm = @kernel.rand(@kernel.rand(@kernel.concl(x_th)))
    let lo_th = float_atn_pos_low(pp)(x_pos_tm)(x_th)
    let lo_tm = @kernel.rand(@kernel.rator(@kernel.concl(lo_th)))
    let neg_lo = @more_float.float_neg(lo_tm)
    let hi_tm = @kernel.rand(@kernel.rator(@kernel.concl(neg_lo)))
    let th0 = @kernel.inst_rule(@list.List([(n_tm, @misc_vars.n_var_num()), (e_tm, @misc_vars.e_var_num()), (lo_tm, @misc_vars.lo_var_real()), (hi_tm, @misc_vars.hi_var_real())]), atn_neg_high())
    @misc_functions.my_prove_hyp(lo_th, @misc_functions.my_prove_hyp(neg_lo, th0))
  }
}

///|
/// `float_atn_lo`
pub fn float_atn_lo(x276 : Int64, x277 : @kernel.Term) -> @kernel.Thm raise {
  let pp = x276
  let x_tm = x277
  let (s, n_tm, e_tm) = @arith_float.dest_float(x_tm)
  let x_th = @kernel.inst_rule(@list.List([(n_tm, @misc_vars.n_var_num()), (e_tm, @misc_vars.e_var_num())]), interval_pos_th())
  if (s == "F") {
    float_atn_pos_low(pp)(x_tm)(x_th)
  } else {
    let x_pos_tm = @kernel.rand(@kernel.rand(@kernel.concl(x_th)))
    let hi_th = float_atn_pos_high(pp)(x_pos_tm)(x_th)
    let hi_tm = @kernel.rand(@kernel.concl(hi_th))
    let neg_hi = @more_float.float_neg(hi_tm)
    let lo_tm = @kernel.rand(@kernel.rator(@kernel.concl(neg_hi)))
    let th0 = @kernel.inst_rule(@list.List([(n_tm, @misc_vars.n_var_num()), (e_tm, @misc_vars.e_var_num()), (lo_tm, @misc_vars.lo_var_real()), (hi_tm, @misc_vars.hi_var_real())]), atn_neg_low())
    @misc_functions.my_prove_hyp(hi_th, @misc_functions.my_prove_hyp(neg_hi, th0))
  }
}

///|
/// `float_interval_atn`
pub fn float_interval_atn(x278 : Int64, x279 : @kernel.Thm) -> @kernel.Thm raise {
  let pp = x278
  let x_th = x279
  let (x_tm, bounds) = @interval_arith.dest_interval_arith(@kernel.concl(x_th))
  let (ltm, b_tm) = @kernel.dest_comb(bounds)
  let a_tm = @kernel.rand(ltm)
  let lo_th = float_atn_lo(pp, a_tm)
  let hi_th = float_atn_hi(pp, b_tm)
  let lo_tm = @kernel.rand(@kernel.rator(@kernel.concl(lo_th)))
  let hi_tm = @kernel.rand(@kernel.concl(hi_th))
  let th0 = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (a_tm, @misc_vars.a_var_real()), (b_tm, @misc_vars.b_var_real()), (lo_tm, @misc_vars.lo_var_real()), (hi_tm, @misc_vars.hi_var_real())]), atn_interval_th())
  @misc_functions.my_prove_hyp(x_th, @misc_functions.my_prove_hyp(lo_th, @misc_functions.my_prove_hyp(hi_th, th0)))
}

///|
let pi_approx_array_c : @lib.Cell[FixedArray[@kernel.Thm]] = @lib.Cell::new("pi_approx_array")

///|
/// `Atn_eval.pi_approx_array`
pub fn pi_approx_array() -> FixedArray[@kernel.Thm] {
  pi_approx_array_c.get()
}

///|
let pi2_approx_array_c : @lib.Cell[FixedArray[@kernel.Thm]] = @lib.Cell::new("pi2_approx_array")

///|
/// `Atn_eval.pi2_approx_array`
pub fn pi2_approx_array() -> FixedArray[@kernel.Thm] {
  pi2_approx_array_c.get()
}

///|
/// pi_approx_array, pi2_approx_array
fn step_19() -> Unit raise {
  let pp = 20L
  let x_th = @more_float.one_interval()
  let th1 = float_interval_atn(pp, x_th)
  let t280 = @arith_float.mk_float_interval_small_num(4L)
  let th2 = @arith_float.float_interval_mul(pp)(t280)(th1)
  let float_interval_pi = @simp.rewrite_rule(@list.List([@transcendentals.atn_1(), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(4) * (pi / real_of_num(4)) == pi"))]))(th2)
  let float_interval_pi2 = @arith_float.float_interval_div(pp, float_interval_pi, @more_float.two_interval())
  let pi = @lib.array_init(19L, fn(x281 : Int64) -> @kernel.Thm raise {
    let i = x281
    @arith_float.float_interval_round(i, float_interval_pi)
  })
  let pi2 = @lib.array_init(19L, fn(x282 : Int64) -> @kernel.Thm raise {
    let i_1 = x282
    @arith_float.float_interval_round(i_1, float_interval_pi2)
  })
  let (pi_approx_array, pi2_approx_array) = (pi, pi2)
  pi_approx_array_c.set(pi_approx_array)
  pi2_approx_array_c.set(pi2_approx_array)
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
}
