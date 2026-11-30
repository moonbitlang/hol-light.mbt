// Translated from upstream Formal_ineqs/trig/log_eval.hl; edit this file directly.

///|
/// Formal_ineqs/trig/log_eval.hl:38
fn step_1() -> Unit raise {
  @realax.prioritize_real(())
}

///|
/// th_rule
fn step_2() -> Unit raise {
  let t1 = @simp.pure_rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp())]))
  th_rule_c.set(fn(x3 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x2 : @kernel.Thm) -> @kernel.Thm raise {
      @bool.undisch_all(t1(x2))
    })(@bool.spec_all(x3))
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
/// log_interval
fn step_3() -> Unit raise {
  let t11 = @simp.asm_simp_tac(@list.List([@transcendentals.log_mono_le()]))
  let t12 = @tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("log((b : Real))")), t11)
  let t10 = @simp.asm_simp_tac(@list.List([@transcendentals.log_mono_le()]))
  let t13 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("log((a : Real))")), t10), t12])
  let t9 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t8 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (b : Real) && real_of_num(0) < (x : Real)"), fn(x5 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s6 = @tactics.assume_tac(x5)
    fn(x7 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s6(x7)
    }
  })
  let t14 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), @tactics.strip_tac), t8), @list.List([@int.asm_arith_tac, @tactics.all_tac])), @tactics.conj_tac), t9), t13)
  let t15 = (@term_syntax.parse_term("interval_arith((x : Real), ((a : Real), (b : Real))) && real_of_num(0) < a && (lo : Real) <= log(a) && log(b) <= (hi : Real) → interval_arith(log(x), (lo, hi))"), t14)
  log_interval_c.set(th_rule((fn(x4 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x4.0, x4.1)
  })(t15)))
}

///|
let log_interval_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("log_interval")

///|
/// `log_interval` (not in the signature of its module)
pub fn log_interval() -> @kernel.Thm {
  log_interval_c.get()
}

///|
/// log_reduce
fn step_4() -> Unit raise {
  let t17 = @simp.asm_simp_tac(@list.List([@transcendentals.log_div(), @transcendentals.real_exp_pos_lt(), @transcendentals.log_exp()]))
  let t16 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) + ((b : Real) - a) == b"))]))
  let t18 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t16), t17), @calc_rat.real_arith_tac)
  log_reduce_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ k : Real, real_of_num(0) < x → log(x) == log(real_of_num(1) + (x / exp(k) - real_of_num(1))) + k"), t18))
}

///|
let log_reduce_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("log_reduce")

///|
/// `log_reduce` (not in the signature of its module)
pub fn log_reduce() -> @kernel.Thm {
  log_reduce_c.get()
}

///|
/// log_reduce_exp_high
fn step_5() -> Unit raise {
  let t47 = @simp.asm_rewrite_tac(@list.List([]))
  let t46 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t45 = @simp.asm_simp_tac(@list.List([@realax.real_div(), @real.real_le_lmul_eq()]))
  let t44 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real) / (t : Real)"))
  let t43 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t42 = @simp.asm_rewrite_tac(@list.List([@realax.real_sub(), @real.real_le_radd()]))
  let t41 = @tactics.exists_tac(@term_syntax.parse_term("(r : Real) - real_of_num(1)"))
  let t40 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t39 = @simp.asm_simp_tac(@list.List([@transcendentals.log_mono_le(), @real.real_le_ladd()]))
  let t36 = @simp.asm_simp_tac(@list.List([@real.real_lt_div(), @transcendentals.real_exp_pos_lt()]))
  let t37 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) + ((b : Real) - a) == b"))])), t36)
  let t34 = @simp.asm_simp_tac(@list.List([@real.real_lt_div()]))
  let t33 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real) / (t : Real)"))
  let t35 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realarith.real_lte_trans()), t33), t34), @tactics.all_tac])
  let t38 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (r : Real)"), fn(x30 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s31 = @tactics.mp_tac(x30)
    fn(x32 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s31(x32)
    }
  }), t35), @int.asm_arith_tac), t37])), @tactics.all_tac])
  let t29 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < real_of_num(1) + (a : Real) && real_of_num(0) < real_of_num(1) + ((x : Real) / exp((k : Real)) - real_of_num(1))"), fn(x26 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s27 = @tactics.assume_tac(x26)
    fn(x28 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s27(x28)
    }
  })
  let t25 = @simp.asm_rewrite_tac(@list.List([]))
  let t24 = @tactics.exists_tac(@term_syntax.parse_term("log(real_of_num(1) + (a : Real))"))
  let t23 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t22 = @simp.asm_rewrite_tac(@list.List([@real.real_le_radd()]))
  let t21 = @tactics.exists_tac(@term_syntax.parse_term("(hi : Real) + (k : Real)"))
  let t20 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t19 = @simp.asm_simp_tac(@list.List([log_reduce()]))
  let t48 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t19), t20), t21), t22), t23), t24), t25), t29), t38), t39), t40), t41), t42), t43), t44), t45), t46), t47)
  log_reduce_exp_high_c.set(@tactics.prove(@term_syntax.parse_term("(t : Real) <= exp((k : Real)) && (x : Real) / t <= (r : Real) && r - real_of_num(1) <= (a : Real) && real_of_num(0) < x && real_of_num(0) < t && log(real_of_num(1) + a) <= (hi : Real) && hi + k <= (high : Real) → log(x) <= high"), t48))
}

///|
let log_reduce_exp_high_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("log_reduce_exp_high")

///|
/// `log_reduce_exp_high` (not in the signature of its module)
pub fn log_reduce_exp_high() -> @kernel.Thm {
  log_reduce_exp_high_c.get()
}

///|
/// log_reduce_exp_low
fn step_6() -> Unit raise {
  let t71 = @simp.asm_rewrite_tac(@list.List([@transcendentals.real_exp_pos_lt()]))
  let t70 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t69 = @simp.asm_simp_tac(@list.List([@realax.real_div(), @real.real_le_lmul_eq()]))
  let t68 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real) / (t : Real)"))
  let t67 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t66 = @simp.asm_rewrite_tac(@list.List([@realax.real_sub(), @real.real_le_radd()]))
  let t65 = @tactics.exists_tac(@term_syntax.parse_term("(r : Real) - real_of_num(1)"))
  let t64 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t63 = @simp.asm_simp_tac(@list.List([@transcendentals.log_mono_le(), @real.real_le_ladd()]))
  let t61 = @simp.asm_simp_tac(@list.List([@real.real_lt_div(), @transcendentals.real_exp_pos_lt()]))
  let t60 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) + ((b : Real) - a) == b"))]))
  let t62 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@int.asm_arith_tac, @tactics.all_tac])), t60), t61), @tactics.all_tac])
  let t59 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < real_of_num(1) + (a : Real) && real_of_num(0) < real_of_num(1) + ((x : Real) / exp((k : Real)) - real_of_num(1))"), fn(x56 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s57 = @tactics.assume_tac(x56)
    fn(x58 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s57(x58)
    }
  })
  let t55 = @simp.asm_rewrite_tac(@list.List([]))
  let t54 = @tactics.exists_tac(@term_syntax.parse_term("log(real_of_num(1) + (a : Real))"))
  let t53 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t52 = @simp.asm_rewrite_tac(@list.List([@real.real_le_radd()]))
  let t51 = @tactics.exists_tac(@term_syntax.parse_term("(lo : Real) + (k : Real)"))
  let t50 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t49 = @simp.asm_simp_tac(@list.List([log_reduce()]))
  let t72 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t49), t50), t51), t52), t53), t54), t55), t59), t62), t63), t64), t65), t66), t67), t68), t69), t70), t71)
  log_reduce_exp_low_c.set(@tactics.prove(@term_syntax.parse_term("exp((k : Real)) <= (t : Real) && (r : Real) <= (x : Real) / t && (a : Real) <= r - real_of_num(1) && real_of_num(0) < x && -real_of_num(1) < a && (lo : Real) <= log(real_of_num(1) + a) && (low : Real) <= lo + k → low <= log(x)"), t72))
}

///|
let log_reduce_exp_low_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("log_reduce_exp_low")

///|
/// `log_reduce_exp_low` (not in the signature of its module)
pub fn log_reduce_exp_low() -> @kernel.Thm {
  log_reduce_exp_low_c.get()
}

///|
/// log_reduce_simple_high
fn step_7() -> Unit raise {
  let t92 = @simp.asm_simp_tac(@list.List([@real.real_lt_div()]))
  let t91 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real) / (t : Real)"))
  let t93 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realarith.real_lte_trans()), t91), t92), @tactics.all_tac])
  let t90 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (r : Real)"), fn(x87 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s88 = @tactics.mp_tac(x87)
    fn(x89 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s88(x89)
    }
  })
  let t86 = @tactics.match_mp_tac(@transcendentals.log_le_strong())
  let t85 = @simp.asm_rewrite_tac(@list.List([]))
  let t80 = @term_syntax.parse_term("(b : Real)")
  let t81 = @term_syntax.parse_term("(a : Real)")
  let t82 = @term_syntax.parse_term("(a : Real)")
  let t83 = @term_syntax.parse_term("(t : Real)")
  let t84 = @tactics.map_every(fn(x77 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s78 = @tactics.exists_tac(x77)
    fn(x79 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s78(x79)
    }
  }, @list.List([@term_syntax.parse_term("(r : Real)"), t83, t82, t81, t80]))
  let t76 = @tactics.match_mp_tac(@bool.gen_all(log_reduce_exp_high()))
  let t94 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t76), t84), t85), t86), t90), t93), @int.asm_arith_tac)
  let t95 = (@term_syntax.parse_term("(t : Real) <= exp((b : Real)) && (x : Real) / t <= (r : Real) && r - real_of_num(1) <= (a : Real) && real_of_num(0) < x && real_of_num(0) < t && a + b <= (high : Real) → log(x) <= high"), t94)
  let t73 = @simp.rewrite_rule(@list.List([@equal.gsym(@more_float.float1_eq())]))
  log_reduce_simple_high_c.set((fn(x74 : @kernel.Thm) -> @kernel.Thm raise {
    th_rule(t73(x74))
  })((fn(x75 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x75.0, x75.1)
  })(t95)))
}

///|
let log_reduce_simple_high_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("log_reduce_simple_high")

///|
/// `log_reduce_simple_high` (not in the signature of its module)
pub fn log_reduce_simple_high() -> @kernel.Thm {
  log_reduce_simple_high_c.get()
}

///|
/// log_reduce_simple_low
fn step_8() -> Unit raise {
  let t107 = @simp.asm_simp_tac(@list.List([@transcendentals.log_mono_le()]))
  let t105 = @simp.asm_simp_tac(@list.List([]))
  let t106 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), @real.real_lt_inv())), t105), @int.asm_arith_tac), @tactics.all_tac])
  let t104 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < inv((x : Real)) && real_of_num(0) < (t : Real)"), fn(x101 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s102 = @tactics.assume_tac(x101)
    fn(x103 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s102(x103)
    }
  })
  let t100 = @tactics.exists_tac(@term_syntax.parse_term("log((t : Real))"))
  let t99 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t98 = @simp.asm_simp_tac(@list.List([@equal.gsym(@transcendentals.log_inv()), @calc_int.real_neg_neg()]))
  let t97 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) <= (b : Real)) == (-b <= -a)"))]))
  let t108 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t97), t98), t99), t100), t104), t106), t107)
  let t109 = (@term_syntax.parse_term("inv((x : Real)) <= (t : Real) && log(t) <= (r : Real) && (low : Real) == -r && real_of_num(0) < x → low <= log(x)"), t108)
  log_reduce_simple_low_c.set(th_rule((fn(x96 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x96.0, x96.1)
  })(t109)))
}

///|
let log_reduce_simple_low_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("log_reduce_simple_low")

///|
/// `log_reduce_simple_low` (not in the signature of its module)
pub fn log_reduce_simple_low() -> @kernel.Thm {
  log_reduce_simple_low_c.get()
}

///|
/// `float_log_hi`
pub fn float_log_hi(x110 : Int64, x111 : @kernel.Term) -> @kernel.Thm raise {
  let pp = x110
  let x_tm = x111
  let pp_1 = (pp + 1L)
  let x_gt0 = @bool.eqt_elim(@arith_float.float_gt0_v1(x_tm))
  let f = @lib.float_log(@more_float.float_of_float_tm(x_tm))
  let b_tm = @more_float.float_tm_of_float(pp_1)(f)
  let exp_lo = @exp_eval.float_exp_lo(pp_1, b_tm)
  let t_tm = @kernel.rand(@kernel.rator(@kernel.concl(exp_lo)))
  let t_gt0 = @bool.eqt_elim(@arith_float.float_gt0_v1(t_tm))
  let xt_le_r = @arith_float.float_div_hi_v1(pp_1)(x_tm)(t_tm)
  let r_tm = @kernel.rand(@kernel.concl(xt_le_r))
  let r1_le_a = @arith_float.float_sub_hi_v1(pp_1)(r_tm)(@more_float.one_float())
  let a_tm = @kernel.rand(@kernel.concl(r1_le_a))
  let ab_le_high = @arith_float.float_add_hi_v1(pp_1)(a_tm)(b_tm)
  let high_tm = @kernel.rand(@kernel.concl(ab_le_high))
  let th0 = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (x_tm, @misc_vars.x_var_real()), (t_tm, @misc_vars.t_var_real()), (r_tm, @misc_vars.r_var_real()), (b_tm, @misc_vars.b_var_real()), (a_tm, @misc_vars.a_var_real()), (high_tm, @misc_vars.high_var_real())]), log_reduce_simple_high())
  @lib.itlist(@misc_functions.my_prove_hyp, @list.List([exp_lo, xt_le_r, r1_le_a, ab_le_high, x_gt0, t_gt0]), th0)
}

///|
/// `float_log_lo`
pub fn float_log_lo(x112 : Int64, x113 : @kernel.Term) -> @kernel.Thm raise {
  let pp = x112
  let x_tm = x113
  let x_gt0 = @bool.eqt_elim(@arith_float.float_gt0_v1(x_tm))
  let inv_x = @more_float.float_inv_hi((pp + 1L))(x_tm)
  let t_tm = @kernel.rand(@kernel.concl(inv_x))
  let log_t = float_log_hi(pp, t_tm)
  let r_tm = @kernel.rand(@kernel.concl(log_t))
  let low_eq = @more_float.float_neg(r_tm)
  let low_tm = @kernel.rand(@kernel.rator(@kernel.concl(low_eq)))
  let th0 = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (t_tm, @misc_vars.t_var_real()), (r_tm, @misc_vars.r_var_real()), (low_tm, @misc_vars.low_var_real())]), log_reduce_simple_low())
  @lib.itlist(@misc_functions.my_prove_hyp, @list.List([inv_x, log_t, low_eq, x_gt0]), th0)
}

///|
/// `float_interval_log`
pub fn float_interval_log(x114 : Int64, x115 : @kernel.Thm) -> @kernel.Thm raise {
  let pp = x114
  let x_th = x115
  let (x_tm, a_tm, b_tm) = @arith_float.dest_float_interval(@kernel.concl(x_th))
  let a_gt0 = @bool.eqt_elim(@arith_float.float_gt0_v1(a_tm))
  let log_lo = float_log_lo(pp, a_tm)
  let log_hi = float_log_hi(pp, b_tm)
  let lo_tm = @kernel.rand(@kernel.rator(@kernel.concl(log_lo)))
  let hi_tm = @kernel.rand(@kernel.concl(log_hi))
  let th0 = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (a_tm, @misc_vars.a_var_real()), (b_tm, @misc_vars.b_var_real()), (lo_tm, @misc_vars.lo_var_real()), (hi_tm, @misc_vars.hi_var_real())]), log_interval())
  @lib.itlist(@misc_functions.my_prove_hyp, @list.List([x_th, log_lo, log_hi, a_gt0]), th0)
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
}
