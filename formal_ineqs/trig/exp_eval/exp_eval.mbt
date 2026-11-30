// Translated from upstream Formal_ineqs/trig/exp_eval.hl; edit this file directly.

///|
/// Formal_ineqs/trig/exp_eval.hl:39
fn step_1() -> Unit raise {
  @realax.prioritize_real(())
}

///|
/// exp_max_x
fn step_2() -> Unit raise {
  exp_max_x_c.set(1.0)
}

///|
let exp_max_x_c : @lib.Cell[Double] = @lib.Cell::new("exp_max_x")

///|
/// `exp_max_x` (not in the signature of its module)
pub fn exp_max_x() -> Double {
  exp_max_x_c.get()
}

///|
/// th_rule
fn step_3() -> Unit raise {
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
/// exp_interval
fn step_4() -> Unit raise {
  let t9 = @simp.asm_rewrite_tac(@list.List([@transcendentals.real_exp_mono_le()]))
  let t8 = @tactics.exists_tac(@term_syntax.parse_term("exp((b : Real))"))
  let t10 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t8), t9)
  let t7 = @simp.asm_rewrite_tac(@list.List([@transcendentals.real_exp_mono_le()]))
  let t6 = @tactics.exists_tac(@term_syntax.parse_term("exp((a : Real))"))
  let t11 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t6), t7), t10])
  let t5 = @tactics.repeat_tac(@tactics.strip_tac)
  let t12 = @tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), t5), t11)
  let t13 = (@term_syntax.parse_term("interval_arith((x : Real), ((a : Real), (b : Real))) && (lo : Real) <= exp(a) && exp(b) <= (hi : Real) → interval_arith(exp(x), (lo, hi))"), t12)
  exp_interval_c.set(th_rule((fn(x4 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x4.0, x4.1)
  })(t13)))
}

///|
let exp_interval_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("exp_interval")

///|
/// `exp_interval` (not in the signature of its module)
pub fn exp_interval() -> @kernel.Thm {
  exp_interval_c.get()
}

///|
/// bound_pos_low_trans
fn step_5() -> Unit raise {
  let t14 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), @calc_rat.real_arith_tac)
  bound_pos_low_trans_c.set(@tactics.prove(@term_syntax.parse_term("(a : Real) <= (e : Real) → interval_arith((r : Real), (real_of_num(0), a)) → r <= e"), t14))
}

///|
let bound_pos_low_trans_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("bound_pos_low_trans")

///|
/// `bound_pos_low_trans` (not in the signature of its module)
pub fn bound_pos_low_trans() -> @kernel.Thm {
  bound_pos_low_trans_c.get()
}

///|
/// bound_neg_low_trans
fn step_6() -> Unit raise {
  let t29 = @simp.asm_rewrite_tac(@list.List([@realax.real_le_refl()]))
  let t28 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t27 = @simp.asm_rewrite_tac(@list.List([]))
  let t26 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real) * (b : Real)"))
  let t25 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t24 = @simp.asm_rewrite_tac(@list.List([@calc_int.real_le_neg2()]))
  let t23 = @tactics.match_mp_tac(@real.real_le_add2())
  let t22 = @simp.rewrite_tac(@list.List([@realax.real_sub()]))
  let t21 = @simp.asm_rewrite_tac(@list.List([]))
  let t20 = @tactics.exists_tac(@term_syntax.parse_term("(p1 : Real) - (x : Real) * (p2 : Real)"))
  let t19 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t18 = @simp.asm_rewrite_tac(@list.List([]))
  let t17 = @tactics.exists_tac(@term_syntax.parse_term("(a : Real) - (n : Real)"))
  let t16 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t15 = @tactics.repeat_tac(@tactics.strip_tac)
  let t30 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), t15), t16), t17), t18), t19), t20), t21), t22), t23), t24), t25), t26), t27), t28), t29)
  bound_neg_low_trans_c.set(@tactics.prove(@term_syntax.parse_term("(p1 : Real) - (x : Real) * (p2 : Real) <= (e : Real) → interval_arith((a : Real), (real_of_num(0), p1)) && interval_arith(p2, (real_of_num(0), (b : Real))) && real_of_num(0) <= x && x * b <= (n : Real) && (r : Real) <= a - n → r <= e"), t30))
}

///|
let bound_neg_low_trans_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("bound_neg_low_trans")

///|
/// `bound_neg_low_trans` (not in the signature of its module)
pub fn bound_neg_low_trans() -> @kernel.Thm {
  bound_neg_low_trans_c.get()
}

///|
/// bound_neg_high_trans
fn step_7() -> Unit raise {
  let t45 = @simp.asm_rewrite_tac(@list.List([@realax.real_le_refl()]))
  let t44 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t43 = @simp.asm_rewrite_tac(@list.List([]))
  let t42 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real) * (b : Real)"))
  let t41 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t40 = @simp.asm_rewrite_tac(@list.List([@calc_int.real_le_neg2()]))
  let t39 = @tactics.match_mp_tac(@real.real_le_add2())
  let t38 = @simp.rewrite_tac(@list.List([@realax.real_sub()]))
  let t37 = @simp.asm_rewrite_tac(@list.List([]))
  let t36 = @tactics.exists_tac(@term_syntax.parse_term("(p1 : Real) - (x : Real) * (p2 : Real)"))
  let t35 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t34 = @simp.asm_rewrite_tac(@list.List([]))
  let t33 = @tactics.exists_tac(@term_syntax.parse_term("(a : Real) - (n : Real)"))
  let t32 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t31 = @tactics.repeat_tac(@tactics.strip_tac)
  let t46 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), t31), t32), t33), t34), t35), t36), t37), t38), t39), t40), t41), t42), t43), t44), t45)
  bound_neg_high_trans_c.set(@tactics.prove(@term_syntax.parse_term("(e : Real) <= (p1 : Real) - (x : Real) * (p2 : Real) → interval_arith(p1, (real_of_num(0), (a : Real))) && interval_arith((b : Real), (real_of_num(0), p2)) && real_of_num(0) <= x && (n : Real) <= x * b && a - n <= (r : Real) → e <= r"), t46))
}

///|
let bound_neg_high_trans_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("bound_neg_high_trans")

///|
/// `bound_neg_high_trans` (not in the signature of its module)
pub fn bound_neg_high_trans() -> @kernel.Thm {
  bound_neg_high_trans_c.get()
}

///|
/// exp_neg_low
fn step_8() -> Unit raise {
  let t48 = @simp.rewrite_tac(@list.List([@float_theory.float_neg()]))
  let t49 = (@term_syntax.parse_term("(r : Real) <= exp(-float_num(false, (n : Num), (e : Num))) → r <= exp(float_num(true, n, e))"), t48)
  exp_neg_low_c.set(th_rule((fn(x47 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x47.0, x47.1)
  })(t49)))
}

///|
let exp_neg_low_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("exp_neg_low")

///|
/// `exp_neg_low` (not in the signature of its module)
pub fn exp_neg_low() -> @kernel.Thm {
  exp_neg_low_c.get()
}

///|
/// exp_neg_high
fn step_9() -> Unit raise {
  let t51 = @simp.rewrite_tac(@list.List([@float_theory.float_neg()]))
  let t52 = (@term_syntax.parse_term("exp(-float_num(false, (n : Num), (e : Num))) <= (r : Real) → exp(float_num(true, n, e)) <= r"), t51)
  exp_neg_high_c.set(th_rule((fn(x50 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x50.0, x50.1)
  })(t52)))
}

///|
let exp_neg_high_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("exp_neg_high")

///|
/// `exp_neg_high` (not in the signature of its module)
pub fn exp_neg_high() -> @kernel.Thm {
  exp_neg_high_c.get()
}

///|
/// exp_pos_high
fn step_10() -> Unit raise {
  let t67 = @simp.asm_rewrite_tac(@list.List([]))
  let t66 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t65 = @simp.once_rewrite_tac(@list.List([@transcendentals.real_exp_neg()]))
  let t64 = @simp.gen_rewrite_tac(fn(x63 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x57 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s58 = @equal.land_conv(x57)
      fn(x59 : @kernel.Term) -> @kernel.Thm raise {
        s58(x59)
      }
    })((fn(x60 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s61 = @equal.rand_conv(x60)
      fn(x62 : @kernel.Term) -> @kernel.Thm raise {
        s61(x62)
      }
    })(x63))
  }, @list.List([@equal.gsym(@calc_int.real_neg_neg())]))
  let t56 = @simp.asm_rewrite_tac(@list.List([]))
  let t55 = @tactics.exists_tac(@term_syntax.parse_term("inv((t : Real))"))
  let t54 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t68 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t54), t55), t56), t64), t65), t66), t67)
  let t69 = (@term_syntax.parse_term("real_of_num(0) < (t : Real) && t <= exp(-(x : Real)) && inv(t) <= (r : Real) → exp(x) <= r"), t68)
  exp_pos_high_c.set(th_rule((fn(x53 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x53.0, x53.1)
  })(t69)))
}

///|
let exp_pos_high_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("exp_pos_high")

///|
/// `exp_pos_high` (not in the signature of its module)
pub fn exp_pos_high() -> @kernel.Thm {
  exp_pos_high_c.get()
}

///|
/// exp_reduce_low
fn step_11() -> Unit raise {
  let t91 = @simp.asm_simp_tac(@list.List([@real.real_div_refl(), @realarith.real_mul_rid(), @realax.real_le_refl()]))
  let t90 = @tactics.subgoal_then(@term_syntax.parse_term("!((t : Real) == real_of_num(0))"), fn(x87 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s88 = @tactics.assume_tac(x87)
    fn(x89 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s88(x89)
    }
  })
  let t86 = @calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * ((b : Real) / a) == b * (a / a)"))
  let t92 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@equal.gsym(@transcendentals.real_exp_n()), t86])), t90), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t91)
  let t85 = @simp.asm_rewrite_tac(@list.List([@transcendentals.real_exp_mono_le()]))
  let t84 = @tactics.exists_tac(@term_syntax.parse_term("exp((y : Real))"))
  let t83 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t82 = @simp.asm_rewrite_tac(@list.List([]))
  let t93 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.real_pow_le2()), t82), t83), t84), t85), t92])
  let t81 = @tactics.exists_tac(@term_syntax.parse_term("pow(exp((x : Real) / (t : Real)), (k : Num))"))
  let t80 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t79 = @simp.asm_rewrite_tac(@list.List([]))
  let t78 = @tactics.exists_tac(@term_syntax.parse_term("pow((lo : Real), (k : Num))"))
  let t77 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t76 = @tactics.disch_then(fn(x75 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x72 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s73 = @tactics.assume_tac(x72)
      fn(x74 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s73(x74)
      }
    })(@equal.sym(x75))
  })
  let t71 = @tactics.undisch_tac(@term_syntax.parse_term("(t : Real) == real_of_num((k : Num))"))
  let t94 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t71), t76), t77), t78), t79), t80), t81), @tactics.conj_tac), t93)
  let t95 = (@term_syntax.parse_term("real_of_num(0) < (t : Real) && t == real_of_num((k : Num)) && (y : Real) <= (x : Real) / t && (lo : Real) <= exp(y) && (low : Real) <= pow(lo, k) && real_of_num(0) <= lo → low <= exp(x)"), t94)
  exp_reduce_low_c.set(th_rule((fn(x70 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x70.0, x70.1)
  })(t95)))
}

///|
let exp_reduce_low_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("exp_reduce_low")

///|
/// `exp_reduce_low` (not in the signature of its module)
pub fn exp_reduce_low() -> @kernel.Thm {
  exp_reduce_low_c.get()
}

///|
/// exp_reduce_high
fn step_12() -> Unit raise {
  let t117 = @simp.asm_rewrite_tac(@list.List([@transcendentals.real_exp_mono_le()]))
  let t116 = @tactics.exists_tac(@term_syntax.parse_term("exp((y : Real))"))
  let t115 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t114 = @simp.rewrite_tac(@list.List([@transcendentals.real_exp_pos_le()]))
  let t118 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.real_pow_le2()), t114), t115), t116), t117)
  let t113 = @simp.asm_simp_tac(@list.List([@real.real_div_refl(), @realarith.real_mul_rid(), @realax.real_le_refl()]))
  let t112 = @tactics.subgoal_then(@term_syntax.parse_term("!((t : Real) == real_of_num(0))"), fn(x109 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s110 = @tactics.assume_tac(x109)
    fn(x111 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s110(x111)
    }
  })
  let t108 = @calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * ((b : Real) / a) == b * (a / a)"))
  let t119 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@equal.gsym(@transcendentals.real_exp_n()), t108])), t112), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t113), t118])
  let t107 = @tactics.exists_tac(@term_syntax.parse_term("pow(exp((x : Real) / (t : Real)), (k : Num))"))
  let t106 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t105 = @simp.asm_rewrite_tac(@list.List([]))
  let t104 = @tactics.exists_tac(@term_syntax.parse_term("pow((hi : Real), (k : Num))"))
  let t103 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t102 = @tactics.disch_then(fn(x101 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x98 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s99 = @tactics.assume_tac(x98)
      fn(x100 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s99(x100)
      }
    })(@equal.sym(x101))
  })
  let t97 = @tactics.undisch_tac(@term_syntax.parse_term("(t : Real) == real_of_num((k : Num))"))
  let t120 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t97), t102), t103), t104), t105), t106), t107), @tactics.conj_tac), t119)
  let t121 = (@term_syntax.parse_term("real_of_num(0) < (t : Real) && t == real_of_num((k : Num)) && (x : Real) / t <= (y : Real) && exp(y) <= (hi : Real) && pow(hi, k) <= (high : Real) → exp(x) <= high"), t120)
  exp_reduce_high_c.set(th_rule((fn(x96 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x96.0, x96.1)
  })(t121)))
}

///|
let exp_reduce_high_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("exp_reduce_high")

///|
/// `exp_reduce_high` (not in the signature of its module)
pub fn exp_reduce_high() -> @kernel.Thm {
  exp_reduce_high_c.get()
}

///|
/// `mk_exp_bound_tables`
pub fn mk_exp_bound_tables(x122 : @kernel.Thm) -> ((Int64) -> ((Int64) -> (@kernel.Thm, @list.List[(@kernel.Term, @list.List[@poly_eval.PolyCoeff])]) raise) raise) raise {
  let exp_bound_th = x122
  let t128 = @simp.rewrite_rule(@list.List([@poly.alt_sum_eq_poly_f(), @realax.real_div()]))
  let t126 = @simp.rewrite_rule(@list.List([@poly.sum_eq_poly_f()]))
  let t124 = @simp.rewrite_rule(@list.List([@poly.poly_f_even(), @poly.poly_f_odd(), @equal.gsym(@realarith.real_pow_2()), @real.real_pow_pow()]))
  let exp_bound = (fn(x127 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x125 : @kernel.Thm) -> @kernel.Thm raise {
      @bool.spec_all(t124(x125))
    })(t126(x127))
  })(t128(exp_bound_th))
  let t129 = @equal.depth_conv(@equal.first_conv(@list.List([@calc_num.num_suc_conv, @calc_num.num_add_conv, @calc_num.num_mult_conv])))
  let reduce_rule : (@kernel.Thm) -> @kernel.Thm raise = (x130 : @kernel.Thm) => @equal.conv_rule(t129, x130)
  let find_poly_f : (@kernel.Term) -> @list.List[@kernel.Term] raise = fn(x135 : @kernel.Term) -> @list.List[@kernel.Term] raise {
    (fn(x131 : @list.List[@kernel.Term]) -> @list.List[@kernel.Term] raise {
      @lib.rev(x131)
    })(((x134 : @kernel.Term) => @basics.find_terms(fn(x132 : @kernel.Term) -> Bool raise {
      let tm = x132
      try {
        let t133 = @term_syntax.parse_term("poly_f")
        (@kernel.rator(@kernel.rator(tm)) == t133)
      } catch {
        Failure(_) => false
        e => raise e
      }
    }, x134))(x135))
  }
  fn(x136 : Int64) -> ((Int64) -> (@kernel.Thm, @list.List[(@kernel.Term, @list.List[@poly_eval.PolyCoeff])]) raise) raise {
    let pp = x136
    fn(x137 : Int64) -> (@kernel.Thm, @list.List[(@kernel.Term, @list.List[@poly_eval.PolyCoeff])]) raise {
      let n = x137
      let n_tm = @nums.mk_small_numeral(n)
      let th0 = @kernel.inst_rule(@list.List([(n_tm, @misc_vars.n_var_num())]), exp_bound)
      let th1 = @equal.conv_rule(@calc_num.num_reduce_conv, th0)
      let poly_tms0 = find_poly_f(@kernel.concl(th1))
      let t138 = @equal.redepth_conv(@calc_num.num_conv)
      let ns_th = @lib.map(fn(x141 : @kernel.Term) -> @kernel.Thm raise {
        (fn(x140 : @kernel.Term) -> @kernel.Thm raise {
          (fn(x139 : @kernel.Term) -> @kernel.Thm raise {
            t138(@kernel.rand(x139))
          })(@kernel.rand(x140))
        })(@kernel.rator(x141))
      }, poly_tms0)
      let th2 = @simp.rewrite_rule(ns_th.concat(@list.List([@more_list.table_suc(), @more_list.table_0(), @lists.append()])))(th1)
      let bound_th = reduce_rule(th2)
      let poly_tms = find_poly_f(@kernel.concl(bound_th))
      let cs_tms = @lib.map(fn(x142 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rand(@kernel.rator(x142))
      }, poly_tms)
      let cs_lists = @lib.map(@poly_eval.mk_poly_coeffs(pp), cs_tms)
      (bound_th, @lib.zip(cs_tms, cs_lists))
    }
  }
}

///|
/// `x_pow_over_fact`
pub fn x_pow_over_fact(x143 : Double, x144 : Int64) -> Double raise {
  let x = x143
  let k = x144
  if (k <= 0L) {
    1.0
  } else {
    let t145 = x_pow_over_fact(x, (k - 1L))
    ((x / Int64::to_double(k)) * t145)
  }
}

///|
/// `n_of_p_exp`
pub fn n_of_p_exp(x146 : Double, x147 : Int64, x148 : (Int64) -> Bool raise) -> Int64 raise {
  let x = x146
  let pp = x147
  let cond = x148
  let t149 = Int64::to_double(((-(pp)) - 1L))
  let t = @lib.float_pow(Int64::to_double(@arith_num.arith_base()), t149)
  fn try_i(x150 : Int64) -> Int64 raise {
    let i = x150
    let _ = if (i > 50L) {
      raise Failure("n_of_p_exp: cannot find i")
    } else {
      ()
    }
    if cond(i) {
      let r = x_pow_over_fact(x, i)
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
/// `mk_exp_pos_lower`
pub fn mk_exp_pos_lower(x151 : Int64) -> ((@kernel.Thm, (@kernel.Term, @list.List[@poly_eval.PolyCoeff]))) raise {
  let pp = x151
  let n = n_of_p_exp(exp_max_x(), pp, fn(x152 : Int64) -> Bool raise {
    let i = x152
    true
  })
  let t153 = (pp + 1L)
  let (bound_th0, css) = mk_exp_bound_tables(@exp_log.exp_pos_poly_lower_bound())(t153)(n)
  let cs1 = @lib.hd(css)
  let t154 = @simp.rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp())]))
  let rule2 : (@kernel.Thm) -> @kernel.Thm raise = fn(x156 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x155 : @kernel.Thm) -> @kernel.Thm raise {
      @bool.undisch_all(t154(x155))
    })(@bool.spec_all(x156))
  }
  let t157 = @drule.match_mp(bound_pos_low_trans())
  let bound_th = (fn(x158 : @kernel.Thm) -> @kernel.Thm raise {
    rule2(t157(x158))
  })(@bool.undisch_all(bound_th0))
  (bound_th, cs1)
}

///|
/// `mk_exp_neg_lower`
pub fn mk_exp_neg_lower(x159 : Int64) -> ((@kernel.Thm, (@kernel.Term, @list.List[@poly_eval.PolyCoeff]), (@kernel.Term, @list.List[@poly_eval.PolyCoeff]))) raise {
  let pp = x159
  let n = n_of_p_exp(exp_max_x(), pp, fn(x160 : Int64) -> Bool raise {
    let i = x160
    ((i & 1L) == 1L)
  })
  let t161 = (pp + 1L)
  let (bound_th0, css) = mk_exp_bound_tables(@exp_log.exp_neg_poly_lower_bound())(t161)(n)
  let (cs1, cs2) = @misc_functions.pair_of_list(css)
  let t162 = @simp.rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp())]))
  let rule2 : (@kernel.Thm) -> @kernel.Thm raise = fn(x164 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x163 : @kernel.Thm) -> @kernel.Thm raise {
      @bool.undisch_all(t162(x163))
    })(@bool.spec_all(x164))
  }
  let t168 = @simp.pure_rewrite_rule(@list.List([@equal.gsym(@more_float.float1_eq())]))
  let t165 = @drule.match_mp(bound_neg_low_trans())
  let bound_th = (fn(x167 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x166 : @kernel.Thm) -> @kernel.Thm raise {
      rule2(t165(x166))
    })(th_rule(x167))
  })(t168(bound_th0))
  (bound_th, cs1, cs2)
}

///|
/// `mk_exp_neg_upper`
pub fn mk_exp_neg_upper(x169 : Int64) -> ((@kernel.Thm, (@kernel.Term, @list.List[@poly_eval.PolyCoeff]), (@kernel.Term, @list.List[@poly_eval.PolyCoeff]))) raise {
  let pp = x169
  let n = n_of_p_exp(exp_max_x(), pp, fn(x170 : Int64) -> Bool raise {
    let i = x170
    ((i & 1L) == 0L)
  })
  let t171 = (pp + 1L)
  let (bound_th0, css) = mk_exp_bound_tables(@exp_log.exp_neg_poly_upper_bound())(t171)(n)
  let (cs1, cs2) = @misc_functions.pair_of_list(css)
  let t172 = @simp.rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp())]))
  let rule2 : (@kernel.Thm) -> @kernel.Thm raise = fn(x174 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x173 : @kernel.Thm) -> @kernel.Thm raise {
      @bool.undisch_all(t172(x173))
    })(@bool.spec_all(x174))
  }
  let t178 = @simp.pure_rewrite_rule(@list.List([@equal.gsym(@more_float.float1_eq())]))
  let t175 = @drule.match_mp(bound_neg_high_trans())
  let bound_th = (fn(x177 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x176 : @kernel.Thm) -> @kernel.Thm raise {
      rule2(t175(x176))
    })(th_rule(x177))
  })(t178(bound_th0))
  (bound_th, cs1, cs2)
}

///|
/// float_exp_pos_low_raw
fn step_13() -> Unit raise {
  let exp_table = @lib.array_init(21L, mk_exp_pos_lower)
  let t180 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.interval_arith()])), @calc_rat.real_arith_tac)
  let t181 = (@term_syntax.parse_term("real_of_num(0) <= (x : Real) → interval_arith(x, (real_of_num(0), x))"), t180)
  let pos_lemma = th_rule((fn(x179 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x179.0, x179.1)
  })(t181))
  float_exp_pos_low_raw_c.set(fn(x182 : Int64) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let pp = x182
    fn(x183 : @kernel.Term) -> @kernel.Thm raise {
      let x_tm = x183
      let (bound_th, cs1) = @lib.array_get(exp_table, @lib.int64_to_int(pp))
      let pp_1 = (pp + 1L)
      let x_pos = @bool.eqt_elim(@arith_float.float_ge0_v1(x_tm))
      let pos_th = @misc_functions.my_prove_hyp(x_pos, @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real())]), pos_lemma))
      let p1_low_th = @poly_eval.eval_low_poly_f_pos_pos(pp_1)(cs1)(pos_th)
      let r_tm = @kernel.rand(@kernel.rator(@kernel.concl(p1_low_th)))
      let th0 = @kernel.inst_rule(@list.List([(r_tm, @misc_vars.r_var_real()), (x_tm, @misc_vars.x_var_real())]), bound_th)
      @misc_functions.my_prove_hyp(x_pos, @misc_functions.my_prove_hyp(p1_low_th, th0))
    }
  })
}

///|
let float_exp_pos_low_raw_c : @lib.Cell[(Int64) -> ((@kernel.Term) -> @kernel.Thm raise) raise] = @lib.Cell::new("float_exp_pos_low_raw")

///|
/// `float_exp_pos_low_raw`
pub fn float_exp_pos_low_raw(x : Int64) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
  (float_exp_pos_low_raw_c.get())(x)
}

///|
/// float_exp_neg_low_raw
fn step_14() -> Unit raise {
  let exp_table = @lib.array_init(21L, mk_exp_neg_lower)
  float_exp_neg_low_raw_c.set(fn(x184 : Int64) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let pp = x184
    fn(x185 : @kernel.Term) -> @kernel.Thm raise {
      let x_tm = x185
      let (bound_th, cs1, cs2) = @lib.array_get(exp_table, @lib.int64_to_int(pp))
      let pp_1 = (pp + 1L)
      let x_pow2_high = @poly_eval.eval_pow2_high(pp_1)(x_tm)
      let x_pow2_low = @poly_eval.eval_pow2_low(pp_1)(x_tm)
      let p1_low_th = @poly_eval.eval_low_poly_f_pos_pos(pp_1)(cs1)(x_pow2_low)
      let p2_high_th = @poly_eval.eval_high_poly_f_pos_pos(pp_1)(cs2)(x_pow2_high)
      let a_tm = (fn(x186 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rand(@kernel.rator(x186))
      })((fn(x187 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x187)
      })(p1_low_th))
      let b_tm = (fn(x188 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rand(@kernel.rand(x188))
      })((fn(x189 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x189)
      })(p2_high_th))
      let xb_le_n = @arith_float.float_mul_hi_v1(pp_1)(x_tm)(b_tm)
      let n_tm = @kernel.rand((fn(x190 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x190)
      })(xb_le_n))
      let r_le_an = @arith_float.float_sub_lo_v1(pp_1)(a_tm)(n_tm)
      let r_tm = (fn(x191 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rand(@kernel.rator(x191))
      })((fn(x192 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x192)
      })(r_le_an))
      let cmp_1 = @bool.eqt_elim(@arith_float.float_le_v1(x_tm)(@more_float.one_float()))
      let cmp_0 = @bool.eqt_elim(@arith_float.float_ge0_v1(x_tm))
      let th0 = @kernel.inst_rule(@list.List([(a_tm, @misc_vars.a_var_real()), (b_tm, @misc_vars.b_var_real()), (n_tm, @misc_vars.n_var_real()), (r_tm, @misc_vars.r_var_real()), (x_tm, @misc_vars.x_var_real())]), bound_th)
      @lib.itlist(@misc_functions.my_prove_hyp, @list.List([p1_low_th, p2_high_th, xb_le_n, r_le_an, cmp_0, cmp_1]), th0)
    }
  })
}

///|
let float_exp_neg_low_raw_c : @lib.Cell[(Int64) -> ((@kernel.Term) -> @kernel.Thm raise) raise] = @lib.Cell::new("float_exp_neg_low_raw")

///|
/// `float_exp_neg_low_raw`
pub fn float_exp_neg_low_raw(x : Int64) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
  (float_exp_neg_low_raw_c.get())(x)
}

///|
/// float_exp_neg_high_raw
fn step_15() -> Unit raise {
  let exp_table = @lib.array_init(21L, mk_exp_neg_upper)
  float_exp_neg_high_raw_c.set(fn(x193 : Int64) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let pp = x193
    fn(x194 : @kernel.Term) -> @kernel.Thm raise {
      let x_tm = x194
      let (bound_th, cs1, cs2) = @lib.array_get(exp_table, @lib.int64_to_int(pp))
      let pp_1 = (pp + 1L)
      let x_pow2_high = @poly_eval.eval_pow2_high(pp_1)(x_tm)
      let x_pow2_low = @poly_eval.eval_pow2_low(pp_1)(x_tm)
      let p1_high_th = @poly_eval.eval_high_poly_f_pos_pos(pp_1)(cs1)(x_pow2_high)
      let p2_low_th = @poly_eval.eval_low_poly_f_pos_pos(pp_1)(cs2)(x_pow2_low)
      let a_tm = (fn(x195 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rand(@kernel.rand(x195))
      })((fn(x196 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x196)
      })(p1_high_th))
      let b_tm = (fn(x197 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rand(@kernel.rator(x197))
      })((fn(x198 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x198)
      })(p2_low_th))
      let n_le_xb = @arith_float.float_mul_lo_v1(pp_1)(x_tm)(b_tm)
      let n_tm = (fn(x199 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rand(@kernel.rator(x199))
      })((fn(x200 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x200)
      })(n_le_xb))
      let an_le_r = @arith_float.float_sub_hi_v1(pp_1)(a_tm)(n_tm)
      let r_tm = @kernel.rand((fn(x201 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x201)
      })(an_le_r))
      let cmp_1 = @bool.eqt_elim(@arith_float.float_le_v1(x_tm)(@more_float.one_float()))
      let cmp_0 = @bool.eqt_elim(@arith_float.float_ge0_v1(x_tm))
      let th0 = @kernel.inst_rule(@list.List([(a_tm, @misc_vars.a_var_real()), (b_tm, @misc_vars.b_var_real()), (n_tm, @misc_vars.n_var_real()), (r_tm, @misc_vars.r_var_real()), (x_tm, @misc_vars.x_var_real())]), bound_th)
      @lib.itlist(@misc_functions.my_prove_hyp, @list.List([p1_high_th, p2_low_th, n_le_xb, an_le_r, cmp_1, cmp_0]), th0)
    }
  })
}

///|
let float_exp_neg_high_raw_c : @lib.Cell[(Int64) -> ((@kernel.Term) -> @kernel.Thm raise) raise] = @lib.Cell::new("float_exp_neg_high_raw")

///|
/// `float_exp_neg_high_raw`
pub fn float_exp_neg_high_raw(x : Int64) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
  (float_exp_neg_high_raw_c.get())(x)
}

///|
/// float_inv_hi
fn step_16() -> Unit raise {
  let t205 = @simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_lid()]))
  let t206 = (@term_syntax.parse_term("real_of_num(1) / (x : Real) <= (hi : Real) → inv(x) <= hi"), t205)
  let t202 = @simp.pure_rewrite_rule(@list.List([@equal.gsym(@more_float.float1_eq())]))
  let div_lemma = (fn(x203 : @kernel.Thm) -> @kernel.Thm raise {
    th_rule(t202(x203))
  })((fn(x204 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x204.0, x204.1)
  })(t206))
  float_inv_hi_c.set(fn(x207 : Int64) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let pp = x207
    fn(x208 : @kernel.Term) -> @kernel.Thm raise {
      let tm = x208
      let div_th = @arith_float.float_div_hi_v1(pp)(@more_float.one_float())(tm)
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
/// `float_exp_low_raw`
pub fn float_exp_low_raw(x209 : Int64, x210 : @kernel.Term) -> @kernel.Thm raise {
  let pp = x209
  let x_tm = x210
  try {
    let (s, n_tm, e_tm) = @arith_float.dest_float(x_tm)
    if (s == "F") {
      float_exp_pos_low_raw(pp)(x_tm)
    } else {
      let x_pos = @arith_float.make_float("F")(n_tm)(e_tm)
      let low_th = float_exp_neg_low_raw(pp)(x_pos)
      let r_tm = @kernel.rand(@kernel.rator(@kernel.concl(low_th)))
      let th0 = @kernel.inst_rule(@list.List([(r_tm, @misc_vars.r_var_real()), (n_tm, @misc_vars.n_var_num()), (e_tm, @misc_vars.e_var_num())]), exp_neg_low())
      @misc_functions.my_prove_hyp(low_th, th0)
    }
  } catch {
    Failure(msg) => @misc_functions.error(("float_exp_low_raw: " + msg), @list.List([x_tm]), @list.List([]))
    e => raise e
  }
}

///|
/// `float_exp_high_raw`
pub fn float_exp_high_raw(x211 : Int64, x212 : @kernel.Term) -> @kernel.Thm raise {
  let pp = x211
  let x_tm = x212
  try {
    let (s, n_tm, e_tm) = @arith_float.dest_float(x_tm)
    if (s == "F") {
      let low_th = float_exp_neg_low_raw(pp)(x_tm)
      let t_tm = @kernel.rand(@kernel.rator(@kernel.concl(low_th)))
      let t_pos = @bool.eqt_elim(@arith_float.float_gt0_v1(t_tm))
      let inv_t = float_inv_hi(pp)(t_tm)
      let r_tm = @kernel.rand(@kernel.concl(inv_t))
      let th0 = @kernel.inst_rule(@list.List([(t_tm, @misc_vars.t_var_real()), (r_tm, @misc_vars.r_var_real()), (x_tm, @misc_vars.x_var_real())]), exp_pos_high())
      @misc_functions.my_prove_hyp(t_pos, @misc_functions.my_prove_hyp(low_th, @misc_functions.my_prove_hyp(inv_t, th0)))
    } else {
      let x_pos = @arith_float.make_float("F")(n_tm)(e_tm)
      let high_th = float_exp_neg_high_raw(pp)(x_pos)
      let r_tm_1 = @kernel.rand(@kernel.concl(high_th))
      let th0_1 = @kernel.inst_rule(@list.List([(r_tm_1, @misc_vars.r_var_real()), (n_tm, @misc_vars.n_var_num()), (e_tm, @misc_vars.e_var_num())]), exp_neg_high())
      @misc_functions.my_prove_hyp(high_th, th0_1)
    }
  } catch {
    Failure(msg) => @misc_functions.error(("float_exp_high_raw: " + msg), @list.List([x_tm]), @list.List([]))
    e => raise e
  }
}

///|
/// `raw_num_to_numeral`
pub fn raw_num_to_numeral(x213 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x213
  let th0 = @kernel.inst_rule(@list.List([(tm, @misc_vars.n_var_num())]), @equal.sym(@arith_num.num_thm()))
  let th1 = @arith_nat.num_to_numeral_conv(@kernel.mk_comb(@arith_num.num_const(), tm))
  @kernel.trans(th0, th1)
}

///|
/// mk_float_eq
fn step_17() -> Unit raise {
  let t215 = @simp.rewrite_rule(@list.List([@float_theory.min_exp_def()]))
  let eq_lemma = (fn(x216 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x214 : @kernel.Thm) -> @kernel.Thm raise {
      @equal.sym(@arith_nat.numerals_to_num(x214))
    })(t215(x216))
  })(@bool.spec_all(@float_theory.float_of_num()))
  let inj = @term_syntax.parse_term("real_of_num")
  mk_float_eq_c.set(fn(x217 : Int64) -> @kernel.Thm raise {
    let n = x217
    let th0 = @kernel.inst_rule(@list.List([(@kernel.rand(@arith_nat.mk_small_numeral_array(n)), @misc_vars.n_var_num())]), eq_lemma)
    let th1 = raw_num_to_numeral(@kernel.rand(@kernel.rand(@kernel.concl(th0))))
    @kernel.trans(th0, @equal.ap_term(inj, th1))
  })
}

///|
let mk_float_eq_c : @lib.Cell[(Int64) -> @kernel.Thm raise] = @lib.Cell::new("mk_float_eq")

///|
/// `mk_float_eq`
pub fn mk_float_eq(x : Int64) -> @kernel.Thm raise {
  (mk_float_eq_c.get())(x)
}

///|
/// `reduce_float`
pub fn reduce_float(x218 : @kernel.Term) -> ((Bool, Int64, @kernel.Thm)) raise {
  let x_tm = x218
  let f = Double::abs(@more_float.float_of_float_tm(x_tm))
  if (@lib.compare(f, exp_max_x()) <= 0) {
    (false, 0L, @bool.truth())
  } else {
    let k = ((Double::to_int64(Double::floor((f / exp_max_x())))) + 1L)
    (true, k, mk_float_eq(k))
  }
}

///|
/// `float_exp_hi`
pub fn float_exp_hi(x219 : Int64, x220 : @kernel.Term) -> @kernel.Thm raise {
  let pp = x219
  let x_tm = x220
  let (flag, k, k_eq) = reduce_float(x_tm)
  if !flag {
    float_exp_high_raw(pp, x_tm)
  } else {
    let (ltm, rtm) = @kernel.dest_comb(@kernel.concl(k_eq))
    let k_tm = @kernel.rand(rtm)
    let t_tm = @kernel.rand(ltm)
    let t_gt0 = @bool.eqt_elim(@arith_float.float_gt0_v1(t_tm))
    let div_th = @arith_float.float_div_hi_v1((pp + 1L))(x_tm)(t_tm)
    let y_tm = @kernel.rand(@kernel.concl(div_th))
    let exp_y = float_exp_high_raw((pp + 1L), y_tm)
    let hi_tm = @kernel.rand(@kernel.concl(exp_y))
    let hi_pow = @float_pow.float_pow_hi(pp, k, hi_tm)
    let high_tm = @kernel.rand(@kernel.concl(hi_pow))
    let th0 = @kernel.inst_rule(@list.List([(t_tm, @misc_vars.t_var_real()), (k_tm, @misc_vars.k_var_num()), (y_tm, @misc_vars.y_var_real()), (hi_tm, @misc_vars.hi_var_real()), (high_tm, @misc_vars.high_var_real()), (x_tm, @misc_vars.x_var_real())]), exp_reduce_high())
    @lib.itlist(@misc_functions.my_prove_hyp, @list.List([t_gt0, k_eq, div_th, exp_y, hi_pow]), th0)
  }
}

///|
/// `float_exp_lo`
pub fn float_exp_lo(x221 : Int64, x222 : @kernel.Term) -> @kernel.Thm raise {
  let pp = x221
  let x_tm = x222
  let (flag, k, k_eq) = reduce_float(x_tm)
  if !flag {
    float_exp_low_raw(pp, x_tm)
  } else {
    let (ltm, rtm) = @kernel.dest_comb(@kernel.concl(k_eq))
    let k_tm = @kernel.rand(rtm)
    let t_tm = @kernel.rand(ltm)
    let t_gt0 = @bool.eqt_elim(@arith_float.float_gt0_v1(t_tm))
    let div_th = @arith_float.float_div_lo_v1((pp + 1L))(x_tm)(t_tm)
    let y_tm = @kernel.rand(@kernel.rator(@kernel.concl(div_th)))
    let exp_y = float_exp_low_raw((pp + 1L), y_tm)
    let lo_tm = @kernel.rand(@kernel.rator(@kernel.concl(exp_y)))
    let lo_pow = @float_pow.float_pow_lo(pp, k, lo_tm)
    let low_tm = @kernel.rand(@kernel.rator(@kernel.concl(lo_pow)))
    let lo_ge0 = @bool.eqt_elim(@arith_float.float_ge0_v1(lo_tm))
    let th0 = @kernel.inst_rule(@list.List([(t_tm, @misc_vars.t_var_real()), (k_tm, @misc_vars.k_var_num()), (y_tm, @misc_vars.y_var_real()), (lo_tm, @misc_vars.lo_var_real()), (low_tm, @misc_vars.low_var_real()), (x_tm, @misc_vars.x_var_real())]), exp_reduce_low())
    @lib.itlist(@misc_functions.my_prove_hyp, @list.List([t_gt0, k_eq, div_th, exp_y, lo_pow, lo_ge0]), th0)
  }
}

///|
/// `float_interval_exp`
pub fn float_interval_exp(x223 : Int64, x224 : @kernel.Thm) -> @kernel.Thm raise {
  let pp = x223
  let x_th = x224
  let (x_tm, a_tm, b_tm) = @arith_float.dest_float_interval(@kernel.concl(x_th))
  let exp_lo = float_exp_lo(pp, a_tm)
  let exp_hi = float_exp_hi(pp, b_tm)
  let lo_tm = @kernel.rand(@kernel.rator(@kernel.concl(exp_lo)))
  let hi_tm = @kernel.rand(@kernel.concl(exp_hi))
  let th0 = @kernel.inst_rule(@list.List([(x_tm, @misc_vars.x_var_real()), (a_tm, @misc_vars.a_var_real()), (b_tm, @misc_vars.b_var_real()), (lo_tm, @misc_vars.lo_var_real()), (hi_tm, @misc_vars.hi_var_real())]), exp_interval())
  @misc_functions.my_prove_hyp(x_th, @misc_functions.my_prove_hyp(exp_lo, @misc_functions.my_prove_hyp(exp_hi, th0)))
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
}
