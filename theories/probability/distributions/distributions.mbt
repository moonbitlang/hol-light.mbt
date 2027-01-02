// Translated from upstream Probability/distributions.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Probability/distributions")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// bernoulli_rv
fn step_1() -> Unit raise {
  thm_store.set("bernoulli_rv", @pair.new_definition(@term_syntax.parse_term("(bernoulli_rv : (Prob_space[A], (A) -> Real, Real) -> Bool)((p : Prob_space[A]), (X : (A) -> Real), (q : Real)) == (simple_rv(p, X) && real_of_num(0) <= q && q <= real_of_num(1) && (∀ x : A, IN(x, prob_carrier(p)) → X(x) == real_of_num(0) || X(x) == real_of_num(1)) && prob(p, {(x : A) | IN(x, prob_carrier(p)) && X(x) == real_of_num(1)}) == q)")))
}

///|
/// BERNOULLI_RV_PROB_ZERO
fn step_2() -> Unit raise {
  let t41 = @simp.asm_simp_tac(@list.List([@probability_measure.thm("PROB_COMPL")]))
  let t38 = @meson.meson_tac(@list.List([]))
  let t37 = @simp.rewrite_tac(@list.List([@expectation.thm("simple_rv"), @random_variables.thm("random_variable")]))
  let t36 = @tactics.undisch_tac(@term_syntax.parse_term("simple_rv((p : Prob_space[A]), (X : (A) -> Real))"))
  let t39 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@probability_measure.thm("PROB_COMPL_IN_EVENTS")), t36), t37), t38)
  let t35 = @simp.asm_rewrite_tac(@list.List([]))
  let t31 = @term_syntax.parse_term("(z : A)")
  let t34 = @tactics.first_x_assum(fn(x33 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x28 : @kernel.Thm) => @tactics.mp_tac(x28))(((x32 : @kernel.Thm) => @bool.spec(t31, x32))(x33))
  })
  let t27 = @simp.asm_rewrite_tac(@list.List([]))
  let t26 = @class.asm_cases_tac(@term_syntax.parse_term("IN((z : A), prob_carrier((p : Prob_space[A])))"))
  let t25 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : A)"))
  let t40 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_DIFF"), @sets.thm("IN_ELIM_THM")])), t25), t26), t27), t34), t35), @calc_rat.real_arith_tac), t39])
  let t42 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("{(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (X : (A) -> Real)(x) == real_of_num(1)} == DIFF(prob_carrier(p), {(x : A) | IN(x, prob_carrier(p)) && X(x) <= real_of_num(0)})"), (x22 : @kernel.Thm) => @tactics.subst1_tac(x22)), t40), t41])
  let t21 = @tactics.subgoal_then(@term_syntax.parse_term("IN({(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (X : (A) -> Real)(x) == real_of_num(1)}, prob_events(p))"), (x18 : @kernel.Thm) => @tactics.assume_tac(x18))
  let t16 = @simp.asm_rewrite_tac(@list.List([]))
  let t12 = @term_syntax.parse_term("(z : A)")
  let t15 = @tactics.first_x_assum(fn(x14 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x9 : @kernel.Thm) => @tactics.mp_tac(x9))(((x13 : @kernel.Thm) => @bool.spec(t12, x13))(x14))
  })
  let t8 = @simp.asm_rewrite_tac(@list.List([]))
  let t7 = @class.asm_cases_tac(@term_syntax.parse_term("IN((z : A), prob_carrier((p : Prob_space[A])))"))
  let t6 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : A)"))
  let t17 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_DIFF"), @sets.thm("IN_ELIM_THM")])), t6), t7), t8), t15), t16), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t5 = @tactics.subgoal_then(@term_syntax.parse_term("{(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (X : (A) -> Real)(x) == real_of_num(0)} == DIFF(prob_carrier(p), {(x : A) | IN(x, prob_carrier(p)) && X(x) == real_of_num(1)})"), (x2 : @kernel.Thm) => @tactics.subst1_tac(x2))
  let t1 = @simp.rewrite_tac(@list.List([thm_store.get("bernoulli_rv")]))
  let t43 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1), @tactics.strip_tac), t5), t17), t21), t42)
  thm_store.set("BERNOULLI_RV_PROB_ZERO", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ q : Real, bernoulli_rv(p, X, q) → prob(p, {(x : A) | IN(x, prob_carrier(p)) && X(x) == real_of_num(0)}) == real_of_num(1) - q"), t43))
}

///|
/// BERNOULLI_RV_EXPECTATION
fn step_3() -> Unit raise {
  let t114 = @simp.asm_simp_tac(@list.List([@expectation.thm("SIMPLE_EXPECTATION_INDICATOR")]))
  let t111 = @meson.asm_meson_tac(@list.List([]))
  let t110 = @simp.asm_rewrite_tac(@list.List([]))
  let t109 = @class.asm_cases_tac(@term_syntax.parse_term("IN((z : A), prob_carrier((p : Prob_space[A])))"))
  let t108 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : A)"))
  let t107 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM")]))
  let t106 = @tactics.x_gen_tac(@term_syntax.parse_term("(v : Real)"))
  let t112 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.ap_term_tac, @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))), t106), @tactics.ap_term_tac), @tactics.ap_term_tac), t107), t108), t109), t110), t111)
  let t105 = @meson.asm_meson_tac(@list.List([]))
  let t104 = @simp.asm_rewrite_tac(@list.List([]))
  let t103 = @tactics.exists_tac(@term_syntax.parse_term("(x' : A)"))
  let t113 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_IMAGE")])), @tactics.gen_tac), @tactics.eq_tac), @tactics.strip_tac), t103), t104), t105), t112])
  let t102 = @tactics.subgoal_then(@term_syntax.parse_term("IMAGE((X : (A) -> Real), prob_carrier((p : Prob_space[A]))) == IMAGE(indicator_fn((A : (A) -> Bool)), prob_carrier(p))"), (x99 : @kernel.Thm) => @tactics.subst1_tac(x99))
  let t115 = @list.List([@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@expectation.thm("simple_expectation")])), t102), t113), t114])
  let t98 = @tactics.subgoal_then(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), (X : (A) -> Real)) == simple_expectation(p, indicator_fn((A : (A) -> Bool)))"), (x95 : @kernel.Thm) => @tactics.subst1_tac(x95))
  let t91 = @meson.asm_meson_tac(@list.List([]))
  let t90 = @simp.asm_rewrite_tac(@list.List([]))
  let t89 = @simp.asm_rewrite_tac(@list.List([]))
  let t85 = @term_syntax.parse_term("(z : A)")
  let t88 = @tactics.first_x_assum(fn(x87 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x82 : @kernel.Thm) => @tactics.mp_tac(x82))(((x86 : @kernel.Thm) => @bool.spec(t85, x86))(x87))
  })
  let t81 = @simp.asm_rewrite_tac(@list.List([]))
  let t80 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @class.thm("DE_MORGAN_THM"), @class.thm("NOT_IMP")]))
  let t79 = @simp.expand_tac("A")
  let t92 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!IN((z : A), (A : (A) -> Bool))")), t79), t80), t81), @tactics.disch_tac), t88), t89), @tactics.strip_tac), t90), t91)
  let t78 = @meson.meson_tac(@list.List([]))
  let t77 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t76 = @simp.expand_tac("A")
  let t93 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("IN((z : A), (A : (A) -> Bool))")), t76), t77), t78), t92])
  let t75 = @simp.rewrite_tac(@list.List([@random_variables.thm("indicator_fn")]))
  let t94 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(z : A)")), @tactics.disch_tac), t75), @class.cond_cases_tac), t93), @tactics.all_tac])
  let t74 = @tactics.subgoal_then(@term_syntax.parse_term("∀ z : A, IN(z, prob_carrier((p : Prob_space[A]))) → (X : (A) -> Real)(z) == indicator_fn((A : (A) -> Bool), z)"), (x71 : @kernel.Thm) => @tactics.assume_tac(x71))
  let t67 = @meson.meson_tac(@list.List([]))
  let t66 = @simp.rewrite_tac(@list.List([@expectation.thm("simple_rv"), @random_variables.thm("random_variable")]))
  let t65 = @tactics.undisch_tac(@term_syntax.parse_term("simple_rv((p : Prob_space[A]), (X : (A) -> Real))"))
  let t68 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@probability_measure.thm("PROB_COMPL_IN_EVENTS")), t65), t66), t67)
  let t64 = @simp.asm_rewrite_tac(@list.List([]))
  let t60 = @term_syntax.parse_term("(z : A)")
  let t63 = @tactics.first_x_assum(fn(x62 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x57 : @kernel.Thm) => @tactics.mp_tac(x57))(((x61 : @kernel.Thm) => @bool.spec(t60, x61))(x62))
  })
  let t56 = @simp.asm_rewrite_tac(@list.List([]))
  let t55 = @class.asm_cases_tac(@term_syntax.parse_term("IN((z : A), prob_carrier((p : Prob_space[A])))"))
  let t54 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : A)"))
  let t69 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_DIFF"), @sets.thm("IN_ELIM_THM")])), t54), t55), t56), t63), t64), @calc_rat.real_arith_tac), t68])
  let t53 = @tactics.subgoal_then(@term_syntax.parse_term("{(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (X : (A) -> Real)(x) == real_of_num(1)} == DIFF(prob_carrier(p), {(x : A) | IN(x, prob_carrier(p)) && X(x) <= real_of_num(0)})"), (x50 : @kernel.Thm) => @tactics.subst1_tac(x50))
  let t70 = @list.List([@tactics.thenl(@tactics.then_tac(@simp.expand_tac("A"), t53), t69), @tactics.all_tac])
  let t49 = @tactics.subgoal_then(@term_syntax.parse_term("IN((A : (A) -> Bool), prob_events((p : Prob_space[A])))"), (x46 : @kernel.Thm) => @tactics.assume_tac(x46))
  let t45 = @simp.abbrev_tac(@term_syntax.parse_term("(A : (A) -> Bool) == {(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (X : (A) -> Real)(x) == real_of_num(1)}"))
  let t44 = @simp.rewrite_tac(@list.List([thm_store.get("bernoulli_rv")]))
  let t116 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t44), @tactics.strip_tac), t45), t49), t70), t74), t94), t98), t115)
  thm_store.set("BERNOULLI_RV_EXPECTATION", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ q : Real, bernoulli_rv(p, X, q) → simple_expectation(p, X) == q"), t116))
}

///|
/// BERNOULLI_RV_VARIANCE
fn step_4() -> Unit raise {
  let t189 = @tactics.conv_tac(@calc_rat.real_ring)
  let t190 = @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t189)
  let t184 = @simp.asm_rewrite_tac(@list.List([]))
  let t183 = @tactics.undisch_tac(@term_syntax.parse_term("(X : (A) -> Real)((z : A)) == (v : Real)"))
  let t182 = @simp.asm_rewrite_tac(@list.List([]))
  let t181 = @simp.asm_rewrite_tac(@list.List([]))
  let t178 = @term_syntax.parse_term("(z : A)")
  let t185 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x180 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x175 : @kernel.Thm) => @tactics.mp_tac(x175))(((x179 : @kernel.Thm) => @bool.spec(t178, x179))(x180))
  }), t181), @tactics.strip_tac), t182), t183), t184), @calc_rat.real_arith_tac)
  let t174 = @simp.asm_rewrite_tac(@list.List([]))
  let t173 = @tactics.undisch_tac(@term_syntax.parse_term("(X : (A) -> Real)((z : A)) * X(z) == (v : Real)"))
  let t172 = @simp.asm_rewrite_tac(@list.List([]))
  let t171 = @simp.asm_rewrite_tac(@list.List([]))
  let t168 = @term_syntax.parse_term("(z : A)")
  let t186 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x170 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x165 : @kernel.Thm) => @tactics.mp_tac(x165))(((x169 : @kernel.Thm) => @bool.spec(t168, x169))(x170))
  }), t171), @tactics.strip_tac), t172), t173), t174), @calc_rat.real_arith_tac), t185])
  let t164 = @simp.asm_rewrite_tac(@list.List([]))
  let t163 = @class.asm_cases_tac(@term_syntax.parse_term("IN((z : A), prob_carrier((p : Prob_space[A])))"))
  let t162 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : A)"))
  let t161 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM")]))
  let t160 = @tactics.x_gen_tac(@term_syntax.parse_term("(v : Real)"))
  let t187 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.ap_term_tac, @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))), t160), @tactics.ap_term_tac), @tactics.ap_term_tac), t161), t162), t163), t164), @tactics.eq_tac), @tactics.strip_tac), t186)
  let t157 = @simp.asm_rewrite_tac(@list.List([]))
  let t156 = @simp.asm_rewrite_tac(@list.List([]))
  let t152 = @term_syntax.parse_term("(x' : A)")
  let t155 = @tactics.first_x_assum(fn(x154 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x149 : @kernel.Thm) => @tactics.mp_tac(x149))(((x153 : @kernel.Thm) => @bool.spec(t152, x153))(x154))
  })
  let t148 = @simp.asm_rewrite_tac(@list.List([]))
  let t158 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(x' : A)")), t148), t155), t156), @tactics.strip_tac), t157), @calc_rat.real_arith_tac)
  let t147 = @simp.asm_rewrite_tac(@list.List([]))
  let t146 = @simp.asm_rewrite_tac(@list.List([]))
  let t142 = @term_syntax.parse_term("(x' : A)")
  let t145 = @tactics.first_x_assum(fn(x144 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x139 : @kernel.Thm) => @tactics.mp_tac(x139))(((x143 : @kernel.Thm) => @bool.spec(t142, x143))(x144))
  })
  let t138 = @simp.asm_rewrite_tac(@list.List([]))
  let t159 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(x' : A)")), t138), t145), t146), @tactics.strip_tac), t147), @calc_rat.real_arith_tac), t158])
  let t188 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_IMAGE")])), @tactics.gen_tac), @tactics.eq_tac), @tactics.strip_tac), t159), t187])
  let t137 = @tactics.subgoal_then(@term_syntax.parse_term("IMAGE((x : A) => (X : (A) -> Real)(x) * X(x), prob_carrier((p : Prob_space[A]))) == IMAGE(X, prob_carrier(p))"), (x134 : @kernel.Thm) => @tactics.subst1_tac(x134))
  let t191 = @list.List([@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@expectation.thm("simple_expectation")])), t137), t188), t190])
  let t133 = @tactics.subgoal_then(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), (x : A) => (X : (A) -> Real)(x) * X(x)) == simple_expectation(p, X)"), (x130 : @kernel.Thm) => @tactics.subst1_tac(x130))
  let t129 = @list.List([@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @realarith.thm("REAL_POW_2")])), @tactics.all_tac])
  let t128 = @tactics.subgoal_then(@term_syntax.parse_term("((x : A) => pow((X : (A) -> Real)(x), 2)) == ((x : A) => X(x) * X(x))"), (x125 : @kernel.Thm) => @tactics.subst1_tac(x125))
  let t124 = @simp.asm_simp_tac(@list.List([@expectation.thm("SIMPLE_VARIANCE_ALT")]))
  let t122 = @simp.asm_rewrite_tac(@list.List([thm_store.get("bernoulli_rv")]))
  let t123 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("BERNOULLI_RV_EXPECTATION")), t122), @tactics.all_tac])
  let t121 = @tactics.subgoal_then(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), (X : (A) -> Real)) == (q : Real)"), (x118 : @kernel.Thm) => @tactics.assume_tac(x118))
  let t117 = @simp.rewrite_tac(@list.List([thm_store.get("bernoulli_rv")]))
  let t192 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t117), @tactics.strip_tac), t121), t123), t124), t128), t129), t133), t191)
  thm_store.set("BERNOULLI_RV_VARIANCE", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ q : Real, bernoulli_rv(p, X, q) → simple_variance(p, X) == q * (real_of_num(1) - q)"), t192))
}

///|
/// INDICATOR_BERNOULLI
fn step_5() -> Unit raise {
  let t206 = @meson.asm_meson_tac(@list.List([]))
  let t205 = @simp.asm_rewrite_tac(@list.List([@sets.thm("SUBSET")]))
  let t204 = @term_syntax.parse_term("(a : (A) -> Bool)")
  let t207 = @tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t204]), @probability_measure.thm("PROB_EVENT_SUBSET"))), t205), t206)
  let t203 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t202 = @simp.asm_rewrite_tac(@list.List([]))
  let t208 = @list.List([@tactics.then_tac(@tactics.then_tac(@class.asm_cases_tac(@term_syntax.parse_term("IN((z : A), (a : (A) -> Bool))")), t202), t203), t207])
  let t201 = @simp.asm_rewrite_tac(@list.List([]))
  let t200 = @class.asm_cases_tac(@term_syntax.parse_term("IN((z : A), prob_carrier((p : Prob_space[A])))"))
  let t199 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : A)"))
  let t209 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.ap_term_tac, @simp.rewrite_tac(@list.List([@random_variables.thm("indicator_fn"), @sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM")]))), t199), t200), t201), t208)
  let t198 = @simp.rewrite_tac(@list.List([]))
  let t197 = @tactics.repeat_tac(@tactics.strip_tac)
  let t210 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@random_variables.thm("indicator_fn")])), t197), @class.cond_cases_tac), t198), @calc_rat.real_arith_tac)
  let t196 = @simp.asm_rewrite_tac(@list.List([]))
  let t211 = @tactics.then_tac(@tactics.match_mp_tac(@probability_measure.thm("PROB_LE_1")), t196)
  let t195 = @simp.asm_rewrite_tac(@list.List([]))
  let t212 = @tactics.then_tac(@tactics.match_mp_tac(@probability_measure.thm("PROB_POSITIVE")), t195)
  let t213 = @list.List([@simp.asm_simp_tac(@list.List([@expectation.thm("SIMPLE_RV_INDICATOR")])), t212, t211, t210, t209])
  let t194 = @tactics.repeat_tac(@tactics.conj_tac)
  let t193 = @simp.rewrite_tac(@list.List([thm_store.get("bernoulli_rv")]))
  let t214 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t193), t194), t213)
  thm_store.set("INDICATOR_BERNOULLI", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ a : (A) -> Bool, IN(a, prob_events(p)) → bernoulli_rv(p, indicator_fn(a), prob(p, a))"), t214))
}

///|
/// binomial_rv
fn step_6() -> Unit raise {
  thm_store.set("binomial_rv", @pair.new_definition(@term_syntax.parse_term("(binomial_rv : (Prob_space[A], (A) -> Real, Num, Real) -> Bool)((p : Prob_space[A]), (X : (A) -> Real), (n : Num), (q : Real)) == (simple_rv(p, X) && real_of_num(0) <= q && q <= real_of_num(1) && (∀ x : A, IN(x, prob_carrier(p)) → (∃ k : Num, k <= n && X(x) == real_of_num(k))) && (∀ k : Num, k <= n → prob(p, {(x : A) | IN(x, prob_carrier(p)) && X(x) == real_of_num(k)}) == real_of_num(binom((n, k))) * (pow(q, k) * pow(real_of_num(1) - q, n - k))))")))
}

///|
/// BERNOULLI_IS_BINOMIAL_1
fn step_7() -> Unit raise {
  let t274 = @simp.rewrite_tac(@list.List([@realax.thm("real_pow"), @real.thm("REAL_POW_1"), @realax.thm("REAL_MUL_LID"), @realarith.thm("REAL_MUL_RID")]))
  let t273 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t275 = @tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@binomial.thm("binom"), @binomial.thm("BINOM_REFL")])), t273), t274)
  let t271 = @simp.asm_simp_tac(@list.List([@probability_measure.thm("PROB_COMPL")]))
  let t268 = @meson.meson_tac(@list.List([]))
  let t267 = @simp.rewrite_tac(@list.List([@expectation.thm("simple_rv"), @random_variables.thm("random_variable")]))
  let t266 = @tactics.undisch_tac(@term_syntax.parse_term("simple_rv((p : Prob_space[A]), (X : (A) -> Real))"))
  let t269 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@probability_measure.thm("PROB_COMPL_IN_EVENTS")), t266), t267), t268)
  let t265 = @simp.asm_rewrite_tac(@list.List([]))
  let t261 = @term_syntax.parse_term("(z : A)")
  let t264 = @tactics.first_x_assum(fn(x263 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x258 : @kernel.Thm) => @tactics.mp_tac(x258))(((x262 : @kernel.Thm) => @bool.spec(t261, x262))(x263))
  })
  let t257 = @simp.asm_rewrite_tac(@list.List([]))
  let t256 = @class.asm_cases_tac(@term_syntax.parse_term("IN((z : A), prob_carrier((p : Prob_space[A])))"))
  let t255 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : A)"))
  let t270 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_DIFF"), @sets.thm("IN_ELIM_THM")])), t255), t256), t257), t264), t265), @calc_rat.real_arith_tac), t269])
  let t272 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("{(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (X : (A) -> Real)(x) == real_of_num(1)} == DIFF(prob_carrier(p), {(x : A) | IN(x, prob_carrier(p)) && X(x) <= real_of_num(0)})"), (x252 : @kernel.Thm) => @tactics.subst1_tac(x252)), t270), t271])
  let t251 = @tactics.subgoal_then(@term_syntax.parse_term("IN({(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (X : (A) -> Real)(x) == real_of_num(1)}, prob_events(p))"), (x248 : @kernel.Thm) => @tactics.assume_tac(x248))
  let t246 = @simp.asm_rewrite_tac(@list.List([]))
  let t242 = @term_syntax.parse_term("(z : A)")
  let t245 = @tactics.first_x_assum(fn(x244 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x239 : @kernel.Thm) => @tactics.mp_tac(x239))(((x243 : @kernel.Thm) => @bool.spec(t242, x243))(x244))
  })
  let t238 = @simp.asm_rewrite_tac(@list.List([]))
  let t237 = @class.asm_cases_tac(@term_syntax.parse_term("IN((z : A), prob_carrier((p : Prob_space[A])))"))
  let t236 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : A)"))
  let t247 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_DIFF"), @sets.thm("IN_ELIM_THM")])), t236), t237), t238), t245), t246), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t235 = @tactics.subgoal_then(@term_syntax.parse_term("{(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (X : (A) -> Real)(x) == real_of_num(0)} == DIFF(prob_carrier(p), {(x : A) | IN(x, prob_carrier(p)) && X(x) == real_of_num(1)})"), (x232 : @kernel.Thm) => @tactics.subst1_tac(x232))
  let t231 = @simp.rewrite_tac(@list.List([@realax.thm("real_pow"), @real.thm("REAL_POW_1"), @realax.thm("REAL_MUL_LID"), @realarith.thm("REAL_MUL_RID")]))
  let t230 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t276 = @list.List([@int.asm_arith_tac, @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@binomial.thm("binom"), @binomial.thm("BINOM_REFL"), @arith.thm("SUB_REFL"), @arith.thm("SUB")])), t230), t231), t235), t247), t251), t272), t275])
  let t229 = @tactics.subgoal_then(@term_syntax.parse_term("(k : Num) == 0 || k == 1"), @tactics.strip_assume_tac)
  let t277 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)")), @tactics.disch_tac), t229), t276)
  let t226 = @simp.asm_rewrite_tac(@list.List([@arith.thm("LE_REFL")]))
  let t227 = @tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("1")), t226)
  let t225 = @simp.asm_rewrite_tac(@list.List([]))
  let t228 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("0")), t225), @int.arith_tac), t227])
  let t224 = @simp.asm_rewrite_tac(@list.List([]))
  let t220 = @term_syntax.parse_term("(z : A)")
  let t223 = @tactics.first_x_assum(fn(x222 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x217 : @kernel.Thm) => @tactics.mp_tac(x217))(((x221 : @kernel.Thm) => @bool.spec(t220, x221))(x222))
  })
  let t278 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(z : A)")), @tactics.disch_tac), t223), t224), @tactics.strip_tac), t228), t277])
  let t216 = @simp.asm_rewrite_tac(@list.List([]))
  let t215 = @simp.rewrite_tac(@list.List([thm_store.get("bernoulli_rv"), thm_store.get("binomial_rv")]))
  let t279 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t215), @tactics.strip_tac), t216), @tactics.conj_tac), t278)
  thm_store.set("BERNOULLI_IS_BINOMIAL_1", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ q : Real, bernoulli_rv(p, X, q) → binomial_rv(p, X, 1, q)"), t279))
}

///|
/// SUM_BINOMIAL_FIRST_MOMENT
fn step_8() -> Unit raise {
  let t323 = @simp.asm_rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LZERO")]))
  let t322 = @tactics.disj_cases_tac(@int.arith_rule(@term_syntax.parse_term("(k : Num) == 0 || SUC(k - 1) == k")))
  let t321 = @simp.rewrite_tac(@list.List([@equal.gsym(@bool.conjunct2(@realax.thm("real_pow")))]))
  let t320 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(k : Real) * ((b : Real) * ((xk : Real) * (y : Real))) * (x : Real) == k * (b * (x * xk * y))"))]))
  let t319 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t318 = @tactics.match_mp_tac(@iterate.thm("SUM_EQ_NUMSEG"))
  let t317 = @simp.rewrite_tac(@list.List([@equal.gsym(@iterate.thm("SUM_RMUL"))]))
  let t316 = @tactics.disch_then(fn(x315 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x312 : @kernel.Thm) => @tactics.subst1_tac(x312))(@equal.sym(x315))
  })
  let t311 = @simp.rewrite_tac(@list.List([@real.thm("REAL_SUB_ADD2"), @real.thm("REAL_POW_ONE"), @realarith.thm("REAL_MUL_RID")]))
  let t306 = @term_syntax.parse_term("real_of_num(1) - (q : Real)")
  let t307 = @list.List([@term_syntax.parse_term("(q : Real)"), t306])
  let t310 = @tactics.remove_then("deriv", fn(x309 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x303 : @kernel.Thm) => @tactics.mp_tac(x303))(((x308 : @kernel.Thm) => @bool.specl(t307, x308))(x309))
  })
  let t301 = @tactics.conv_tac(@calc_rat.real_ring)
  let t300 = @tactics.repeat_tac(@tactics.strip_tac)
  let t298 = @simp.asm_rewrite_tac(@list.List([]))
  let t297 = @simp.rewrite_tac(@list.List([@iterate.thm("FINITE_NUMSEG")]))
  let t299 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_DERIVATIVE_SUM")), t297), t298])
  let t296 = @list.List([@simp.rewrite_tac(@list.List([@binomial.thm("REAL_BINOMIAL_THEOREM")])), @tactics.all_tac])
  let t295 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, sum(op_dot_dot(0, (n : Num)), (k : Num) => real_of_num(binom((n, k))) * (pow(x, k) * pow((y : Real), n - k))) == pow(x + y, n)"), (x292 : @kernel.Thm) => @tactics.label_tac("bt", x292))
  let t289 = @term_syntax.parse_term("(x : Real)")
  let t290 = @tactics.map_every((x286 : @kernel.Term) => @tactics.exists_tac(x286), @list.List([@term_syntax.parse_term("(x : Real) => sum(op_dot_dot(0, (n : Num)), (k : Num) => real_of_num(binom((n, k))) * (pow(x, k) * pow((y : Real), n - k)))"), t289]))
  let t285 = @tactics.match_mp_tac(@realanalysis.thm("REAL_DERIVATIVE_UNIQUE_ATREAL"))
  let t302 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t285), t290), t295), t296), @tactics.conj_tac), t299), t300), @realanalysis.real_diff_tac), t301), @tactics.all_tac])
  let t284 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, sum(op_dot_dot(0, (n : Num)), (k : Num) => real_of_num(k) * (real_of_num(binom((n, k))) * (pow(x, k - 1) * pow(y, n - k)))) == real_of_num(n) * pow(x + y, n - 1)"), (x281 : @kernel.Thm) => @tactics.label_tac("deriv", x281))
  let t324 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t284), t302), t310), t311), t316), t317), t318), t319), @tactics.strip_tac), t320), t321), t322), t323)
  thm_store.set("SUM_BINOMIAL_FIRST_MOMENT", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ q : Real, sum(op_dot_dot(0, n), (k : Num) => real_of_num(k) * (real_of_num(binom((n, k))) * (pow(q, k) * pow(real_of_num(1) - q, n - k)))) == real_of_num(n) * q"), t324))
}

///|
/// SUM_BINOMIAL_SECOND_MOMENT
fn step_9() -> Unit raise {
  let t331 = @tactics.conv_tac(@calc_rat.real_ring)
  let t330 = @tactics.repeat_tac(@tactics.strip_tac)
  let t329 = @tactics.match_mp_tac(@iterate.thm("SUM_EQ_NUMSEG"))
  let t328 = @tactics.match_mp_tac(@theorems.thm("EQ_IMP"))
  let t327 = @simp.rewrite_tac(@list.List([@realanalysis.thm("bernstein")]))
  let t325 = @term_syntax.parse_term("(q : Real)")
  let t326 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num)"), t325]), @realanalysis.thm("BERNSTEIN_LEMMA")))
  let t332 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t326), t327), t328), @tactics.ap_thm_tac), @tactics.ap_term_tac), t329), t330), t331)
  thm_store.set("SUM_BINOMIAL_SECOND_MOMENT", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ q : Real, sum(op_dot_dot(0, n), (k : Num) => pow(real_of_num(k) - real_of_num(n) * q, 2) * (real_of_num(binom((n, k))) * (pow(q, k) * pow(real_of_num(1) - q, n - k)))) == real_of_num(n) * (q * (real_of_num(1) - q))"), t332))
}

///|
/// BINOMIAL_RV_EXPECTATION
fn step_10() -> Unit raise {
  let t385 = @simp.rewrite_tac(@list.List([thm_store.get("SUM_BINOMIAL_FIRST_MOMENT")]))
  let t384 = @simp.asm_rewrite_tac(@list.List([]))
  let t383 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t382 = @simp.rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG"), @arith.thm("LE_0")]))
  let t386 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)")), t382), @tactics.disch_tac), @tactics.ap_term_tac), t383), t384), t385])
  let t381 = @tactics.subgoal_then(@term_syntax.parse_term("∀ k : Num, IN(k, op_dot_dot(0, (n : Num))) → real_of_num(k) * prob((p : Prob_space[A]), {(x : A) | IN(x, prob_carrier(p)) && (X : (A) -> Real)(x) == real_of_num(k)}) == real_of_num(k) * (real_of_num(binom((n, k))) * (pow((q : Real), k) * pow(real_of_num(1) - q, n - k)))"), fn(x379 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_1 = x379
    @simp.simp_tac(@list.List([th_1, @iterate.thm("SUM_EQ")]))
  })
  let t378 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t377 = @simp.simp_tac(@list.List([@iterate.thm("FINITE_NUMSEG"), @iterate.thm("SUM_IMAGE"), @iterate.thm("IN_NUMSEG"), @arith.thm("LE_0"), @realax.thm("REAL_OF_NUM_EQ")]))
  let t373 = @meson.asm_meson_tac(@list.List([]))
  let t372 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM"), @sets.thm("NOT_IN_EMPTY")]))
  let t371 = @tactics.subgoal_then(@term_syntax.parse_term("{(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (X : (A) -> Real)(x) == (v : Real)} == {}"), fn(x369 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x369
    @simp.rewrite_tac(@list.List([th, @probability_measure.thm("PROB_EMPTY"), @calc_int.thm("REAL_MUL_RZERO")]))
  })
  let t368 = @simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE"), @iterate.thm("IN_NUMSEG"), @arith.thm("LE_0")]))
  let t374 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(v : Real)")), t368), @tactics.strip_tac), t371), t372), t373)
  let t367 = @meson.meson_tac(@list.List([]))
  let t366 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_IMAGE"), @iterate.thm("IN_NUMSEG"), @arith.thm("LE_0")]))
  let t364 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@sets.thm("SUBSET_TRANS")))
  let t375 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x365 : @kernel.Thm) -> (@tactics.Tactic) raise {
    @tactics.match_mp_tac(t364(x365))
  }), t366), t367), t374])
  let t363 = @tactics.match_mp_tac(@iterate.thm("SUM_SUPERSET"))
  let t376 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@equal.sym_conv), t363), @tactics.conj_tac), t375), @tactics.all_tac])
  let t362 = @tactics.subgoal_then(@term_syntax.parse_term("sum(IMAGE((X : (A) -> Real), prob_carrier((p : Prob_space[A]))), (v : Real) => v * prob(p, {(x : A) | IN(x, prob_carrier(p)) && X(x) == v})) == sum(IMAGE((k : Num) => real_of_num(k), op_dot_dot(0, (n : Num))), (v : Real) => v * prob(p, {(x : A) | IN(x, prob_carrier(p)) && X(x) == v}))"), (x359 : @kernel.Thm) => @tactics.subst1_tac(x359))
  let t358 = @list.List([@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM")])), @tactics.all_tac])
  let t357 = @tactics.subgoal_then(@term_syntax.parse_term("{(v : Real) | IN(v, IMAGE((X : (A) -> Real), prob_carrier((p : Prob_space[A]))))} == IMAGE(X, prob_carrier(p))"), (x354 : @kernel.Thm) => @tactics.subst1_tac(x354))
  let t350 = @meson.meson_tac(@list.List([]))
  let t349 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_IMAGE"), @iterate.thm("IN_NUMSEG"), @arith.thm("LE_0")]))
  let t347 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@sets.thm("SUBSET_TRANS")))
  let t351 = @tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x348 : @kernel.Thm) -> (@tactics.Tactic) raise {
    @tactics.match_mp_tac(t347(x348))
  }), t349), t350)
  let t346 = @simp.rewrite_tac(@list.List([@iterate.thm("FINITE_NUMSEG")]))
  let t352 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@sets.thm("FINITE_IMAGE")), t346), t351])
  let t345 = @tactics.exists_tac(@term_syntax.parse_term("IMAGE((k : Num) => real_of_num(k), op_dot_dot(0, (n : Num)))"))
  let t353 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.thm("FINITE_SUBSET")), t345), @tactics.conj_tac), t352), @tactics.all_tac])
  let t344 = @tactics.subgoal_then(@term_syntax.parse_term("FINITE(IMAGE((X : (A) -> Real), prob_carrier((p : Prob_space[A]))))"), (x341 : @kernel.Thm) => @tactics.assume_tac(x341))
  let t339 = @meson.asm_meson_tac(@list.List([]))
  let t340 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_IMAGE"), @sets.thm("IN_ELIM_THM")])), t339), @tactics.all_tac])
  let t338 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET(IMAGE((X : (A) -> Real), prob_carrier((p : Prob_space[A]))), {real_of_num((k : Num)) | k <= (n : Num)})"), (x335 : @kernel.Thm) => @tactics.assume_tac(x335))
  let t334 = @simp.rewrite_tac(@list.List([@expectation.thm("simple_expectation")]))
  let t333 = @simp.rewrite_tac(@list.List([thm_store.get("binomial_rv")]))
  let t387 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t333), @tactics.strip_tac), t334), t338), t340), t344), t353), t357), t358), t362), t376), t377), t378), @tactics.beta_tac), t381), t386)
  thm_store.set("BINOMIAL_RV_EXPECTATION", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ n : Num, ∀ q : Real, binomial_rv(p, X, n, q) → simple_expectation(p, X) == real_of_num(n) * q"), t387))
}

///|
/// SUM_BINOMIAL_SECOND_RAW_MOMENT
fn step_11() -> Unit raise {
  let t407 = @simp.rewrite_tac(@list.List([@equal.gsym(@realanalysis.thm("bernstein")), @realanalysis.thm("SUM_BERNSTEIN")]))
  let t406 = @simp.rewrite_tac(@list.List([thm_store.get("SUM_BINOMIAL_SECOND_MOMENT"), thm_store.get("SUM_BINOMIAL_FIRST_MOMENT")]))
  let t405 = @simp.rewrite_tac(@list.List([@iterate.thm("SUM_SUB_NUMSEG"), @iterate.thm("SUM_ADD_NUMSEG"), @iterate.thm("SUM_LMUL")]))
  let t403 = @simp.asm_rewrite_tac(@list.List([]))
  let t402 = @tactics.first_x_assum(fn(x398 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x398
    let t401 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@iterate.thm("IN_NUMSEG")]))(th))
    let t400 = @tactics.repeat_tac(@tactics.strip_tac)
    @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG")])), t400), t401)
  })
  let t404 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@iterate.thm("SUM_EQ_NUMSEG")), t402), t403), @tactics.all_tac])
  let t397 = @tactics.subgoal_then(@term_syntax.parse_term("sum(op_dot_dot(0, (n : Num)), (k : Num) => pow(real_of_num(k), 2) * (real_of_num(binom((n, k))) * (pow((q : Real), k) * pow(real_of_num(1) - q, n - k)))) == sum(op_dot_dot(0, n), (k : Num) => pow(real_of_num(k) - real_of_num(n) * q, 2) * (real_of_num(binom((n, k))) * (pow(q, k) * pow(real_of_num(1) - q, n - k))) + (real_of_num(2) * (real_of_num(n) * q * (real_of_num(k) * (real_of_num(binom((n, k))) * (pow(q, k) * pow(real_of_num(1) - q, n - k))))) - pow(real_of_num(n) * q, 2) * (real_of_num(binom((n, k))) * (pow(q, k) * pow(real_of_num(1) - q, n - k)))))"), (x394 : @kernel.Thm) => @tactics.subst1_tac(x394))
  let t392 = @tactics.conv_tac(@calc_rat.real_ring)
  let t393 = @list.List([@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t392), @tactics.all_tac])
  let t391 = @tactics.subgoal_then(@term_syntax.parse_term("∀ k : Num, IN(k, op_dot_dot(0, (n : Num))) → pow(real_of_num(k), 2) * (real_of_num(binom((n, k))) * (pow((q : Real), k) * pow(real_of_num(1) - q, n - k))) == pow(real_of_num(k) - real_of_num(n) * q, 2) * (real_of_num(binom((n, k))) * (pow(q, k) * pow(real_of_num(1) - q, n - k))) + (real_of_num(2) * (real_of_num(n) * q * (real_of_num(k) * (real_of_num(binom((n, k))) * (pow(q, k) * pow(real_of_num(1) - q, n - k))))) - pow(real_of_num(n) * q, 2) * (real_of_num(binom((n, k))) * (pow(q, k) * pow(real_of_num(1) - q, n - k))))"), (x388 : @kernel.Thm) => @tactics.assume_tac(x388))
  let t408 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t391), t393), t397), t404), t405), t406), t407), @calc_rat.real_arith_tac)
  thm_store.set("SUM_BINOMIAL_SECOND_RAW_MOMENT", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ q : Real, sum(op_dot_dot(0, n), (k : Num) => pow(real_of_num(k), 2) * (real_of_num(binom((n, k))) * (pow(q, k) * pow(real_of_num(1) - q, n - k)))) == real_of_num(n) * (q * (real_of_num(1) - q)) + pow(real_of_num(n) * q, 2)"), t408))
}

///|
/// BINOMIAL_RV_VARIANCE
fn step_12() -> Unit raise {
  let t504 = @simp.rewrite_tac(@list.List([thm_store.get("SUM_BINOMIAL_SECOND_RAW_MOMENT")]))
  let t501 = @simp.asm_rewrite_tac(@list.List([]))
  let t502 = @tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), t501)
  let t499 = @tactics.then_tac(@tactics.disch_tac, @simp.asm_rewrite_tac(@list.List([])))
  let t498 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_POS")]))
  let t497 = @tactics.exists_tac(@term_syntax.parse_term("2"))
  let t496 = @tactics.match_mp_tac(@real.thm("REAL_POW_EQ"))
  let t495 = @tactics.subgoal_then(@term_syntax.parse_term("(X : (A) -> Real)((z : A)) == real_of_num((k : Num))"), fn(x493 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_4 = x493
    @simp.rewrite_tac(@list.List([th_4]))
  })
  let t492 = @simp.asm_rewrite_tac(@list.List([]))
  let t489 = @term_syntax.parse_term("(z : A)")
  let t500 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.first_x_assum(fn(x491 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x486 : @kernel.Thm) => @tactics.mp_tac(x486))(((x490 : @kernel.Thm) => @bool.spec(t489, x490))(x491))
  })), t492), @tactics.strip_tac), t495), t496), t497), t498), @int.arith_tac), t499])
  let t485 = @simp.asm_rewrite_tac(@list.List([]))
  let t484 = @class.asm_cases_tac(@term_syntax.parse_term("IN((z : A), prob_carrier((p : Prob_space[A])))"))
  let t483 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : A)"))
  let t503 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM")])), t483), t484), t485), @tactics.eq_tac), t500), t502])
  let t482 = @tactics.subgoal_then(@term_syntax.parse_term("{(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && pow((X : (A) -> Real)(x), 2) == pow(real_of_num((k : Num)), 2)} == {(x : A) | IN(x, prob_carrier(p)) && X(x) == real_of_num(k)}"), (x479 : @kernel.Thm) => @tactics.subst1_tac(x479))
  let t478 = @simp.rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG"), @arith.thm("LE_0")]))
  let t505 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)")), t478), @tactics.disch_tac), @tactics.ap_term_tac), t482), t503), t504])
  let t477 = @tactics.subgoal_then(@term_syntax.parse_term("∀ k : Num, IN(k, op_dot_dot(0, (n : Num))) → pow(real_of_num(k), 2) * prob((p : Prob_space[A]), {(x : A) | IN(x, prob_carrier(p)) && pow((X : (A) -> Real)(x), 2) == pow(real_of_num(k), 2)}) == pow(real_of_num(k), 2) * (real_of_num(binom((n, k))) * (pow((q : Real), k) * pow(real_of_num(1) - q, n - k)))"), fn(x475 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_3 = x475
    @simp.simp_tac(@list.List([th_3, @iterate.thm("SUM_EQ")]))
  })
  let t472 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t473 = @tactics.then_tac(@tactics.then_tac(@tactics.disch_then((x469 : @kernel.Thm) => @tactics.subst1_tac(x469)), t472), @tactics.beta_tac)
  let t468 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_POS")]))
  let t467 = @tactics.exists_tac(@term_syntax.parse_term("2"))
  let t466 = @tactics.match_mp_tac(@real.thm("REAL_POW_EQ"))
  let t465 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num((x : Num)) == real_of_num((y : Num))"), fn(x463 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_2 = x463
    @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_EQ")), th_2]))
  })
  let t462 = @tactics.repeat_tac(@tactics.strip_tac)
  let t474 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @simp.rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG"), @arith.thm("LE_0")]))), t462), t465), t466), t467), t468), @int.arith_tac), t473])
  let t459 = @term_syntax.parse_term("op_dot_dot(0, (n : Num))")
  let t460 = @term_syntax.parse_term("(v : Real) => v * prob((p : Prob_space[A]), {(x : A) | IN(x, prob_carrier(p)) && pow((X : (A) -> Real)(x), 2) == v})")
  let t461 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(k : Num) => pow(real_of_num(k), 2)"), t460, t459]), @iterate.thm("SUM_IMAGE")))
  let t455 = @simp.asm_rewrite_tac(@list.List([]))
  let t454 = @tactics.exists_tac(@term_syntax.parse_term("(z : A)"))
  let t453 = @simp.rewrite_tac(@list.List([]))
  let t452 = @tactics.first_x_assum(fn(x451 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x444 : @kernel.Thm) => @tactics.mp_tac(x444))(((x450 : @kernel.Thm) => @lib.check(fn(x449 : @kernel.Thm) -> Bool {
      (fn(x447 : @kernel.Term) -> Bool {
        @basics.is_neg(x447)
      })((fn(x448 : @kernel.Thm) -> @kernel.Term {
        @kernel.concl(x448)
      })(x449))
    }, x450))(x451))
  })
  let t443 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : A)"))
  let t442 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM"), @sets.thm("NOT_IN_EMPTY")]))
  let t441 = @tactics.subgoal_then(@term_syntax.parse_term("{(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && pow((X : (A) -> Real)(x), 2) == (v : Real)} == {}"), fn(x439 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_1 = x439
    @simp.rewrite_tac(@list.List([th_1, @probability_measure.thm("PROB_EMPTY"), @calc_int.thm("REAL_MUL_RZERO")]))
  })
  let t438 = @simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE"), @iterate.thm("IN_NUMSEG"), @arith.thm("LE_0")]))
  let t456 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(v : Real)")), t438), @tactics.strip_tac), t441), t442), t443), @tactics.strip_tac), t452), t453), t454), t455)
  let t457 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t456])
  let t437 = @tactics.match_mp_tac(@iterate.thm("SUM_SUPERSET"))
  let t458 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@equal.sym_conv), t437), @tactics.conj_tac), t457), @tactics.all_tac])
  let t436 = @tactics.subgoal_then(@term_syntax.parse_term("sum(IMAGE((x : A) => pow((X : (A) -> Real)(x), 2), prob_carrier((p : Prob_space[A]))), (v : Real) => v * prob(p, {(x : A) | IN(x, prob_carrier(p)) && pow(X(x), 2) == v})) == sum(IMAGE((k : Num) => pow(real_of_num(k), 2), op_dot_dot(0, (n : Num))), (v : Real) => v * prob(p, {(x : A) | IN(x, prob_carrier(p)) && pow(X(x), 2) == v}))"), (x433 : @kernel.Thm) => @tactics.subst1_tac(x433))
  let t431 = @meson.asm_meson_tac(@list.List([]))
  let t430 = @simp.asm_rewrite_tac(@list.List([]))
  let t432 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_IMAGE"), @iterate.thm("IN_NUMSEG"), @arith.thm("LE_0")])), @tactics.gen_tac), @tactics.strip_tac), t430), t431), @tactics.all_tac])
  let t429 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET(IMAGE((x : A) => pow((X : (A) -> Real)(x), 2), prob_carrier((p : Prob_space[A]))), IMAGE((k : Num) => pow(real_of_num(k), 2), op_dot_dot(0, (n : Num))))"), (x426 : @kernel.Thm) => @tactics.assume_tac(x426))
  let t425 = @list.List([@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM")])), @tactics.all_tac])
  let t424 = @tactics.subgoal_then(@term_syntax.parse_term("{(v : Real) | IN(v, IMAGE((x : A) => pow((X : (A) -> Real)(x), 2), prob_carrier((p : Prob_space[A]))))} == IMAGE((x : A) => pow(X(x), 2), prob_carrier(p))"), (x421 : @kernel.Thm) => @tactics.subst1_tac(x421))
  let t420 = @simp.rewrite_tac(@list.List([@expectation.thm("simple_expectation")]))
  let t419 = @tactics.subgoal_then(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), (x : A) => pow((X : (A) -> Real)(x), 2)) == real_of_num((n : Num)) * ((q : Real) * (real_of_num(1) - q)) + pow(real_of_num(n) * q, 2)"), fn(x417 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x417
    @tactics.then_tac(@simp.rewrite_tac(@list.List([th])), @calc_rat.real_arith_tac)
  })
  let t416 = @simp.asm_simp_tac(@list.List([@expectation.thm("SIMPLE_VARIANCE_ALT")]))
  let t414 = @simp.asm_rewrite_tac(@list.List([thm_store.get("binomial_rv")]))
  let t415 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("BINOMIAL_RV_EXPECTATION")), t414), @tactics.all_tac])
  let t413 = @tactics.subgoal_then(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), (X : (A) -> Real)) == real_of_num((n : Num)) * (q : Real)"), (x410 : @kernel.Thm) => @tactics.assume_tac(x410))
  let t409 = @simp.rewrite_tac(@list.List([thm_store.get("binomial_rv")]))
  let t506 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t409), @tactics.strip_tac), t413), t415), t416), t419), t420), t424), t425), t429), t432), t436), t458), t461), @tactics.ants_tac), t474), t477), t505)
  thm_store.set("BINOMIAL_RV_VARIANCE", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ n : Num, ∀ q : Real, binomial_rv(p, X, n, q) → simple_variance(p, X) == real_of_num(n) * (q * (real_of_num(1) - q))"), t506))
}

///|
/// REAL_EXP_CONVERGES
fn step_13() -> Unit raise {
  let t511 = @tactics.accept_tac(@bool.spec(@term_syntax.parse_term("Cx((x : Real))"), @transcendentals.thm("CEXP_CONVERGES")))
  let t512 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@transcendentals.thm("CX_EXP")])), t511)
  let t513 = @list.List([@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("o_THM"), @complexes.thm("CX_DIV"), @complexes.thm("CX_POW")])), t512])
  let t510 = @tactics.subgoal_then(@term_syntax.parse_term("o(Cx, (n : Num) => pow((x : Real), n) / real_of_num(FACT(n))) == ((n : Num) => pow(Cx(x), n) / Cx(real_of_num(FACT(n))))"), (x507 : @kernel.Thm) => @tactics.subst1_tac(x507))
  let t514 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_SUMS_COMPLEX")]))), t510), t513)
  thm_store.set("REAL_EXP_CONVERGES", @tactics.prove(@term_syntax.parse_term("∀ x : Real, real_sums((n : Num) => pow(x, n) / real_of_num(FACT(n)), exp(x), from(0))"), t514))
}

///|
/// poisson_pmf
fn step_14() -> Unit raise {
  thm_store.set("poisson_pmf", @pair.new_definition(@term_syntax.parse_term("(poisson_pmf : (Real, Num) -> Real)((lam : Real), (k : Num)) == exp(-lam) * (pow(lam, k) / real_of_num(FACT(k)))")))
}

///|
/// POISSON_PMF_SUMS
fn step_15() -> Unit raise {
  let t523 = @simp.rewrite_tac(@list.List([thm_store.get("REAL_EXP_CONVERGES")]))
  let t524 = @tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_SERIES_LMUL")), t523)
  let t525 = @list.List([@simp.rewrite_tac(@list.List([@equal.gsym(@transcendentals.thm("REAL_EXP_ADD")), @realax.thm("REAL_ADD_LINV"), @transcendentals.thm("REAL_EXP_0")])), t524])
  let t522 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(1) == exp(-(lam : Real)) * exp(lam)"), (x519 : @kernel.Thm) => @tactics.subst1_tac(x519))
  let t518 = @list.List([@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), thm_store.get("poisson_pmf")])), @tactics.all_tac])
  let t526 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @tactics.subgoal_then(@term_syntax.parse_term("poisson_pmf((lam : Real)) == ((k : Num) => exp(-lam) * (pow(lam, k) / real_of_num(FACT(k))))"), (x515 : @kernel.Thm) => @tactics.subst1_tac(x515))), t518), t522), t525)
  thm_store.set("POISSON_PMF_SUMS", @tactics.prove(@term_syntax.parse_term("∀ lam : Real, real_sums(poisson_pmf(lam), real_of_num(1), from(0))"), t526))
}

///|
/// POISSON_PMF_POS
fn step_16() -> Unit raise {
  let t529 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_POW_LE"), @realarith.thm("REAL_POS")]))
  let t530 = @tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_DIV")), t529)
  let t531 = @list.List([@simp.rewrite_tac(@list.List([@transcendentals.thm("REAL_EXP_POS_LE")])), t530])
  let t528 = @tactics.match_mp_tac(@realax.thm("REAL_LE_MUL"))
  let t527 = @simp.rewrite_tac(@list.List([thm_store.get("poisson_pmf")]))
  let t532 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t527), t528), @tactics.conj_tac), t531)
  thm_store.set("POISSON_PMF_POS", @tactics.prove(@term_syntax.parse_term("∀ lam : Real, ∀ k : Num, real_of_num(0) <= lam → real_of_num(0) <= poisson_pmf(lam, k)"), t532))
}

///|
/// REALLIM_SHIFT_SUC
fn step_17() -> Unit raise {
  let t556 = @simp.asm_simp_tac(@list.List([]))
  let t557 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(n : Num) - 1")), @int.asm_arith_tac), t556])
  let t555 = @tactics.subgoal_then(@term_syntax.parse_term("∃ m : Num, (n : Num) == SUC(m) && (N : Num) <= m"), @tactics.strip_assume_tac)
  let t554 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t553 = @tactics.exists_tac(@term_syntax.parse_term("(N : Num) + 1"))
  let t550 = @term_syntax.parse_term("(N : Num)")
  let t552 = @tactics.disch_then((x551 : @kernel.Thm) => @tactics.x_choose_tac(t550, x551))
  let t549 = @simp.asm_rewrite_tac(@list.List([]))
  let t545 = @term_syntax.parse_term("(e : Real)")
  let t548 = @tactics.disch_then(fn(x547 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x542 : @kernel.Thm) => @tactics.mp_tac(x542))(((x546 : @kernel.Thm) => @bool.spec(t545, x546))(x547))
  })
  let t539 = @simp.gen_rewrite_rule(fn(x538 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x538
  }, @list.List([@realanalysis.thm("REALLIM_SEQUENTIALLY")]))
  let t541 = @tactics.first_x_assum(fn(x540 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x535 : @kernel.Thm) => @tactics.mp_tac(x535))(t539(x540))
  })
  let t534 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t533 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_SEQUENTIALLY")]))
  let t558 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t533), t534), @tactics.disch_tac), t541), t548), t549), t552), t553), t554), @tactics.disch_tac), t555), t557)
  thm_store.set("REALLIM_SHIFT_SUC", @tactics.prove(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ l : Real, op_minus_minus_minus_gt((n : Num) => f(SUC(n)), l, sequentially) → op_minus_minus_minus_gt(f, l, sequentially)"), t558))
}

///|
/// REALLIM_POW_EXP_NEG'
fn step_18() -> Unit raise {
  let t567 = @simp.rewrite_tac(@list.List([@arith.thm("ADD1")]))
  let t564 = @drule.match_mp(@characteristic_functions.thm("REALLIM_POW_EXP_NEG"))
  let t566 = @tactics.first_x_assum(fn(x565 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x561 : @kernel.Thm) => @tactics.mp_tac(x561))(t564(x565))
  })
  let t560 = @simp.rewrite_tac(@list.List([@arith.thm("ADD1")]))
  let t559 = @tactics.match_mp_tac(thm_store.get("REALLIM_SHIFT_SUC"))
  let t568 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t559), t560), t566), t567)
  thm_store.set("REALLIM_POW_EXP_NEG'", @tactics.prove(@term_syntax.parse_term("∀ c : Real, real_of_num(0) < c → op_minus_minus_minus_gt((n : Num) => pow(real_of_num(1) - c / real_of_num(n), n), exp(-c), sequentially)"), t568))
}

///|
/// REALLIM_RATIO_TO_1
fn step_19() -> Unit raise {
  let t592 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_1_OVER_N")]))
  let t593 = @list.List([@calc_rat.real_arith_tac, @tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REALLIM_LMUL")), t592)])
  let t591 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) == real_of_num((k : Num)) * real_of_num(0)"), (x588 : @kernel.Thm) => @tactics.subst1_tac(x588))
  let t594 = @tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.thm("real_div")])), t591), t593)
  let t595 = @list.List([@simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_CONST")])), t594])
  let t587 = @tactics.disch_then(@tactics.match_mp_tac)
  let t586 = @simp.rewrite_tac(@list.List([@real.thm("REAL_SUB_RZERO")]))
  let t582 = @term_syntax.parse_term("real_of_num(0)")
  let t583 = @term_syntax.parse_term("real_of_num(1)")
  let t584 = @term_syntax.parse_term("(n : Num) => real_of_num((k : Num)) / real_of_num(n)")
  let t585 = @term_syntax.parse_term("(n : Num) => real_of_num(1)")
  let t596 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("sequentially"), t585, t584, t583, t582]), @realanalysis.thm("REALLIM_SUB"))), t586), t587), @tactics.conj_tac), t595)
  let t581 = @simp.asm_rewrite_tac(@list.List([]))
  let t580 = @simp.rewrite_tac(@list.List([@real.thm("REAL_OF_NUM_LT")]))
  let t579 = @tactics.match_mp_tac(@calc_rat.real_field(@term_syntax.parse_term("real_of_num(0) < (n : Real) → real_of_num(1) - (k : Real) / n == (n - k) / n")))
  let t578 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.thm("REAL_OF_NUM_SUB"))]))
  let t577 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @tactics.pop_assum((x574 : @kernel.Thm) => @tactics.mp_tac(x574))), @int.arith_tac), @tactics.all_tac])
  let t573 = @tactics.subgoal_then(@term_syntax.parse_term("(k : Num) <= (n : Num) && 0 < n"), @tactics.strip_assume_tac)
  let t572 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t571 = @tactics.exists_tac(@term_syntax.parse_term("(k : Num) + 1"))
  let t570 = @simp.rewrite_tac(@list.List([@metric.thm("EVENTUALLY_SEQUENTIALLY")]))
  let t597 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([])), t570), t571), t572), @tactics.disch_tac), t573), t577), t578), t579), t580), t581), t596])
  let t569 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => real_of_num(1) - real_of_num((k : Num)) / real_of_num(n)"))
  let t598 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@realanalysis.thm("REALLIM_TRANSFORM_EVENTUALLY"))), t569), @tactics.conj_tac), t597)
  thm_store.set("REALLIM_RATIO_TO_1", @tactics.prove(@term_syntax.parse_term("∀ k : Num, op_minus_minus_minus_gt((n : Num) => real_of_num(n - k) / real_of_num(n), real_of_num(1), sequentially)"), t598))
}

///|
/// REALLIM_BINOM_OVER_NPOWER
fn step_20() -> Unit raise {
  let t667 = @simp.rewrite_tac(@list.List([thm_store.get("REALLIM_RATIO_TO_1")]))
  let t668 = @tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REALLIM_RMUL")), t667)
  let t669 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @realax.thm("real_div"), @real.thm("REAL_INV_MUL")])), @calc_rat.real_arith_tac), t668])
  let t666 = @tactics.subgoal_then(@term_syntax.parse_term("((n : Num) => real_of_num(n - (k : Num)) / (real_of_num(n) * real_of_num(SUC(k)))) == ((n : Num) => real_of_num(n - k) / real_of_num(n) * inv(real_of_num(SUC(k))))"), (x663 : @kernel.Thm) => @tactics.subst1_tac(x663))
  let t662 = @simp.asm_rewrite_tac(@list.List([]))
  let t661 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_MUL"))
  let t660 = @list.List([@simp.rewrite_tac(@list.List([@realax.thm("REAL_MUL_LID")])), @tactics.all_tac])
  let t659 = @tactics.subgoal_then(@term_syntax.parse_term("inv(real_of_num(FACT((k : Num)))) * inv(real_of_num(SUC(k))) == inv(real_of_num(FACT(k))) * (real_of_num(1) * inv(real_of_num(SUC(k))))"), (x656 : @kernel.Thm) => @tactics.subst1_tac(x656))
  let t654 = @simp.asm_simp_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("!((nk : Real) == real_of_num(0)) && !((n : Real) == real_of_num(0)) && !((sk : Real) == real_of_num(0)) → (nk' : Real) * (bnk : Real) / sk / (n * nk) == bnk / nk * (nk' / (n * sk))"))]))
  let t653 = @simp.rewrite_tac(@list.List([@realax.thm("real_pow"), @equal.gsym(@realax.thm("REAL_OF_NUM_MUL"))]))
  let t650 = @simp.asm_simp_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("!((a : Real) == real_of_num(0)) → (a * (b : Real) == (c : Real)) == (b == c / a)"))]))
  let t649 = @simp.asm_rewrite_tac(@list.List([]))
  let t651 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_MUL"), @realax.thm("REAL_OF_NUM_EQ")])), t649), t650])
  let t652 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num(SUC((k : Num))) * real_of_num(binom(((n : Num), SUC(k)))) == real_of_num((n - k) * binom((n, k)))"), (x646 : @kernel.Thm) => @tactics.mp_tac(x646)), t651), @tactics.all_tac])
  let t645 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(binom(((n : Num), SUC((k : Num))))) == real_of_num((n - k) * binom((n, k))) / real_of_num(SUC(k))"), (x642 : @kernel.Thm) => @tactics.subst1_tac(x642))
  let t640 = @simp.rewrite_tac(@list.List([@arith.thm("ADD1")]))
  let t639 = @term_syntax.parse_term("(k : Num)")
  let t641 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num)"), t639]), @binomial.thm("BINOM_BOTTOM_STEP"))), t640), @tactics.all_tac])
  let t638 = @tactics.subgoal_then(@term_syntax.parse_term("SUC((k : Num)) * binom(((n : Num), SUC(k))) == (n - k) * binom((n, k))"), (x635 : @kernel.Thm) => @tactics.assume_tac(x635))
  let t634 = @list.List([@simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_EQ"), @nums.thm("NOT_SUC")])), @tactics.all_tac])
  let t633 = @tactics.subgoal_then(@term_syntax.parse_term("!(real_of_num(SUC((k : Num))) == real_of_num(0))"), (x630 : @kernel.Thm) => @tactics.assume_tac(x630))
  let t628 = @meson.asm_meson_tac(@list.List([]))
  let t629 = @list.List([@tactics.then_tac(@simp.asm_simp_tac(@list.List([@real.thm("REAL_POW_EQ_0")])), t628), @tactics.all_tac])
  let t627 = @tactics.subgoal_then(@term_syntax.parse_term("!(pow(real_of_num((n : Num)), (k : Num)) == real_of_num(0))"), (x624 : @kernel.Thm) => @tactics.assume_tac(x624))
  let t622 = @tactics.undisch_tac(@term_syntax.parse_term("0 < (n : Num)"))
  let t623 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_EQ")])), t622), @int.arith_tac), @tactics.all_tac])
  let t621 = @tactics.subgoal_then(@term_syntax.parse_term("!(real_of_num((n : Num)) == real_of_num(0))"), (x618 : @kernel.Thm) => @tactics.assume_tac(x618))
  let t617 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @tactics.pop_assum((x614 : @kernel.Thm) => @tactics.mp_tac(x614))), @int.arith_tac), @tactics.all_tac])
  let t613 = @tactics.subgoal_then(@term_syntax.parse_term("(k : Num) <= (n : Num) && 0 < n"), @tactics.strip_assume_tac)
  let t612 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t611 = @tactics.exists_tac(@term_syntax.parse_term("SUC((k : Num))"))
  let t655 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.thm("EVENTUALLY_SEQUENTIALLY")])), t611), t612), @tactics.disch_tac), t613), t617), t621), t623), t627), t629), t633), t634), t638), t641), t645), t652), t653), t654), @tactics.all_tac])
  let t610 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => real_of_num(binom((n, (k : Num)))) / pow(real_of_num(n), k) * (real_of_num(n - k) / (real_of_num(n) * real_of_num(SUC(k))))"))
  let t609 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_TRANSFORM_EVENTUALLY"))
  let t608 = @list.List([@tactics.all_tac, @simp.rewrite_tac(@list.List([]))])
  let t607 = @tactics.subgoal_then(@term_syntax.parse_term("op_minus_minus_minus_gt((n : Num) => real_of_num(binom((n, SUC((k : Num))))) / pow(real_of_num(n), SUC(k)), inv(real_of_num(FACT(k))) * inv(real_of_num(SUC(k))), sequentially)"), (x604 : @kernel.Thm) => @tactics.mp_tac(x604))
  let t603 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("FACT"), @equal.gsym(@realax.thm("REAL_OF_NUM_MUL")), @real.thm("REAL_INV_MUL")])), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t602 = @tactics.subgoal_then(@term_syntax.parse_term("inv(real_of_num(FACT(SUC((k : Num))))) == inv(real_of_num(FACT(k))) * inv(real_of_num(SUC(k)))"), (x599 : @kernel.Thm) => @tactics.subst1_tac(x599))
  let t670 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@nums.induct_tac, @list.List([@simp.rewrite_tac(@list.List([@binomial.thm("binom"), @arith.thm("FACT"), @realax.thm("real_pow"), @real.thm("REAL_INV_1"), @real.thm("REAL_DIV_1"), @realanalysis.thm("REALLIM_CONST")])), @tactics.all_tac])), t602), t603), t607), t608), t609), t610), @tactics.conj_tac), t655), t659), t660), t661), t662), t666), t669)
  thm_store.set("REALLIM_BINOM_OVER_NPOWER", @tactics.prove(@term_syntax.parse_term("∀ k : Num, op_minus_minus_minus_gt((n : Num) => real_of_num(binom((n, k))) / pow(real_of_num(n), k), inv(real_of_num(FACT(k))), sequentially)"), t670))
}

///|
/// POISSON_LIMIT
fn step_21() -> Unit raise {
  let t755 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_POW_ONE")]))
  let t754 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_POW"))
  let t753 = @list.List([@simp.rewrite_tac(@list.List([@real.thm("REAL_POW_ONE")])), @tactics.all_tac])
  let t756 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.disch_tac, @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(1) == pow(real_of_num(1), (k : Num))"), fn(x751 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x751
    @simp.once_rewrite_tac(@list.List([th]))
  })), t753), t754), t755)
  let t747 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_1_OVER_N")]))
  let t748 = @list.List([@calc_rat.real_arith_tac, @tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REALLIM_LMUL")), t747)])
  let t746 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) == (lam : Real) * real_of_num(0)"), (x743 : @kernel.Thm) => @tactics.subst1_tac(x743))
  let t749 = @tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.thm("real_div")])), t746), t748)
  let t750 = @list.List([@simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_CONST")])), t749])
  let t742 = @tactics.disch_then(@tactics.match_mp_tac)
  let t741 = @simp.rewrite_tac(@list.List([@real.thm("REAL_SUB_RZERO")]))
  let t737 = @term_syntax.parse_term("real_of_num(0)")
  let t738 = @term_syntax.parse_term("real_of_num(1)")
  let t739 = @term_syntax.parse_term("(n : Num) => (lam : Real) / real_of_num(n)")
  let t740 = @term_syntax.parse_term("(n : Num) => real_of_num(1)")
  let t757 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("sequentially"), t740, t739, t738, t737]), @realanalysis.thm("REALLIM_SUB"))), t741), t742), @tactics.conj_tac), t750), t756])
  let t758 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("op_minus_minus_minus_gt((n : Num) => real_of_num(1) - (lam : Real) / real_of_num(n), real_of_num(1), sequentially)"), (x734 : @kernel.Thm) => @tactics.mp_tac(x734)), t757), @calc_rat.real_arith_tac])
  let t733 = @list.List([@simp.asm_simp_tac(@list.List([thm_store.get("REALLIM_POW_EXP_NEG'")])), @tactics.all_tac])
  let t732 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_DIV"))
  let t731 = @list.List([@simp.rewrite_tac(@list.List([@real.thm("REAL_DIV_1")])), @tactics.all_tac])
  let t730 = @tactics.subgoal_then(@term_syntax.parse_term("exp(-(lam : Real)) == exp(-lam) / real_of_num(1)"), (x727 : @kernel.Thm) => @tactics.subst1_tac(x727))
  let t724 = @tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("(P : Num) + ((k : Num) + 1) <= (n : Num)")), @int.arith_tac)
  let t723 = @list.List([@tactics.then_tac(@simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_LDIV_EQ")])), @calc_rat.asm_real_arith_tac), @calc_rat.real_arith_tac])
  let t722 = @tactics.subgoal_then(@term_syntax.parse_term("(lam : Real) / real_of_num((n : Num)) < real_of_num(1)"), (x719 : @kernel.Thm) => @tactics.mp_tac(x719))
  let t718 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < real_of_num((n : Num))"), (x715 : @kernel.Thm) => @tactics.assume_tac(x715))
  let t713 = @tactics.undisch_tac(@term_syntax.parse_term("(P : Num) + ((k : Num) + 1) <= (n : Num)"))
  let t712 = @simp.rewrite_tac(@list.List([@real.thm("REAL_OF_NUM_LT")]))
  let t711 = @simp.asm_rewrite_tac(@list.List([]))
  let t710 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((P : Num))"))
  let t714 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realarith.thm("REAL_LET_TRANS")), t710), t711), t712), t713), @int.arith_tac), @tactics.all_tac])
  let t725 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(lam : Real) < real_of_num((n : Num))"), (x707 : @kernel.Thm) => @tactics.assume_tac(x707)), t714), t718), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t722), t723), t724])
  let t706 = @tactics.match_mp_tac(@equal.gsym(@real.thm("REAL_POW_SUB")))
  let t705 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t704 = @tactics.exists_tac(@term_syntax.parse_term("(P : Num) + ((k : Num) + 1)"))
  let t701 = @term_syntax.parse_term("(P : Num)")
  let t703 = @tactics.disch_then((x702 : @kernel.Thm) => @tactics.x_choose_tac(t701, x702))
  let t700 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(lam : Real)"), @real.thm("REAL_ARCH_SIMPLE")))
  let t726 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.thm("EVENTUALLY_SEQUENTIALLY")])), t700), t703), t704), t705), @tactics.disch_tac), t706), @tactics.conj_tac), t725), @tactics.all_tac])
  let t699 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => pow(real_of_num(1) - (lam : Real) / real_of_num(n), n) / pow(real_of_num(1) - lam / real_of_num(n), (k : Num))"))
  let t698 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_TRANSFORM_EVENTUALLY"))
  let t697 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_LMUL"))
  let t696 = @simp.rewrite_tac(@list.List([thm_store.get("REALLIM_BINOM_OVER_NPOWER")]))
  let t695 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_MUL"))
  let t693 = @simp.asm_simp_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("!((nk : Real) == real_of_num(0)) → (b : Real) / nk * ((lk : Real) * (rest : Real)) == b * (lk / nk * rest)"))]))
  let t692 = @simp.rewrite_tac(@list.List([@real.thm("REAL_POW_DIV")]))
  let t690 = @tactics.undisch_tac(@term_syntax.parse_term("(M : Num) + ((k : Num) + 1) <= (n : Num)"))
  let t691 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_POW_EQ_0"), @realax.thm("REAL_OF_NUM_EQ"), @class.thm("DE_MORGAN_THM")])), @tactics.disj1_tac), t690), @int.arith_tac), @tactics.all_tac])
  let t689 = @tactics.subgoal_then(@term_syntax.parse_term("!(pow(real_of_num((n : Num)), (k : Num)) == real_of_num(0))"), (x686 : @kernel.Thm) => @tactics.assume_tac(x686))
  let t685 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t684 = @tactics.exists_tac(@term_syntax.parse_term("(M : Num) + ((k : Num) + 1)"))
  let t681 = @term_syntax.parse_term("(M : Num)")
  let t683 = @tactics.disch_then((x682 : @kernel.Thm) => @tactics.x_choose_tac(t681, x682))
  let t680 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(lam : Real)"), @real.thm("REAL_ARCH_SIMPLE")))
  let t694 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.thm("EVENTUALLY_SEQUENTIALLY")])), t680), t683), t684), t685), @tactics.disch_tac), t689), t691), t692), t693), @tactics.all_tac])
  let t679 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => real_of_num(binom((n, (k : Num)))) / pow(real_of_num(n), k) * (pow((lam : Real), k) * pow(real_of_num(1) - lam / real_of_num(n), n - k))"))
  let t678 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_TRANSFORM_EVENTUALLY"))
  let t676 = @tactics.conv_tac(@calc_rat.real_ring)
  let t677 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.thm("real_div")])), t676), @tactics.all_tac])
  let t675 = @tactics.subgoal_then(@term_syntax.parse_term("exp(-(lam : Real)) * (pow(lam, (k : Num)) / real_of_num(FACT(k))) == inv(real_of_num(FACT(k))) * (pow(lam, k) * exp(-lam))"), (x672 : @kernel.Thm) => @tactics.subst1_tac(x672))
  let t671 = @simp.rewrite_tac(@list.List([thm_store.get("poisson_pmf")]))
  let t759 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t671), t675), t677), t678), t679), @tactics.conj_tac), t694), t695), t696), t697), t698), t699), @tactics.conj_tac), t726), t730), t731), t732), @tactics.conj_tac), t733), @tactics.conj_tac), t758)
  thm_store.set("POISSON_LIMIT", @tactics.prove(@term_syntax.parse_term("∀ k : Num, ∀ lam : Real, real_of_num(0) < lam → op_minus_minus_minus_gt((n : Num) => real_of_num(binom((n, k))) * (pow(lam / real_of_num(n), k) * pow(real_of_num(1) - lam / real_of_num(n), n - k)), poisson_pmf(lam, k), sequentially)"), t759))
}

///|
/// geometric_pmf
fn step_22() -> Unit raise {
  thm_store.set("geometric_pmf", @pair.new_definition(@term_syntax.parse_term("(geometric_pmf : (Real, Num) -> Real)((p : Real), (k : Num)) == p * pow(real_of_num(1) - p, k)")))
}

///|
/// GEOMETRIC_PMF_SUMS
fn step_23() -> Unit raise {
  let t789 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), thm_store.get("geometric_pmf")]))
  let t788 = @tactics.subgoal_then(@term_syntax.parse_term("geometric_pmf((p : Real)) == ((k : Num) => p * pow(real_of_num(1) - p, k))"), fn(x786 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x786
    @simp.rewrite_tac(@list.List([th]))
  })
  let t784 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_DIV_REFL"), @real.thm("REAL_DIV_LMUL")]))
  let t783 = @tactics.subgoal_then(@term_syntax.parse_term("!((p : Real) == real_of_num(0))"), (x780 : @kernel.Thm) => @tactics.assume_tac(x780))
  let t779 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(1) - (real_of_num(1) - (p : Real)) == p"), (x776 : @kernel.Thm) => @tactics.subst1_tac(x776))
  let t785 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.thm("real_pow"), @realarith.thm("REAL_MUL_RID")])), t779), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t783), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t784), @tactics.all_tac])
  let t775 = @tactics.subgoal_then(@term_syntax.parse_term("(p : Real) * (pow(real_of_num(1) - p, 0) / (real_of_num(1) - (real_of_num(1) - p))) == real_of_num(1)"), (x772 : @kernel.Thm) => @tactics.subst1_tac(x772))
  let t770 = @tactics.first_x_assum(fn(x769 : @kernel.Thm) -> (@tactics.Tactic) raise {
    @tactics.strip_assume_tac(((x768 : @kernel.Thm) => @lib.check(fn(x767 : @kernel.Thm) -> Bool {
      (fn(x765 : @kernel.Term) -> Bool {
        @basics.is_conj(x765)
      })((fn(x766 : @kernel.Thm) -> @kernel.Term {
        @kernel.concl(x766)
      })(x767))
    }, x768))(x769))
  })
  let t764 = @tactics.match_mp_tac(@realanalysis.thm("REAL_SUMS_GP"))
  let t771 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_SERIES_LMUL")), t764), t770), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t763 = @tactics.subgoal_then(@term_syntax.parse_term("real_sums((k : Num) => (p : Real) * pow(real_of_num(1) - p, k), p * (pow(real_of_num(1) - p, 0) / (real_of_num(1) - (real_of_num(1) - p))), from(0))"), (x760 : @kernel.Thm) => @tactics.mp_tac(x760))
  let t790 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t763), t771), t775), t785), t788), t789)
  thm_store.set("GEOMETRIC_PMF_SUMS", @tactics.prove(@term_syntax.parse_term("∀ p : Real, real_of_num(0) < p && p <= real_of_num(1) → real_sums(geometric_pmf(p), real_of_num(1), from(0))"), t790))
}

///|
/// GEOMETRIC_PMF_POS
fn step_24() -> Unit raise {
  let t793 = @list.List([@calc_rat.asm_real_arith_tac, @tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_POW_LE")), @calc_rat.asm_real_arith_tac)])
  let t792 = @tactics.match_mp_tac(@realax.thm("REAL_LE_MUL"))
  let t791 = @simp.rewrite_tac(@list.List([thm_store.get("geometric_pmf")]))
  let t794 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t791), t792), @tactics.conj_tac), t793)
  thm_store.set("GEOMETRIC_PMF_POS", @tactics.prove(@term_syntax.parse_term("∀ p : Real, ∀ k : Num, real_of_num(0) <= p && p <= real_of_num(1) → real_of_num(0) <= geometric_pmf(p, k)"), t794))
}

///|
/// SUM_GP_DERIVATIVE
fn step_25() -> Unit raise {
  let t842 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_OF_NUM_SUC"))])), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t841 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(SUC((n : Num))) == real_of_num(n) + real_of_num(1)"), (x838 : @kernel.Thm) => @tactics.subst1_tac(x838))
  let t837 = @simp.rewrite_tac(@list.List([@realax.thm("real_pow"), @realax.thm("REAL_MUL_LID"), @realarith.thm("REAL_MUL_RID")]))
  let t836 = @tactics.subgoal_then(@term_syntax.parse_term("SUC((n : Num)) - 1 == n"), (x833 : @kernel.Thm) => @tactics.subst1_tac(x833))
  let t831 = @simp.simp_tac(@list.List([]))
  let t830 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("abs((x' : Real) - (x : Real)) < abs(x - real_of_num(1))")), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t829 = @tactics.subgoal_then(@term_syntax.parse_term("!((x' : Real) == real_of_num(1))"), fn(x827 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_1 = x827
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t823 = @term_syntax.parse_term("(x' : Real)")
  let t826 = @tactics.remove_then("gp", fn(x825 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x820 : @kernel.Thm) => @tactics.mp_tac(x820))(((x824 : @kernel.Thm) => @bool.spec(t823, x824))(x825))
  })
  let t832 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x' : Real)")), @tactics.disch_tac), t826), t829), t830), t831), @tactics.all_tac])
  let t819 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!((x : Real) == real_of_num(1))")), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t818 = @tactics.exists_tac(@term_syntax.parse_term("abs((x : Real) - real_of_num(1))"))
  let t817 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real) => (real_of_num(1) - pow(x, SUC((n : Num)))) / (real_of_num(1) - x)"))
  let t816 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_DERIVATIVE_TRANSFORM_ATREAL"))
  let t814 = @tactics.conv_tac(@calc_rat.real_ring)
  let t813 = @tactics.repeat_tac(@tactics.strip_tac)
  let t812 = @simp.rewrite_tac(@list.List([@iterate.thm("FINITE_NUMSEG")]))
  let t815 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_DERIVATIVE_SUM")), t812), t813), @realanalysis.real_diff_tac), t814), @tactics.all_tac])
  let t810 = @simp.rewrite_tac(@list.List([@realax.thm("real_pow"), @realax.thm("REAL_MUL_LID"), @arith.thm("SUB_0")]))
  let t809 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@real.thm("REAL_POW_ONE"), @arith.thm("SUB_0")])), @int.arith_tac), @tactics.all_tac])
  let t808 = @tactics.subgoal_then(@term_syntax.parse_term("!((n : Num) < 0)"), fn(x806 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x806
    @simp.rewrite_tac(@list.List([th]))
  })
  let t811 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@misc.thm("SUM_GP")]))), t808), @list.List([@int.arith_tac, @tactics.all_tac])), @class.cond_cases_tac), t809), t810), @tactics.all_tac])
  let t805 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, sum(op_dot_dot(0, (n : Num)), (k : Num) => pow(x, k)) == (if x == real_of_num(1) { real_of_num(SUC(n)) } else { (real_of_num(1) - pow(x, SUC(n))) / (real_of_num(1) - x) })"), (x802 : @kernel.Thm) => @tactics.label_tac("gp", x802))
  let t799 = @term_syntax.parse_term("(x : Real)")
  let t800 = @tactics.map_every((x796 : @kernel.Term) => @tactics.exists_tac(x796), @list.List([@term_syntax.parse_term("(x : Real) => sum(op_dot_dot(0, (n : Num)), (k : Num) => pow(x, k))"), t799]))
  let t795 = @tactics.match_mp_tac(@realanalysis.thm("REAL_DERIVATIVE_UNIQUE_ATREAL"))
  let t843 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t795), t800), t805), t811), @tactics.conj_tac), t815), t816), t817), t818), @tactics.conj_tac), t819), @tactics.conj_tac), t832), @realanalysis.real_diff_tac), @tactics.conj_tac), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t836), @list.List([@int.arith_tac, @tactics.all_tac])), @tactics.ap_thm_tac), @tactics.ap_term_tac), t837), t841), t842), @calc_rat.real_arith_tac)
  thm_store.set("SUM_GP_DERIVATIVE", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ x : Real, !(x == real_of_num(1)) → sum(op_dot_dot(0, n), (k : Num) => real_of_num(k) * pow(x, k - 1)) == (real_of_num(1) - real_of_num(SUC(n)) * pow(x, n) + real_of_num(n) * pow(x, SUC(n))) / pow(real_of_num(1) - x, 2)"), t843))
}

///|
/// SUM_KX_POW
fn step_26() -> Unit raise {
  let t861 = @simp.rewrite_tac(@list.List([@realax.thm("real_pow"), @real.thm("REAL_MUL_AC")]))
  let t860 = @tactics.subgoal_then(@term_syntax.parse_term("SUC((n' : Num)) - 1 == n'"), (x857 : @kernel.Thm) => @tactics.subst1_tac(x857))
  let t856 = @simp.asm_rewrite_tac(@list.List([@realax.thm("REAL_ADD_LDISTRIB")]))
  let t855 = @simp.rewrite_tac(@list.List([@iterate.thm("SUM_CLAUSES_NUMSEG"), @arith.thm("LE_0")]))
  let t854 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@iterate.thm("SUM_SING_NUMSEG")])), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t852 = @term_syntax.parse_term("(n : Num)")
  let t853 = @tactics.spec_tac(@term_syntax.parse_term("(n : Num)"), t852)
  let t851 = @list.List([@tactics.all_tac, @simp.asm_rewrite_tac(@list.List([]))])
  let t850 = @tactics.subgoal_then(@term_syntax.parse_term("sum(op_dot_dot(0, (n : Num)), (k : Num) => real_of_num(k) * pow((z : Real), k)) == z * sum(op_dot_dot(0, n), (k : Num) => real_of_num(k) * pow(z, k - 1))"), (x847 : @kernel.Thm) => @tactics.subst1_tac(x847))
  let t846 = @simp.asm_rewrite_tac(@list.List([]))
  let t844 = @term_syntax.parse_term("(z : Real)")
  let t845 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num)"), t844]), thm_store.get("SUM_GP_DERIVATIVE")))
  let t862 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t845), t846), @tactics.disch_tac), t850), t851), t853), @nums.induct_tac), t854), t855), t856), @tactics.ap_term_tac), t860), @list.List([@int.arith_tac, @tactics.all_tac])), t861)
  thm_store.set("SUM_KX_POW", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ z : Real, !(z == real_of_num(1)) → sum(op_dot_dot(0, n), (k : Num) => real_of_num(k) * pow(z, k)) == z * ((real_of_num(1) - real_of_num(SUC(n)) * pow(z, n) + real_of_num(n) * pow(z, SUC(n))) / pow(real_of_num(1) - z, 2))"), t862))
}

///|
/// REALLIM_N_TIMES_POWN
fn step_27() -> Unit raise {
  let t866 = @simp.asm_rewrite_tac(@list.List([]))
  let t865 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_CX")]))
  let t864 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("Cx((z : Real))"), @transcendentals.thm("LIM_N_TIMES_POWN")))
  let t863 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_COMPLEX"), @trivia.thm("o_DEF"), @complexes.thm("CX_MUL"), @complexes.thm("CX_POW")]))
  let t867 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t863), t864), t865), t866)
  thm_store.set("REALLIM_N_TIMES_POWN", @tactics.prove(@term_syntax.parse_term("∀ z : Real, abs(z) < real_of_num(1) → op_minus_minus_minus_gt((n : Num) => real_of_num(n) * pow(z, n), real_of_num(0), sequentially)"), t867))
}

///|
/// REAL_SUMS_KX_POW
fn step_28() -> Unit raise {
  let t933 = @simp.asm_rewrite_tac(@list.List([]))
  let t932 = @tactics.match_mp_tac(thm_store.get("REALLIM_N_TIMES_POWN"))
  let t931 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_LMUL"))
  let t930 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) == (x : Real) * real_of_num(0)"), (x927 : @kernel.Thm) => @tactics.subst1_tac(x927))
  let t926 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t925 = @tactics.subgoal_then(@term_syntax.parse_term("((n : Num) => real_of_num(n) * ((x : Real) * pow(x, n))) == ((n : Num) => x * (real_of_num(n) * pow(x, n)))"), (x922 : @kernel.Thm) => @tactics.subst1_tac(x922))
  let t921 = @simp.rewrite_tac(@list.List([@realax.thm("real_pow")]))
  let t919 = @simp.asm_rewrite_tac(@list.List([]))
  let t918 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_CONST")]))
  let t917 = @tactics.disch_then(@tactics.match_mp_tac)
  let t916 = @simp.rewrite_tac(@list.List([@real.thm("REAL_SUB_RZERO")]))
  let t912 = @term_syntax.parse_term("real_of_num(0)")
  let t913 = @term_syntax.parse_term("real_of_num(1)")
  let t914 = @term_syntax.parse_term("(n : Num) => real_of_num(SUC(n)) * pow((x : Real), n)")
  let t915 = @term_syntax.parse_term("(n : Num) => real_of_num(1)")
  let t920 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("sequentially"), t915, t914, t913, t912]), @realanalysis.thm("REALLIM_SUB"))), t916), t917), t918), t919), @tactics.all_tac])
  let t911 = @tactics.disch_then(@tactics.match_mp_tac)
  let t910 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_ADD_RID")]))
  let t905 = @term_syntax.parse_term("real_of_num(0)")
  let t906 = @term_syntax.parse_term("real_of_num(1)")
  let t907 = @term_syntax.parse_term("(n : Num) => real_of_num(n) * pow((x : Real), SUC(n))")
  let t908 = @term_syntax.parse_term("(n : Num) => real_of_num(1) - real_of_num(SUC(n)) * pow((x : Real), n)")
  let t909 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("sequentially"), t908, t907, t906, t905]), @realanalysis.thm("REALLIM_ADD")))
  let t903 = @tactics.repeat_tac(@tactics.strip_tac)
  let t902 = @tactics.exists_tac(@term_syntax.parse_term("0"))
  let t904 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.thm("EVENTUALLY_SEQUENTIALLY")])), t902), t903), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t901 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => real_of_num(1) - real_of_num(SUC(n)) * pow((x : Real), n) + real_of_num(n) * pow(x, SUC(n))"))
  let t900 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_TRANSFORM_EVENTUALLY"))
  let t896 = @simp.asm_rewrite_tac(@list.List([]))
  let t897 = @tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REALLIM_POWN")), t896)
  let t895 = @simp.asm_rewrite_tac(@list.List([]))
  let t898 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("REALLIM_N_TIMES_POWN")), t895), t897])
  let t894 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_ADD"))
  let t893 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) == real_of_num(0) + real_of_num(0)"), (x890 : @kernel.Thm) => @tactics.subst1_tac(x890))
  let t899 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_OF_NUM_SUC")), @real.thm("REAL_ADD_RDISTRIB"), @realax.thm("REAL_MUL_LID")])), t893), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t894), @tactics.conj_tac), t898), @tactics.all_tac])
  let t889 = @tactics.subgoal_then(@term_syntax.parse_term("op_minus_minus_minus_gt((n : Num) => real_of_num(SUC(n)) * pow((x : Real), n), real_of_num(0), sequentially)"), (x886 : @kernel.Thm) => @tactics.assume_tac(x886))
  let t885 = @simp.asm_rewrite_tac(@list.List([@realanalysis.thm("REALLIM_CONST")]))
  let t884 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_DIV"))
  let t883 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_LMUL"))
  let t882 = @tactics.subgoal_then(@term_syntax.parse_term("(x : Real) / pow(real_of_num(1) - x, 2) == x * (real_of_num(1) / pow(real_of_num(1) - x, 2))"), (x879 : @kernel.Thm) => @tactics.subst1_tac(x879))
  let t878 = @simp.asm_simp_tac(@list.List([thm_store.get("SUM_KX_POW")]))
  let t877 = @simp.rewrite_tac(@list.List([@realanalysis.thm("real_sums"), @misc.thm("FROM_0"), @sets.thm("INTER_UNIV")]))
  let t876 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_POW_EQ_0"), @calc_num.thm("ARITH")])), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t875 = @tactics.subgoal_then(@term_syntax.parse_term("!(pow(real_of_num(1) - (x : Real), 2) == real_of_num(0))"), (x872 : @kernel.Thm) => @tactics.assume_tac(x872))
  let t871 = @tactics.subgoal_then(@term_syntax.parse_term("!((x : Real) == real_of_num(1))"), (x868 : @kernel.Thm) => @tactics.assume_tac(x868))
  let t934 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t871), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t875), t876), t877), t878), t882), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t883), t884), t885), t889), t899), t900), t901), @tactics.conj_tac), t904), t909), t910), t911), @tactics.conj_tac), t920), t921), t925), t926), t930), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t931), t932), t933)
  thm_store.set("REAL_SUMS_KX_POW", @tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(x) < real_of_num(1) → real_sums((k : Num) => real_of_num(k) * pow(x, k), x / pow(real_of_num(1) - x, 2), from(0))"), t934))
}

///|
/// GEOMETRIC_MEAN_SERIES
fn step_29() -> Unit raise {
  let t959 = @tactics.first_x_assum(fn(x958 : @kernel.Thm) -> (@tactics.Tactic) raise {
    @tactics.strip_assume_tac(((x957 : @kernel.Thm) => @lib.check(fn(x956 : @kernel.Thm) -> Bool {
      (fn(x954 : @kernel.Term) -> Bool {
        @basics.is_conj(x954)
      })((fn(x955 : @kernel.Thm) -> @kernel.Term {
        @kernel.concl(x955)
      })(x956))
    }, x957))(x958))
  })
  let t953 = @tactics.match_mp_tac(thm_store.get("REAL_SUMS_KX_POW"))
  let t960 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_SERIES_LMUL")), t953), t959), @calc_rat.asm_real_arith_tac)
  let t952 = @simp.asm_simp_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("!((p : Real) == real_of_num(0)) → p * ((real_of_num(1) - p) / (p * p)) == (real_of_num(1) - p) / p"))]))
  let t951 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POW_2")]))
  let t950 = @tactics.subgoal_then(@term_syntax.parse_term("!((p : Real) == real_of_num(0))"), (x947 : @kernel.Thm) => @tactics.assume_tac(x947))
  let t961 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num(1) - (real_of_num(1) - (p : Real)) == p"), (x944 : @kernel.Thm) => @tactics.subst1_tac(x944)), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t950), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t951), t952), t960])
  let t943 = @tactics.subgoal_then(@term_syntax.parse_term("(real_of_num(1) - (p : Real)) / p == p * ((real_of_num(1) - p) / pow(real_of_num(1) - (real_of_num(1) - p), 2))"), (x940 : @kernel.Thm) => @tactics.subst1_tac(x940))
  let t939 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), thm_store.get("geometric_pmf")])), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t938 = @tactics.subgoal_then(@term_syntax.parse_term("((k : Num) => real_of_num(k) * geometric_pmf((p : Real), k)) == ((k : Num) => p * (real_of_num(k) * pow(real_of_num(1) - p, k)))"), (x935 : @kernel.Thm) => @tactics.subst1_tac(x935))
  let t962 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t938), t939), t943), t961)
  thm_store.set("GEOMETRIC_MEAN_SERIES", @tactics.prove(@term_syntax.parse_term("∀ p : Real, real_of_num(0) < p && p <= real_of_num(1) → real_sums((k : Num) => real_of_num(k) * geometric_pmf(p, k), (real_of_num(1) - p) / p, from(0))"), t962))
}

///|
/// REAL_POW_OFFSET2
fn step_30() -> Unit raise {
  let t963 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_POW_ADD"))]))
  let t964 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t963), @tactics.ap_term_tac), @int.asm_arith_tac)
  thm_store.set("REAL_POW_OFFSET2", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ k : Num, 2 <= k → pow(x, k) == pow(x, 2) * pow(x, k - 2)"), t964))
}

///|
/// REALLIM_NSQUARED_TIMES_POWN
fn step_31() -> Unit raise {
  let t992 = @simp.rewrite_tac(@list.List([@real.thm("SQRT_MONO_LT_EQ")]))
  let t991 = @list.List([@simp.rewrite_tac(@list.List([@real.thm("SQRT_1")])), @tactics.all_tac])
  let t990 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(1) == sqrt(real_of_num(1))"), (x987 : @kernel.Thm) => @tactics.subst1_tac(x987))
  let t986 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → abs(x) == x"))]))
  let t985 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.thm("SQRT_POS_LE")), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t984 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= sqrt(abs((z : Real)))"), (x981 : @kernel.Thm) => @tactics.assume_tac(x981))
  let t993 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("REALLIM_N_TIMES_POWN")), t984), t985), t986), t990), t991), t992), @calc_rat.asm_real_arith_tac), @int.arith_tac])
  let t980 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_NULL_POW"))
  let t978 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@realarith.thm("REAL_POW_2")), @real.thm("SQRT_POW2")])), @calc_rat.real_arith_tac), @calc_rat.real_arith_tac])
  let t977 = @tactics.subgoal_then(@term_syntax.parse_term("sqrt(abs((z : Real))) * sqrt(abs(z)) == abs(z)"), (x974 : @kernel.Thm) => @tactics.subst1_tac(x974))
  let t973 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_POW_MUL"))]))
  let t972 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t971 = @tactics.match_mp_tac(@real.thm("REAL_LE_LMUL"))
  let t970 = @simp.rewrite_tac(@list.List([@real.thm("REAL_POW_MUL"), @realarith.thm("REAL_POW_2")]))
  let t969 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_MUL"), @real.thm("REAL_ABS_POW"), @calc_int.thm("REAL_ABS_NUM")]))
  let t968 = @tactics.repeat_tac(@tactics.strip_tac)
  let t967 = @tactics.exists_tac(@term_syntax.parse_term("0"))
  let t979 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.thm("EVENTUALLY_SEQUENTIALLY")])), t967), t968), t969), t970), t971), @tactics.conj_tac), t972), t973), t977), t978), @tactics.all_tac])
  let t966 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => pow(real_of_num(n) * pow(sqrt(abs((z : Real))), n), 2)"))
  let t965 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_NULL_COMPARISON"))
  let t994 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t965), t966), @tactics.conj_tac), t979), t980), @tactics.conj_tac), t993)
  thm_store.set("REALLIM_NSQUARED_TIMES_POWN", @tactics.prove(@term_syntax.parse_term("∀ z : Real, abs(z) < real_of_num(1) → op_minus_minus_minus_gt((n : Num) => pow(real_of_num(n), 2) * pow(z, n), real_of_num(0), sequentially)"), t994))
}

///|
/// POLY_IDENTITY
fn step_32() -> Unit raise {
  let t996 = @tactics.conv_tac(@calc_rat.real_ring)
  let t995 = @simp.asm_rewrite_tac(@list.List([]))
  let t997 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t995), t996)
  thm_store.set("POLY_IDENTITY", @tactics.prove(@term_syntax.parse_term("∀ A : Real, ∀ B : Real, ∀ C : Real, ∀ N : Real, ∀ y : Real, B == A * y && C == B * y → (-((N + real_of_num(1)) * (N * A)) + N * ((N + real_of_num(1)) * B)) * ((real_of_num(1) - y) * (real_of_num(1) - y)) - (real_of_num(1) - (N + real_of_num(1)) * B + N * C) * (real_of_num(2) * ((real_of_num(1) - y) * -real_of_num(1))) == (real_of_num(2) - N * ((N + real_of_num(1)) * A) + (real_of_num(2) * ((N - real_of_num(1)) * ((N + real_of_num(1)) * B)) - N * ((N - real_of_num(1)) * C))) * (real_of_num(1) - y)"), t997))
}

///|
/// SUM_GP_SECOND_DERIVATIVE
fn step_33() -> Unit raise {
  let t1091 = @simp.rewrite_tac(@list.List([@realax.thm("real_pow"), @real.thm("REAL_MUL_AC")]))
  let t1090 = @list.List([@int.asm_arith_tac, @simp.rewrite_tac(@list.List([@realax.thm("real_pow"), @real.thm("REAL_MUL_AC")]))])
  let t1092 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(n : Num) == SUC(n - 1)"), fn(x1081 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x1081
    @simp.gen_rewrite_tac(fn(x1089 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x1083 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s1084 = @equal.land_conv(x1083)
        fn(x1085 : @kernel.Term) -> @kernel.Thm raise {
          s1084(x1085)
        }
      })((fn(x1086 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s1087 = @equal.rand_conv(x1086)
        fn(x1088 : @kernel.Term) -> @kernel.Thm raise {
          s1087(x1088)
        }
      })(x1089))
    }, @list.List([th]))
  }), t1090), t1091])
  let t1080 = @tactics.match_mp_tac(thm_store.get("POLY_IDENTITY"))
  let t1079 = @tactics.subgoal_then(@term_syntax.parse_term("1 <= (n : Num)"), (x1076 : @kernel.Thm) => @tactics.assume_tac(x1076))
  let t1074 = @simp.rewrite_tac(@list.List([@realax.thm("real_pow"), @calc_int.thm("REAL_MUL_LZERO"), @calc_int.thm("REAL_MUL_RZERO"), @realax.thm("REAL_ADD_LID"), @real.thm("REAL_SUB_RZERO"), @real.thm("REAL_SUB_LZERO"), @calc_int.thm("REAL_NEG_0"), @calc_int.thm("REAL_ADD_RID"), @realax.thm("REAL_MUL_LID"), @realarith.thm("REAL_MUL_RID")]))
  let t1073 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t1075 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t1073), t1074), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1072 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t1071 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_OF_NUM_SUC")), @realarith.thm("REAL_POW_2")]))
  let t1070 = @simp.asm_simp_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("!(pow((c : Real), 4) == real_of_num(0)) && !(pow(c, 3) == real_of_num(0)) → ((a : Real) / pow(c, 4) == (b : Real) / pow(c, 3)) == (a == b * c)"))]))
  let t1069 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t1068 = @simp.rewrite_tac(@list.List([@real.thm("REAL_POW_POW")]))
  let t1067 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_POW_EQ_0")])), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t1066 = @tactics.subgoal_then(@term_syntax.parse_term("!(pow(real_of_num(1) - (x : Real), 4) == real_of_num(0)) && !(pow(real_of_num(1) - x, 3) == real_of_num(0))"), (x1063 : @kernel.Thm) => @tactics.assume_tac(x1063))
  let t1062 = @tactics.subgoal_then(@term_syntax.parse_term("!(real_of_num(1) - (x : Real) == real_of_num(0))"), (x1059 : @kernel.Thm) => @tactics.assume_tac(x1059))
  let t1058 = @simp.rewrite_tac(@list.List([@real.thm("REAL_POW_1")]))
  let t1057 = @tactics.subgoal_then(@term_syntax.parse_term("2 - 1 == 1"), (x1054 : @kernel.Thm) => @tactics.subst1_tac(x1054))
  let t1053 = @tactics.subgoal_then(@term_syntax.parse_term("SUC((n : Num)) - 1 == n"), (x1050 : @kernel.Thm) => @tactics.subst1_tac(x1050))
  let t1049 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_MUL_RID"), @real.thm("REAL_SUB_LZERO")]))
  let t1048 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_POW_EQ_0")])), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t1046 = @simp.simp_tac(@list.List([]))
  let t1045 = @simp.asm_rewrite_tac(@list.List([]))
  let t1041 = @term_syntax.parse_term("(x' : Real)")
  let t1044 = @tactics.remove_then("deriv1", fn(x1043 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x1038 : @kernel.Thm) => @tactics.mp_tac(x1038))(((x1042 : @kernel.Thm) => @bool.spec(t1041, x1042))(x1043))
  })
  let t1037 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("abs((x' : Real) - (x : Real)) < abs(x - real_of_num(1))")), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1036 = @tactics.subgoal_then(@term_syntax.parse_term("!((x' : Real) == real_of_num(1))"), (x1033 : @kernel.Thm) => @tactics.assume_tac(x1033))
  let t1047 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x' : Real)")), @tactics.disch_tac), t1036), t1037), t1044), t1045), t1046), @tactics.all_tac])
  let t1032 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!((x : Real) == real_of_num(1))")), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1031 = @tactics.exists_tac(@term_syntax.parse_term("abs((x : Real) - real_of_num(1))"))
  let t1030 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real) => (real_of_num(1) - real_of_num(SUC((n : Num))) * pow(x, n) + real_of_num(n) * pow(x, SUC(n))) / pow(real_of_num(1) - x, 2)"))
  let t1029 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_DERIVATIVE_TRANSFORM_ATREAL"))
  let t1027 = @tactics.subgoal_then(@term_syntax.parse_term("(k : Num) - 1 - 1 == k - 2"), (x1024 : @kernel.Thm) => @tactics.subst1_tac(x1024))
  let t1023 = @list.List([@simp.asm_simp_tac(@list.List([@real.thm("REAL_OF_NUM_SUB")])), @tactics.all_tac])
  let t1022 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num((k : Num) - 1) == real_of_num(k) - real_of_num(1)"), (x1019 : @kernel.Thm) => @tactics.subst1_tac(x1019))
  let t1018 = @tactics.subgoal_then(@term_syntax.parse_term("1 <= (k : Num)"), (x1015 : @kernel.Thm) => @tactics.assume_tac(x1015))
  let t1014 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1013 = @class.asm_cases_tac(@term_syntax.parse_term("(k : Num) == 0"))
  let t1012 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_MUL_RID")]))
  let t1011 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1010 = @simp.rewrite_tac(@list.List([@iterate.thm("FINITE_NUMSEG")]))
  let t1028 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_DERIVATIVE_SUM")), t1010), t1011), @realanalysis.real_diff_tac), t1012), t1013), t1014), t1018), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t1022), t1023), t1027), @list.List([@int.asm_arith_tac, @tactics.refl_tac])), @tactics.all_tac])
  let t1009 = @list.List([@tactics.match_accept_tac(thm_store.get("SUM_GP_DERIVATIVE")), @tactics.all_tac])
  let t1008 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, !(x == real_of_num(1)) → sum(op_dot_dot(0, (n : Num)), (k : Num) => real_of_num(k) * pow(x, k - 1)) == (real_of_num(1) - real_of_num(SUC(n)) * pow(x, n) + real_of_num(n) * pow(x, SUC(n))) / pow(real_of_num(1) - x, 2)"), (x1005 : @kernel.Thm) => @tactics.label_tac("deriv1", x1005))
  let t1002 = @term_syntax.parse_term("(x : Real)")
  let t1003 = @tactics.map_every((x999 : @kernel.Term) => @tactics.exists_tac(x999), @list.List([@term_syntax.parse_term("(x : Real) => sum(op_dot_dot(0, (n : Num)), (k : Num) => real_of_num(k) * pow(x, k - 1))"), t1002]))
  let t998 = @tactics.match_mp_tac(@realanalysis.thm("REAL_DERIVATIVE_UNIQUE_ATREAL"))
  let t1093 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t998), t1003), t1008), t1009), @tactics.conj_tac), t1028), t1029), t1030), t1031), @tactics.conj_tac), t1032), @tactics.conj_tac), t1047), @realanalysis.real_diff_tac), @tactics.conj_tac), t1048), t1049), t1053), @list.List([@int.arith_tac, @tactics.all_tac])), t1057), @list.List([@int.arith_tac, @tactics.all_tac])), t1058), t1062), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t1066), t1067), t1068), t1069), t1070), t1071), t1072), t1075), t1079), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t1080), @tactics.conj_tac), t1092)
  thm_store.set("SUM_GP_SECOND_DERIVATIVE", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ x : Real, !(x == real_of_num(1)) → sum(op_dot_dot(0, n), (k : Num) => real_of_num(k) * ((real_of_num(k) - real_of_num(1)) * pow(x, k - 2))) == (real_of_num(2) - real_of_num(n) * (real_of_num(SUC(n)) * pow(x, n - 1)) + (real_of_num(2) * ((real_of_num(n) - real_of_num(1)) * (real_of_num(SUC(n)) * pow(x, n))) - real_of_num(n) * ((real_of_num(n) - real_of_num(1)) * pow(x, SUC(n))))) / pow(real_of_num(1) - x, 3)"), t1093))
}

///|
/// SUM_KK1X_POW
fn step_34() -> Unit raise {
  let t1113 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @real.thm("REAL_MUL_AC")]))
  let t1112 = @simp.asm_simp_tac(@list.List([thm_store.get("SUM_GP_SECOND_DERIVATIVE")]))
  let t1111 = @simp.rewrite_tac(@list.List([@iterate.thm("SUM_LMUL")]))
  let t1109 = @simp.rewrite_tac(@list.List([@real.thm("REAL_MUL_AC")]))
  let t1108 = @simp.asm_simp_tac(@list.List([thm_store.get("REAL_POW_OFFSET2")]))
  let t1107 = @tactics.subgoal_then(@term_syntax.parse_term("2 <= (i : Num)"), (x1104 : @kernel.Thm) => @tactics.assume_tac(x1104))
  let t1102 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t1101 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t1100 = @simp.asm_rewrite_tac(@list.List([]))
  let t1103 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(i : Num) == 0 || i == 1"), @tactics.disj_cases_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac, @tactics.all_tac])), t1100), t1101), t1102), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1099 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) < 2"))
  let t1098 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t1110 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), t1098), t1099), t1103), t1107), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t1108), t1109), @tactics.all_tac])
  let t1097 = @tactics.subgoal_then(@term_syntax.parse_term("((k : Num) => real_of_num(k) * ((real_of_num(k) - real_of_num(1)) * pow((z : Real), k))) == ((k : Num) => pow(z, 2) * (real_of_num(k) * ((real_of_num(k) - real_of_num(1)) * pow(z, k - 2))))"), (x1094 : @kernel.Thm) => @tactics.subst1_tac(x1094))
  let t1114 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1097), t1110), t1111), t1112), t1113)
  thm_store.set("SUM_KK1X_POW", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ z : Real, !(z == real_of_num(1)) → sum(op_dot_dot(0, n), (k : Num) => real_of_num(k) * ((real_of_num(k) - real_of_num(1)) * pow(z, k))) == pow(z, 2) * ((real_of_num(2) - real_of_num(n) * (real_of_num(SUC(n)) * pow(z, n - 1)) + (real_of_num(2) * ((real_of_num(n) - real_of_num(1)) * (real_of_num(SUC(n)) * pow(z, n))) - real_of_num(n) * ((real_of_num(n) - real_of_num(1)) * pow(z, SUC(n))))) / pow(real_of_num(1) - z, 3))"), t1114))
}

///|
/// POW_PRED
fn step_35() -> Unit raise {
  let t1131 = @tactics.subgoal_then(@term_syntax.parse_term("(n : Num) - 1 + 1 == n"), fn(x1129 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x1129
    @simp.rewrite_tac(@list.List([th]))
  })
  let t1128 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_POW_ADD"))]))
  let t1127 = @simp.gen_rewrite_tac(fn(x1126 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x1120 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1121 = @equal.land_conv(x1120)
      fn(x1122 : @kernel.Term) -> @kernel.Thm raise {
        s1121(x1122)
      }
    })((fn(x1123 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1124 = @equal.rand_conv(x1123)
      fn(x1125 : @kernel.Term) -> @kernel.Thm raise {
        s1124(x1125)
      }
    })(x1126))
  }, @list.List([@equal.gsym(@real.thm("REAL_POW_1"))]))
  let t1119 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_MUL_LINV"), @realarith.thm("REAL_MUL_RID")]))
  let t1118 = @tactics.conv_tac(@equal.rand_conv(@simp.rewr_conv(@equal.gsym(@realax.thm("REAL_MUL_ASSOC")))))
  let t1117 = @simp.asm_rewrite_tac(@list.List([]))
  let t1116 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real)"))
  let t1115 = @tactics.match_mp_tac(@real.thm("REAL_EQ_RCANCEL_IMP"))
  let t1132 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t1115), t1116), t1117), t1118), t1119), t1127), t1128), t1131), @int.asm_arith_tac)
  thm_store.set("POW_PRED", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ n : Num, !(x == real_of_num(0)) && 1 <= n → pow(x, n - 1) == pow(x, n) * inv(x)"), t1132))
}

///|
/// NUMERATOR_LIMIT
fn step_36() -> Unit raise {
  let t1209 = @simp.asm_rewrite_tac(@list.List([]))
  let t1208 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_POWN"))
  let t1207 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_LMUL"))
  let t1210 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) == -real_of_num(2) * real_of_num(0)"), (x1204 : @kernel.Thm) => @tactics.subst1_tac(x1204)), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t1207), t1208), t1209)
  let t1203 = @simp.asm_rewrite_tac(@list.List([]))
  let t1202 = @tactics.match_mp_tac(thm_store.get("REALLIM_N_TIMES_POWN"))
  let t1201 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_LMUL"))
  let t1211 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) == (-inv((x : Real)) + x) * real_of_num(0)"), (x1198 : @kernel.Thm) => @tactics.subst1_tac(x1198)), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t1201), t1202), t1203), t1210])
  let t1197 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_ADD"))
  let t1196 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) == real_of_num(0) + real_of_num(0)"), fn(x1187 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_2 = x1187
    @simp.gen_rewrite_tac(fn(x1195 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x1189 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s1190 = @equal.rator_conv(x1189)
        fn(x1191 : @kernel.Term) -> @kernel.Thm raise {
          s1190(x1191)
        }
      })((fn(x1192 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s1193 = @equal.rand_conv(x1192)
        fn(x1194 : @kernel.Term) -> @kernel.Thm raise {
          s1193(x1194)
        }
      })(x1195))
    }, @list.List([th_2]))
  })
  let t1185 = @simp.asm_rewrite_tac(@list.List([]))
  let t1184 = @tactics.match_mp_tac(thm_store.get("REALLIM_NSQUARED_TIMES_POWN"))
  let t1183 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_LMUL"))
  let t1186 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) == (-inv((x : Real)) + (real_of_num(2) - x)) * real_of_num(0)"), (x1180 : @kernel.Thm) => @tactics.subst1_tac(x1180)), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t1183), t1184), t1185), @tactics.all_tac])
  let t1179 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_ADD"))
  let t1178 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) == real_of_num(0) + real_of_num(0)"), fn(x1169 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_1 = x1169
    @simp.gen_rewrite_tac(fn(x1177 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x1171 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s1172 = @equal.rator_conv(x1171)
        fn(x1173 : @kernel.Term) -> @kernel.Thm raise {
          s1172(x1173)
        }
      })((fn(x1174 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s1175 = @equal.rand_conv(x1174)
        fn(x1176 : @kernel.Term) -> @kernel.Thm raise {
          s1175(x1176)
        }
      })(x1177))
    }, @list.List([th_1]))
  })
  let t1168 = @list.List([@simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_CONST")])), @tactics.all_tac])
  let t1167 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_ADD"))
  let t1166 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(2) == real_of_num(2) + real_of_num(0)"), fn(x1157 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x1157
    @simp.gen_rewrite_tac(fn(x1165 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x1159 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s1160 = @equal.rator_conv(x1159)
        fn(x1161 : @kernel.Term) -> @kernel.Thm raise {
          s1160(x1161)
        }
      })((fn(x1162 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s1163 = @equal.rand_conv(x1162)
        fn(x1164 : @kernel.Term) -> @kernel.Thm raise {
          s1163(x1164)
        }
      })(x1165))
    }, @list.List([th]))
  })
  let t1155 = @tactics.conv_tac(@calc_rat.real_ring)
  let t1154 = @list.List([@simp.asm_simp_tac(@list.List([@realax.thm("REAL_MUL_LINV")])), @tactics.all_tac])
  let t1153 = @tactics.subgoal_then(@term_syntax.parse_term("inv((x : Real)) * x == real_of_num(1)"), (x1150 : @kernel.Thm) => @tactics.assume_tac(x1150))
  let t1149 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POW_2")]))
  let t1148 = @simp.rewrite_tac(@list.List([@realax.thm("real_pow"), @equal.gsym(@real.thm("REAL_OF_NUM_SUC"))]))
  let t1147 = @simp.asm_simp_tac(@list.List([thm_store.get("POW_PRED")]))
  let t1146 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1145 = @tactics.exists_tac(@term_syntax.parse_term("1"))
  let t1156 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.thm("EVENTUALLY_SEQUENTIALLY")])), t1145), t1146), @tactics.beta_tac), t1147), t1148), t1149), t1153), t1154), t1155), @tactics.all_tac])
  let t1144 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => real_of_num(2) + ((-inv((x : Real)) + (real_of_num(2) - x)) * (pow(real_of_num(n), 2) * pow(x, n)) + ((-inv(x) + x) * (real_of_num(n) * pow(x, n)) + -real_of_num(2) * pow(x, n)))"))
  let t1143 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_TRANSFORM_EVENTUALLY"))
  let t1140 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_CONST")]))
  let t1139 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_POW_ZERO")]))
  let t1138 = @tactics.subgoal_then(@term_syntax.parse_term("1 <= (n : Num) - 1 && !(n - 1 == 0) && !(SUC(n) == 0) && !(n == 0)"), @tactics.strip_assume_tac)
  let t1137 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1136 = @tactics.exists_tac(@term_syntax.parse_term("2"))
  let t1141 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.thm("EVENTUALLY_SEQUENTIALLY")])), t1136), t1137), t1138), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t1139), @calc_rat.real_arith_tac), t1140])
  let t1135 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => real_of_num(2)"))
  let t1134 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_TRANSFORM_EVENTUALLY"))
  let t1142 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t1134), t1135), @tactics.conj_tac), t1141), @tactics.all_tac])
  let t1133 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) == real_of_num(0)"))
  let t1212 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t1133), t1142), t1143), t1144), @tactics.conj_tac), t1156), t1166), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t1167), @tactics.conj_tac), t1168), t1178), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t1179), @tactics.conj_tac), t1186), t1196), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t1197), @tactics.conj_tac), t1211)
  thm_store.set("NUMERATOR_LIMIT", @tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(x) < real_of_num(1) → op_minus_minus_minus_gt((n : Num) => real_of_num(2) - real_of_num(n) * (real_of_num(SUC(n)) * pow(x, n - 1)) + (real_of_num(2) * ((real_of_num(n) - real_of_num(1)) * (real_of_num(SUC(n)) * pow(x, n))) - real_of_num(n) * ((real_of_num(n) - real_of_num(1)) * pow(x, SUC(n)))), real_of_num(2), sequentially)"), t1212))
}

///|
/// REAL_SUMS_KK1X_POW
fn step_37() -> Unit raise {
  let t1234 = @simp.asm_rewrite_tac(@list.List([]))
  let t1233 = @tactics.match_mp_tac(thm_store.get("NUMERATOR_LIMIT"))
  let t1232 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_LMUL"))
  let t1231 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(2) * (pow((x : Real), 2) / pow(real_of_num(1) - x, 3)) == pow(x, 2) / pow(real_of_num(1) - x, 3) * real_of_num(2)"), (x1228 : @kernel.Thm) => @tactics.subst1_tac(x1228))
  let t1226 = @simp.asm_simp_tac(@list.List([@realax.thm("real_div"), @real.thm("REAL_INV_MUL"), @real.thm("REAL_MUL_AC")]))
  let t1227 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @tactics.gen_tac), t1226), @tactics.all_tac])
  let t1225 = @tactics.subgoal_then(@term_syntax.parse_term("((n : Num) => pow((x : Real), 2) * ((real_of_num(2) - real_of_num(n) * (real_of_num(SUC(n)) * pow(x, n - 1)) + (real_of_num(2) * ((real_of_num(n) - real_of_num(1)) * (real_of_num(SUC(n)) * pow(x, n))) - real_of_num(n) * ((real_of_num(n) - real_of_num(1)) * pow(x, SUC(n))))) / pow(real_of_num(1) - x, 3))) == ((n : Num) => pow(x, 2) / pow(real_of_num(1) - x, 3) * (real_of_num(2) - real_of_num(n) * (real_of_num(SUC(n)) * pow(x, n - 1)) + (real_of_num(2) * ((real_of_num(n) - real_of_num(1)) * (real_of_num(SUC(n)) * pow(x, n))) - real_of_num(n) * ((real_of_num(n) - real_of_num(1)) * pow(x, SUC(n))))))"), (x1222 : @kernel.Thm) => @tactics.subst1_tac(x1222))
  let t1221 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_POW_EQ_0")])), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t1220 = @tactics.subgoal_then(@term_syntax.parse_term("!(pow(real_of_num(1) - (x : Real), 3) == real_of_num(0))"), (x1217 : @kernel.Thm) => @tactics.assume_tac(x1217))
  let t1216 = @simp.asm_simp_tac(@list.List([thm_store.get("SUM_KK1X_POW")]))
  let t1215 = @list.List([@meson.asm_meson_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("!(abs(real_of_num(1)) < real_of_num(1))"))])), @tactics.all_tac])
  let t1214 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) == real_of_num(1)"))
  let t1213 = @simp.rewrite_tac(@list.List([@realanalysis.thm("real_sums"), @misc.thm("FROM_INTER_NUMSEG")]))
  let t1235 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t1213), t1214), t1215), t1216), t1220), t1221), t1225), t1227), t1231), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t1232), t1233), t1234)
  thm_store.set("REAL_SUMS_KK1X_POW", @tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(x) < real_of_num(1) → real_sums((k : Num) => real_of_num(k) * ((real_of_num(k) - real_of_num(1)) * pow(x, k)), real_of_num(2) * (pow(x, 2) / pow(real_of_num(1) - x, 3)), from(0))"), t1235))
}

///|
/// GEOMETRIC_SECOND_FACTORIAL_MOMENT
fn step_38() -> Unit raise {
  let t1261 = @tactics.first_x_assum(fn(x1260 : @kernel.Thm) -> (@tactics.Tactic) raise {
    @tactics.strip_assume_tac(((x1259 : @kernel.Thm) => @lib.check(fn(x1258 : @kernel.Thm) -> Bool {
      (fn(x1256 : @kernel.Term) -> Bool {
        @basics.is_conj(x1256)
      })((fn(x1257 : @kernel.Thm) -> @kernel.Term {
        @kernel.concl(x1257)
      })(x1258))
    }, x1259))(x1260))
  })
  let t1255 = @tactics.match_mp_tac(thm_store.get("REAL_SUMS_KK1X_POW"))
  let t1254 = @tactics.match_mp_tac(@realanalysis.thm("REAL_SERIES_LMUL"))
  let t1252 = @simp.asm_simp_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("!((p : Real) == real_of_num(0)) → p * (real_of_num(2) * (pow(real_of_num(1) - p, 2) / pow(p, 3))) == real_of_num(2) * (pow(real_of_num(1) - p, 2) / pow(p, 2))"))]))
  let t1253 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num(1) - (real_of_num(1) - (p : Real)) == p"), (x1249 : @kernel.Thm) => @tactics.subst1_tac(x1249)), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t1252), @tactics.all_tac])
  let t1248 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(2) * (pow(real_of_num(1) - (p : Real), 2) / pow(p, 2)) == p * (real_of_num(2) * (pow(real_of_num(1) - p, 2) / pow(real_of_num(1) - (real_of_num(1) - p), 3)))"), (x1245 : @kernel.Thm) => @tactics.subst1_tac(x1245))
  let t1244 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), thm_store.get("geometric_pmf")])), @tactics.gen_tac), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1243 = @tactics.subgoal_then(@term_syntax.parse_term("((k : Num) => real_of_num(k) * ((real_of_num(k) - real_of_num(1)) * geometric_pmf((p : Real), k))) == ((k : Num) => p * (real_of_num(k) * ((real_of_num(k) - real_of_num(1)) * pow(real_of_num(1) - p, k))))"), (x1240 : @kernel.Thm) => @tactics.subst1_tac(x1240))
  let t1239 = @tactics.subgoal_then(@term_syntax.parse_term("!((p : Real) == real_of_num(0))"), (x1236 : @kernel.Thm) => @tactics.assume_tac(x1236))
  let t1262 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t1239), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t1243), t1244), t1248), t1253), t1254), t1255), t1261), @calc_rat.asm_real_arith_tac)
  thm_store.set("GEOMETRIC_SECOND_FACTORIAL_MOMENT", @tactics.prove(@term_syntax.parse_term("∀ p : Real, real_of_num(0) < p && p <= real_of_num(1) → real_sums((k : Num) => real_of_num(k) * ((real_of_num(k) - real_of_num(1)) * geometric_pmf(p, k)), real_of_num(2) * (pow(real_of_num(1) - p, 2) / pow(p, 2)), from(0))"), t1262))
}

///|
/// GEOMETRIC_SECOND_MOMENT
fn step_39() -> Unit raise {
  let t1270 = @simp.asm_simp_tac(@list.List([thm_store.get("GEOMETRIC_SECOND_FACTORIAL_MOMENT"), thm_store.get("GEOMETRIC_MEAN_SERIES")]))
  let t1269 = @tactics.match_mp_tac(@realanalysis.thm("REAL_SERIES_ADD"))
  let t1267 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POW_2")]))
  let t1268 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @tactics.gen_tac), t1267), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1266 = @tactics.subgoal_then(@term_syntax.parse_term("((k : Num) => pow(real_of_num(k), 2) * geometric_pmf((p : Real), k)) == ((k : Num) => real_of_num(k) * ((real_of_num(k) - real_of_num(1)) * geometric_pmf(p, k)) + real_of_num(k) * geometric_pmf(p, k))"), (x1263 : @kernel.Thm) => @tactics.subst1_tac(x1263))
  let t1271 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t1266), t1268), t1269), t1270)
  thm_store.set("GEOMETRIC_SECOND_MOMENT", @tactics.prove(@term_syntax.parse_term("∀ p : Real, real_of_num(0) < p && p <= real_of_num(1) → real_sums((k : Num) => pow(real_of_num(k), 2) * geometric_pmf(p, k), real_of_num(2) * (pow(real_of_num(1) - p, 2) / pow(p, 2)) + (real_of_num(1) - p) / p, from(0))"), t1271))
}

///|
/// GEOMETRIC_VARIANCE_SERIES
fn step_40() -> Unit raise {
  let t1328 = @simp.asm_rewrite_tac(@list.List([]))
  let t1326 = @tactics.conv_tac(@calc_rat.real_field)
  let t1325 = @tactics.undisch_tac(@term_syntax.parse_term("!((p : Real) == real_of_num(0))"))
  let t1327 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realarith.thm("REAL_MUL_RID")])), t1325), t1326), @tactics.all_tac])
  let t1324 = @tactics.subgoal_then(@term_syntax.parse_term("(real_of_num(1) - (p : Real)) / pow(p, 2) == real_of_num(2) * (pow(real_of_num(1) - p, 2) / pow(p, 2)) + (real_of_num(1) - p) / p + -real_of_num(2) * ((real_of_num(1) - p) / p) * ((real_of_num(1) - p) / p) + pow((real_of_num(1) - p) / p, 2) * real_of_num(1)"), (x1321 : @kernel.Thm) => @tactics.subst1_tac(x1321))
  let t1319 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POW_2")]))
  let t1320 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @tactics.gen_tac), t1319), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1318 = @tactics.subgoal_then(@term_syntax.parse_term("((k : Num) => pow(real_of_num(k) - (real_of_num(1) - (p : Real)) / p, 2) * geometric_pmf(p, k)) == ((k : Num) => pow(real_of_num(k), 2) * geometric_pmf(p, k) + -real_of_num(2) * ((real_of_num(1) - p) / p) * (real_of_num(k) * geometric_pmf(p, k)) + pow((real_of_num(1) - p) / p, 2) * geometric_pmf(p, k))"), (x1315 : @kernel.Thm) => @tactics.subst1_tac(x1315))
  let t1313 = @simp.asm_rewrite_tac(@list.List([]))
  let t1314 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_SERIES_ADD")), t1313), @tactics.all_tac])
  let t1312 = @tactics.subgoal_then(@term_syntax.parse_term("real_sums((k : Num) => pow(real_of_num(k), 2) * geometric_pmf((p : Real), k) + -real_of_num(2) * ((real_of_num(1) - p) / p) * (real_of_num(k) * geometric_pmf(p, k)) + pow((real_of_num(1) - p) / p, 2) * geometric_pmf(p, k), real_of_num(2) * (pow(real_of_num(1) - p, 2) / pow(p, 2)) + (real_of_num(1) - p) / p + -real_of_num(2) * ((real_of_num(1) - p) / p) * ((real_of_num(1) - p) / p) + pow((real_of_num(1) - p) / p, 2) * real_of_num(1), from(0))"), (x1309 : @kernel.Thm) => @tactics.assume_tac(x1309))
  let t1307 = @simp.asm_rewrite_tac(@list.List([]))
  let t1308 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_SERIES_ADD")), t1307), @tactics.all_tac])
  let t1306 = @tactics.subgoal_then(@term_syntax.parse_term("real_sums((k : Num) => pow(real_of_num(k), 2) * geometric_pmf((p : Real), k) + -real_of_num(2) * ((real_of_num(1) - p) / p) * (real_of_num(k) * geometric_pmf(p, k)), real_of_num(2) * (pow(real_of_num(1) - p, 2) / pow(p, 2)) + (real_of_num(1) - p) / p + -real_of_num(2) * ((real_of_num(1) - p) / p) * ((real_of_num(1) - p) / p), from(0))"), (x1303 : @kernel.Thm) => @tactics.assume_tac(x1303))
  let t1301 = @simp.asm_rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t1302 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_SERIES_LMUL")), t1301), @tactics.all_tac])
  let t1300 = @tactics.subgoal_then(@term_syntax.parse_term("real_sums((k : Num) => pow((real_of_num(1) - (p : Real)) / p, 2) * geometric_pmf(p, k), pow((real_of_num(1) - p) / p, 2) * real_of_num(1), from(0))"), (x1297 : @kernel.Thm) => @tactics.assume_tac(x1297))
  let t1295 = @simp.asm_rewrite_tac(@list.List([]))
  let t1296 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_SERIES_LMUL")), t1295), @tactics.all_tac])
  let t1294 = @tactics.subgoal_then(@term_syntax.parse_term("real_sums((k : Num) => -real_of_num(2) * ((real_of_num(1) - (p : Real)) / p) * (real_of_num(k) * geometric_pmf(p, k)), -real_of_num(2) * ((real_of_num(1) - p) / p) * ((real_of_num(1) - p) / p), from(0))"), (x1291 : @kernel.Thm) => @tactics.assume_tac(x1291))
  let t1290 = @list.List([@simp.asm_simp_tac(@list.List([thm_store.get("GEOMETRIC_PMF_SUMS")])), @tactics.all_tac])
  let t1289 = @tactics.subgoal_then(@term_syntax.parse_term("real_sums(geometric_pmf((p : Real)), real_of_num(1), from(0))"), (x1286 : @kernel.Thm) => @tactics.assume_tac(x1286))
  let t1285 = @list.List([@simp.asm_simp_tac(@list.List([thm_store.get("GEOMETRIC_MEAN_SERIES")])), @tactics.all_tac])
  let t1284 = @tactics.subgoal_then(@term_syntax.parse_term("real_sums((k : Num) => real_of_num(k) * geometric_pmf((p : Real), k), (real_of_num(1) - p) / p, from(0))"), (x1281 : @kernel.Thm) => @tactics.assume_tac(x1281))
  let t1280 = @list.List([@simp.asm_simp_tac(@list.List([thm_store.get("GEOMETRIC_SECOND_MOMENT")])), @tactics.all_tac])
  let t1279 = @tactics.subgoal_then(@term_syntax.parse_term("real_sums((k : Num) => pow(real_of_num(k), 2) * geometric_pmf((p : Real), k), real_of_num(2) * (pow(real_of_num(1) - p, 2) / pow(p, 2)) + (real_of_num(1) - p) / p, from(0))"), (x1276 : @kernel.Thm) => @tactics.assume_tac(x1276))
  let t1275 = @tactics.subgoal_then(@term_syntax.parse_term("!((p : Real) == real_of_num(0))"), (x1272 : @kernel.Thm) => @tactics.assume_tac(x1272))
  let t1329 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t1275), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t1279), t1280), t1284), t1285), t1289), t1290), t1294), t1296), t1300), t1302), t1306), t1308), t1312), t1314), t1318), t1320), t1324), t1327), t1328)
  thm_store.set("GEOMETRIC_VARIANCE_SERIES", @tactics.prove(@term_syntax.parse_term("∀ p : Real, real_of_num(0) < p && p <= real_of_num(1) → real_sums((k : Num) => pow(real_of_num(k) - (real_of_num(1) - p) / p, 2) * geometric_pmf(p, k), (real_of_num(1) - p) / pow(p, 2), from(0))"), t1329))
}

///|
/// REALLIM_POW_TIMES_POWN
fn step_41() -> Unit raise {
  let t1420 = @simp.rewrite_tac(@list.List([@real.thm("SQRT_MONO_LT_EQ")]))
  let t1419 = @list.List([@simp.rewrite_tac(@list.List([@real.thm("SQRT_1")])), @tactics.all_tac])
  let t1418 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(1) == sqrt(real_of_num(1))"), (x1415 : @kernel.Thm) => @tactics.subst1_tac(x1415))
  let t1414 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → abs(x) == x"))]))
  let t1413 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.thm("SQRT_POS_LE")), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1412 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= sqrt(abs((z : Real)))"), (x1409 : @kernel.Thm) => @tactics.assume_tac(x1409))
  let t1408 = @tactics.match_mp_tac(thm_store.get("REALLIM_N_TIMES_POWN"))
  let t1404 = @tactics.match_mp_tac(@real.thm("SQRT_POS_LE"))
  let t1405 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_POW_LE")), t1404), @calc_rat.real_arith_tac)
  let t1406 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t1405])
  let t1403 = @tactics.match_mp_tac(@real.thm("REAL_LE_RMUL"))
  let t1402 = @tactics.subgoal_then(@term_syntax.parse_term("pow(sqrt(abs((z : Real))), (n : Num)) == real_of_num(1) * pow(sqrt(abs(z)), n)"), fn(x1397 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x1397
    @simp.gen_rewrite_tac(fn(x1399 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1400 = @equal.rand_conv(x1399)
      fn(x1401 : @kernel.Term) -> @kernel.Thm raise {
        s1400(x1401)
      }
    }, @list.List([th]))
  })
  let t1396 = @tactics.match_mp_tac(@real.thm("REAL_LE_LMUL"))
  let t1395 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num((n : Num)) * pow(real_of_num(n), (r : Num)) * pow(sqrt(abs((z : Real))), n) * pow(sqrt(abs(z)), n) == real_of_num(n) * (pow(real_of_num(n), r) * pow(sqrt(abs(z)), n) * pow(sqrt(abs(z)), n))"), (x1392 : @kernel.Thm) => @tactics.subst1_tac(x1392))
  let t1391 = @simp.rewrite_tac(@list.List([@realax.thm("real_pow"), @realax.thm("REAL_MUL_ASSOC")]))
  let t1389 = @meson.meson_tac(@list.List([]))
  let t1388 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_POS")]))
  let t1387 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("abs((z : Real))"), @real.thm("SQRT_POW_2")))
  let t1385 = @equal.gsym(@real.thm("REAL_POW_POW"))
  let t1386 = @equal.gsym(@arith.thm("MULT_2"))
  let t1390 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_POW_ADD")), t1386, t1385])), @tactics.ap_thm_tac), @tactics.ap_term_tac), t1387), t1388), t1389), @tactics.all_tac])
  let t1384 = @tactics.subgoal_then(@term_syntax.parse_term("pow(abs((z : Real)), (n : Num)) == pow(sqrt(abs(z)), n) * pow(sqrt(abs(z)), n)"), (x1381 : @kernel.Thm) => @tactics.subst1_tac(x1381))
  let t1380 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_MUL"), @real.thm("REAL_ABS_POW"), @calc_int.thm("REAL_ABS_NUM")]))
  let t1379 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t1378 = @simp.rewrite_tac(@list.List([]))
  let t1377 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@metric.thm("EVENTUALLY_MONO")))
  let t1375 = @meson.meson_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real)) < real_of_num(1) → x <= real_of_num(1)"))]))
  let t1374 = @simp.rewrite_tac(@list.List([@real.thm("REAL_SUB_RZERO"), @metric.thm("EVENTUALLY_SEQUENTIALLY")]))
  let t1373 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LT_01")]))
  let t1369 = @term_syntax.parse_term("real_of_num(1)")
  let t1372 = @tactics.disch_then(fn(x1371 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x1366 : @kernel.Thm) => @tactics.mp_tac(x1366))(((x1370 : @kernel.Thm) => @bool.spec(t1369, x1370))(x1371))
  })
  let t1364 = @simp.rewrite_rule(@list.List([@realanalysis.thm("REALLIM_SEQUENTIALLY")]))
  let t1376 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x1365 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x1361 : @kernel.Thm) => @tactics.mp_tac(x1361))(t1364(x1365))
  }), t1372), t1373), t1374), t1375), @tactics.all_tac])
  let t1360 = @tactics.subgoal_then(@term_syntax.parse_term("eventually((n : Num) => pow(real_of_num(n), (r : Num)) * pow(sqrt(abs((z : Real))), n) <= real_of_num(1), sequentially)"), (x1357 : @kernel.Thm) => @tactics.mp_tac(x1357))
  let t1356 = @simp.asm_rewrite_tac(@list.List([]))
  let t1352 = @term_syntax.parse_term("sqrt(abs((z : Real)))")
  let t1355 = @tactics.first_x_assum(fn(x1354 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x1349 : @kernel.Thm) => @tactics.mp_tac(x1349))(((x1353 : @kernel.Thm) => @bool.spec(t1352, x1353))(x1354))
  })
  let t1347 = @simp.rewrite_tac(@list.List([@real.thm("SQRT_MONO_LT_EQ")]))
  let t1346 = @list.List([@simp.rewrite_tac(@list.List([@real.thm("SQRT_1")])), @tactics.all_tac])
  let t1345 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(1) == sqrt(real_of_num(1))"), (x1342 : @kernel.Thm) => @tactics.subst1_tac(x1342))
  let t1341 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → abs(x) == x"))]))
  let t1340 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.thm("SQRT_POS_LE")), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1348 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= sqrt(abs((z : Real)))"), (x1337 : @kernel.Thm) => @tactics.assume_tac(x1337)), t1340), t1341), t1345), t1346), t1347), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t1407 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("abs(sqrt(abs((z : Real)))) < real_of_num(1)"), (x1334 : @kernel.Thm) => @tactics.assume_tac(x1334)), t1348), t1355), t1356), @tactics.disch_tac), t1360), t1376), t1377), t1378), t1379), @tactics.disch_tac), t1380), t1384), t1390), t1391), t1395), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t1396), @tactics.conj_tac), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t1402), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t1403), @tactics.conj_tac), t1406), @tactics.all_tac])
  let t1333 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => real_of_num(n) * pow(sqrt(abs((z : Real))), n)"))
  let t1331 = @term_syntax.parse_type("A")
  let t1332 = @tactics.match_mp_tac(@kernel.inst_type(@list.List([(@term_syntax.parse_type("Num"), t1331)]), @realanalysis.thm("REALLIM_NULL_COMPARISON")))
  let t1330 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_POWN")]))
  let t1421 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@nums.induct_tac, @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.thm("real_pow"), @realax.thm("REAL_MUL_LID")])), t1330), @tactics.all_tac])), @tactics.gen_tac), @tactics.disch_tac), t1332), t1333), @tactics.conj_tac), t1407), t1408), t1412), t1413), t1414), t1418), t1419), t1420), @calc_rat.asm_real_arith_tac)
  thm_store.set("REALLIM_POW_TIMES_POWN", @tactics.prove(@term_syntax.parse_term("∀ r : Num, ∀ z : Real, abs(z) < real_of_num(1) → op_minus_minus_minus_gt((n : Num) => pow(real_of_num(n), r) * pow(z, n), real_of_num(0), sequentially)"), t1421))
}

///|
/// BINOM_LE_POW
fn step_42() -> Unit raise {
  let t1444 = @tactics.match_mp_tac(@arith.thm("EXP_MONO_LE_IMP"))
  let t1443 = @simp.rewrite_tac(@list.List([@arith.thm("LE_REFL"), @arith.thm("LE")]))
  let t1442 = @tactics.match_mp_tac(@arith.thm("LE_MULT2"))
  let t1441 = @list.List([@simp.rewrite_tac(@list.List([@arith.thm("MULT_CLAUSES")])), @tactics.all_tac])
  let t1440 = @tactics.subgoal_then(@term_syntax.parse_term("(n : Num) * EXP(n, (k : Num)) + EXP(n, k) == SUC(n) * EXP(n, k)"), (x1437 : @kernel.Thm) => @tactics.subst1_tac(x1437))
  let t1436 = @simp.rewrite_tac(@list.List([@arith.thm("EXP")]))
  let t1433 = @simp.asm_rewrite_tac(@list.List([]))
  let t1432 = @simp.rewrite_tac(@list.List([]))
  let t1429 = @term_syntax.parse_term("SUC((k : Num))")
  let t1434 = @list.List([@tactics.then_tac(@tactics.first_x_assum(fn(x1431 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x1426 : @kernel.Thm) => @tactics.mp_tac(x1426))(((x1430 : @kernel.Thm) => @bool.spec(t1429, x1430))(x1431))
  }), t1432), t1433])
  let t1435 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@arith.thm("LE_ADD2")), @tactics.conj_tac), t1434), @tactics.all_tac])
  let t1425 = @tactics.exists_tac(@term_syntax.parse_term("EXP((n : Num), SUC((k : Num))) + EXP(n, k)"))
  let t1424 = @tactics.match_mp_tac(@arith.thm("LE_TRANS"))
  let t1423 = @simp.rewrite_tac(@list.List([@binomial.thm("binom"), @arith.thm("EXP")]))
  let t1422 = @list.List([@simp.rewrite_tac(@list.List([@binomial.thm("binom"), @arith.thm("EXP"), @arith.thm("LE_REFL")])), @tactics.all_tac])
  let t1445 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@nums.induct_tac, @list.List([@tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([@binomial.thm("binom"), @arith.thm("EXP"), @arith.thm("LE_REFL"), @arith.thm("LE_0")]))), @tactics.all_tac])), @nums.induct_tac), t1422), t1423), t1424), t1425), @tactics.conj_tac), t1435), t1436), t1440), t1441), t1442), t1443), t1444), @int.arith_tac)
  thm_store.set("BINOM_LE_POW", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ k : Num, binom((n, k)) <= EXP(n, k)"), t1445))
}

///|
/// BINOM_SYMM_ADD
fn step_43() -> Unit raise {
  let t1457 = @meson.meson_tac(@list.List([]))
  let t1456 = @simp.rewrite_tac(@list.List([@arith.thm("EQ_MULT_LCANCEL"), @arith.thm("MULT_EQ_0"), @arith.thm("FACT_NZ")]))
  let t1455 = @list.List([@meson.asm_meson_tac(@list.List([@arith.thm("MULT_AC")])), @tactics.all_tac])
  let t1454 = @tactics.subgoal_then(@term_syntax.parse_term("FACT((m : Num)) * (FACT((n : Num)) * binom((m + n, n))) == FACT(m) * (FACT(n) * binom((m + n, m)))"), (x1451 : @kernel.Thm) => @tactics.mp_tac(x1451))
  let t1450 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) + (m : Num) == m + n"))]))
  let t1448 = @term_syntax.parse_term("(n : Num)")
  let t1449 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(m : Num)"), t1448]), @binomial.thm("BINOM_FACT")))
  let t1446 = @term_syntax.parse_term("(m : Num)")
  let t1447 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num)"), t1446]), @binomial.thm("BINOM_FACT")))
  let t1458 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1447), t1449), t1450), @tactics.disch_tac), @tactics.disch_tac), t1454), t1455), t1456), t1457)
  thm_store.set("BINOM_SYMM_ADD", @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, binom((m + n, m)) == binom((m + n, n))"), t1458))
}

///|
/// REALLIM_BINOM_POWN
fn step_44() -> Unit raise {
  let t1491 = @tactics.match_mp_tac(thm_store.get("REALLIM_POW_TIMES_POWN"))
  let t1490 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_LMUL"))
  let t1489 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) == pow(real_of_num(2), (r : Num)) * real_of_num(0)"), (x1486 : @kernel.Thm) => @tactics.subst1_tac(x1486))
  let t1483 = @tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_POW_LE")), @calc_rat.real_arith_tac)
  let t1481 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("MULT_EXP")])), @int.arith_tac)
  let t1482 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@arith.thm("EXP_MONO_LE_IMP")), @int.asm_arith_tac), t1481])
  let t1480 = @tactics.exists_tac(@term_syntax.parse_term("EXP(2 * (N : Num), (r : Num))"))
  let t1479 = @tactics.match_mp_tac(@arith.thm("LE_TRANS"))
  let t1484 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_int.thm("REAL_OF_NUM_POW"), @realax.thm("REAL_OF_NUM_MUL"), @realax.thm("REAL_OF_NUM_LE")])), t1479), t1480), @tactics.conj_tac), t1482), t1483])
  let t1478 = @tactics.match_mp_tac(@real.thm("REAL_LE_RMUL"))
  let t1477 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_MUL_ASSOC")]))
  let t1476 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("abs(abs((z : Real))) == abs(z)"))]))
  let t1475 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_ABS_NUM"), @real.thm("REAL_ABS_POW")]))
  let t1474 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_MUL")]))
  let t1473 = @tactics.x_gen_tac(@term_syntax.parse_term("(N : Num)"))
  let t1472 = @tactics.exists_tac(@term_syntax.parse_term("(r : Num)"))
  let t1485 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.thm("EVENTUALLY_SEQUENTIALLY")])), t1472), t1473), @tactics.disch_tac), t1474), t1475), t1476), t1477), t1478), @tactics.conj_tac), t1484), @tactics.all_tac])
  let t1471 = @tactics.exists_tac(@term_syntax.parse_term("(N : Num) => pow(real_of_num(2), (r : Num)) * (pow(real_of_num(N), r) * pow(abs((z : Real)), N))"))
  let t1469 = @term_syntax.parse_type("A")
  let t1470 = @tactics.match_mp_tac(@kernel.inst_type(@list.List([(@term_syntax.parse_type("Num"), t1469)]), @realanalysis.thm("REALLIM_NULL_COMPARISON")))
  let t1466 = @tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_POW_LE")), @calc_rat.real_arith_tac)
  let t1467 = @list.List([@simp.rewrite_tac(@list.List([@calc_int.thm("REAL_ABS_NUM"), @realax.thm("REAL_OF_NUM_LE"), thm_store.get("BINOM_LE_POW")])), t1466])
  let t1465 = @tactics.match_mp_tac(@real.thm("REAL_LE_RMUL"))
  let t1464 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_MUL"), @real.thm("REAL_ABS_POW")]))
  let t1463 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1462 = @tactics.exists_tac(@term_syntax.parse_term("0"))
  let t1468 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.thm("EVENTUALLY_SEQUENTIALLY")])), t1462), t1463), t1464), t1465), @tactics.conj_tac), t1467), @tactics.all_tac])
  let t1461 = @tactics.exists_tac(@term_syntax.parse_term("(N : Num) => real_of_num(EXP(N + (r : Num), r)) * pow(abs((z : Real)), N)"))
  let t1459 = @term_syntax.parse_type("A")
  let t1460 = @tactics.match_mp_tac(@kernel.inst_type(@list.List([(@term_syntax.parse_type("Num"), t1459)]), @realanalysis.thm("REALLIM_NULL_COMPARISON")))
  let t1492 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1460), t1461), @tactics.conj_tac), t1468), t1470), t1471), @tactics.conj_tac), t1485), t1489), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t1490), t1491), @calc_rat.asm_real_arith_tac)
  thm_store.set("REALLIM_BINOM_POWN", @tactics.prove(@term_syntax.parse_term("∀ r : Num, ∀ z : Real, abs(z) < real_of_num(1) → op_minus_minus_minus_gt((N : Num) => real_of_num(binom((N + r, r))) * pow(z, N), real_of_num(0), sequentially)"), t1492))
}

///|
/// BINOM_DIAG
fn step_45() -> Unit raise {
  let t1500 = @simp.rewrite_tac(@list.List([@arith.thm("EQ_MULT_LCANCEL"), @arith.thm("FACT_NZ")]))
  let t1499 = @list.List([@simp.asm_rewrite_tac(@list.List([@arith.thm("MULT_CLAUSES")])), @tactics.all_tac])
  let t1498 = @tactics.subgoal_then(@term_syntax.parse_term("FACT((n : Num)) * binom((n, n)) == FACT(n) * 1"), (x1495 : @kernel.Thm) => @tactics.mp_tac(x1495))
  let t1494 = @simp.rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES"), @arith.thm("FACT"), @arith.thm("MULT_CLAUSES")]))
  let t1493 = @term_syntax.parse_term("(n : Num)")
  let t1501 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("0"), t1493]), @binomial.thm("BINOM_FACT")))), t1494), @tactics.disch_tac), t1498), t1499), t1500)
  thm_store.set("BINOM_DIAG", @tactics.prove(@term_syntax.parse_term("∀ n : Num, binom((n, n)) == 1"), t1501))
}

///|
/// BINOM_PASCAL_ADD
fn step_46() -> Unit raise {
  let t1506 = @simp.rewrite_tac(@list.List([@binomial.thm("binom")]))
  let t1505 = @tactics.subgoal_then(@term_syntax.parse_term("SUC((N : Num)) + SUC((n : Num)) == SUC(N + SUC(n))"), (x1502 : @kernel.Thm) => @tactics.subst1_tac(x1502))
  let t1507 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1505), @list.List([@int.arith_tac, @tactics.all_tac])), t1506)
  thm_store.set("BINOM_PASCAL_ADD", @tactics.prove(@term_syntax.parse_term("∀ N : Num, ∀ n : Num, binom((SUC(N) + SUC(n), SUC(N))) == binom((N + SUC(n), SUC(N))) + binom((N + SUC(n), N))"), t1507))
}

///|
/// NB_SERIES_TELESCOPING
fn step_47() -> Unit raise {
  let t1524 = @tactics.conv_tac(@calc_rat.real_ring)
  let t1523 = @simp.rewrite_tac(@list.List([@realax.thm("real_pow")]))
  let t1522 = @tactics.subgoal_then(@term_syntax.parse_term("(N : Num) + SUC((n : Num)) == SUC(N) + n"), fn(x1520 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_1 = x1520
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t1519 = @list.List([@simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_ADD")), thm_store.get("BINOM_PASCAL_ADD")])), @tactics.all_tac])
  let t1518 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(binom((SUC((N : Num)) + SUC((n : Num)), SUC(N)))) == real_of_num(binom((N + SUC(n), SUC(N)))) + real_of_num(binom((N + SUC(n), N)))"), (x1515 : @kernel.Thm) => @tactics.subst1_tac(x1515))
  let t1514 = @tactics.first_x_assum(fn(x1512 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x1512
    @simp.rewrite_tac(@list.List([th]))
  })
  let t1511 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_ADD_LDISTRIB")]))
  let t1510 = @simp.rewrite_tac(@list.List([@iterate.thm("SUM_CLAUSES_NUMSEG"), @arith.thm("LE_0")]))
  let t1508 = @simp.rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES"), @binomial.thm("binom"), @realax.thm("real_pow"), @realarith.thm("REAL_MUL_RID"), @realax.thm("REAL_MUL_LID")]))
  let t1509 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@iterate.thm("SUM_CLAUSES_NUMSEG"), @arith.thm("LE_REFL")])), t1508), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1525 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), @nums.induct_tac), t1509), t1510), t1511), t1514), t1518), t1519), t1522), @list.List([@int.arith_tac, @tactics.all_tac])), t1523), t1524)
  thm_store.set("NB_SERIES_TELESCOPING", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ x : Real, ∀ N : Num, (real_of_num(1) - x) * sum(op_dot_dot(0, N), (k : Num) => real_of_num(binom((k + SUC(n), k))) * pow(x, k)) == sum(op_dot_dot(0, N), (k : Num) => real_of_num(binom((k + n, k))) * pow(x, k)) - real_of_num(binom((N + SUC(n), N))) * pow(x, SUC(N))"), t1525))
}

///|
/// NB_SERIES
fn step_48() -> Unit raise {
  let t1583 = @simp.asm_rewrite_tac(@list.List([]))
  let t1582 = @tactics.match_mp_tac(thm_store.get("REALLIM_BINOM_POWN"))
  let t1581 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_LMUL"))
  let t1580 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) == (x : Real) * real_of_num(0)"), (x1577 : @kernel.Thm) => @tactics.subst1_tac(x1577))
  let t1576 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), thm_store.get("BINOM_SYMM_ADD"), @realax.thm("real_pow")])), @tactics.gen_tac), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1575 = @tactics.subgoal_then(@term_syntax.parse_term("((N : Num) => real_of_num(binom((N + SUC((n : Num)), N))) * pow((x : Real), SUC(N))) == ((N : Num) => x * (real_of_num(binom((N + SUC(n), SUC(n)))) * pow(x, N)))"), (x1572 : @kernel.Thm) => @tactics.subst1_tac(x1572))
  let t1571 = @simp.asm_rewrite_tac(@list.List([]))
  let t1570 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_SUB"))
  let t1569 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_LMUL"))
  let t1568 = @list.List([@simp.rewrite_tac(@list.List([@real.thm("REAL_SUB_RZERO"), @realax.thm("real_pow"), @real.thm("REAL_INV_MUL")])), @tactics.all_tac])
  let t1567 = @tactics.subgoal_then(@term_syntax.parse_term("inv(pow(real_of_num(1) - (x : Real), SUC(SUC((n : Num))))) == inv(real_of_num(1) - x) * (inv(pow(real_of_num(1) - x, SUC(n))) - real_of_num(0))"), (x1564 : @kernel.Thm) => @tactics.subst1_tac(x1564))
  let t1562 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_MUL_ASSOC"), @realax.thm("REAL_MUL_LINV"), @realax.thm("REAL_MUL_LID")]))
  let t1561 = @tactics.disch_then(fn(x1559 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x1559
    @simp.rewrite_tac(@list.List([@equal.gsym(th)]))
  })
  let t1556 = @term_syntax.parse_term("(n' : Num)")
  let t1557 = @term_syntax.parse_term("(x : Real)")
  let t1558 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num)"), t1557, t1556]), thm_store.get("NB_SERIES_TELESCOPING")))
  let t1555 = @simp.rewrite_tac(@list.List([]))
  let t1554 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1553 = @tactics.exists_tac(@term_syntax.parse_term("0"))
  let t1563 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.thm("EVENTUALLY_SEQUENTIALLY")])), t1553), t1554), t1555), t1558), t1561), t1562), @tactics.all_tac])
  let t1552 = @tactics.exists_tac(@term_syntax.parse_term("(N : Num) => inv(real_of_num(1) - (x : Real)) * (sum(op_dot_dot(0, N), (k : Num) => real_of_num(binom((k + (n : Num), k))) * pow(x, k)) - real_of_num(binom((N + SUC(n), N))) * pow(x, SUC(N)))"))
  let t1551 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_TRANSFORM_EVENTUALLY"))
  let t1550 = @simp.rewrite_tac(@list.List([@realanalysis.thm("real_sums"), @misc.thm("FROM_0"), @sets.thm("INTER_UNIV")]))
  let t1549 = @simp.asm_rewrite_tac(@list.List([@realanalysis.thm("real_sums"), @misc.thm("FROM_0"), @sets.thm("INTER_UNIV")]))
  let t1545 = @term_syntax.parse_term("(x : Real)")
  let t1548 = @tactics.first_x_assum(fn(x1547 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x1542 : @kernel.Thm) => @tactics.mp_tac(x1542))(((x1546 : @kernel.Thm) => @bool.spec(t1545, x1546))(x1547))
  })
  let t1541 = @tactics.subgoal_then(@term_syntax.parse_term("!(real_of_num(1) - (x : Real) == real_of_num(0))"), (x1538 : @kernel.Thm) => @tactics.assume_tac(x1538))
  let t1537 = @simp.asm_rewrite_tac(@list.List([]))
  let t1536 = @tactics.match_mp_tac(@realanalysis.thm("REAL_SUMS_GP"))
  let t1535 = @list.List([@simp.rewrite_tac(@list.List([@realax.thm("real_pow"), @realax.thm("REAL_MUL_LID"), @real.thm("REAL_POW_1"), @realax.thm("real_div"), @realax.thm("REAL_MUL_LID"), @realarith.thm("REAL_MUL_RID")])), @tactics.all_tac])
  let t1534 = @tactics.subgoal_then(@term_syntax.parse_term("inv(pow(real_of_num(1) - (x : Real), SUC(0))) == pow(x, 0) / (real_of_num(1) - x)"), (x1531 : @kernel.Thm) => @tactics.subst1_tac(x1531))
  let t1530 = @list.List([@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @arith.thm("ADD_CLAUSES"), thm_store.get("BINOM_DIAG"), @realax.thm("REAL_MUL_LID")])), @tactics.all_tac])
  let t1529 = @tactics.subgoal_then(@term_syntax.parse_term("((k : Num) => real_of_num(binom((k + 0, k))) * pow((x : Real), k)) == ((k : Num) => pow(x, k))"), (x1526 : @kernel.Thm) => @tactics.subst1_tac(x1526))
  let t1584 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@nums.induct_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t1529), t1530), t1534), t1535), t1536), t1537), @tactics.all_tac])), @tactics.gen_tac), @tactics.disch_tac), t1541), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t1548), t1549), @tactics.disch_tac), t1550), t1551), t1552), @tactics.conj_tac), t1563), t1567), t1568), t1569), t1570), t1571), t1575), t1576), t1580), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t1581), t1582), t1583)
  thm_store.set("NB_SERIES", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ x : Real, abs(x) < real_of_num(1) → real_sums((k : Num) => real_of_num(binom((k + n, k))) * pow(x, k), inv(pow(real_of_num(1) - x, SUC(n))), from(0))"), t1584))
}

///|
/// neg_binomial_pmf
fn step_49() -> Unit raise {
  thm_store.set("neg_binomial_pmf", @pair.new_definition(@term_syntax.parse_term("(neg_binomial_pmf : (Num, Real, Num) -> Real)((r : Num), (p : Real), (k : Num)) == real_of_num(binom((k + (r - 1), k))) * (pow(p, r) * pow(real_of_num(1) - p, k))")))
}

///|
/// NEG_BINOMIAL_PMF_POS
fn step_50() -> Unit raise {
  let t1587 = @tactics.match_mp_tac(@real.thm("REAL_POW_LE"))
  let t1588 = @list.List([@calc_rat.real_arith_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), @tactics.conj_tac), t1587), @calc_rat.asm_real_arith_tac)])
  let t1586 = @tactics.match_mp_tac(@realax.thm("REAL_LE_MUL"))
  let t1585 = @simp.rewrite_tac(@list.List([thm_store.get("neg_binomial_pmf")]))
  let t1589 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1585), t1586), @tactics.conj_tac), t1588)
  thm_store.set("NEG_BINOMIAL_PMF_POS", @tactics.prove(@term_syntax.parse_term("∀ r : Num, ∀ p : Real, ∀ k : Num, real_of_num(0) < p && p <= real_of_num(1) → real_of_num(0) <= neg_binomial_pmf(r, p, k)"), t1589))
}

///|
/// NEG_BINOMIAL_PMF_SUMS
fn step_51() -> Unit raise {
  let t1630 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_MUL_RINV")]))
  let t1629 = @simp.rewrite_tac(@list.List([]))
  let t1625 = @term_syntax.parse_term("pow((p : Real), (r : Num))")
  let t1628 = @tactics.first_x_assum(fn(x1627 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x1622 : @kernel.Thm) => @tactics.mp_tac(x1622))(((x1626 : @kernel.Thm) => @bool.spec(t1625, x1626))(x1627))
  })
  let t1619 = @drule.match_mp(@realanalysis.thm("REAL_SERIES_LMUL"))
  let t1621 = @tactics.disch_then(fn(x1620 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x1616 : @kernel.Thm) => @tactics.mp_tac(x1616))(t1619(x1620))
  })
  let t1615 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(1) - (real_of_num(1) - (p : Real)) == p"), (x1612 : @kernel.Thm) => @tactics.subst1_tac(x1612))
  let t1611 = @simp.asm_rewrite_tac(@list.List([]))
  let t1609 = @term_syntax.parse_term("real_of_num(1) - (p : Real)")
  let t1610 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(r : Num) - 1"), t1609]), thm_store.get("NB_SERIES")))
  let t1608 = @tactics.subgoal_then(@term_syntax.parse_term("SUC((r : Num) - 1) == r"), (x1605 : @kernel.Thm) => @tactics.assume_tac(x1605))
  let t1604 = @tactics.subgoal_then(@term_syntax.parse_term("abs(real_of_num(1) - (p : Real)) < real_of_num(1)"), (x1601 : @kernel.Thm) => @tactics.assume_tac(x1601))
  let t1600 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_POW_EQ_0"), @class.thm("DE_MORGAN_THM")])), @tactics.disj1_tac), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t1599 = @tactics.subgoal_then(@term_syntax.parse_term("!(pow((p : Real), (r : Num)) == real_of_num(0))"), (x1596 : @kernel.Thm) => @tactics.assume_tac(x1596))
  let t1595 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @tactics.gen_tac), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1594 = @tactics.subgoal_then(@term_syntax.parse_term("((k : Num) => real_of_num(binom((k + ((r : Num) - 1), k))) * (pow((p : Real), r) * pow(real_of_num(1) - p, k))) == ((k : Num) => pow(p, r) * (real_of_num(binom((k + (r - 1), k))) * pow(real_of_num(1) - p, k)))"), (x1591 : @kernel.Thm) => @tactics.subst1_tac(x1591))
  let t1590 = @simp.rewrite_tac(@list.List([thm_store.get("neg_binomial_pmf")]))
  let t1631 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1590), t1594), t1595), t1599), t1600), t1604), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t1608), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t1610), t1611), t1615), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t1621), @tactics.disch_tac), t1628), t1629), t1630)
  thm_store.set("NEG_BINOMIAL_PMF_SUMS", @tactics.prove(@term_syntax.parse_term("∀ r : Num, ∀ p : Real, 1 <= r && real_of_num(0) < p && p <= real_of_num(1) → real_sums((k : Num) => neg_binomial_pmf(r, p, k), real_of_num(1), from(0))"), t1631))
}

///|
/// GEOMETRIC_IS_NEG_BINOMIAL_1
fn step_52() -> Unit raise {
  let t1633 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(k : Num) + (1 - 1) == k")), thm_store.get("BINOM_DIAG"), @realax.thm("real_pow")]))
  let t1632 = @simp.rewrite_tac(@list.List([thm_store.get("geometric_pmf"), thm_store.get("neg_binomial_pmf")]))
  let t1634 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1632), t1633), @calc_rat.real_arith_tac)
  thm_store.set("GEOMETRIC_IS_NEG_BINOMIAL_1", @tactics.prove(@term_syntax.parse_term("∀ p : Real, ∀ k : Num, geometric_pmf(p, k) == neg_binomial_pmf(1, p, k)"), t1634))
}

///|
/// BINOM_KBINOM_IDENTITY
fn step_53() -> Unit raise {
  let t1692 = @simp.rewrite_tac(@list.List([@arith.thm("EQ_MULT_LCANCEL"), @arith.thm("FACT_NZ")]))
  let t1691 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t1690 = @tactics.subgoal_then(@term_syntax.parse_term("FACT((r : Num) - 1) * (FACT((k : Num) - 1) * (k * binom((k + (r - 1), k)))) == FACT(r - 1) * (FACT(k - 1) * (r * binom((k + (r - 1), k - 1))))"), (x1687 : @kernel.Thm) => @tactics.mp_tac(x1687))
  let t1686 = @list.List([@tactics.then_tac(@tactics.conj_tac, @meson.asm_meson_tac(@list.List([@arith.thm("MULT_AC")]))), @tactics.all_tac])
  let t1685 = @tactics.subgoal_then(@term_syntax.parse_term("FACT((r : Num) - 1) * (FACT((k : Num) - 1) * (k * binom((k + (r - 1), k)))) == FACT(k + (r - 1)) && FACT(r - 1) * (FACT(k - 1) * (r * binom((k + (r - 1), k - 1)))) == FACT(k + (r - 1))"), (x1682 : @kernel.Thm) => @tactics.mp_tac(x1682))
  let t1680 = @tactics.subgoal_then(@term_syntax.parse_term("SUC((r : Num) - 1) == r"), fn(x1678 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_5 = x1678
    @simp.rewrite_tac(@list.List([th_5]))
  })
  let t1677 = @list.List([@int.asm_arith_tac, @simp.rewrite_tac(@list.List([@arith.thm("FACT")]))])
  let t1681 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(r : Num) == SUC(r - 1)"), fn(x1668 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_4 = x1668
    @simp.gen_rewrite_tac(fn(x1676 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x1670 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s1671 = @equal.land_conv(x1670)
        fn(x1672 : @kernel.Term) -> @kernel.Thm raise {
          s1671(x1672)
        }
      })((fn(x1673 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s1674 = @equal.rand_conv(x1673)
        fn(x1675 : @kernel.Term) -> @kernel.Thm raise {
          s1674(x1675)
        }
      })(x1676))
    }, @list.List([th_4]))
  }), t1677), t1680), @int.asm_arith_tac), @tactics.all_tac])
  let t1667 = @tactics.subgoal_then(@term_syntax.parse_term("FACT((r : Num)) == r * FACT(r - 1)"), (x1664 : @kernel.Thm) => @tactics.assume_tac(x1664))
  let t1662 = @tactics.subgoal_then(@term_syntax.parse_term("SUC((k : Num) - 1) == k"), fn(x1660 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_3 = x1660
    @simp.rewrite_tac(@list.List([th_3]))
  })
  let t1659 = @list.List([@int.asm_arith_tac, @simp.rewrite_tac(@list.List([@arith.thm("FACT")]))])
  let t1663 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(k : Num) == SUC(k - 1)"), fn(x1650 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_2 = x1650
    @simp.gen_rewrite_tac(fn(x1658 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x1652 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s1653 = @equal.land_conv(x1652)
        fn(x1654 : @kernel.Term) -> @kernel.Thm raise {
          s1653(x1654)
        }
      })((fn(x1655 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s1656 = @equal.rand_conv(x1655)
        fn(x1657 : @kernel.Term) -> @kernel.Thm raise {
          s1656(x1657)
        }
      })(x1658))
    }, @list.List([th_2]))
  }), t1659), t1662), @int.asm_arith_tac), @tactics.all_tac])
  let t1649 = @tactics.subgoal_then(@term_syntax.parse_term("FACT((k : Num)) == k * FACT(k - 1)"), (x1646 : @kernel.Thm) => @tactics.assume_tac(x1646))
  let t1645 = @tactics.repeat_tac(@tactics.disch_tac)
  let t1644 = @tactics.subgoal_then(@term_syntax.parse_term("(r : Num) + ((k : Num) - 1) == k + (r - 1)"), fn(x1642 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_1 = x1642
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t1641 = @tactics.subgoal_then(@term_syntax.parse_term("(r : Num) - 1 + (k : Num) == k + (r - 1)"), fn(x1639 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x1639
    @simp.rewrite_tac(@list.List([th]))
  })
  let t1637 = @term_syntax.parse_term("(k : Num) - 1")
  let t1638 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(r : Num)"), t1637]), @binomial.thm("BINOM_FACT")))
  let t1635 = @term_syntax.parse_term("(k : Num)")
  let t1636 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(r : Num) - 1"), t1635]), @binomial.thm("BINOM_FACT")))
  let t1693 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1636), t1638), t1641), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t1644), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t1645), t1649), t1663), t1667), t1681), t1685), t1686), @tactics.strip_tac), t1690), t1691), t1692)
  thm_store.set("BINOM_KBINOM_IDENTITY", @tactics.prove(@term_syntax.parse_term("∀ k : Num, ∀ r : Num, 1 <= k && 1 <= r → k * binom((k + (r - 1), k)) == r * binom((k + (r - 1), k - 1))"), t1693))
}

///|
/// NEG_BINOMIAL_MEAN_SERIES
fn step_54() -> Unit raise {
  let t1805 = @simp.asm_rewrite_tac(@list.List([]))
  let t1804 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_MUL_RID")]))
  let t1803 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num((r : Num)) * (real_of_num(1) - (p : Real)) * pow(p, r) * inv(p) * inv(pow(p, r)) == real_of_num(r) * (real_of_num(1) - p) * inv(p) * (pow(p, r) * inv(pow(p, r)))"), (x1800 : @kernel.Thm) => @tactics.subst1_tac(x1800))
  let t1799 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_MUL_ASSOC")]))
  let t1798 = @list.List([@simp.asm_simp_tac(@list.List([@real.thm("REAL_MUL_RINV")])), @tactics.all_tac])
  let t1797 = @tactics.subgoal_then(@term_syntax.parse_term("pow((p : Real), (r : Num)) * inv(pow(p, r)) == real_of_num(1)"), (x1794 : @kernel.Thm) => @tactics.assume_tac(x1794))
  let t1793 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_POW_EQ_0"), @class.thm("DE_MORGAN_THM")])), @tactics.disj1_tac), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t1792 = @tactics.subgoal_then(@term_syntax.parse_term("!(pow((p : Real), (r : Num)) == real_of_num(0))"), (x1789 : @kernel.Thm) => @tactics.assume_tac(x1789))
  let t1788 = @tactics.subgoal_then(@term_syntax.parse_term("!((p : Real) == real_of_num(0))"), (x1785 : @kernel.Thm) => @tactics.assume_tac(x1785))
  let t1806 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.thm("real_div"), @realax.thm("real_pow"), @real.thm("REAL_INV_MUL")])), t1788), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t1792), t1793), t1797), t1798), t1799), t1803), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t1804), t1805])
  let t1784 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num((r : Num)) * ((real_of_num(1) - (p : Real)) / p) == real_of_num(r) * ((real_of_num(1) - p) * pow(p, r)) * inv(pow(p, SUC(r)))"), (x1781 : @kernel.Thm) => @tactics.subst1_tac(x1781))
  let t1780 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @tactics.gen_tac), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1779 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Num) => real_of_num((r : Num)) * ((real_of_num(1) - (p : Real)) * (pow(p, r) * (real_of_num(binom((x + r, x))) * pow(real_of_num(1) - p, x))))) == ((n : Num) => real_of_num(r) * ((real_of_num(1) - p) * pow(p, r)) * (real_of_num(binom((n + r, n))) * pow(real_of_num(1) - p, n)))"), (x1776 : @kernel.Thm) => @tactics.subst1_tac(x1776))
  let t1775 = @simp.rewrite_tac(@list.List([]))
  let t1771 = @term_syntax.parse_term("real_of_num((r : Num)) * ((real_of_num(1) - (p : Real)) * pow(p, r))")
  let t1774 = @tactics.disch_then(fn(x1773 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x1768 : @kernel.Thm) => @tactics.mp_tac(x1768))(((x1772 : @kernel.Thm) => @bool.spec(t1771, x1772))(x1773))
  })
  let t1765 = @drule.match_mp(@realanalysis.thm("REAL_SERIES_LMUL"))
  let t1767 = @tactics.disch_then(fn(x1766 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x1762 : @kernel.Thm) => @tactics.mp_tac(x1762))(t1765(x1766))
  })
  let t1761 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(1) - (real_of_num(1) - (p : Real)) == p"), (x1758 : @kernel.Thm) => @tactics.subst1_tac(x1758))
  let t1757 = @simp.asm_rewrite_tac(@list.List([]))
  let t1755 = @term_syntax.parse_term("real_of_num(1) - (p : Real)")
  let t1756 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(r : Num)"), t1755]), thm_store.get("NB_SERIES")))
  let t1754 = @tactics.subgoal_then(@term_syntax.parse_term("abs(real_of_num(1) - (p : Real)) < real_of_num(1)"), (x1751 : @kernel.Thm) => @tactics.assume_tac(x1751))
  let t1749 = @simp.asm_rewrite_tac(@list.List([]))
  let t1748 = @simp.once_rewrite_tac(@list.List([@arith.thm("ADD1")]))
  let t1747 = @simp.rewrite_tac(@list.List([@bool.conjunct2(@realax.thm("real_pow")), @realax.thm("REAL_MUL_ASSOC")]))
  let t1746 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Num) + 1 == SUC(x)"))]))
  let t1742 = @equal.gsym(@realax.thm("REAL_OF_NUM_EQ"))
  let t1743 = @simp.rewrite_rule(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_MUL")), t1742]))
  let t1745 = @tactics.first_x_assum(fn(x1744 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x1739 : @kernel.Thm) => @tactics.assume_tac(x1739))(t1743(x1744))
  })
  let t1737 = @tactics.subgoal_then(@term_syntax.parse_term("(x : Num) + 1 - 1 == x"), fn(x1735 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_4 = x1735
    @simp.rewrite_tac(@list.List([th_4]))
  })
  let t1734 = @tactics.subgoal_then(@term_syntax.parse_term("(x : Num) + 1 + ((r : Num) - 1) == x + r"), fn(x1732 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_3 = x1732
    @simp.rewrite_tac(@list.List([th_3]))
  })
  let t1731 = @term_syntax.parse_term("(r : Num)")
  let t1738 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(x : Num) + 1"), t1731]), thm_store.get("BINOM_KBINOM_IDENTITY"))), @tactics.ants_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t1734), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t1737), @int.arith_tac), @tactics.all_tac])
  let t1730 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Num) + 1) * binom((x + (r : Num), x + 1)) == r * binom((x + r, x))"), (x1727 : @kernel.Thm) => @tactics.assume_tac(x1727))
  let t1726 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Num)"))
  let t1750 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), t1726), t1730), t1738), t1745), t1746), t1747), t1748), t1749), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1725 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Num) => real_of_num(x + 1) * (real_of_num(binom((x + (r : Num), x + 1))) * (pow((p : Real), r) * pow(real_of_num(1) - p, x + 1)))) == ((x : Num) => real_of_num(r) * ((real_of_num(1) - p) * (pow(p, r) * (real_of_num(binom((x + r, x))) * pow(real_of_num(1) - p, x)))))"), (x1722 : @kernel.Thm) => @tactics.subst1_tac(x1722))
  let t1721 = @list.List([@tactics.then_tac(@tactics.gen_tac, @int.asm_arith_tac), @tactics.all_tac])
  let t1720 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Num, x + 1 + ((r : Num) - 1) == x + r"), fn(x1718 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_2 = x1718
    @simp.rewrite_tac(@list.List([th_2]))
  })
  let t1717 = @simp.rewrite_tac(@list.List([@equal.gsym(@bool.spec(@term_syntax.parse_term("1"), @realanalysis.thm("REAL_SUMS_REINDEX")))]))
  let t1716 = @simp.gen_rewrite_tac(fn(x1715 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x1709 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1710 = @equal.rand_conv(x1709)
      fn(x1711 : @kernel.Term) -> @kernel.Thm raise {
        s1710(x1711)
      }
    })((fn(x1712 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1713 = @equal.rand_conv(x1712)
      fn(x1714 : @kernel.Term) -> @kernel.Thm raise {
        s1713(x1714)
      }
    })(x1715))
  }, @list.List([@int.arith_rule(@term_syntax.parse_term("1 == 0 + 1"))]))
  let t1708 = @tactics.pop_assum(fn(_ : @kernel.Thm) -> (@tactics.Tactic) {
    @tactics.all_tac
  })
  let t1706 = @tactics.first_assum(fn(x1704 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_1 = x1704
    @tactics.match_mp_tac(th_1)
  })
  let t1703 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_ADD_RID")]))
  let t1702 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) * (real_of_num(binom((0 + ((r : Num) - 1), 0))) * (pow((p : Real), r) * pow(real_of_num(1) - p, 0))) == real_of_num(0)"), fn(x1700 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x1700
    @simp.rewrite_tac(@list.List([th]))
  })
  let t1699 = @simp.rewrite_tac(@list.List([@calc_num.thm("ARITH"), @iterate.thm("SUM_SING_NUMSEG")]))
  let t1695 = @term_syntax.parse_term("0")
  let t1696 = @term_syntax.parse_term("1")
  let t1697 = @term_syntax.parse_term("real_of_num((r : Num)) * ((real_of_num(1) - (p : Real)) / p)")
  let t1698 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(k : Num) => real_of_num(k) * (real_of_num(binom((k + ((r : Num) - 1), k))) * (pow((p : Real), r) * pow(real_of_num(1) - p, k)))"), t1697, t1696, t1695]), @realanalysis.thm("REAL_SUMS_OFFSET_REV")))
  let t1694 = @simp.rewrite_tac(@list.List([thm_store.get("neg_binomial_pmf")]))
  let t1807 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1694), t1698), t1699), t1702), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t1703), @tactics.disch_tac), t1706), t1708), t1716), t1717), t1720), t1721), t1725), t1750), t1754), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t1756), t1757), t1761), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t1767), t1774), t1775), @tactics.disch_tac), t1779), t1780), t1784), t1806)
  thm_store.set("NEG_BINOMIAL_MEAN_SERIES", @tactics.prove(@term_syntax.parse_term("∀ r : Num, ∀ p : Real, 1 <= r && real_of_num(0) < p && p <= real_of_num(1) → real_sums((k : Num) => real_of_num(k) * neg_binomial_pmf(r, p, k), real_of_num(r) * ((real_of_num(1) - p) / p), from(0))"), t1807))
}

///|
/// BINOM_KBINOM_IDENTITY2
fn step_55() -> Unit raise {
  let t1828 = @simp.asm_rewrite_tac(@list.List([]))
  let t1827 = @tactics.subgoal_then(@term_syntax.parse_term("((k : Num) - 1) * ((r : Num) * binom((k + (r - 1), k - 1))) == r * ((k - 1) * binom((k + (r - 1), k - 1)))"), (x1824 : @kernel.Thm) => @tactics.subst1_tac(x1824))
  let t1823 = @simp.asm_rewrite_tac(@list.List([]))
  let t1822 = @tactics.subgoal_then(@term_syntax.parse_term("(k : Num) * (k - 1) * binom((k + ((r : Num) - 1), k)) == (k - 1) * (k * binom((k + (r - 1), k)))"), (x1819 : @kernel.Thm) => @tactics.subst1_tac(x1819))
  let t1818 = @simp.rewrite_tac(@list.List([@arith.thm("MULT_ASSOC")]))
  let t1817 = @tactics.subgoal_then(@term_syntax.parse_term("(k : Num) - 1 + ((r : Num) + 1 - 1) == k + (r - 1) && k - 1 - 1 == k - 2"), fn(x1815 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x1815
    @simp.rewrite_tac(@list.List([th]))
  })
  let t1813 = @term_syntax.parse_term("(r : Num) + 1")
  let t1814 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(k : Num) - 1"), t1813]), thm_store.get("BINOM_KBINOM_IDENTITY")))
  let t1812 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("BINOM_KBINOM_IDENTITY")), @int.asm_arith_tac), @tactics.all_tac])
  let t1811 = @tactics.subgoal_then(@term_syntax.parse_term("(k : Num) * binom((k + ((r : Num) - 1), k)) == r * binom((k + (r - 1), k - 1))"), (x1808 : @kernel.Thm) => @tactics.assume_tac(x1808))
  let t1829 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1811), t1812), t1814), @tactics.ants_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t1817), @list.List([@int.asm_arith_tac, @tactics.all_tac])), @tactics.disch_tac), t1818), t1822), @list.List([@int.arith_tac, @tactics.all_tac])), t1823), t1827), @list.List([@int.arith_tac, @tactics.all_tac])), t1828), @int.arith_tac)
  thm_store.set("BINOM_KBINOM_IDENTITY2", @tactics.prove(@term_syntax.parse_term("∀ k : Num, ∀ r : Num, 2 <= k && 1 <= r → k * ((k - 1) * binom((k + (r - 1), k))) == r * ((r + 1) * binom((k + (r - 1), k - 2)))"), t1829))
}

///|
/// NEG_BINOMIAL_SECOND_FACTORIAL_MOMENT
fn step_56() -> Unit raise {
  let t1966 = @simp.asm_rewrite_tac(@list.List([]))
  let t1965 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_MUL_RID")]))
  let t1964 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num((r : Num)) * (real_of_num(r) + real_of_num(1)) * pow(real_of_num(1) - (p : Real), 2) * pow(p, r) * inv(pow(p, 2)) * inv(pow(p, r)) == real_of_num(r) * (real_of_num(r) + real_of_num(1)) * pow(real_of_num(1) - p, 2) * inv(pow(p, 2)) * (pow(p, r) * inv(pow(p, r)))"), (x1961 : @kernel.Thm) => @tactics.subst1_tac(x1961))
  let t1960 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_MUL_ASSOC")]))
  let t1959 = @list.List([@simp.asm_simp_tac(@list.List([@real.thm("REAL_MUL_RINV")])), @tactics.all_tac])
  let t1958 = @tactics.subgoal_then(@term_syntax.parse_term("pow((p : Real), (r : Num)) * inv(pow(p, r)) == real_of_num(1)"), (x1955 : @kernel.Thm) => @tactics.assume_tac(x1955))
  let t1954 = @simp.rewrite_tac(@list.List([@real.thm("REAL_POW_ADD"), @real.thm("REAL_INV_MUL")]))
  let t1953 = @tactics.subgoal_then(@term_syntax.parse_term("SUC((r : Num) + 1) == 2 + r"), fn(x1951 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_7 = x1951
    @simp.rewrite_tac(@list.List([th_7]))
  })
  let t1950 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_POW_EQ_0"), @class.thm("DE_MORGAN_THM")])), @tactics.disj1_tac), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t1949 = @tactics.subgoal_then(@term_syntax.parse_term("!(pow((p : Real), (r : Num)) == real_of_num(0))"), (x1946 : @kernel.Thm) => @tactics.assume_tac(x1946))
  let t1945 = @tactics.subgoal_then(@term_syntax.parse_term("!((p : Real) == real_of_num(0))"), (x1942 : @kernel.Thm) => @tactics.assume_tac(x1942))
  let t1967 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_POW_DIV"), @realax.thm("real_div"), @realax.thm("REAL_MUL_ASSOC")])), t1945), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t1949), t1950), t1953), @list.List([@int.arith_tac, @tactics.all_tac])), t1954), t1958), t1959), t1960), t1964), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t1965), t1966])
  let t1941 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num((r : Num)) * ((real_of_num(r) + real_of_num(1)) * pow((real_of_num(1) - (p : Real)) / p, 2)) == real_of_num(r) * ((real_of_num(r) + real_of_num(1)) * (pow(real_of_num(1) - p, 2) * pow(p, r))) * inv(pow(p, SUC(r + 1)))"), (x1938 : @kernel.Thm) => @tactics.subst1_tac(x1938))
  let t1937 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @tactics.gen_tac), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1936 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Num) => real_of_num((r : Num)) * ((real_of_num(r) + real_of_num(1)) * (pow(real_of_num(1) - (p : Real), 2) * (pow(p, r) * (real_of_num(binom((x + (r + 1), x))) * pow(real_of_num(1) - p, x)))))) == ((n : Num) => real_of_num(r) * ((real_of_num(r) + real_of_num(1)) * (pow(real_of_num(1) - p, 2) * pow(p, r))) * (real_of_num(binom((n + (r + 1), n))) * pow(real_of_num(1) - p, n)))"), (x1933 : @kernel.Thm) => @tactics.subst1_tac(x1933))
  let t1932 = @simp.rewrite_tac(@list.List([]))
  let t1928 = @term_syntax.parse_term("real_of_num((r : Num)) * ((real_of_num(r) + real_of_num(1)) * (pow(real_of_num(1) - (p : Real), 2) * pow(p, r)))")
  let t1931 = @tactics.disch_then(fn(x1930 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x1925 : @kernel.Thm) => @tactics.mp_tac(x1925))(((x1929 : @kernel.Thm) => @bool.spec(t1928, x1929))(x1930))
  })
  let t1922 = @drule.match_mp(@realanalysis.thm("REAL_SERIES_LMUL"))
  let t1924 = @tactics.disch_then(fn(x1923 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x1919 : @kernel.Thm) => @tactics.mp_tac(x1919))(t1922(x1923))
  })
  let t1918 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(1) - (real_of_num(1) - (p : Real)) == p"), (x1915 : @kernel.Thm) => @tactics.subst1_tac(x1915))
  let t1914 = @simp.asm_rewrite_tac(@list.List([]))
  let t1912 = @term_syntax.parse_term("real_of_num(1) - (p : Real)")
  let t1913 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(r : Num) + 1"), t1912]), thm_store.get("NB_SERIES")))
  let t1911 = @tactics.subgoal_then(@term_syntax.parse_term("abs(real_of_num(1) - (p : Real)) < real_of_num(1)"), (x1908 : @kernel.Thm) => @tactics.assume_tac(x1908))
  let t1906 = @simp.asm_rewrite_tac(@list.List([]))
  let t1905 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_MUL_ASSOC")]))
  let t1904 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@realax.thm("REAL_MUL_ASSOC")])))
  let t1903 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_ADD"))])), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1902 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num((r : Num) + 1) == real_of_num(r) + real_of_num(1)"), (x1899 : @kernel.Thm) => @tactics.assume_tac(x1899))
  let t1898 = @tactics.subgoal_then(@term_syntax.parse_term("(x : Num) + ((r : Num) + 1) == x + (r + 1)"), fn(x1896 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_6 = x1896
    @simp.rewrite_tac(@list.List([th_6]))
  })
  let t1892 = @equal.gsym(@realax.thm("REAL_OF_NUM_EQ"))
  let t1893 = @simp.rewrite_rule(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_MUL")), t1892]))
  let t1895 = @tactics.first_x_assum(fn(x1894 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x1889 : @kernel.Thm) => @tactics.assume_tac(x1889))(t1893(x1894))
  })
  let t1888 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_POW_ADD"))])), @tactics.ap_term_tac), @int.arith_tac), @tactics.all_tac])
  let t1887 = @tactics.subgoal_then(@term_syntax.parse_term("pow(real_of_num(1) - (p : Real), (x : Num) + 2) == pow(real_of_num(1) - p, 2) * pow(real_of_num(1) - p, x)"), (x1884 : @kernel.Thm) => @tactics.subst1_tac(x1884))
  let t1882 = @tactics.subgoal_then(@term_syntax.parse_term("(x : Num) + 2 - 1 == x + 1 && x + 2 - 2 == x"), fn(x1880 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_5 = x1880
    @simp.rewrite_tac(@list.List([th_5]))
  })
  let t1879 = @tactics.subgoal_then(@term_syntax.parse_term("(x : Num) + 2 + ((r : Num) - 1) == x + (r + 1)"), fn(x1877 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_4 = x1877
    @simp.rewrite_tac(@list.List([th_4]))
  })
  let t1876 = @term_syntax.parse_term("(r : Num)")
  let t1883 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(x : Num) + 2"), t1876]), thm_store.get("BINOM_KBINOM_IDENTITY2"))), @tactics.ants_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t1879), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t1882), @int.arith_tac), @tactics.all_tac])
  let t1875 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Num) + 2) * ((x + 1) * binom((x + ((r : Num) + 1), x + 2))) == r * ((r + 1) * binom((x + (r + 1), x)))"), (x1872 : @kernel.Thm) => @tactics.assume_tac(x1872))
  let t1871 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Num)"))
  let t1907 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), t1871), t1875), t1883), t1887), t1888), t1895), t1898), @list.List([@int.arith_tac, @tactics.all_tac])), t1902), t1903), t1904), t1905), t1906), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1870 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Num) => real_of_num(x + 2) * (real_of_num(x + 1) * (real_of_num(binom((x + ((r : Num) + 1), x + 2))) * (pow((p : Real), r) * pow(real_of_num(1) - p, x + 2))))) == ((x : Num) => real_of_num(r) * ((real_of_num(r) + real_of_num(1)) * (pow(real_of_num(1) - p, 2) * (pow(p, r) * (real_of_num(binom((x + (r + 1), x))) * pow(real_of_num(1) - p, x))))))"), (x1867 : @kernel.Thm) => @tactics.subst1_tac(x1867))
  let t1866 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_ADD"))]))), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1865 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Num, real_of_num(x + 2) - real_of_num(1) == real_of_num(x + 1)"), fn(x1863 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_3 = x1863
    @simp.rewrite_tac(@list.List([th_3]))
  })
  let t1862 = @list.List([@tactics.then_tac(@tactics.gen_tac, @int.asm_arith_tac), @tactics.all_tac])
  let t1861 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Num, x + 2 + ((r : Num) - 1) == x + (r + 1)"), fn(x1859 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_2 = x1859
    @simp.rewrite_tac(@list.List([th_2]))
  })
  let t1858 = @simp.rewrite_tac(@list.List([@equal.gsym(@bool.spec(@term_syntax.parse_term("2"), @realanalysis.thm("REAL_SUMS_REINDEX")))]))
  let t1857 = @simp.gen_rewrite_tac(fn(x1856 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x1850 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1851 = @equal.rand_conv(x1850)
      fn(x1852 : @kernel.Term) -> @kernel.Thm raise {
        s1851(x1852)
      }
    })((fn(x1853 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1854 = @equal.rand_conv(x1853)
      fn(x1855 : @kernel.Term) -> @kernel.Thm raise {
        s1854(x1855)
      }
    })(x1856))
  }, @list.List([@int.arith_rule(@term_syntax.parse_term("2 == 0 + 2"))]))
  let t1849 = @simp.expand_tac("f")
  let t1848 = @tactics.pop_assum(fn(_ : @kernel.Thm) -> (@tactics.Tactic) {
    @tactics.all_tac
  })
  let t1846 = @tactics.first_assum(fn(x1844 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_1 = x1844
    @tactics.match_mp_tac(th_1)
  })
  let t1843 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_ADD_RID")]))
  let t1841 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t1840 = @simp.rewrite_tac(@list.List([@calc_num.num_conv(@term_syntax.parse_term("1")), @iterate.thm("SUM_CLAUSES_NUMSEG"), @arith.thm("LE_0")]))
  let t1842 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("f"), t1840), t1841), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1839 = @tactics.subgoal_then(@term_syntax.parse_term("sum(op_dot_dot(0, 1), (f : (Num) -> Real)) == real_of_num(0)"), fn(x1837 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x1837
    @simp.rewrite_tac(@list.List([th]))
  })
  let t1836 = @simp.rewrite_tac(@list.List([@calc_num.thm("ARITH")]))
  let t1832 = @term_syntax.parse_term("0")
  let t1833 = @term_syntax.parse_term("2")
  let t1834 = @term_syntax.parse_term("real_of_num((r : Num)) * ((real_of_num(r) + real_of_num(1)) * pow((real_of_num(1) - (p : Real)) / p, 2))")
  let t1835 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(f : (Num) -> Real)"), t1834, t1833, t1832]), @realanalysis.thm("REAL_SUMS_OFFSET_REV")))
  let t1831 = @simp.abbrev_tac(@term_syntax.parse_term("(f : (Num) -> Real) == ((k : Num) => real_of_num(k) * ((real_of_num(k) - real_of_num(1)) * (real_of_num(binom((k + ((r : Num) - 1), k))) * (pow((p : Real), r) * pow(real_of_num(1) - p, k)))))"))
  let t1830 = @simp.rewrite_tac(@list.List([thm_store.get("neg_binomial_pmf")]))
  let t1968 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1830), t1831), t1835), t1836), t1839), t1842), t1843), @tactics.disch_tac), t1846), t1848), t1849), t1857), t1858), t1861), t1862), t1865), t1866), t1870), t1907), t1911), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t1913), t1914), t1918), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t1924), t1931), t1932), @tactics.disch_tac), t1936), t1937), t1941), t1967)
  thm_store.set("NEG_BINOMIAL_SECOND_FACTORIAL_MOMENT", @tactics.prove(@term_syntax.parse_term("∀ r : Num, ∀ p : Real, 1 <= r && real_of_num(0) < p && p <= real_of_num(1) → real_sums((k : Num) => real_of_num(k) * ((real_of_num(k) - real_of_num(1)) * neg_binomial_pmf(r, p, k)), real_of_num(r) * ((real_of_num(r) + real_of_num(1)) * pow((real_of_num(1) - p) / p, 2)), from(0))"), t1968))
}

///|
/// NEG_BINOMIAL_VARIANCE_SERIES
fn step_57() -> Unit raise {
  let t2031 = @simp.asm_rewrite_tac(@list.List([]))
  let t2029 = @tactics.conv_tac(@calc_rat.real_field)
  let t2028 = @tactics.undisch_tac(@term_syntax.parse_term("!((p : Real) == real_of_num(0))"))
  let t2030 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realarith.thm("REAL_MUL_RID")])), t2028), t2029), @tactics.all_tac])
  let t2027 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num((r : Num)) * ((real_of_num(1) - (p : Real)) / pow(p, 2)) == real_of_num(r) * ((real_of_num(r) + real_of_num(1)) * pow((real_of_num(1) - p) / p, 2)) + real_of_num(r) * ((real_of_num(1) - p) / p) + -real_of_num(2) * (real_of_num(r) * ((real_of_num(1) - p) / p)) * (real_of_num(r) * ((real_of_num(1) - p) / p)) + pow(real_of_num(r) * ((real_of_num(1) - p) / p), 2) * real_of_num(1)"), (x2024 : @kernel.Thm) => @tactics.subst1_tac(x2024))
  let t2022 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POW_2")]))
  let t2023 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @tactics.gen_tac), t2022), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t2021 = @tactics.subgoal_then(@term_syntax.parse_term("((k : Num) => pow(real_of_num(k) - real_of_num((r : Num)) * ((real_of_num(1) - (p : Real)) / p), 2) * neg_binomial_pmf(r, p, k)) == ((k : Num) => real_of_num(k) * ((real_of_num(k) - real_of_num(1)) * neg_binomial_pmf(r, p, k)) + real_of_num(k) * neg_binomial_pmf(r, p, k) + -real_of_num(2) * (real_of_num(r) * ((real_of_num(1) - p) / p)) * (real_of_num(k) * neg_binomial_pmf(r, p, k)) + pow(real_of_num(r) * ((real_of_num(1) - p) / p), 2) * neg_binomial_pmf(r, p, k))"), (x2018 : @kernel.Thm) => @tactics.subst1_tac(x2018))
  let t2016 = @simp.asm_rewrite_tac(@list.List([]))
  let t2017 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_SERIES_ADD")), t2016), @tactics.all_tac])
  let t2015 = @tactics.subgoal_then(@term_syntax.parse_term("real_sums((k : Num) => real_of_num(k) * ((real_of_num(k) - real_of_num(1)) * neg_binomial_pmf((r : Num), (p : Real), k)) + real_of_num(k) * neg_binomial_pmf(r, p, k) + -real_of_num(2) * (real_of_num(r) * ((real_of_num(1) - p) / p)) * (real_of_num(k) * neg_binomial_pmf(r, p, k)) + pow(real_of_num(r) * ((real_of_num(1) - p) / p), 2) * neg_binomial_pmf(r, p, k), real_of_num(r) * ((real_of_num(r) + real_of_num(1)) * pow((real_of_num(1) - p) / p, 2)) + real_of_num(r) * ((real_of_num(1) - p) / p) + -real_of_num(2) * (real_of_num(r) * ((real_of_num(1) - p) / p)) * (real_of_num(r) * ((real_of_num(1) - p) / p)) + pow(real_of_num(r) * ((real_of_num(1) - p) / p), 2) * real_of_num(1), from(0))"), (x2012 : @kernel.Thm) => @tactics.assume_tac(x2012))
  let t2010 = @simp.asm_rewrite_tac(@list.List([]))
  let t2011 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_SERIES_ADD")), t2010), @tactics.all_tac])
  let t2009 = @tactics.subgoal_then(@term_syntax.parse_term("real_sums((k : Num) => real_of_num(k) * ((real_of_num(k) - real_of_num(1)) * neg_binomial_pmf((r : Num), (p : Real), k)) + real_of_num(k) * neg_binomial_pmf(r, p, k) + -real_of_num(2) * (real_of_num(r) * ((real_of_num(1) - p) / p)) * (real_of_num(k) * neg_binomial_pmf(r, p, k)), real_of_num(r) * ((real_of_num(r) + real_of_num(1)) * pow((real_of_num(1) - p) / p, 2)) + real_of_num(r) * ((real_of_num(1) - p) / p) + -real_of_num(2) * (real_of_num(r) * ((real_of_num(1) - p) / p)) * (real_of_num(r) * ((real_of_num(1) - p) / p)), from(0))"), (x2006 : @kernel.Thm) => @tactics.assume_tac(x2006))
  let t2004 = @simp.asm_rewrite_tac(@list.List([]))
  let t2005 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_SERIES_ADD")), t2004), @tactics.all_tac])
  let t2003 = @tactics.subgoal_then(@term_syntax.parse_term("real_sums((k : Num) => real_of_num(k) * ((real_of_num(k) - real_of_num(1)) * neg_binomial_pmf((r : Num), (p : Real), k)) + real_of_num(k) * neg_binomial_pmf(r, p, k), real_of_num(r) * ((real_of_num(r) + real_of_num(1)) * pow((real_of_num(1) - p) / p, 2)) + real_of_num(r) * ((real_of_num(1) - p) / p), from(0))"), (x2000 : @kernel.Thm) => @tactics.assume_tac(x2000))
  let t1998 = @simp.asm_rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t1999 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_SERIES_LMUL")), t1998), @tactics.all_tac])
  let t1997 = @tactics.subgoal_then(@term_syntax.parse_term("real_sums((k : Num) => pow(real_of_num((r : Num)) * ((real_of_num(1) - (p : Real)) / p), 2) * neg_binomial_pmf(r, p, k), pow(real_of_num(r) * ((real_of_num(1) - p) / p), 2) * real_of_num(1), from(0))"), (x1994 : @kernel.Thm) => @tactics.assume_tac(x1994))
  let t1992 = @simp.asm_rewrite_tac(@list.List([]))
  let t1993 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_SERIES_LMUL")), t1992), @tactics.all_tac])
  let t1991 = @tactics.subgoal_then(@term_syntax.parse_term("real_sums((k : Num) => -real_of_num(2) * (real_of_num((r : Num)) * ((real_of_num(1) - (p : Real)) / p)) * (real_of_num(k) * neg_binomial_pmf(r, p, k)), -real_of_num(2) * (real_of_num(r) * ((real_of_num(1) - p) / p)) * (real_of_num(r) * ((real_of_num(1) - p) / p)), from(0))"), (x1988 : @kernel.Thm) => @tactics.assume_tac(x1988))
  let t1987 = @list.List([@simp.asm_simp_tac(@list.List([thm_store.get("NEG_BINOMIAL_PMF_SUMS")])), @tactics.all_tac])
  let t1986 = @tactics.subgoal_then(@term_syntax.parse_term("real_sums((k : Num) => neg_binomial_pmf((r : Num), (p : Real), k), real_of_num(1), from(0))"), (x1983 : @kernel.Thm) => @tactics.assume_tac(x1983))
  let t1982 = @list.List([@simp.asm_simp_tac(@list.List([thm_store.get("NEG_BINOMIAL_MEAN_SERIES")])), @tactics.all_tac])
  let t1981 = @tactics.subgoal_then(@term_syntax.parse_term("real_sums((k : Num) => real_of_num(k) * neg_binomial_pmf((r : Num), (p : Real), k), real_of_num(r) * ((real_of_num(1) - p) / p), from(0))"), (x1978 : @kernel.Thm) => @tactics.assume_tac(x1978))
  let t1977 = @list.List([@simp.asm_simp_tac(@list.List([thm_store.get("NEG_BINOMIAL_SECOND_FACTORIAL_MOMENT")])), @tactics.all_tac])
  let t1976 = @tactics.subgoal_then(@term_syntax.parse_term("real_sums((k : Num) => real_of_num(k) * ((real_of_num(k) - real_of_num(1)) * neg_binomial_pmf((r : Num), (p : Real), k)), real_of_num(r) * ((real_of_num(r) + real_of_num(1)) * pow((real_of_num(1) - p) / p, 2)), from(0))"), (x1973 : @kernel.Thm) => @tactics.assume_tac(x1973))
  let t1972 = @tactics.subgoal_then(@term_syntax.parse_term("!((p : Real) == real_of_num(0))"), (x1969 : @kernel.Thm) => @tactics.assume_tac(x1969))
  let t2032 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1972), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t1976), t1977), t1981), t1982), t1986), t1987), t1991), t1993), t1997), t1999), t2003), t2005), t2009), t2011), t2015), t2017), t2021), t2023), t2027), t2030), t2031)
  thm_store.set("NEG_BINOMIAL_VARIANCE_SERIES", @tactics.prove(@term_syntax.parse_term("∀ r : Num, ∀ p : Real, 1 <= r && real_of_num(0) < p && p <= real_of_num(1) → real_sums((k : Num) => pow(real_of_num(k) - real_of_num(r) * ((real_of_num(1) - p) / p), 2) * neg_binomial_pmf(r, p, k), real_of_num(r) * ((real_of_num(1) - p) / pow(p, 2)), from(0))"), t2032))
}

///|
/// STD_NORMAL_CDF_COMPLEMENT
fn step_58() -> Unit raise {
  let t2074 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_NEGLIGIBLE_SING"), @sets.thm("SUBSET"), @sets.thm("IN_INTER"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_SING")]))
  let t2073 = @tactics.exists_tac(@term_syntax.parse_term("{(x : Real)}"))
  let t2075 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_NEGLIGIBLE_SUBSET")), t2073), t2074), @calc_rat.real_arith_tac)
  let t2072 = @simp.rewrite_tac(@list.List([@misc.thm("is_realinterval"), @sets.thm("IN_ELIM_THM")]))
  let t2071 = @simp.rewrite_tac(@list.List([@characteristic_functions.thm("STD_NORMAL_DENSITY_INTEGRABLE"), @sets.thm("SUBSET_UNIV")]))
  let t2070 = @tactics.exists_tac(@term_syntax.parse_term("(UNIV : (Real) -> Bool)"))
  let t2069 = @tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRABLE_ON_SUBINTERVAL_GEN"))
  let t2076 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRABLE_INTEGRAL")), t2069), t2070), t2071), t2072), @calc_rat.real_arith_tac)
  let t2068 = @simp.rewrite_tac(@list.List([@characteristic_functions.thm("STD_NORMAL_DENSITY_INTEGRABLE_HALFLINE")]))
  let t2077 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRABLE_INTEGRAL")), t2068), t2076, t2075])
  let t2067 = @tactics.repeat_tac(@tactics.conj_tac)
  let t2066 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_UNION"))
  let t2065 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_ADD_SYM")]))
  let t2064 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_UNION"), @sets.thm("IN_UNIV"), @sets.thm("IN_ELIM_THM")])), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t2063 = @tactics.subgoal_then(@term_syntax.parse_term("UNIV == UNION({(t : Real) | t <= (x : Real)}, {(t : Real) | x <= t})"), (x2060 : @kernel.Thm) => @tactics.subst1_tac(x2060))
  let t2059 = @simp.rewrite_tac(@list.List([@characteristic_functions.thm("STD_NORMAL_DENSITY_INTEGRAL")]))
  let t2058 = @tactics.exists_tac(@term_syntax.parse_term("(UNIV : (Real) -> Bool)"))
  let t2078 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@bool.ispec(@term_syntax.parse_term("std_normal_density"), @realanalysis.thm("HAS_REAL_INTEGRAL_UNIQUE"))), t2058), t2059), t2063), t2064), t2065), t2066), t2067), t2077)
  let t2057 = @list.List([@calc_rat.asm_real_arith_tac, @tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("-(y : Real)")), @calc_rat.asm_real_arith_tac)])
  let t2056 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Real)"))
  let t2055 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_IMAGE"), @sets.thm("IN_ELIM_THM")]))
  let t2054 = @tactics.subgoal_then(@term_syntax.parse_term("IMAGE(op_minus_minus, {(t : Real) | t <= -(x : Real)}) == {(t : Real) | x <= t}"), fn(x2052 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_1 = x2052
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t2051 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_INTEGRAL_REFLECT_GEN")]))
  let t2050 = @tactics.first_x_assum(fn(x2041 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x2041
    @simp.gen_rewrite_tac(fn(x2049 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x2043 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s2044 = @equal.land_conv(x2043)
        fn(x2045 : @kernel.Term) -> @kernel.Thm raise {
          s2044(x2045)
        }
      })((fn(x2046 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s2047 = @equal.rand_conv(x2046)
        fn(x2048 : @kernel.Term) -> @kernel.Thm raise {
          s2047(x2048)
        }
      })(x2049))
    }, @list.List([@equal.gsym(th)]))
  })
  let t2040 = @list.List([@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @characteristic_functions.thm("STD_NORMAL_DENSITY_SYM")])), @tactics.all_tac])
  let t2079 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("((t : Real) => std_normal_density(-t)) == std_normal_density"), (x2037 : @kernel.Thm) => @tactics.assume_tac(x2037)), t2040), t2050), t2051), t2054), t2055), t2056), @tactics.eq_tac), @tactics.strip_tac), t2057), t2078])
  let t2036 = @tactics.subgoal_then(@term_syntax.parse_term("real_integral({(t : Real) | t <= -(x : Real)}, std_normal_density) == real_integral({(t : Real) | x <= t}, std_normal_density)"), (x2033 : @kernel.Thm) => @tactics.subst1_tac(x2033))
  let t2080 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@characteristic_functions.thm("std_normal_cdf")]))), t2036), t2079)
  thm_store.set("STD_NORMAL_CDF_COMPLEMENT", @tactics.prove(@term_syntax.parse_term("∀ x : Real, std_normal_cdf(-x) + std_normal_cdf(x) == real_of_num(1)"), t2080))
}

///|
/// STD_NORMAL_CDF_ZERO
fn step_59() -> Unit raise {
  let t2081 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_NEG_0")]))
  let t2082 = @tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("real_of_num(0)"), thm_store.get("STD_NORMAL_CDF_COMPLEMENT"))), t2081), @calc_rat.real_arith_tac)
  thm_store.set("STD_NORMAL_CDF_ZERO", @tactics.prove(@term_syntax.parse_term("std_normal_cdf(real_of_num(0)) == real_of_num(1) / real_of_num(2)"), t2082))
}

///|
/// STD_NORMAL_INTEGRAL_INTERVAL_TENDS_1
fn step_60() -> Unit raise {
  let t2171 = @simp.asm_rewrite_tac(@list.List([]))
  let t2170 = @simp.rewrite_tac(@list.List([@real.thm("REAL_SUB_REFL"), @real.thm("REAL_ABS_0")]))
  let t2169 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2168 = @tactics.exists_tac(@term_syntax.parse_term("0"))
  let t2167 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_SEQUENTIALLY")]))
  let t2166 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@realanalysis.thm("REALLIM_TRANSFORM")))
  let t2165 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_INTEGRAL_RESTRICT_UNIV")]))
  let t2172 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x2164 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x2161 : @kernel.Thm) => @tactics.mp_tac(x2161))(@bool.conjunct2(x2164))
  }), t2165), t2166), t2167), t2168), t2169), t2170), t2171)
  let t2154 = @simp.rewrite_tac(@list.List([@characteristic_functions.thm("STD_NORMAL_DENSITY_INTEGRABLE"), @sets.thm("SUBSET_UNIV")]))
  let t2153 = @tactics.exists_tac(@term_syntax.parse_term("(UNIV : (Real) -> Bool)"))
  let t2152 = @tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRABLE_ON_SUBINTERVAL"))
  let t2151 = @tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRABLE_INTEGRAL"))
  let t2150 = @tactics.disch_then(@tactics.match_mp_tac)
  let t2149 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET_UNIV"), @characteristic_functions.thm("STD_NORMAL_DENSITY_INTEGRAL"), @sets.thm("IN_UNIV"), @characteristic_functions.thm("STD_NORMAL_DENSITY_NONNEG")]))
  let t2145 = @term_syntax.parse_term("real_of_num(1)")
  let t2146 = @term_syntax.parse_term("real_integral(real_interval([(-real_of_num((k : Num)), real_of_num(k))]), std_normal_density)")
  let t2147 = @term_syntax.parse_term("(UNIV : (Real) -> Bool)")
  let t2148 = @term_syntax.parse_term("real_interval([(-real_of_num((k : Num)), real_of_num(k))])")
  let t2155 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("std_normal_density"), t2148, t2147, t2146, t2145]), @realanalysis.thm("HAS_REAL_INTEGRAL_SUBSET_LE"))), t2149), t2150), t2151), t2152), t2153), t2154)
  let t2143 = @simp.rewrite_tac(@list.List([@misc.thm("IN_REAL_INTERVAL"), @characteristic_functions.thm("STD_NORMAL_DENSITY_NONNEG")]))
  let t2142 = @simp.rewrite_tac(@list.List([@characteristic_functions.thm("STD_NORMAL_DENSITY_INTEGRABLE"), @sets.thm("SUBSET_UNIV")]))
  let t2141 = @tactics.exists_tac(@term_syntax.parse_term("(UNIV : (Real) -> Bool)"))
  let t2144 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRABLE_ON_SUBINTERVAL")), t2141), t2142), t2143])
  let t2156 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRAL_POS")), @tactics.conj_tac), t2144), t2155])
  let t2140 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && x <= real_of_num(1) → abs(x) <= real_of_num(1)")))
  let t2139 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_INTEGRAL_RESTRICT_UNIV")]))
  let t2138 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t2137 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t2157 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.thm("real_bounded"), @sets.thm("FORALL_IN_GSPEC"), @sets.thm("IN_UNIV")])), t2137), t2138), t2139), t2140), @tactics.conj_tac), t2156)
  let t2134 = @simp.asm_rewrite_tac(@list.List([]))
  let t2135 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_SUB_REFL"), @real.thm("REAL_ABS_0")])), t2134)
  let t2133 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_LE"))]))
  let t2132 = @tactics.undisch_tac(@term_syntax.parse_term("(N : Num) <= (n : Num)"))
  let t2131 = @tactics.undisch_tac(@term_syntax.parse_term("abs((x : Real)) <= real_of_num((N : Num))"))
  let t2136 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.thm("IN_REAL_INTERVAL")])), t2131), t2132), t2133), @calc_rat.real_arith_tac), t2135])
  let t2130 = @tactics.subgoal_then(@term_syntax.parse_term("IN((x : Real), real_interval([(-real_of_num((n : Num)), real_of_num(n))]))"), fn(x2128 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_1 = x2128
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t2127 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t2126 = @tactics.exists_tac(@term_syntax.parse_term("(N : Num)"))
  let t2123 = @term_syntax.parse_term("(N : Num)")
  let t2125 = @tactics.disch_then((x2124 : @kernel.Thm) => @tactics.x_choose_tac(t2123, x2124))
  let t2122 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("abs((x : Real))"), @real.thm("REAL_ARCH_SIMPLE")))
  let t2121 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t2120 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_SEQUENTIALLY")]))
  let t2119 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNIV")]))
  let t2158 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)")), t2119), t2120), t2121), @tactics.disch_tac), t2122), t2125), t2126), t2127), @tactics.disch_tac), t2130), t2136)
  let t2117 = @tactics.then_tac(@class.cond_cases_tac, @simp.rewrite_tac(@list.List([@characteristic_functions.thm("STD_NORMAL_DENSITY_NONNEG"), @realax.thm("REAL_LE_REFL")])))
  let t2115 = @simp.rewrite_tac(@list.List([@misc.thm("IN_REAL_INTERVAL"), @equal.gsym(@real.thm("REAL_OF_NUM_SUC"))]))
  let t2116 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum((x2112 : @kernel.Thm) => @tactics.mp_tac(x2112)), t2115), @calc_rat.real_arith_tac), @calc_rat.real_arith_tac])
  let t2118 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("IN((x : Real), real_interval([(-real_of_num(SUC((k : Num))), real_of_num(SUC(k)))]))"), fn(x2110 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x2110
    @simp.rewrite_tac(@list.List([th]))
  }), t2116), t2117])
  let t2109 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNIV")]))
  let t2159 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2109), @class.cond_cases_tac), t2118)
  let t2108 = @simp.rewrite_tac(@list.List([@characteristic_functions.thm("STD_NORMAL_DENSITY_INTEGRABLE"), @sets.thm("SUBSET_UNIV")]))
  let t2107 = @tactics.exists_tac(@term_syntax.parse_term("(UNIV : (Real) -> Bool)"))
  let t2106 = @tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRABLE_ON_SUBINTERVAL"))
  let t2160 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_INTEGRABLE_RESTRICT_UNIV")]))), t2106), t2107), t2108), t2159, t2158, t2157])
  let t2105 = @tactics.repeat_tac(@tactics.conj_tac)
  let t2173 = @list.List([@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([])), t2105), t2160), t2172])
  let t2102 = @term_syntax.parse_term("(UNIV : (Real) -> Bool)")
  let t2103 = @term_syntax.parse_term("std_normal_density")
  let t2104 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(k : Num) => (x : Real) => if IN(x, real_interval([(-real_of_num(k), real_of_num(k))])) { std_normal_density(x) } else { real_of_num(0) }"), t2103, t2102]), @realanalysis.thm("REAL_MONOTONE_CONVERGENCE_INCREASING")))
  let t2101 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t2100 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(1) == real_integral(UNIV, std_normal_density)"), (x2097 : @kernel.Thm) => @tactics.subst1_tac(x2097))
  let t2096 = @list.List([@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @realanalysis.thm("REAL_INTEGRAL_RESTRICT_UNIV")])), @tactics.all_tac])
  let t2095 = @tactics.subgoal_then(@term_syntax.parse_term("((n : Num) => real_integral(real_interval([(-real_of_num(n), real_of_num(n))]), std_normal_density)) == ((n : Num) => real_integral(UNIV, (x : Real) => if IN(x, real_interval([(-real_of_num(n), real_of_num(n))])) { std_normal_density(x) } else { real_of_num(0) }))"), (x2092 : @kernel.Thm) => @tactics.subst1_tac(x2092))
  let t2091 = @simp.asm_rewrite_tac(@list.List([]))
  let t2089 = @simp.rewrite_tac(@list.List([@characteristic_functions.thm("STD_NORMAL_DENSITY_INTEGRABLE")]))
  let t2088 = @tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRABLE_INTEGRAL"))
  let t2087 = @simp.rewrite_tac(@list.List([@characteristic_functions.thm("STD_NORMAL_DENSITY_INTEGRAL")]))
  let t2086 = @tactics.exists_tac(@term_syntax.parse_term("(UNIV : (Real) -> Bool)"))
  let t2090 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@bool.ispec(@term_syntax.parse_term("std_normal_density"), @realanalysis.thm("HAS_REAL_INTEGRAL_UNIQUE"))), t2086), t2087), t2088), t2089), @tactics.all_tac])
  let t2174 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_integral(UNIV, std_normal_density) == real_of_num(1)"), (x2083 : @kernel.Thm) => @tactics.assume_tac(x2083)), t2090), t2091), t2095), t2096), t2100), t2101), t2104), @tactics.ants_tac), t2173)
  thm_store.set("STD_NORMAL_INTEGRAL_INTERVAL_TENDS_1", @tactics.prove(@term_syntax.parse_term("op_minus_minus_minus_gt((n : Num) => real_integral(real_interval([(-real_of_num(n), real_of_num(n))]), std_normal_density), real_of_num(1), sequentially)"), t2174))
}

///|
/// STD_NORMAL_CDF_SEQ_TENDS_1
fn step_61() -> Unit raise {
  let t2215 = @simp.rewrite_tac(@list.List([thm_store.get("STD_NORMAL_INTEGRAL_INTERVAL_TENDS_1"), @realanalysis.thm("REALLIM_CONST")]))
  let t2214 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_ADD"))
  let t2213 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_RMUL"))
  let t2212 = @list.List([@tactics.conv_tac(@calc_rat.real_field), @tactics.all_tac])
  let t2211 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(1) == (real_of_num(1) + real_of_num(1)) * inv(real_of_num(2))"), fn(x2202 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x2202
    @simp.gen_rewrite_tac(fn(x2210 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x2204 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s2205 = @equal.rator_conv(x2204)
        fn(x2206 : @kernel.Term) -> @kernel.Thm raise {
          s2205(x2206)
        }
      })((fn(x2207 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s2208 = @equal.rand_conv(x2207)
        fn(x2209 : @kernel.Term) -> @kernel.Thm raise {
          s2208(x2209)
        }
      })(x2210))
    }, @list.List([th]))
  })
  let t2197 = @term_syntax.parse_term("(n : Num)")
  let t2200 = @tactics.first_x_assum(fn(x2199 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x2194 : @kernel.Thm) => @tactics.mp_tac(x2194))(((x2198 : @kernel.Thm) => @bool.spec(t2197, x2198))(x2199))
  })
  let t2193 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t2201 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), t2193), t2200), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t2192 = @tactics.subgoal_then(@term_syntax.parse_term("((n : Num) => std_normal_cdf(real_of_num(n))) == ((n : Num) => (real_integral(real_interval([(-real_of_num(n), real_of_num(n))]), std_normal_density) + real_of_num(1)) * inv(real_of_num(2)))"), (x2189 : @kernel.Thm) => @tactics.subst1_tac(x2189))
  let t2187 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_NEG_NEG")]))
  let t2186 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("real_of_num((n : Num))"), thm_store.get("STD_NORMAL_CDF_COMPLEMENT")))
  let t2185 = @simp.asm_rewrite_tac(@list.List([]))
  let t2183 = @term_syntax.parse_term("real_of_num((n : Num))")
  let t2184 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("-real_of_num((n : Num))"), t2183]), @characteristic_functions.thm("STD_NORMAL_CDF_INTERVAL")))
  let t2182 = @list.List([@simp.rewrite_tac(@list.List([@real.thm("REAL_NEG_LE0"), @realarith.thm("REAL_POS")])), @tactics.all_tac])
  let t2181 = @tactics.subgoal_then(@term_syntax.parse_term("-real_of_num((n : Num)) <= real_of_num(n)"), (x2178 : @kernel.Thm) => @tactics.assume_tac(x2178))
  let t2188 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)")), t2181), t2182), t2184), t2185), t2186), t2187), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t2216 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, real_integral(real_interval([(-real_of_num(n), real_of_num(n))]), std_normal_density) == real_of_num(2) * std_normal_cdf(real_of_num(n)) - real_of_num(1)"), (x2175 : @kernel.Thm) => @tactics.assume_tac(x2175)), t2188), t2192), t2201), t2211), t2212), t2213), t2214), t2215)
  thm_store.set("STD_NORMAL_CDF_SEQ_TENDS_1", @tactics.prove(@term_syntax.parse_term("op_minus_minus_minus_gt((n : Num) => std_normal_cdf(real_of_num(n)), real_of_num(1), sequentially)"), t2216))
}

///|
/// STD_NORMAL_CDF_LIMIT_POS
fn step_62() -> Unit raise {
  let t2243 = @simp.rewrite_tac(@list.List([@arith.thm("LE_REFL")]))
  let t2239 = @term_syntax.parse_term("(N : Num)")
  let t2242 = @tactics.first_x_assum(fn(x2241 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x2236 : @kernel.Thm) => @tactics.mp_tac(x2236))(((x2240 : @kernel.Thm) => @bool.spec(t2239, x2240))(x2241))
  })
  let t2234 = @term_syntax.parse_term("(x : Real)")
  let t2235 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("real_of_num((N : Num))"), t2234]), @characteristic_functions.thm("STD_NORMAL_CDF_MONO")))
  let t2233 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), @characteristic_functions.thm("STD_NORMAL_CDF_BOUNDS")))
  let t2232 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t2231 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((N : Num))"))
  let t2228 = @term_syntax.parse_term("(N : Num)")
  let t2230 = @tactics.disch_then((x2229 : @kernel.Thm) => @tactics.x_choose_tac(t2228, x2229))
  let t2227 = @simp.asm_rewrite_tac(@list.List([]))
  let t2223 = @term_syntax.parse_term("(e : Real)")
  let t2226 = @tactics.disch_then(fn(x2225 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x2220 : @kernel.Thm) => @tactics.mp_tac(x2220))(((x2224 : @kernel.Thm) => @bool.spec(t2223, x2224))(x2225))
  })
  let t2219 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_SEQUENTIALLY")]))
  let t2218 = @tactics.mp_tac(thm_store.get("STD_NORMAL_CDF_SEQ_TENDS_1"))
  let t2217 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t2244 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_AT_POSINFINITY")])), t2217), @tactics.disch_tac), t2218), t2219), t2226), t2227), t2230), t2231), t2232), @tactics.disch_tac), t2233), t2235), @tactics.ants_tac), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t2242), t2243), @calc_rat.real_arith_tac)
  thm_store.set("STD_NORMAL_CDF_LIMIT_POS", @tactics.prove(@term_syntax.parse_term("op_minus_minus_minus_gt(std_normal_cdf, real_of_num(1), at_posinfinity)"), t2244))
}

///|
/// STD_NORMAL_CDF_LIMIT_NEG
fn step_63() -> Unit raise {
  let t2267 = @term_syntax.parse_term("-(x : Real)")
  let t2270 = @tactics.first_x_assum(fn(x2269 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x2264 : @kernel.Thm) => @tactics.mp_tac(x2264))(((x2268 : @kernel.Thm) => @bool.spec(t2267, x2268))(x2269))
  })
  let t2263 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), @characteristic_functions.thm("STD_NORMAL_CDF_BOUNDS")))
  let t2262 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_NEG_NEG")]))
  let t2261 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("-(x : Real)"), thm_store.get("STD_NORMAL_CDF_COMPLEMENT")))
  let t2260 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t2259 = @tactics.exists_tac(@term_syntax.parse_term("-(b : Real)"))
  let t2256 = @term_syntax.parse_term("(b : Real)")
  let t2258 = @tactics.disch_then((x2257 : @kernel.Thm) => @tactics.x_choose_tac(t2256, x2257))
  let t2255 = @simp.asm_rewrite_tac(@list.List([]))
  let t2251 = @term_syntax.parse_term("(e : Real)")
  let t2254 = @tactics.disch_then(fn(x2253 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x2248 : @kernel.Thm) => @tactics.mp_tac(x2248))(((x2252 : @kernel.Thm) => @bool.spec(t2251, x2252))(x2253))
  })
  let t2247 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_AT_POSINFINITY")]))
  let t2246 = @tactics.mp_tac(thm_store.get("STD_NORMAL_CDF_LIMIT_POS"))
  let t2245 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t2271 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_AT_NEGINFINITY")])), t2245), @tactics.disch_tac), t2246), t2247), t2254), t2255), t2258), t2259), t2260), @tactics.disch_tac), t2261), t2262), @tactics.disch_tac), t2263), t2270), @tactics.ants_tac), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), @calc_rat.asm_real_arith_tac)
  thm_store.set("STD_NORMAL_CDF_LIMIT_NEG", @tactics.prove(@term_syntax.parse_term("op_minus_minus_minus_gt(std_normal_cdf, real_of_num(0), at_neginfinity)"), t2271))
}

///|
/// normal_density
fn step_64() -> Unit raise {
  thm_store.set("normal_density", @pair.new_definition(@term_syntax.parse_term("(normal_density : (Real, Real, Real) -> Real)((mu : Real), (sigma : Real), (x : Real)) == inv(sigma * sqrt(real_of_num(2) * pi)) * exp(-(pow(x - mu, 2) / (real_of_num(2) * pow(sigma, 2))))")))
}

///|
/// normal_cdf
fn step_65() -> Unit raise {
  thm_store.set("normal_cdf", @pair.new_definition(@term_syntax.parse_term("(normal_cdf : (Real, Real, Real) -> Real)((mu : Real), (sigma : Real), (x : Real)) == std_normal_cdf((x - mu) / sigma)")))
}

///|
/// NORMAL_DENSITY_STANDARDIZE
fn step_66() -> Unit raise {
  let t2290 = @simp.asm_simp_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("!((s : Real) == real_of_num(0)) → inv(s) * inv(sqrt(real_of_num(2) * pi)) == inv(s * sqrt(real_of_num(2) * pi))"))]))
  let t2289 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_MUL_ASSOC")]))
  let t2287 = @simp.asm_simp_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("!((s : Real) == real_of_num(0)) → pow((x : Real) - (mu : Real), 2) / pow(s, 2) / real_of_num(2) == pow(x - mu, 2) / (real_of_num(2) * pow(s, 2))"))]))
  let t2288 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_POW_DIV")])), t2287), @tactics.all_tac])
  let t2286 = @tactics.subgoal_then(@term_syntax.parse_term("pow(((x : Real) - (mu : Real)) / (sigma : Real), 2) / real_of_num(2) == pow(x - mu, 2) / (real_of_num(2) * pow(sigma, 2))"), (x2283 : @kernel.Thm) => @tactics.subst1_tac(x2283))
  let t2281 = @simp.asm_rewrite_tac(@list.List([@calc_num.thm("ARITH")]))
  let t2282 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_POW_EQ_0")])), t2281), @tactics.all_tac])
  let t2280 = @tactics.subgoal_then(@term_syntax.parse_term("!(pow((sigma : Real), 2) == real_of_num(0))"), (x2277 : @kernel.Thm) => @tactics.assume_tac(x2277))
  let t2276 = @tactics.subgoal_then(@term_syntax.parse_term("!((sigma : Real) == real_of_num(0))"), (x2273 : @kernel.Thm) => @tactics.assume_tac(x2273))
  let t2272 = @simp.rewrite_tac(@list.List([thm_store.get("normal_density"), @characteristic_functions.thm("std_normal_density")]))
  let t2291 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2272), t2276), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t2280), t2282), t2286), t2288), t2289), @tactics.ap_thm_tac), @tactics.ap_term_tac), t2290)
  thm_store.set("NORMAL_DENSITY_STANDARDIZE", @tactics.prove(@term_syntax.parse_term("∀ mu : Real, ∀ sigma : Real, ∀ x : Real, real_of_num(0) < sigma → normal_density(mu, sigma, x) == inv(sigma) * std_normal_density((x - mu) / sigma)"), t2291))
}

///|
/// NORMAL_DENSITY_STANDARD
fn step_67() -> Unit raise {
  let t2292 = @simp.rewrite_tac(@list.List([@real.thm("REAL_SUB_RZERO"), @realax.thm("REAL_MUL_LID"), @real.thm("REAL_POW_ONE"), @realarith.thm("REAL_MUL_RID")]))
  let t2293 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("normal_density"), @characteristic_functions.thm("std_normal_density")]))), t2292)
  thm_store.set("NORMAL_DENSITY_STANDARD", @tactics.prove(@term_syntax.parse_term("∀ x : Real, normal_density(real_of_num(0), real_of_num(1), x) == std_normal_density(x)"), t2293))
}

///|
/// NORMAL_CDF_STANDARD
fn step_68() -> Unit raise {
  let t2294 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("normal_cdf")]))), @tactics.ap_term_tac), @calc_rat.real_arith_tac)
  thm_store.set("NORMAL_CDF_STANDARD", @tactics.prove(@term_syntax.parse_term("∀ x : Real, normal_cdf(real_of_num(0), real_of_num(1), x) == std_normal_cdf(x)"), t2294))
}

///|
/// NORMAL_DENSITY_POS
fn step_69() -> Unit raise {
  let t2298 = @tactics.match_mp_tac(@real.thm("REAL_LT_INV"))
  let t2297 = @simp.rewrite_tac(@list.List([@characteristic_functions.thm("STD_NORMAL_DENSITY_POS")]))
  let t2296 = @tactics.match_mp_tac(@real.thm("REAL_LT_MUL"))
  let t2295 = @simp.asm_simp_tac(@list.List([thm_store.get("NORMAL_DENSITY_STANDARDIZE")]))
  let t2299 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2295), t2296), t2297), t2298), @calc_rat.asm_real_arith_tac)
  thm_store.set("NORMAL_DENSITY_POS", @tactics.prove(@term_syntax.parse_term("∀ mu : Real, ∀ sigma : Real, ∀ x : Real, real_of_num(0) < sigma → real_of_num(0) < normal_density(mu, sigma, x)"), t2299))
}

///|
/// NORMAL_DENSITY_NONNEG
fn step_70() -> Unit raise {
  let t2301 = @simp.asm_simp_tac(@list.List([thm_store.get("NORMAL_DENSITY_POS")]))
  let t2300 = @tactics.match_mp_tac(@realarith.thm("REAL_LT_IMP_LE"))
  let t2302 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2300), t2301)
  thm_store.set("NORMAL_DENSITY_NONNEG", @tactics.prove(@term_syntax.parse_term("∀ mu : Real, ∀ sigma : Real, ∀ x : Real, real_of_num(0) < sigma → real_of_num(0) <= normal_density(mu, sigma, x)"), t2302))
}

///|
/// NORMAL_DENSITY_SYM
fn step_71() -> Unit raise {
  let t2303 = @simp.rewrite_tac(@list.List([thm_store.get("normal_density")]))
  let t2304 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2303), @tactics.ap_term_tac), @tactics.ap_term_tac), @tactics.ap_term_tac), @calc_rat.real_arith_tac)
  thm_store.set("NORMAL_DENSITY_SYM", @tactics.prove(@term_syntax.parse_term("∀ mu : Real, ∀ sigma : Real, ∀ x : Real, normal_density(mu, sigma, mu + x) == normal_density(mu, sigma, mu - x)"), t2304))
}

///|
/// NORMAL_CDF_BOUNDS
fn step_72() -> Unit raise {
  let t2306 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("((x : Real) - (mu : Real)) / (sigma : Real)"), @characteristic_functions.thm("STD_NORMAL_CDF_BOUNDS")))
  let t2305 = @simp.rewrite_tac(@list.List([thm_store.get("normal_cdf")]))
  let t2307 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2305), t2306), @calc_rat.real_arith_tac)
  thm_store.set("NORMAL_CDF_BOUNDS", @tactics.prove(@term_syntax.parse_term("∀ mu : Real, ∀ sigma : Real, ∀ x : Real, real_of_num(0) < sigma → real_of_num(0) <= normal_cdf(mu, sigma, x) && normal_cdf(mu, sigma, x) <= real_of_num(1)"), t2307))
}

///|
/// NORMAL_CDF_MONO
fn step_73() -> Unit raise {
  let t2310 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_DIV2_EQ")]))
  let t2309 = @tactics.match_mp_tac(@characteristic_functions.thm("STD_NORMAL_CDF_MONO"))
  let t2308 = @simp.rewrite_tac(@list.List([thm_store.get("normal_cdf")]))
  let t2311 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2308), t2309), t2310), @calc_rat.asm_real_arith_tac)
  thm_store.set("NORMAL_CDF_MONO", @tactics.prove(@term_syntax.parse_term("∀ mu : Real, ∀ sigma : Real, ∀ x : Real, ∀ y : Real, real_of_num(0) < sigma && x <= y → normal_cdf(mu, sigma, x) <= normal_cdf(mu, sigma, y)"), t2311))
}

///|
/// NORMAL_CDF_CONTINUOUS
fn step_74() -> Unit raise {
  let t2321 = @simp.rewrite_tac(@list.List([@characteristic_functions.thm("STD_NORMAL_CDF_CONTINUOUS")]))
  let t2320 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_CONST"), @realanalysis.thm("REAL_CONTINUOUS_AT_ID")]))
  let t2319 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_SUB"))
  let t2318 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_RMUL"))
  let t2322 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.thm("real_div")])), t2318), t2319), t2320), t2321])
  let t2317 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ATREAL_COMPOSE"))
  let t2316 = @list.List([@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("o_THM"), thm_store.get("normal_cdf")])), @tactics.all_tac])
  let t2315 = @tactics.subgoal_then(@term_syntax.parse_term("normal_cdf((mu : Real), (sigma : Real)) == o(std_normal_cdf, (t : Real) => (t - mu) / sigma)"), (x2312 : @kernel.Thm) => @tactics.subst1_tac(x2312))
  let t2323 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2315), t2316), t2317), @tactics.conj_tac), t2322)
  thm_store.set("NORMAL_CDF_CONTINUOUS", @tactics.prove(@term_syntax.parse_term("∀ mu : Real, ∀ sigma : Real, ∀ x : Real, real_of_num(0) < sigma → real_continuous(normal_cdf(mu, sigma), atreal(x))"), t2323))
}

///|
/// NORMAL_CDF_COMPLEMENT
fn step_75() -> Unit raise {
  let t2342 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("real_div")), thm_store.get("STD_NORMAL_CDF_COMPLEMENT")]))
  let t2341 = @list.List([@calc_rat.real_arith_tac, @simp.rewrite_tac(@list.List([]))])
  let t2343 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(mu : Real) + (x : Real) - mu == x"), (x2338 : @kernel.Thm) => @tactics.subst1_tac(x2338)), t2341), t2342])
  let t2337 = @tactics.subgoal_then(@term_syntax.parse_term("((mu : Real) + (x : Real) - mu) * inv((sigma : Real)) == x * inv(sigma)"), (x2334 : @kernel.Thm) => @tactics.subst1_tac(x2334))
  let t2332 = @list.List([@calc_rat.real_arith_tac, @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LNEG")]))])
  let t2333 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(mu : Real) - (x : Real) - mu == -x"), (x2329 : @kernel.Thm) => @tactics.subst1_tac(x2329)), t2332), @tactics.all_tac])
  let t2328 = @tactics.subgoal_then(@term_syntax.parse_term("((mu : Real) - (x : Real) - mu) * inv((sigma : Real)) == -(x * inv(sigma))"), (x2325 : @kernel.Thm) => @tactics.subst1_tac(x2325))
  let t2324 = @simp.rewrite_tac(@list.List([thm_store.get("normal_cdf"), @realax.thm("real_div")]))
  let t2344 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2324), t2328), t2333), t2337), t2343)
  thm_store.set("NORMAL_CDF_COMPLEMENT", @tactics.prove(@term_syntax.parse_term("∀ mu : Real, ∀ sigma : Real, ∀ x : Real, real_of_num(0) < sigma → normal_cdf(mu, sigma, mu - x) + normal_cdf(mu, sigma, mu + x) == real_of_num(1)"), t2344))
}

///|
/// NORMAL_CDF_MEAN
fn step_76() -> Unit raise {
  let t2350 = @simp.rewrite_tac(@list.List([thm_store.get("STD_NORMAL_CDF_ZERO")]))
  let t2351 = @list.List([@simp.rewrite_tac(@list.List([@realax.thm("real_div"), @real.thm("REAL_SUB_REFL"), @calc_int.thm("REAL_MUL_LZERO")])), t2350])
  let t2349 = @tactics.subgoal_then(@term_syntax.parse_term("((mu : Real) - mu) / (sigma : Real) == real_of_num(0)"), (x2346 : @kernel.Thm) => @tactics.subst1_tac(x2346))
  let t2345 = @simp.rewrite_tac(@list.List([thm_store.get("normal_cdf")]))
  let t2352 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2345), t2349), t2351)
  thm_store.set("NORMAL_CDF_MEAN", @tactics.prove(@term_syntax.parse_term("∀ mu : Real, ∀ sigma : Real, real_of_num(0) < sigma → normal_cdf(mu, sigma, mu) == real_of_num(1) / real_of_num(2)"), t2352))
}

///|
/// NORMAL_CDF_LIMIT_POS
fn step_77() -> Unit raise {
  let t2385 = @simp.rewrite_tac(@list.List([]))
  let t2384 = @simp.rewrite_tac(@list.List([@realax.thm("real_ge")]))
  let t2383 = @tactics.undisch_tac(@term_syntax.parse_term("(y : Real) >= (mu : Real) + (sigma : Real) * (b : Real)"))
  let t2382 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_RDIV_EQ")]))
  let t2386 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.thm("real_ge")])), t2382), t2383), t2384), @calc_rat.real_arith_tac), t2385])
  let t2378 = @term_syntax.parse_term("((y : Real) - (mu : Real)) / (sigma : Real)")
  let t2381 = @tactics.first_x_assum(fn(x2380 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x2375 : @kernel.Thm) => @tactics.mp_tac(x2375))(((x2379 : @kernel.Thm) => @bool.spec(t2378, x2379))(x2380))
  })
  let t2374 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Real)"))
  let t2373 = @tactics.exists_tac(@term_syntax.parse_term("(mu : Real) + (sigma : Real) * (b : Real)"))
  let t2370 = @term_syntax.parse_term("(b : Real)")
  let t2372 = @tactics.disch_then((x2371 : @kernel.Thm) => @tactics.x_choose_tac(t2370, x2371))
  let t2369 = @simp.asm_rewrite_tac(@list.List([]))
  let t2365 = @term_syntax.parse_term("(e : Real)")
  let t2368 = @tactics.disch_then(fn(x2367 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x2362 : @kernel.Thm) => @tactics.mp_tac(x2362))(((x2366 : @kernel.Thm) => @bool.spec(t2365, x2366))(x2367))
  })
  let t2361 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_AT_POSINFINITY")]))
  let t2360 = @tactics.mp_tac(thm_store.get("STD_NORMAL_CDF_LIMIT_POS"))
  let t2359 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t2358 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_AT_POSINFINITY")]))
  let t2357 = @list.List([@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), thm_store.get("normal_cdf")])), @tactics.all_tac])
  let t2356 = @tactics.subgoal_then(@term_syntax.parse_term("normal_cdf((mu : Real), (sigma : Real)) == ((x : Real) => std_normal_cdf((x - mu) / sigma))"), (x2353 : @kernel.Thm) => @tactics.subst1_tac(x2353))
  let t2387 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2356), t2357), t2358), t2359), @tactics.disch_tac), t2360), t2361), t2368), t2369), t2372), t2373), t2374), @tactics.disch_tac), t2381), @tactics.ants_tac), t2386)
  thm_store.set("NORMAL_CDF_LIMIT_POS", @tactics.prove(@term_syntax.parse_term("∀ mu : Real, ∀ sigma : Real, real_of_num(0) < sigma → op_minus_minus_minus_gt(normal_cdf(mu, sigma), real_of_num(1), at_posinfinity)"), t2387))
}

///|
/// NORMAL_CDF_LIMIT_NEG
fn step_78() -> Unit raise {
  let t2418 = @simp.rewrite_tac(@list.List([]))
  let t2417 = @tactics.undisch_tac(@term_syntax.parse_term("(y : Real) <= (mu : Real) + (sigma : Real) * (b : Real)"))
  let t2419 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_LDIV_EQ")])), t2417), @calc_rat.real_arith_tac), t2418])
  let t2413 = @term_syntax.parse_term("((y : Real) - (mu : Real)) / (sigma : Real)")
  let t2416 = @tactics.first_x_assum(fn(x2415 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x2410 : @kernel.Thm) => @tactics.mp_tac(x2410))(((x2414 : @kernel.Thm) => @bool.spec(t2413, x2414))(x2415))
  })
  let t2409 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Real)"))
  let t2408 = @tactics.exists_tac(@term_syntax.parse_term("(mu : Real) + (sigma : Real) * (b : Real)"))
  let t2405 = @term_syntax.parse_term("(b : Real)")
  let t2407 = @tactics.disch_then((x2406 : @kernel.Thm) => @tactics.x_choose_tac(t2405, x2406))
  let t2404 = @simp.asm_rewrite_tac(@list.List([]))
  let t2400 = @term_syntax.parse_term("(e : Real)")
  let t2403 = @tactics.disch_then(fn(x2402 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x2397 : @kernel.Thm) => @tactics.mp_tac(x2397))(((x2401 : @kernel.Thm) => @bool.spec(t2400, x2401))(x2402))
  })
  let t2396 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_AT_NEGINFINITY")]))
  let t2395 = @tactics.mp_tac(thm_store.get("STD_NORMAL_CDF_LIMIT_NEG"))
  let t2394 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t2393 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_AT_NEGINFINITY")]))
  let t2392 = @list.List([@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), thm_store.get("normal_cdf")])), @tactics.all_tac])
  let t2391 = @tactics.subgoal_then(@term_syntax.parse_term("normal_cdf((mu : Real), (sigma : Real)) == ((x : Real) => std_normal_cdf((x - mu) / sigma))"), (x2388 : @kernel.Thm) => @tactics.subst1_tac(x2388))
  let t2420 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2391), t2392), t2393), t2394), @tactics.disch_tac), t2395), t2396), t2403), t2404), t2407), t2408), t2409), @tactics.disch_tac), t2416), @tactics.ants_tac), t2419)
  thm_store.set("NORMAL_CDF_LIMIT_NEG", @tactics.prove(@term_syntax.parse_term("∀ mu : Real, ∀ sigma : Real, real_of_num(0) < sigma → op_minus_minus_minus_gt(normal_cdf(mu, sigma), real_of_num(0), at_neginfinity)"), t2420))
}

///|
/// HAS_REAL_INTEGRAL_AFFINITY_UNIV
fn step_79() -> Unit raise {
  let t2445 = @simp.rewrite_tac(@list.List([@realanalysis.thm("has_real_integral"), @vectors.thm("IMAGE_LIFT_UNIV")]))
  let t2444 = @tactics.undisch_tac(@term_syntax.parse_term("has_real_integral((f : (Real) -> Real), (i : Real), UNIV)"))
  let t2443 = @tactics.disch_then(@tactics.match_mp_tac)
  let t2442 = @simp.asm_rewrite_tac(@list.List([@cart.thm("DIMINDEX_1"), @real.thm("REAL_POW_1")]))
  let t2437 = @term_syntax.parse_term("lift((c : Real))")
  let t2438 = @term_syntax.parse_term("(m : Real)")
  let t2439 = @term_syntax.parse_term("(UNIV : (Cart[Real, Unit]) -> Bool)")
  let t2440 = @term_syntax.parse_term("lift((i : Real))")
  let t2441 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("o(lift, o((f : (Real) -> Real), drop))"), t2440, t2439, t2438, t2437]), @integration.thm("HAS_INTEGRAL_AFFINITY")))
  let t2435 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_MUL_LINV")]))
  let t2434 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_ADD_LDISTRIB"), @vectors.thm("VECTOR_MUL_ASSOC"), @vectors.thm("VECTOR_MUL_RNEG")]))
  let t2433 = @tactics.exists_tac(@term_syntax.parse_term("op_pct((m : Real), (y : Cart[Real, Unit])) + lift((c : Real))"))
  let t2432 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, Unit])"))
  let t2436 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_UNIV"), @sets.thm("IN_IMAGE")])), t2432), t2433), t2434), t2435), @vectors.vector_arith_tac), @tactics.all_tac])
  let t2431 = @tactics.subgoal_then(@term_syntax.parse_term("UNIV == IMAGE((x : Cart[Real, Unit]) => op_pct(inv((m : Real)), x) + -op_pct(inv(m), lift((c : Real))), UNIV)"), (x2428 : @kernel.Thm) => @tactics.subst1_tac(x2428))
  let t2427 = @list.List([@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("o_THM"), @vectors.thm("DROP_ADD"), @vectors.thm("DROP_CMUL"), @vectors.thm("LIFT_DROP")])), @tactics.all_tac])
  let t2426 = @tactics.subgoal_then(@term_syntax.parse_term("o(lift, o((x : Real) => (f : (Real) -> Real)((m : Real) * x + (c : Real)), drop)) == ((x : Cart[Real, Unit]) => o(lift, o(f, drop), op_pct(m, x) + lift(c)))"), (x2423 : @kernel.Thm) => @tactics.subst1_tac(x2423))
  let t2422 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_CMUL"), @cart.thm("DIMINDEX_1"), @real.thm("REAL_POW_1")]))
  let t2421 = @simp.rewrite_tac(@list.List([@realanalysis.thm("has_real_integral"), @vectors.thm("IMAGE_LIFT_UNIV")]))
  let t2446 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2421), t2422), t2426), t2427), t2431), t2436), t2441), t2442), t2443), t2444), t2445)
  thm_store.set("HAS_REAL_INTEGRAL_AFFINITY_UNIV", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ i : Real, ∀ m : Real, ∀ c : Real, has_real_integral(f, i, UNIV) && !(m == real_of_num(0)) → has_real_integral((x : Real) => f(m * x + c), inv(abs(m)) * i, UNIV)"), t2446))
}

///|
/// NORMAL_DENSITY_INTEGRAL
fn step_80() -> Unit raise {
  let t2480 = @tactics.subgoal_then(@term_syntax.parse_term("abs((sigma : Real)) == sigma"), fn(x2478 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x2478
    @simp.rewrite_tac(@list.List([th]))
  })
  let t2477 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_ABS_REFL"), @realarith.thm("REAL_LT_IMP_LE"), @real.thm("REAL_INV_INV")]))
  let t2476 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_MUL_RID"), @real.thm("REAL_ABS_INV")]))
  let t2475 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_INV_EQ_0"), @characteristic_functions.thm("STD_NORMAL_DENSITY_INTEGRAL")]))
  let t2471 = @term_syntax.parse_term("-((mu : Real) / (sigma : Real))")
  let t2472 = @term_syntax.parse_term("inv((sigma : Real))")
  let t2473 = @term_syntax.parse_term("real_of_num(1)")
  let t2474 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("std_normal_density"), t2473, t2472, t2471]), thm_store.get("HAS_REAL_INTEGRAL_AFFINITY_UNIV")))
  let t2470 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_LMUL"))
  let t2469 = @list.List([@simp.asm_simp_tac(@list.List([@realax.thm("REAL_MUL_LINV")])), @tactics.all_tac])
  let t2468 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(1) == inv((sigma : Real)) * sigma"), (x2465 : @kernel.Thm) => @tactics.subst1_tac(x2465))
  let t2463 = @tactics.conv_tac(@calc_rat.real_field)
  let t2462 = @tactics.undisch_tac(@term_syntax.parse_term("!((sigma : Real) == real_of_num(0))"))
  let t2461 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t2464 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), t2461), @tactics.ap_term_tac), @tactics.ap_term_tac), t2462), t2463), @tactics.all_tac])
  let t2460 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Real) => inv((sigma : Real)) * std_normal_density((x - (mu : Real)) / sigma)) == ((x : Real) => inv(sigma) * std_normal_density(inv(sigma) * x + -(mu / sigma)))"), (x2457 : @kernel.Thm) => @tactics.subst1_tac(x2457))
  let t2455 = @simp.asm_simp_tac(@list.List([thm_store.get("NORMAL_DENSITY_STANDARDIZE")]))
  let t2456 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @tactics.gen_tac), t2455), @tactics.all_tac])
  let t2454 = @tactics.subgoal_then(@term_syntax.parse_term("normal_density((mu : Real), (sigma : Real)) == ((x : Real) => inv(sigma) * std_normal_density((x - mu) / sigma))"), (x2451 : @kernel.Thm) => @tactics.subst1_tac(x2451))
  let t2450 = @tactics.subgoal_then(@term_syntax.parse_term("!((sigma : Real) == real_of_num(0))"), (x2447 : @kernel.Thm) => @tactics.assume_tac(x2447))
  let t2481 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2450), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t2454), t2456), t2460), t2464), t2468), t2469), t2470), t2474), t2475), t2476), t2477), t2480), @calc_rat.asm_real_arith_tac)
  thm_store.set("NORMAL_DENSITY_INTEGRAL", @tactics.prove(@term_syntax.parse_term("∀ mu : Real, ∀ sigma : Real, real_of_num(0) < sigma → has_real_integral(normal_density(mu, sigma), real_of_num(1), UNIV)"), t2481))
}

///|
/// NORMAL_DENSITY_INTEGRABLE
fn step_81() -> Unit raise {
  let t2484 = @simp.asm_simp_tac(@list.List([thm_store.get("NORMAL_DENSITY_INTEGRAL")]))
  let t2483 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t2482 = @simp.rewrite_tac(@list.List([@realanalysis.thm("real_integrable_on")]))
  let t2485 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2482), t2483), t2484)
  thm_store.set("NORMAL_DENSITY_INTEGRABLE", @tactics.prove(@term_syntax.parse_term("∀ mu : Real, ∀ sigma : Real, real_of_num(0) < sigma → real_integrable_on(normal_density(mu, sigma), UNIV)"), t2485))
}

///|
/// NORMAL_MEAN_HELPER
fn step_82() -> Unit raise {
  let t2495 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t2494 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Real) => (mu : Real) * std_normal_density(x) + (sigma : Real) * (x * std_normal_density(x))) == ((t : Real) => (mu + sigma * t) * std_normal_density(t))"), fn(x2492 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_1 = x2492
    @simp.rewrite_tac(@list.List([@equal.gsym(th_1)]))
  })
  let t2491 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_MUL_RID"), @calc_int.thm("REAL_MUL_RZERO"), @calc_int.thm("REAL_ADD_RID")]))
  let t2489 = @simp.rewrite_tac(@list.List([@characteristic_functions.thm("STD_NORMAL_DENSITY_INTEGRAL"), @characteristic_functions.thm("STD_NORMAL_MEAN_ZERO")]))
  let t2490 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_LMUL"))), t2489), @tactics.all_tac])
  let t2488 = @tactics.subgoal_then(@term_syntax.parse_term("has_real_integral((t : Real) => (mu : Real) * std_normal_density(t), mu * real_of_num(1), UNIV) && has_real_integral((t : Real) => (sigma : Real) * (t * std_normal_density(t)), sigma * real_of_num(0), UNIV)"), fn(x2486 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x2486
    @tactics.mp_tac(@drule.match_mp(@realanalysis.thm("HAS_REAL_INTEGRAL_ADD"))(th))
  })
  let t2496 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2488), t2490), t2491), t2494), t2495), @tactics.gen_tac), @calc_rat.real_arith_tac)
  thm_store.set("NORMAL_MEAN_HELPER", @tactics.prove(@term_syntax.parse_term("∀ mu : Real, ∀ sigma : Real, real_of_num(0) < sigma → has_real_integral((t : Real) => (mu + sigma * t) * std_normal_density(t), mu, UNIV)"), t2496))
}

///|
/// NORMAL_MEAN
fn step_83() -> Unit raise {
  let t2547 = @tactics.conv_tac(@calc_rat.real_field)
  let t2546 = @tactics.undisch_tac(@term_syntax.parse_term("!((sigma : Real) == real_of_num(0))"))
  let t2548 = @tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("inv((sigma : Real)) * (sigma * (mu : Real)) == mu"), fn(x2544 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_5 = x2544
    @simp.rewrite_tac(@list.List([th_5]))
  }), t2546), t2547)
  let t2543 = @list.List([@calc_rat.asm_real_arith_tac, @simp.asm_simp_tac(@list.List([@real.thm("REAL_INV_INV"), @realax.thm("REAL_MUL_LID")]))])
  let t2542 = @tactics.subgoal_then(@term_syntax.parse_term("abs((sigma : Real)) == sigma"), fn(x2540 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_4 = x2540
    @simp.rewrite_tac(@list.List([th_4]))
  })
  let t2539 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_INV")]))
  let t2538 = @tactics.subgoal_then(@term_syntax.parse_term("inv(abs(inv((sigma : Real)))) * (mu : Real) == sigma * mu"), fn(x2536 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_3 = x2536
    @simp.rewrite_tac(@list.List([th_3]))
  })
  let t2534 = @tactics.conv_tac(@calc_rat.real_field)
  let t2533 = @tactics.undisch_tac(@term_syntax.parse_term("!((sigma : Real) == real_of_num(0))"))
  let t2535 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)")), t2533), t2534), @tactics.all_tac])
  let t2532 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, inv((sigma : Real)) * x + -((mu : Real) / sigma) == (x - mu) / sigma"), fn(x2530 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_2 = x2530
    @simp.rewrite_tac(@list.List([th_2]))
  })
  let t2528 = @tactics.conv_tac(@calc_rat.real_field)
  let t2527 = @tactics.undisch_tac(@term_syntax.parse_term("!((sigma : Real) == real_of_num(0))"))
  let t2529 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)")), t2527), t2528), @tactics.all_tac])
  let t2526 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, (mu : Real) + (sigma : Real) * (inv(sigma) * x + -(mu / sigma)) == x"), fn(x2524 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_1 = x2524
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t2523 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_INV_EQ_0")]))
  let t2519 = @term_syntax.parse_term("-((mu : Real) / (sigma : Real))")
  let t2520 = @term_syntax.parse_term("inv((sigma : Real))")
  let t2521 = @term_syntax.parse_term("(mu : Real)")
  let t2522 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(t : Real) => ((mu : Real) + (sigma : Real) * t) * std_normal_density(t)"), t2521, t2520, t2519]), thm_store.get("HAS_REAL_INTEGRAL_AFFINITY_UNIV")))
  let t2518 = @simp.asm_rewrite_tac(@list.List([]))
  let t2517 = @term_syntax.parse_term("(sigma : Real)")
  let t2549 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(mu : Real)"), t2517]), thm_store.get("NORMAL_MEAN_HELPER"))), t2518), @tactics.disch_tac), t2522), t2523), t2526), t2529), t2532), t2535), t2538), t2539), t2542), t2543), t2548])
  let t2516 = @tactics.subgoal_then(@term_syntax.parse_term("has_real_integral((x : Real) => x * std_normal_density((x - (mu : Real)) / (sigma : Real)), sigma * mu, UNIV)"), fn(x2513 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x2513
    let t2515 = @drule.match_mp(@realanalysis.thm("HAS_REAL_INTEGRAL_LMUL"))(th)
    @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("inv((sigma : Real))"), t2515))
  })
  let t2511 = @simp.asm_simp_tac(@list.List([thm_store.get("NORMAL_DENSITY_STANDARDIZE")]))
  let t2510 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t2512 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), t2510), t2511), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t2509 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Real) => x * normal_density((mu : Real), (sigma : Real), x)) == ((x : Real) => inv(sigma) * (x * std_normal_density((x - mu) / sigma)))"), (x2506 : @kernel.Thm) => @tactics.subst1_tac(x2506))
  let t2505 = @list.List([@simp.asm_simp_tac(@list.List([@real.thm("REAL_INV_EQ_0")])), @tactics.all_tac])
  let t2504 = @tactics.subgoal_then(@term_syntax.parse_term("!(inv((sigma : Real)) == real_of_num(0))"), (x2501 : @kernel.Thm) => @tactics.assume_tac(x2501))
  let t2500 = @tactics.subgoal_then(@term_syntax.parse_term("!((sigma : Real) == real_of_num(0))"), (x2497 : @kernel.Thm) => @tactics.assume_tac(x2497))
  let t2550 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2500), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t2504), t2505), t2509), t2512), t2516), t2549)
  thm_store.set("NORMAL_MEAN", @tactics.prove(@term_syntax.parse_term("∀ mu : Real, ∀ sigma : Real, real_of_num(0) < sigma → has_real_integral((x : Real) => x * normal_density(mu, sigma, x), mu, UNIV)"), t2550))
}

///|
/// NORMAL_MEAN_INTEGRAL
fn step_84() -> Unit raise {
  let t2552 = @simp.asm_simp_tac(@list.List([thm_store.get("NORMAL_MEAN")]))
  let t2551 = @tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRAL_UNIQUE"))
  let t2553 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2551), t2552)
  thm_store.set("NORMAL_MEAN_INTEGRAL", @tactics.prove(@term_syntax.parse_term("∀ mu : Real, ∀ sigma : Real, real_of_num(0) < sigma → real_integral(UNIV, (x : Real) => x * normal_density(mu, sigma, x)) == mu"), t2553))
}

///|
/// NORMAL_VARIANCE
fn step_85() -> Unit raise {
  let t2610 = @list.List([@calc_rat.asm_real_arith_tac, @simp.asm_simp_tac(@list.List([@real.thm("REAL_INV_INV")]))])
  let t2609 = @tactics.subgoal_then(@term_syntax.parse_term("abs((sigma : Real)) == sigma"), fn(x2607 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_2 = x2607
    @simp.rewrite_tac(@list.List([th_2]))
  })
  let t2606 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_MUL_RID"), @real.thm("REAL_ABS_INV")]))
  let t2605 = @tactics.subgoal_then(@term_syntax.parse_term("inv(abs(inv((sigma : Real)))) * real_of_num(1) == sigma"), fn(x2603 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_1 = x2603
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t2601 = @tactics.conv_tac(@calc_rat.real_field)
  let t2600 = @tactics.undisch_tac(@term_syntax.parse_term("!((sigma : Real) == real_of_num(0))"))
  let t2602 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)")), t2600), t2601), @tactics.all_tac])
  let t2599 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, inv((sigma : Real)) * x + -((mu : Real) / sigma) == (x - mu) / sigma"), fn(x2597 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x2597
    @simp.rewrite_tac(@list.List([th]))
  })
  let t2596 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_INV_EQ_0"), @characteristic_functions.thm("STD_NORMAL_SECOND_MOMENT")]))
  let t2592 = @term_syntax.parse_term("-((mu : Real) / (sigma : Real))")
  let t2593 = @term_syntax.parse_term("inv((sigma : Real))")
  let t2594 = @term_syntax.parse_term("real_of_num(1)")
  let t2595 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(t : Real) => pow(t, 2) * std_normal_density(t)"), t2594, t2593, t2592]), thm_store.get("HAS_REAL_INTEGRAL_AFFINITY_UNIV")))
  let t2591 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_LMUL"))
  let t2590 = @list.List([@simp.asm_simp_tac(@list.List([@realax.thm("REAL_MUL_LINV")])), @tactics.all_tac])
  let t2589 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(1) == inv((sigma : Real)) * sigma"), (x2586 : @kernel.Thm) => @tactics.subst1_tac(x2586))
  let t2585 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @tactics.gen_tac), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t2584 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Real) => pow((x - (mu : Real)) / (sigma : Real), 2) * (inv(sigma) * std_normal_density((x - mu) / sigma))) == ((x : Real) => inv(sigma) * (pow((x - mu) / sigma, 2) * std_normal_density((x - mu) / sigma)))"), (x2581 : @kernel.Thm) => @tactics.subst1_tac(x2581))
  let t2580 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_LMUL"))
  let t2579 = @simp.gen_rewrite_tac(fn(x2578 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x2572 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s2573 = @equal.rator_conv(x2572)
      fn(x2574 : @kernel.Term) -> @kernel.Thm raise {
        s2573(x2574)
      }
    })((fn(x2575 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s2576 = @equal.rand_conv(x2575)
      fn(x2577 : @kernel.Term) -> @kernel.Thm raise {
        s2576(x2577)
      }
    })(x2578))
  }, @list.List([@equal.gsym(@realarith.thm("REAL_MUL_RID"))]))
  let t2570 = @tactics.conv_tac(@calc_rat.real_field)
  let t2569 = @tactics.undisch_tac(@term_syntax.parse_term("!((sigma : Real) == real_of_num(0))"))
  let t2568 = @simp.asm_simp_tac(@list.List([thm_store.get("NORMAL_DENSITY_STANDARDIZE"), @real.thm("REAL_POW_DIV")]))
  let t2567 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t2571 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), t2567), t2568), t2569), t2570), @tactics.all_tac])
  let t2566 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Real) => pow(x - (mu : Real), 2) * normal_density(mu, (sigma : Real), x)) == ((x : Real) => pow(sigma, 2) * (pow((x - mu) / sigma, 2) * (inv(sigma) * std_normal_density((x - mu) / sigma))))"), (x2563 : @kernel.Thm) => @tactics.subst1_tac(x2563))
  let t2562 = @list.List([@simp.asm_simp_tac(@list.List([@real.thm("REAL_INV_EQ_0")])), @tactics.all_tac])
  let t2561 = @tactics.subgoal_then(@term_syntax.parse_term("!(inv((sigma : Real)) == real_of_num(0))"), (x2558 : @kernel.Thm) => @tactics.assume_tac(x2558))
  let t2557 = @tactics.subgoal_then(@term_syntax.parse_term("!((sigma : Real) == real_of_num(0))"), (x2554 : @kernel.Thm) => @tactics.assume_tac(x2554))
  let t2611 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2557), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t2561), t2562), t2566), t2571), t2579), t2580), t2584), t2585), t2589), t2590), t2591), t2595), t2596), t2599), t2602), t2605), t2606), t2609), t2610)
  thm_store.set("NORMAL_VARIANCE", @tactics.prove(@term_syntax.parse_term("∀ mu : Real, ∀ sigma : Real, real_of_num(0) < sigma → has_real_integral((x : Real) => pow(x - mu, 2) * normal_density(mu, sigma, x), pow(sigma, 2), UNIV)"), t2611))
}

///|
/// NORMAL_VARIANCE_INTEGRAL
fn step_86() -> Unit raise {
  let t2613 = @simp.asm_simp_tac(@list.List([thm_store.get("NORMAL_VARIANCE")]))
  let t2612 = @tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRAL_UNIQUE"))
  let t2614 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2612), t2613)
  thm_store.set("NORMAL_VARIANCE_INTEGRAL", @tactics.prove(@term_syntax.parse_term("∀ mu : Real, ∀ sigma : Real, real_of_num(0) < sigma → real_integral(UNIV, (x : Real) => pow(x - mu, 2) * normal_density(mu, sigma, x)) == pow(sigma, 2)"), t2614))
}

///|
/// exponential_density
fn step_87() -> Unit raise {
  thm_store.set("exponential_density", @pair.new_definition(@term_syntax.parse_term("(exponential_density : (Real, Real) -> Real)((l : Real), (x : Real)) == (if real_of_num(0) <= x { l * exp(-l * x) } else { real_of_num(0) })")))
}

///|
/// EXPONENTIAL_DENSITY_NONNEG
fn step_88() -> Unit raise {
  let t2618 = @simp.rewrite_tac(@list.List([@transcendentals.thm("REAL_EXP_POS_LE")]))
  let t2617 = @tactics.match_mp_tac(@realax.thm("REAL_LE_MUL"))
  let t2616 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_LE_REFL")]))
  let t2615 = @simp.rewrite_tac(@list.List([thm_store.get("exponential_density")]))
  let t2619 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2615), @class.cond_cases_tac), t2616), t2617), t2618), @calc_rat.asm_real_arith_tac)
  thm_store.set("EXPONENTIAL_DENSITY_NONNEG", @tactics.prove(@term_syntax.parse_term("∀ l : Real, ∀ x : Real, real_of_num(0) < l → real_of_num(0) <= exponential_density(l, x)"), t2619))
}

///|
/// EXPONENTIAL_DENSITY_POS
fn step_89() -> Unit raise {
  let t2625 = @simp.asm_rewrite_tac(@list.List([@transcendentals.thm("REAL_EXP_POS_LT")]))
  let t2624 = @tactics.match_mp_tac(@real.thm("REAL_LT_MUL"))
  let t2623 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"), fn(x2621 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x2621
    @simp.rewrite_tac(@list.List([th]))
  })
  let t2620 = @simp.rewrite_tac(@list.List([thm_store.get("exponential_density")]))
  let t2626 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2620), t2623), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t2624), t2625)
  thm_store.set("EXPONENTIAL_DENSITY_POS", @tactics.prove(@term_syntax.parse_term("∀ l : Real, ∀ x : Real, real_of_num(0) < l && real_of_num(0) < x → real_of_num(0) < exponential_density(l, x)"), t2626))
}

///|
/// EXPONENTIAL_DENSITY_ZERO
fn step_90() -> Unit raise {
  let t2627 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_RZERO"), @calc_int.thm("REAL_NEG_0"), @transcendentals.thm("REAL_EXP_0"), @realarith.thm("REAL_MUL_RID")]))
  let t2628 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("exponential_density"), @realax.thm("REAL_LE_REFL")]))), t2627)
  thm_store.set("EXPONENTIAL_DENSITY_ZERO", @tactics.prove(@term_syntax.parse_term("∀ l : Real, exponential_density(l, real_of_num(0)) == l"), t2628))
}

///|
/// EXPONENTIAL_HAS_REAL_DERIVATIVE
fn step_91() -> Unit raise {
  let t2629 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @realanalysis.real_diff_tac), @calc_rat.real_arith_tac)
  thm_store.set("EXPONENTIAL_HAS_REAL_DERIVATIVE", @tactics.prove(@term_syntax.parse_term("∀ l : Real, ∀ x : Real, has_real_derivative((x : Real) => -exp(-l * x), l * exp(-l * x), atreal(x))"), t2629))
}

///|
/// EXPONENTIAL_HAS_REAL_DERIVATIVE_WITHIN
fn step_92() -> Unit raise {
  let t2631 = @simp.rewrite_tac(@list.List([thm_store.get("EXPONENTIAL_HAS_REAL_DERIVATIVE")]))
  let t2630 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_DERIVATIVE_ATREAL_WITHIN"))
  let t2632 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2630), t2631)
  thm_store.set("EXPONENTIAL_HAS_REAL_DERIVATIVE_WITHIN", @tactics.prove(@term_syntax.parse_term("∀ l : Real, ∀ x : Real, ∀ s : (Real) -> Bool, has_real_derivative((x : Real) => -exp(-l * x), l * exp(-l * x), within(atreal(x), s))"), t2632))
}

///|
/// EXPONENTIAL_INTEGRAL_INTERVAL
fn step_93() -> Unit raise {
  let t2639 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("-exp(-(l : Real) * (a : Real)) - -real_of_num(1) == real_of_num(1) - exp(-l * a)"))]))
  let t2640 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_RZERO"), @calc_int.thm("REAL_NEG_0"), @transcendentals.thm("REAL_EXP_0")])), t2639)
  let t2638 = @simp.rewrite_tac(@list.List([thm_store.get("EXPONENTIAL_HAS_REAL_DERIVATIVE_WITHIN")]))
  let t2641 = @list.List([@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2638), t2640])
  let t2637 = @simp.asm_rewrite_tac(@list.List([]))
  let t2633 = @term_syntax.parse_term("(a : Real)")
  let t2634 = @term_syntax.parse_term("real_of_num(0)")
  let t2635 = @term_syntax.parse_term("(x : Real) => (l : Real) * exp(-l * x)")
  let t2636 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Real) => -exp(-(l : Real) * x)"), t2635, t2634, t2633]), @realanalysis.thm("REAL_FUNDAMENTAL_THEOREM_OF_CALCULUS")))
  let t2642 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2636), t2637), @tactics.ants_tac), t2641)
  thm_store.set("EXPONENTIAL_INTEGRAL_INTERVAL", @tactics.prove(@term_syntax.parse_term("∀ l : Real, ∀ a : Real, real_of_num(0) <= a → has_real_integral((x : Real) => l * exp(-l * x), real_of_num(1) - exp(-l * a), real_interval([(real_of_num(0), a)]))"), t2642))
}

///|
/// EXPONENTIAL_REAL_CONTINUOUS
fn step_94() -> Unit raise {
  let t2651 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_ID")]))
  let t2650 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_LMUL"))
  let t2649 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_EXP")]))
  let t2648 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_COMPOSE"))
  let t2647 = @list.List([@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("o_THM")])), @tactics.all_tac])
  let t2646 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Real) => exp(-(l : Real) * x)) == o(exp, (x : Real) => -l * x)"), (x2643 : @kernel.Thm) => @tactics.subst1_tac(x2643))
  let t2652 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_LMUL"))), t2646), t2647), t2648), t2649), t2650), t2651)
  thm_store.set("EXPONENTIAL_REAL_CONTINUOUS", @tactics.prove(@term_syntax.parse_term("∀ l : Real, real_continuous_on((x : Real) => l * exp(-l * x), UNIV)"), t2652))
}

///|
/// EXPONENTIAL_INTEGRABLE_INTERVAL
fn step_95() -> Unit raise {
  let t2655 = @simp.asm_simp_tac(@list.List([thm_store.get("EXPONENTIAL_INTEGRAL_INTERVAL")]))
  let t2654 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1) - exp(-(l : Real) * (a : Real))"))
  let t2653 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_INTEGRABLE"))
  let t2656 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2653), t2654), t2655)
  thm_store.set("EXPONENTIAL_INTEGRABLE_INTERVAL", @tactics.prove(@term_syntax.parse_term("∀ l : Real, ∀ a : Real, real_of_num(0) <= a → real_integrable_on((x : Real) => l * exp(-l * x), real_interval([(real_of_num(0), a)]))"), t2656))
}

///|
/// EXPONENTIAL_LIMIT_POSINFINITY
fn step_96() -> Unit raise {
  let t2701 = @simp.asm_rewrite_tac(@list.List([]))
  let t2700 = @tactics.match_mp_tac(@real.thm("REAL_LT_INV"))
  let t2699 = @simp.asm_rewrite_tac(@list.List([]))
  let t2702 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LT_INV2")), t2699), t2700), t2701)
  let t2703 = @list.List([@simp.asm_simp_tac(@list.List([@real.thm("REAL_INV_INV")])), t2702])
  let t2704 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(e : Real) == inv(inv(e))"), (x2696 : @kernel.Thm) => @tactics.subst1_tac(x2696)), t2703)
  let t2695 = @simp.asm_rewrite_tac(@list.List([]))
  let t2694 = @tactics.match_mp_tac(@real.thm("REAL_LE_INV2"))
  let t2693 = @simp.rewrite_tac(@list.List([@transcendentals.thm("REAL_EXP_NEG")]))
  let t2705 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("-(l : Real) * (a : Real) == -(l * a)"))])), t2693), t2694), t2695), @calc_rat.asm_real_arith_tac), t2704])
  let t2692 = @tactics.exists_tac(@term_syntax.parse_term("inv((l : Real) * (a : Real))"))
  let t2691 = @tactics.match_mp_tac(@realarith.thm("REAL_LET_TRANS"))
  let t2690 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(l : Real) * (a : Real)"), @transcendentals.thm("REAL_EXP_LE_X"))), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t2689 = @tactics.subgoal_then(@term_syntax.parse_term("(l : Real) * (a : Real) < exp(l * a)"), (x2686 : @kernel.Thm) => @tactics.assume_tac(x2686))
  let t2684 = @simp.asm_rewrite_tac(@list.List([]))
  let t2683 = @tactics.match_mp_tac(@real.thm("REAL_LT_INV"))
  let t2682 = @simp.asm_rewrite_tac(@list.List([]))
  let t2681 = @tactics.exists_tac(@term_syntax.parse_term("inv((e : Real))"))
  let t2685 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realarith.thm("REAL_LT_TRANS")), t2681), t2682), t2683), t2684), @tactics.all_tac])
  let t2680 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (l : Real) * (a : Real)"), (x2677 : @kernel.Thm) => @tactics.assume_tac(x2677))
  let t2673 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@realax.thm("real_ge"))]))
  let t2672 = @tactics.match_mp_tac(@real.thm("REAL_LE_LMUL"))
  let t2671 = @simp.asm_rewrite_tac(@list.List([]))
  let t2670 = @tactics.exists_tac(@term_syntax.parse_term("(l : Real) * ((real_of_num(1) / (e : Real) + real_of_num(1)) / l)"))
  let t2674 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.match_mp_tac(@realarith.thm("REAL_LTE_TRANS"))), t2670), t2671), t2672), t2673), @calc_rat.asm_real_arith_tac)
  let t2669 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @realax.thm("REAL_MUL_LID")]))
  let t2675 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@real.thm("REAL_DIV_LMUL"), @real.thm("REAL_LT_IMP_NZ")])), t2669), @calc_rat.real_arith_tac), t2674])
  let t2676 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("inv((e : Real)) < (l : Real) * ((real_of_num(1) / e + real_of_num(1)) / l)"), (x2666 : @kernel.Thm) => @tactics.mp_tac(x2666)), t2675), @tactics.all_tac])
  let t2665 = @tactics.subgoal_then(@term_syntax.parse_term("inv((e : Real)) < (l : Real) * (a : Real)"), (x2662 : @kernel.Thm) => @tactics.assume_tac(x2662))
  let t2661 = @simp.rewrite_tac(@list.List([@real.thm("REAL_SUB_RZERO"), @realax.thm("real_abs"), @transcendentals.thm("REAL_EXP_POS_LE")]))
  let t2660 = @tactics.x_gen_tac(@term_syntax.parse_term("(a : Real)"))
  let t2659 = @tactics.exists_tac(@term_syntax.parse_term("(real_of_num(1) / (e : Real) + real_of_num(1)) / (l : Real)"))
  let t2658 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t2657 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_AT_POSINFINITY")]))
  let t2706 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2657), t2658), @tactics.disch_tac), t2659), t2660), @tactics.disch_tac), t2661), t2665), t2676), t2680), t2685), t2689), t2690), t2691), t2692), @tactics.conj_tac), t2705)
  thm_store.set("EXPONENTIAL_LIMIT_POSINFINITY", @tactics.prove(@term_syntax.parse_term("∀ l : Real, real_of_num(0) < l → op_minus_minus_minus_gt((a : Real) => exp(-l * a), real_of_num(0), at_posinfinity)"), t2706))
}

///|
/// EXPONENTIAL_INTEGRAL_SEQ_TENDS_1
fn step_97() -> Unit raise {
  let t2725 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_SUB_RZERO"), @realanalysis.thm("REALLIM_CONST")]))
  let t2724 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_SUB"))
  let t2723 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(1) == real_of_num(1) - real_of_num(0)"), (x2720 : @kernel.Thm) => @tactics.subst1_tac(x2720))
  let t2718 = @simp.rewrite_tac(@list.List([]))
  let t2715 = @drule.match_mp(@realanalysis.thm("REALLIM_POSINFINITY_SEQUENTIALLY"))
  let t2717 = @tactics.disch_then(fn(x2716 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x2712 : @kernel.Thm) => @tactics.mp_tac(x2712))(t2715(x2716))
  })
  let t2711 = @simp.asm_rewrite_tac(@list.List([]))
  let t2719 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(l : Real)"), thm_store.get("EXPONENTIAL_LIMIT_POSINFINITY"))), t2711), t2717), t2718), @tactics.all_tac])
  let t2710 = @tactics.subgoal_then(@term_syntax.parse_term("op_minus_minus_minus_gt((k : Num) => exp(-(l : Real) * real_of_num(k)), real_of_num(0), sequentially)"), (x2707 : @kernel.Thm) => @tactics.assume_tac(x2707))
  let t2726 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2710), t2719), t2723), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t2724), t2725)
  thm_store.set("EXPONENTIAL_INTEGRAL_SEQ_TENDS_1", @tactics.prove(@term_syntax.parse_term("∀ l : Real, real_of_num(0) < l → op_minus_minus_minus_gt((k : Num) => real_of_num(1) - exp(-l * real_of_num(k)), real_of_num(1), sequentially)"), t2726))
}

///|
/// EXPONENTIAL_DENSITY_INTEGRAL
fn step_98() -> Unit raise {
  let t2836 = @simp.asm_simp_tac(@list.List([thm_store.get("EXPONENTIAL_INTEGRAL_SEQ_TENDS_1")]))
  let t2833 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POS")]))
  let t2832 = @tactics.match_mp_tac(thm_store.get("EXPONENTIAL_INTEGRAL_INTERVAL"))
  let t2834 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realanalysis.thm("HAS_REAL_INTEGRAL_RESTRICT_UNIV")])), t2832), t2833)
  let t2831 = @meson.meson_tac(@list.List([]))
  let t2835 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @misc.thm("IN_REAL_INTERVAL")])), t2831), t2834])
  let t2830 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Real) => if real_of_num(0) <= x && x <= real_of_num((k : Num)) { (l : Real) * exp(-l * x) } else { real_of_num(0) }) == ((x : Real) => if IN(x, real_interval([(real_of_num(0), real_of_num(k))])) { l * exp(-l * x) } else { real_of_num(0) })"), (x2827 : @kernel.Thm) => @tactics.subst1_tac(x2827))
  let t2826 = @tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRAL_UNIQUE"))
  let t2825 = @simp.expand_tac("f")
  let t2824 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t2837 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), t2824), t2825), t2826), t2830), t2835), t2836])
  let t2823 = @tactics.subgoal_then(@term_syntax.parse_term("((k : Num) => real_integral(UNIV, (f : (Num, Real) -> Real)(k))) == ((k : Num) => real_of_num(1) - exp(-(l : Real) * real_of_num(k)))"), (x2820 : @kernel.Thm) => @tactics.subst1_tac(x2820))
  let t2819 = @simp.asm_rewrite_tac(@list.List([@metric.thm("TRIVIAL_LIMIT_SEQUENTIALLY")]))
  let t2818 = @tactics.exists_tac(@term_syntax.parse_term("(k : Num) => real_integral(UNIV, (f : (Num, Real) -> Real)(k))"))
  let t2817 = @tactics.match_mp_tac(@bool.ispec(@term_syntax.parse_term("sequentially"), @realanalysis.thm("REALLIM_UNIQUE")))
  let t2816 = @tactics.subgoal_then(@term_syntax.parse_term("real_integral(UNIV, (g : (Real) -> Real)) == real_of_num(1)"), fn(x2812 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x2812
    let t2815 = @simp.asm_rewrite_tac(@list.List([]))
    let t2814 = @simp.rewrite_tac(@list.List([@equal.gsym(@realanalysis.thm("HAS_REAL_INTEGRAL_INTEGRAL"))]))
    @tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.sym(th)])), t2814), t2815)
  })
  let t2803 = @tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("-(l : Real) * real_of_num((k : Num))"), @transcendentals.thm("REAL_EXP_POS_LE"))), @calc_rat.real_arith_tac)
  let t2801 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POS")]))
  let t2802 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), t2801), @calc_rat.asm_real_arith_tac), @calc_rat.real_arith_tac])
  let t2800 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (l : Real) * real_of_num((k : Num))"), (x2797 : @kernel.Thm) => @tactics.mp_tac(x2797))
  let t2804 = @list.List([@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@transcendentals.thm("REAL_EXP_0")), @transcendentals.thm("REAL_EXP_MONO_LE")])), t2800), t2802), t2803])
  let t2805 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("exp(-(l : Real) * real_of_num((k : Num))) <= real_of_num(1)"), (x2794 : @kernel.Thm) => @tactics.mp_tac(x2794)), t2804)
  let t2791 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POS")]))
  let t2790 = @tactics.match_mp_tac(thm_store.get("EXPONENTIAL_INTEGRAL_INTERVAL"))
  let t2792 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realanalysis.thm("HAS_REAL_INTEGRAL_RESTRICT_UNIV")])), t2790), t2791)
  let t2789 = @meson.meson_tac(@list.List([]))
  let t2793 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @misc.thm("IN_REAL_INTERVAL")])), t2789), t2792])
  let t2788 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Real) => if real_of_num(0) <= x && x <= real_of_num((k : Num)) { (l : Real) * exp(-l * x) } else { real_of_num(0) }) == ((x : Real) => if IN(x, real_interval([(real_of_num(0), real_of_num(k))])) { l * exp(-l * x) } else { real_of_num(0) })"), (x2785 : @kernel.Thm) => @tactics.subst1_tac(x2785))
  let t2784 = @tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRAL_UNIQUE"))
  let t2806 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("f"), t2784), t2788), t2793), t2805])
  let t2783 = @tactics.subgoal_then(@term_syntax.parse_term("real_integral(UNIV, (f : (Num, Real) -> Real)((k : Num))) == real_of_num(1) - exp(-(l : Real) * real_of_num(k))"), (x2780 : @kernel.Thm) => @tactics.subst1_tac(x2780))
  let t2779 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t2778 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t2807 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.thm("real_bounded"), @sets.thm("FORALL_IN_GSPEC"), @sets.thm("IN_UNIV")])), t2778), t2779), t2783), t2806)
  let t2775 = @simp.asm_rewrite_tac(@list.List([]))
  let t2774 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t2773 = @tactics.exists_tac(@term_syntax.parse_term("0"))
  let t2772 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t2771 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_SEQUENTIALLY")]))
  let t2776 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2771), t2772), @tactics.disch_tac), t2773), t2774), @tactics.disch_tac), t2775), @calc_rat.asm_real_arith_tac)
  let t2769 = @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@real.thm("REAL_SUB_REFL"), @calc_int.thm("REAL_ABS_NUM")])), @calc_rat.asm_real_arith_tac)
  let t2768 = @simp.asm_rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")]))
  let t2767 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((N : Num))"))
  let t2770 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS")), t2767), t2768), t2769])
  let t2766 = @tactics.subgoal_then(@term_syntax.parse_term("(x : Real) <= real_of_num((n : Num))"), (x2763 : @kernel.Thm) => @tactics.assume_tac(x2763))
  let t2762 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t2761 = @tactics.exists_tac(@term_syntax.parse_term("(N : Num)"))
  let t2758 = @term_syntax.parse_term("(N : Num)")
  let t2760 = @tactics.disch_then((x2759 : @kernel.Thm) => @tactics.x_choose_tac(t2758, x2759))
  let t2757 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), @real.thm("REAL_ARCH_SIMPLE")))
  let t2756 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t2755 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_SEQUENTIALLY")]))
  let t2777 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2755), t2756), @tactics.disch_tac), t2757), t2760), t2761), t2762), @tactics.disch_tac), t2766), t2770), t2776])
  let t2754 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))
  let t2753 = @simp.expand_tac("g")
  let t2752 = @simp.expand_tac("f")
  let t2808 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)")), @tactics.disch_tac), t2752), t2753), t2754), t2777)
  let t2750 = @simp.rewrite_tac(@list.List([@transcendentals.thm("REAL_EXP_POS_LE")]))
  let t2751 = @tactics.try_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), t2750), @calc_rat.asm_real_arith_tac))
  let t2749 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([@realax.thm("REAL_LE_REFL")]))))
  let t2748 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_OF_NUM_SUC"))]))
  let t2747 = @simp.expand_tac("f")
  let t2746 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t2809 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)")), t2746), @tactics.disch_tac), t2747), t2748), t2749), t2751), @calc_rat.asm_real_arith_tac)
  let t2743 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POS")]))
  let t2742 = @tactics.match_mp_tac(thm_store.get("EXPONENTIAL_INTEGRAL_INTERVAL"))
  let t2741 = @simp.rewrite_tac(@list.List([@realanalysis.thm("HAS_REAL_INTEGRAL_RESTRICT_UNIV")]))
  let t2740 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1) - exp(-(l : Real) * real_of_num((k : Num)))"))
  let t2744 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realanalysis.thm("real_integrable_on")])), t2740), t2741), t2742), t2743)
  let t2739 = @meson.meson_tac(@list.List([]))
  let t2745 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @misc.thm("IN_REAL_INTERVAL")])), t2739), t2744])
  let t2738 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Real) => if real_of_num(0) <= x && x <= real_of_num((k : Num)) { (l : Real) * exp(-l * x) } else { real_of_num(0) }) == ((x : Real) => if IN(x, real_interval([(real_of_num(0), real_of_num(k))])) { l * exp(-l * x) } else { real_of_num(0) })"), (x2735 : @kernel.Thm) => @tactics.subst1_tac(x2735))
  let t2734 = @simp.expand_tac("f")
  let t2810 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)")), t2734), t2738), t2745), t2809, t2808, t2807])
  let t2733 = @tactics.repeat_tac(@tactics.conj_tac)
  let t2811 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_MONOTONE_CONVERGENCE_INCREASING")), t2733), t2810), @tactics.all_tac])
  let t2732 = @tactics.subgoal_then(@term_syntax.parse_term("real_integrable_on((g : (Real) -> Real), UNIV) && op_minus_minus_minus_gt((k : Num) => real_integral(UNIV, (f : (Num, Real) -> Real)(k)), real_integral(UNIV, g), sequentially)"), @tactics.strip_assume_tac)
  let t2731 = @simp.abbrev_tac(@term_syntax.parse_term("(f : (Num, Real) -> Real) == ((k : Num) => (x : Real) => if real_of_num(0) <= x && x <= real_of_num(k) { (l : Real) * exp(-l * x) } else { real_of_num(0) })"))
  let t2730 = @simp.abbrev_tac(@term_syntax.parse_term("(g : (Real) -> Real) == ((x : Real) => if real_of_num(0) <= x { (l : Real) * exp(-l * x) } else { real_of_num(0) })"))
  let t2729 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t2728 = @tactics.conv_tac(@equal.once_depth_conv(@equal.beta_conv))
  let t2727 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@realanalysis.thm("HAS_REAL_INTEGRAL_RESTRICT_UNIV"))]))
  let t2838 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2727), t2728), t2729), t2730), t2731), t2732), t2811), t2816), t2817), t2818), t2819), t2823), t2837)
  thm_store.set("EXPONENTIAL_DENSITY_INTEGRAL", @tactics.prove(@term_syntax.parse_term("∀ l : Real, real_of_num(0) < l → has_real_integral((x : Real) => l * exp(-l * x), real_of_num(1), {(x : Real) | real_of_num(0) <= x})"), t2838))
}

///|
/// exponential_cdf
fn step_99() -> Unit raise {
  thm_store.set("exponential_cdf", @pair.new_definition(@term_syntax.parse_term("(exponential_cdf : (Real, Real) -> Real)((l : Real), (x : Real)) == (if real_of_num(0) <= x { real_of_num(1) - exp(-l * x) } else { real_of_num(0) })")))
}

///|
/// EXPONENTIAL_CDF_ZERO
fn step_100() -> Unit raise {
  let t2839 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("exponential_cdf"), @realax.thm("REAL_LE_REFL"), @calc_int.thm("REAL_MUL_RZERO"), @calc_int.thm("REAL_NEG_0"), @transcendentals.thm("REAL_EXP_0")]))), @calc_rat.real_arith_tac)
  thm_store.set("EXPONENTIAL_CDF_ZERO", @tactics.prove(@term_syntax.parse_term("∀ l : Real, exponential_cdf(l, real_of_num(0)) == real_of_num(0)"), t2839))
}

///|
/// EXPONENTIAL_CDF_NONNEG
fn step_101() -> Unit raise {
  let t2849 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), @calc_rat.asm_real_arith_tac), @calc_rat.real_arith_tac])
  let t2848 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (l : Real) * (x : Real)"), (x2845 : @kernel.Thm) => @tactics.mp_tac(x2845))
  let t2850 = @list.List([@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@transcendentals.thm("REAL_EXP_0")), @transcendentals.thm("REAL_EXP_MONO_LE")])), t2848), t2849), @calc_rat.real_arith_tac])
  let t2844 = @tactics.subgoal_then(@term_syntax.parse_term("exp(-(l : Real) * (x : Real)) <= real_of_num(1)"), (x2841 : @kernel.Thm) => @tactics.mp_tac(x2841))
  let t2840 = @simp.asm_rewrite_tac(@list.List([thm_store.get("exponential_cdf")]))
  let t2851 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2840), t2844), t2850)
  thm_store.set("EXPONENTIAL_CDF_NONNEG", @tactics.prove(@term_syntax.parse_term("∀ l : Real, ∀ x : Real, real_of_num(0) < l && real_of_num(0) <= x → real_of_num(0) <= exponential_cdf(l, x)"), t2851))
}

///|
/// EXPONENTIAL_CDF_LE_1
fn step_102() -> Unit raise {
  let t2853 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("-(l : Real) * (x : Real)"), @transcendentals.thm("REAL_EXP_POS_LE")))
  let t2852 = @simp.asm_rewrite_tac(@list.List([thm_store.get("exponential_cdf")]))
  let t2854 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2852), t2853), @calc_rat.real_arith_tac)
  thm_store.set("EXPONENTIAL_CDF_LE_1", @tactics.prove(@term_syntax.parse_term("∀ l : Real, ∀ x : Real, real_of_num(0) < l && real_of_num(0) <= x → exponential_cdf(l, x) <= real_of_num(1)"), t2854))
}

///|
/// EXPONENTIAL_MEMORYLESS
fn step_103() -> Unit raise {
  let t2861 = @simp.rewrite_tac(@list.List([@equal.gsym(@transcendentals.thm("REAL_EXP_ADD"))]))
  let t2860 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) - (real_of_num(1) - (x : Real)) == x"))]))
  let t2859 = @simp.asm_rewrite_tac(@list.List([thm_store.get("exponential_cdf")]))
  let t2858 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (s : Real) + (t : Real)"), (x2855 : @kernel.Thm) => @tactics.assume_tac(x2855))
  let t2862 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2858), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t2859), t2860), t2861), @tactics.ap_term_tac), @calc_rat.real_arith_tac)
  thm_store.set("EXPONENTIAL_MEMORYLESS", @tactics.prove(@term_syntax.parse_term("∀ l : Real, ∀ s : Real, ∀ t : Real, real_of_num(0) < l && real_of_num(0) <= s && real_of_num(0) <= t → real_of_num(1) - exponential_cdf(l, s + t) == (real_of_num(1) - exponential_cdf(l, s)) * (real_of_num(1) - exponential_cdf(l, t))"), t2862))
}

///|
/// REAL_EXP_QUADRATIC_BOUND
fn step_104() -> Unit raise {
  let t2872 = @tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real) / real_of_num(2)"), @transcendentals.thm("REAL_EXP_LE_X"))), @calc_rat.real_arith_tac)
  let t2873 = @list.List([@calc_rat.asm_real_arith_tac, @tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real) / real_of_num(2)"), @transcendentals.thm("REAL_EXP_LE_X"))), @calc_rat.real_arith_tac), @calc_rat.asm_real_arith_tac, t2872])
  let t2871 = @tactics.repeat_tac(@tactics.conj_tac)
  let t2870 = @tactics.match_mp_tac(@real.thm("REAL_LE_MUL2"))
  let t2874 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realarith.thm("REAL_POW_2")])), t2870), t2871), t2873)
  let t2875 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_POW_DIV")])), @calc_rat.real_arith_tac), t2874])
  let t2869 = @tactics.exists_tac(@term_syntax.parse_term("pow((x : Real) / real_of_num(2), 2)"))
  let t2868 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t2867 = @simp.rewrite_tac(@list.List([@transcendentals.thm("REAL_EXP_ADD")]))
  let t2866 = @tactics.subgoal_then(@term_syntax.parse_term("(x : Real) == x / real_of_num(2) + x / real_of_num(2)"), (x2863 : @kernel.Thm) => @tactics.subst1_tac(x2863))
  let t2876 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2866), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t2867), t2868), t2869), @tactics.conj_tac), t2875)
  thm_store.set("REAL_EXP_QUADRATIC_BOUND", @tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) <= x → pow(x, 2) / real_of_num(4) <= exp(x)"), t2876))
}

///|
/// EXPONENTIAL_LINEAR_DECAY_SEQ
fn step_105() -> Unit raise {
  let t2886 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@transcendentals.thm("REAL_EXP_0")), @transcendentals.thm("REAL_EXP_MONO_LT")])), @calc_rat.asm_real_arith_tac)
  let t2887 = @list.List([@simp.rewrite_tac(@list.List([@realax.thm("real_abs"), @transcendentals.thm("REAL_EXP_POS_LE")])), t2886])
  let t2885 = @tactics.subgoal_then(@term_syntax.parse_term("abs(exp(-(l : Real))) == exp(-l)"), (x2882 : @kernel.Thm) => @tactics.subst1_tac(x2882))
  let t2888 = @tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("REALLIM_POW_TIMES_POWN")), t2885), t2887)
  let t2881 = @simp.rewrite_tac(@list.List([@equal.gsym(@transcendentals.thm("REAL_EXP_N"))]))
  let t2889 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @real.thm("REAL_POW_1")])), @tactics.gen_tac), @tactics.ap_term_tac), t2881), @tactics.ap_term_tac), @calc_rat.real_arith_tac), t2888])
  let t2880 = @tactics.subgoal_then(@term_syntax.parse_term("((k : Num) => real_of_num(k) * exp(-(l : Real) * real_of_num(k))) == ((k : Num) => pow(real_of_num(k), 1) * pow(exp(-l), k))"), (x2877 : @kernel.Thm) => @tactics.subst1_tac(x2877))
  let t2890 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2880), t2889)
  thm_store.set("EXPONENTIAL_LINEAR_DECAY_SEQ", @tactics.prove(@term_syntax.parse_term("∀ l : Real, real_of_num(0) < l → op_minus_minus_minus_gt((k : Num) => real_of_num(k) * exp(-l * real_of_num(k)), real_of_num(0), sequentially)"), t2890))
}

///|
/// EXPONENTIAL_MEAN_ANTIDERIV
fn step_106() -> Unit raise {
  let t2894 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_MUL_LINV"), @realax.thm("REAL_MUL_LID")]))
  let t2893 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_MUL_ASSOC")]))
  let t2892 = @simp.once_rewrite_tac(@list.List([@real.thm("REAL_ADD_RDISTRIB")]))
  let t2891 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_MUL_RID"), @calc_int.thm("REAL_ADD_RID"), @calc_rat.real_arith(@term_syntax.parse_term("-real_of_num(1) * (e : Real) == -e")), @calc_int.thm("REAL_MUL_LNEG"), @calc_int.thm("REAL_MUL_RNEG"), @calc_int.thm("REAL_NEG_NEG")]))
  let t2895 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), @realanalysis.real_diff_tac), t2891), t2892), t2893), t2894), @calc_rat.real_arith_tac)
  thm_store.set("EXPONENTIAL_MEAN_ANTIDERIV", @tactics.prove(@term_syntax.parse_term("∀ l : Real, ∀ x : Real, !(l == real_of_num(0)) → has_real_derivative((x : Real) => -(x + inv(l)) * exp(-l * x), l * (x * exp(-l * x)), atreal(x))"), t2895))
}

///|
/// EXPONENTIAL_MEAN_INTEGRAL_INTERVAL
fn step_107() -> Unit raise {
  let t2908 = @simp.abbrev_tac(@term_syntax.parse_term("(e : Real) == exp(-(l : Real) * (a : Real))"))
  let t2907 = @tactics.subgoal_then(@term_syntax.parse_term("-((a : Real) + inv((l : Real))) * exp(-l * a) - -inv(l) == inv(l) - (a + inv(l)) * exp(-l * a)"), fn(x2905 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x2905
    @simp.rewrite_tac(@list.List([th]))
  })
  let t2909 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LZERO"), @calc_int.thm("REAL_NEG_0"), @transcendentals.thm("REAL_EXP_0"), @realax.thm("REAL_ADD_LID"), @realarith.thm("REAL_MUL_RID"), @calc_int.thm("REAL_MUL_RZERO"), @calc_int.thm("REAL_NEG_NEG")])), t2907), t2908), @calc_rat.real_arith_tac)
  let t2904 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_IMP_NZ")]))
  let t2902 = @term_syntax.parse_term("(x : Real)")
  let t2903 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(l : Real)"), t2902]), thm_store.get("EXPONENTIAL_MEAN_ANTIDERIV")))
  let t2901 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_DERIVATIVE_ATREAL_WITHIN"))
  let t2910 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2901), t2903), t2904), t2909])
  let t2900 = @simp.asm_rewrite_tac(@list.List([]))
  let t2896 = @term_syntax.parse_term("(a : Real)")
  let t2897 = @term_syntax.parse_term("real_of_num(0)")
  let t2898 = @term_syntax.parse_term("(x : Real) => (l : Real) * (x * exp(-l * x))")
  let t2899 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Real) => -(x + inv((l : Real))) * exp(-l * x)"), t2898, t2897, t2896]), @realanalysis.thm("REAL_FUNDAMENTAL_THEOREM_OF_CALCULUS")))
  let t2911 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2899), t2900), @tactics.ants_tac), t2910)
  thm_store.set("EXPONENTIAL_MEAN_INTEGRAL_INTERVAL", @tactics.prove(@term_syntax.parse_term("∀ l : Real, ∀ a : Real, real_of_num(0) < l && real_of_num(0) <= a → has_real_integral((x : Real) => l * (x * exp(-l * x)), inv(l) - (a + inv(l)) * exp(-l * a), real_interval([(real_of_num(0), a)]))"), t2911))
}

///|
/// EXPONENTIAL_MEAN_SEQ_TENDS
fn step_108() -> Unit raise {
  let t2944 = @simp.asm_rewrite_tac(@list.List([]))
  let t2943 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_NULL_LMUL"))
  let t2942 = @list.List([@simp.asm_simp_tac(@list.List([thm_store.get("EXPONENTIAL_LINEAR_DECAY_SEQ")])), @tactics.all_tac])
  let t2941 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_ADD"))
  let t2940 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) == real_of_num(0) + real_of_num(0)"), (x2937 : @kernel.Thm) => @tactics.subst1_tac(x2937))
  let t2936 = @list.List([@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @real.thm("REAL_ADD_RDISTRIB")])), @tactics.all_tac])
  let t2935 = @tactics.subgoal_then(@term_syntax.parse_term("((k : Num) => (real_of_num(k) + inv((l : Real))) * exp(-l * real_of_num(k))) == ((k : Num) => real_of_num(k) * exp(-l * real_of_num(k)) + inv(l) * exp(-l * real_of_num(k)))"), (x2932 : @kernel.Thm) => @tactics.subst1_tac(x2932))
  let t2931 = @simp.rewrite_tac(@list.List([@real.thm("REAL_SUB_RZERO")]))
  let t2930 = @list.List([@simp.rewrite_tac(@list.List([@real.thm("REAL_SUB_RZERO"), @realanalysis.thm("REALLIM_CONST")])), @tactics.all_tac])
  let t2929 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_SUB"))
  let t2928 = @tactics.subgoal_then(@term_syntax.parse_term("inv((l : Real)) == inv(l) - real_of_num(0)"), (x2925 : @kernel.Thm) => @tactics.subst1_tac(x2925))
  let t2923 = @simp.rewrite_tac(@list.List([]))
  let t2920 = @drule.match_mp(@realanalysis.thm("REALLIM_POSINFINITY_SEQUENTIALLY"))
  let t2922 = @tactics.disch_then(fn(x2921 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x2917 : @kernel.Thm) => @tactics.mp_tac(x2917))(t2920(x2921))
  })
  let t2916 = @simp.asm_rewrite_tac(@list.List([]))
  let t2924 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(l : Real)"), thm_store.get("EXPONENTIAL_LIMIT_POSINFINITY"))), t2916), t2922), t2923), @tactics.all_tac])
  let t2915 = @tactics.subgoal_then(@term_syntax.parse_term("op_minus_minus_minus_gt((k : Num) => exp(-(l : Real) * real_of_num(k)), real_of_num(0), sequentially)"), (x2912 : @kernel.Thm) => @tactics.assume_tac(x2912))
  let t2945 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2915), t2924), t2928), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t2929), @tactics.conj_tac), t2930), t2931), t2935), t2936), t2940), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t2941), @tactics.conj_tac), t2942), t2943), t2944)
  thm_store.set("EXPONENTIAL_MEAN_SEQ_TENDS", @tactics.prove(@term_syntax.parse_term("∀ l : Real, real_of_num(0) < l → op_minus_minus_minus_gt((k : Num) => inv(l) - (real_of_num(k) + inv(l)) * exp(-l * real_of_num(k)), inv(l), sequentially)"), t2945))
}

///|
/// EXPONENTIAL_MEAN
fn step_109() -> Unit raise {
  let t3082 = @simp.asm_simp_tac(@list.List([thm_store.get("EXPONENTIAL_MEAN_SEQ_TENDS")]))
  let t3079 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_POS")]))
  let t3078 = @tactics.match_mp_tac(thm_store.get("EXPONENTIAL_MEAN_INTEGRAL_INTERVAL"))
  let t3080 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realanalysis.thm("HAS_REAL_INTEGRAL_RESTRICT_UNIV")])), t3078), t3079)
  let t3077 = @meson.meson_tac(@list.List([]))
  let t3081 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @misc.thm("IN_REAL_INTERVAL")])), t3077), t3080])
  let t3076 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Real) => if real_of_num(0) <= x && x <= real_of_num((k : Num)) { (l : Real) * (x * exp(-l * x)) } else { real_of_num(0) }) == ((x : Real) => if IN(x, real_interval([(real_of_num(0), real_of_num(k))])) { l * (x * exp(-l * x)) } else { real_of_num(0) })"), (x3073 : @kernel.Thm) => @tactics.subst1_tac(x3073))
  let t3072 = @tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRAL_UNIQUE"))
  let t3071 = @simp.expand_tac("f")
  let t3070 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t3083 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), t3070), t3071), t3072), t3076), t3081), t3082])
  let t3069 = @tactics.subgoal_then(@term_syntax.parse_term("((k : Num) => real_integral(UNIV, (f : (Num, Real) -> Real)(k))) == ((k : Num) => inv((l : Real)) - (real_of_num(k) + inv(l)) * exp(-l * real_of_num(k)))"), (x3066 : @kernel.Thm) => @tactics.subst1_tac(x3066))
  let t3065 = @simp.asm_rewrite_tac(@list.List([@metric.thm("TRIVIAL_LIMIT_SEQUENTIALLY")]))
  let t3064 = @tactics.exists_tac(@term_syntax.parse_term("(k : Num) => real_integral(UNIV, (f : (Num, Real) -> Real)(k))"))
  let t3063 = @tactics.match_mp_tac(@bool.ispec(@term_syntax.parse_term("sequentially"), @realanalysis.thm("REALLIM_UNIQUE")))
  let t3062 = @tactics.subgoal_then(@term_syntax.parse_term("real_integral(UNIV, (g : (Real) -> Real)) == inv((l : Real))"), fn(x3058 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x3058
    let t3061 = @simp.asm_rewrite_tac(@list.List([]))
    let t3060 = @simp.rewrite_tac(@list.List([@equal.gsym(@realanalysis.thm("HAS_REAL_INTEGRAL_INTEGRAL"))]))
    @tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.sym(th)])), t3060), t3061)
  })
  let t3047 = @tactics.match_mp_tac(@real.thm("REAL_LE_INV"))
  let t3046 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POS")]))
  let t3045 = @tactics.match_mp_tac(@realarith.thm("REAL_LE_ADD"))
  let t3044 = @simp.rewrite_tac(@list.List([@transcendentals.thm("REAL_EXP_POS_LE")]))
  let t3048 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), t3044), t3045), t3046), t3047), @calc_rat.asm_real_arith_tac), @calc_rat.real_arith_tac])
  let t3049 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (real_of_num((k : Num)) + inv((l : Real))) * exp(-l * real_of_num(k))"), (x3041 : @kernel.Thm) => @tactics.mp_tac(x3041)), t3048)
  let t3037 = @list.List([@calc_rat.asm_real_arith_tac, @simp.rewrite_tac(@list.List([@transcendentals.thm("REAL_EXP_POS_LE")]))])
  let t3038 = @list.List([@calc_rat.asm_real_arith_tac, @tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), @tactics.conj_tac), t3037)])
  let t3036 = @tactics.match_mp_tac(@realax.thm("REAL_LE_MUL"))
  let t3035 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3039 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.thm("IN_REAL_INTERVAL")])), t3035), t3036), @tactics.conj_tac), t3038)
  let t3034 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_POS")]))
  let t3040 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("EXPONENTIAL_MEAN_INTEGRAL_INTERVAL")), t3034), t3039])
  let t3033 = @tactics.exists_tac(@term_syntax.parse_term("real_interval([(real_of_num(0), real_of_num((k : Num)))])"))
  let t3032 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real) => (l : Real) * (x * exp(-l * x))"))
  let t3050 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_POS")), t3032), t3033), @tactics.conj_tac), t3040), t3049])
  let t3051 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= inv((l : Real)) - (real_of_num((k : Num)) + inv(l)) * exp(-l * real_of_num(k))"), (x3029 : @kernel.Thm) => @tactics.mp_tac(x3029)), t3050)
  let t3026 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_POS")]))
  let t3025 = @tactics.match_mp_tac(thm_store.get("EXPONENTIAL_MEAN_INTEGRAL_INTERVAL"))
  let t3027 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realanalysis.thm("HAS_REAL_INTEGRAL_RESTRICT_UNIV")])), t3025), t3026)
  let t3024 = @meson.meson_tac(@list.List([]))
  let t3028 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @misc.thm("IN_REAL_INTERVAL")])), t3024), t3027])
  let t3023 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Real) => if real_of_num(0) <= x && x <= real_of_num((k : Num)) { (l : Real) * (x * exp(-l * x)) } else { real_of_num(0) }) == ((x : Real) => if IN(x, real_interval([(real_of_num(0), real_of_num(k))])) { l * (x * exp(-l * x)) } else { real_of_num(0) })"), (x3020 : @kernel.Thm) => @tactics.subst1_tac(x3020))
  let t3019 = @tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRAL_UNIQUE"))
  let t3052 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("f"), t3019), t3023), t3028), t3051])
  let t3018 = @tactics.subgoal_then(@term_syntax.parse_term("real_integral(UNIV, (f : (Num, Real) -> Real)((k : Num))) == inv((l : Real)) - (real_of_num(k) + inv(l)) * exp(-l * real_of_num(k))"), (x3015 : @kernel.Thm) => @tactics.subst1_tac(x3015))
  let t3014 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t3013 = @tactics.exists_tac(@term_syntax.parse_term("inv((l : Real))"))
  let t3053 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.thm("real_bounded"), @sets.thm("FORALL_IN_GSPEC"), @sets.thm("IN_UNIV")])), t3013), t3014), t3018), t3052)
  let t3010 = @simp.asm_rewrite_tac(@list.List([]))
  let t3009 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t3008 = @tactics.exists_tac(@term_syntax.parse_term("0"))
  let t3007 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t3006 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_SEQUENTIALLY")]))
  let t3011 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t3006), t3007), @tactics.disch_tac), t3008), t3009), @tactics.disch_tac), t3010), @calc_rat.asm_real_arith_tac)
  let t3004 = @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@real.thm("REAL_SUB_REFL"), @calc_int.thm("REAL_ABS_NUM")])), @calc_rat.asm_real_arith_tac)
  let t3003 = @simp.asm_rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")]))
  let t3002 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((N : Num))"))
  let t3005 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS")), t3002), t3003), t3004])
  let t3001 = @tactics.subgoal_then(@term_syntax.parse_term("(x : Real) <= real_of_num((n : Num))"), (x2998 : @kernel.Thm) => @tactics.assume_tac(x2998))
  let t2997 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t2996 = @tactics.exists_tac(@term_syntax.parse_term("(N : Num)"))
  let t2993 = @term_syntax.parse_term("(N : Num)")
  let t2995 = @tactics.disch_then((x2994 : @kernel.Thm) => @tactics.x_choose_tac(t2993, x2994))
  let t2992 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), @real.thm("REAL_ARCH_SIMPLE")))
  let t2991 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t2990 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_SEQUENTIALLY")]))
  let t3012 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2990), t2991), @tactics.disch_tac), t2992), t2995), t2996), t2997), @tactics.disch_tac), t3001), t3005), t3011])
  let t2989 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))
  let t2988 = @simp.expand_tac("g")
  let t2987 = @simp.expand_tac("f")
  let t3054 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)")), @tactics.disch_tac), t2987), t2988), t2989), t3012)
  let t2984 = @list.List([@calc_rat.asm_real_arith_tac, @simp.rewrite_tac(@list.List([@transcendentals.thm("REAL_EXP_POS_LE")]))])
  let t2985 = @list.List([@calc_rat.asm_real_arith_tac, @tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), @tactics.conj_tac), t2984)])
  let t2986 = @tactics.try_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), @tactics.conj_tac), t2985))
  let t2983 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([@realax.thm("REAL_LE_REFL")]))))
  let t2982 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_OF_NUM_SUC"))]))
  let t2981 = @simp.expand_tac("f")
  let t2980 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t3055 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)")), t2980), @tactics.disch_tac), t2981), t2982), t2983), t2986), @calc_rat.asm_real_arith_tac)
  let t2977 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_POS")]))
  let t2976 = @tactics.match_mp_tac(thm_store.get("EXPONENTIAL_MEAN_INTEGRAL_INTERVAL"))
  let t2975 = @simp.rewrite_tac(@list.List([@realanalysis.thm("HAS_REAL_INTEGRAL_RESTRICT_UNIV")]))
  let t2974 = @tactics.exists_tac(@term_syntax.parse_term("inv((l : Real)) - (real_of_num((k : Num)) + inv(l)) * exp(-l * real_of_num(k))"))
  let t2978 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realanalysis.thm("real_integrable_on")])), t2974), t2975), t2976), t2977)
  let t2973 = @meson.meson_tac(@list.List([]))
  let t2979 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @misc.thm("IN_REAL_INTERVAL")])), t2973), t2978])
  let t2972 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Real) => if real_of_num(0) <= x && x <= real_of_num((k : Num)) { (l : Real) * (x * exp(-l * x)) } else { real_of_num(0) }) == ((x : Real) => if IN(x, real_interval([(real_of_num(0), real_of_num(k))])) { l * (x * exp(-l * x)) } else { real_of_num(0) })"), (x2969 : @kernel.Thm) => @tactics.subst1_tac(x2969))
  let t2968 = @simp.expand_tac("f")
  let t3056 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)")), t2968), t2972), t2979), t3055, t3054, t3053])
  let t2967 = @tactics.repeat_tac(@tactics.conj_tac)
  let t3057 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_MONOTONE_CONVERGENCE_INCREASING")), t2967), t3056), @tactics.all_tac])
  let t2966 = @tactics.subgoal_then(@term_syntax.parse_term("real_integrable_on((g : (Real) -> Real), UNIV) && op_minus_minus_minus_gt((k : Num) => real_integral(UNIV, (f : (Num, Real) -> Real)(k)), real_integral(UNIV, g), sequentially)"), @tactics.strip_assume_tac)
  let t2964 = @simp.rewrite_tac(@list.List([@real.thm("REAL_MUL_AC")]))
  let t2963 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t2965 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("g"), t2963), @tactics.gen_tac), @class.cond_cases_tac), t2964), @tactics.all_tac])
  let t2962 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Real) => if real_of_num(0) <= x { x * ((l : Real) * exp(-l * x)) } else { real_of_num(0) }) == (g : (Real) -> Real)"), (x2959 : @kernel.Thm) => @tactics.subst1_tac(x2959))
  let t2958 = @simp.abbrev_tac(@term_syntax.parse_term("(f : (Num, Real) -> Real) == ((k : Num) => (x : Real) => if real_of_num(0) <= x && x <= real_of_num(k) { (l : Real) * (x * exp(-l * x)) } else { real_of_num(0) })"))
  let t2957 = @simp.abbrev_tac(@term_syntax.parse_term("(g : (Real) -> Real) == ((x : Real) => if real_of_num(0) <= x { (l : Real) * (x * exp(-l * x)) } else { real_of_num(0) })"))
  let t2955 = @simp.rewrite_tac(@list.List([]))
  let t2956 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @tactics.gen_tac), @class.cond_cases_tac), t2955), @tactics.all_tac])
  let t2954 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Real) => if real_of_num(0) <= x { if real_of_num(0) <= x { x * ((l : Real) * exp(-l * x)) } else { real_of_num(0) } } else { real_of_num(0) }) == ((x : Real) => if real_of_num(0) <= x { x * (l * exp(-l * x)) } else { real_of_num(0) })"), (x2951 : @kernel.Thm) => @tactics.subst1_tac(x2951))
  let t2950 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t2949 = @tactics.conv_tac(@equal.once_depth_conv(@equal.beta_conv))
  let t2948 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@realanalysis.thm("HAS_REAL_INTEGRAL_RESTRICT_UNIV"))]))
  let t2947 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) * (if real_of_num(0) <= x { (l : Real) * (e : Real) } else { real_of_num(0) }) == (if real_of_num(0) <= x { x * (l * e) } else { real_of_num(0) })"))]))
  let t2946 = @simp.rewrite_tac(@list.List([thm_store.get("exponential_density")]))
  let t3084 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2946), t2947), t2948), t2949), t2950), t2954), t2956), t2957), t2958), t2962), t2965), t2966), t3057), t3062), t3063), t3064), t3065), t3069), t3083)
  thm_store.set("EXPONENTIAL_MEAN", @tactics.prove(@term_syntax.parse_term("∀ l : Real, real_of_num(0) < l → has_real_integral((x : Real) => x * exponential_density(l, x), inv(l), {(x : Real) | real_of_num(0) <= x})"), t3084))
}

///|
/// EXPONENTIAL_MEAN_INTEGRAL
fn step_110() -> Unit raise {
  let t3086 = @simp.asm_simp_tac(@list.List([thm_store.get("EXPONENTIAL_MEAN")]))
  let t3085 = @tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRAL_UNIQUE"))
  let t3087 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3085), t3086)
  thm_store.set("EXPONENTIAL_MEAN_INTEGRAL", @tactics.prove(@term_syntax.parse_term("∀ l : Real, real_of_num(0) < l → real_integral({(x : Real) | real_of_num(0) <= x}, (x : Real) => x * exponential_density(l, x)) == inv(l)"), t3087))
}

///|
/// EXPONENTIAL_QUADRATIC_DECAY_SEQ
fn step_111() -> Unit raise {
  let t3097 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@transcendentals.thm("REAL_EXP_0")), @transcendentals.thm("REAL_EXP_MONO_LT")])), @calc_rat.asm_real_arith_tac)
  let t3098 = @list.List([@simp.rewrite_tac(@list.List([@realax.thm("real_abs"), @transcendentals.thm("REAL_EXP_POS_LE")])), t3097])
  let t3096 = @tactics.subgoal_then(@term_syntax.parse_term("abs(exp(-(l : Real))) == exp(-l)"), (x3093 : @kernel.Thm) => @tactics.subst1_tac(x3093))
  let t3099 = @tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("REALLIM_POW_TIMES_POWN")), t3096), t3098)
  let t3092 = @simp.rewrite_tac(@list.List([@equal.gsym(@transcendentals.thm("REAL_EXP_N"))]))
  let t3100 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @tactics.gen_tac), @tactics.ap_term_tac), t3092), @tactics.ap_term_tac), @calc_rat.real_arith_tac), t3099])
  let t3091 = @tactics.subgoal_then(@term_syntax.parse_term("((k : Num) => pow(real_of_num(k), 2) * exp(-(l : Real) * real_of_num(k))) == ((k : Num) => pow(real_of_num(k), 2) * pow(exp(-l), k))"), (x3088 : @kernel.Thm) => @tactics.subst1_tac(x3088))
  let t3101 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3091), t3100)
  thm_store.set("EXPONENTIAL_QUADRATIC_DECAY_SEQ", @tactics.prove(@term_syntax.parse_term("∀ l : Real, real_of_num(0) < l → op_minus_minus_minus_gt((k : Num) => pow(real_of_num(k), 2) * exp(-l * real_of_num(k)), real_of_num(0), sequentially)"), t3101))
}

///|
/// EXPONENTIAL_PRODUCT_DECAY_SEQ
fn step_112() -> Unit raise {
  let t3153 = @simp.asm_rewrite_tac(@list.List([]))
  let t3152 = @simp.asm_rewrite_tac(@list.List([]))
  let t3151 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_ADD"))
  let t3154 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) == real_of_num(0) + real_of_num(0)"), fn(x3149 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_1 = x3149
    @simp.once_rewrite_tac(@list.List([th_1]))
  }), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t3151), t3152), t3153])
  let t3148 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_ADD"))
  let t3147 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) == real_of_num(0) + real_of_num(0)"), fn(x3145 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x3145
    @simp.once_rewrite_tac(@list.List([th]))
  })
  let t3144 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_ADD_ASSOC")]))
  let t3142 = @simp.asm_rewrite_tac(@list.List([]))
  let t3143 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REALLIM_NULL_LMUL")), t3142), @tactics.all_tac])
  let t3141 = @tactics.subgoal_then(@term_syntax.parse_term("op_minus_minus_minus_gt((k : Num) => real_of_num(2) * pow(inv((l : Real)), 2) * exp(-l * real_of_num(k)), real_of_num(0), sequentially)"), (x3138 : @kernel.Thm) => @tactics.assume_tac(x3138))
  let t3134 = @simp.asm_simp_tac(@list.List([thm_store.get("EXPONENTIAL_LINEAR_DECAY_SEQ")]))
  let t3135 = @tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REALLIM_NULL_LMUL")), t3134)
  let t3133 = @simp.rewrite_tac(@list.List([@real.thm("REAL_MUL_AC")]))
  let t3136 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @equal.gsym(@realax.thm("REAL_MUL_ASSOC"))])), @tactics.gen_tac), @tactics.ap_term_tac), t3133), t3135])
  let t3137 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("((k : Num) => real_of_num(2) * (real_of_num(k) * inv((l : Real))) * exp(-l * real_of_num(k))) == ((k : Num) => real_of_num(2) * inv(l) * (real_of_num(k) * exp(-l * real_of_num(k))))"), (x3130 : @kernel.Thm) => @tactics.subst1_tac(x3130)), t3136), @tactics.all_tac])
  let t3129 = @tactics.subgoal_then(@term_syntax.parse_term("op_minus_minus_minus_gt((k : Num) => real_of_num(2) * (real_of_num(k) * inv((l : Real))) * exp(-l * real_of_num(k)), real_of_num(0), sequentially)"), (x3126 : @kernel.Thm) => @tactics.assume_tac(x3126))
  let t3125 = @list.List([@simp.asm_simp_tac(@list.List([thm_store.get("EXPONENTIAL_QUADRATIC_DECAY_SEQ")])), @tactics.all_tac])
  let t3124 = @tactics.subgoal_then(@term_syntax.parse_term("op_minus_minus_minus_gt((k : Num) => pow(real_of_num(k), 2) * exp(-(l : Real) * real_of_num(k)), real_of_num(0), sequentially)"), (x3121 : @kernel.Thm) => @tactics.assume_tac(x3121))
  let t3120 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ADD_RDISTRIB")]))
  let t3118 = @simp.rewrite_tac(@list.List([]))
  let t3115 = @drule.match_mp(@realanalysis.thm("REALLIM_POSINFINITY_SEQUENTIALLY"))
  let t3117 = @tactics.disch_then(fn(x3116 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x3112 : @kernel.Thm) => @tactics.mp_tac(x3112))(t3115(x3116))
  })
  let t3111 = @simp.asm_rewrite_tac(@list.List([]))
  let t3119 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(l : Real)"), thm_store.get("EXPONENTIAL_LIMIT_POSINFINITY"))), t3111), t3117), t3118), @tactics.all_tac])
  let t3110 = @tactics.subgoal_then(@term_syntax.parse_term("op_minus_minus_minus_gt((k : Num) => exp(-(l : Real) * real_of_num(k)), real_of_num(0), sequentially)"), (x3107 : @kernel.Thm) => @tactics.assume_tac(x3107))
  let t3106 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LT_INV")), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t3105 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < inv((l : Real))"), (x3102 : @kernel.Thm) => @tactics.assume_tac(x3102))
  let t3155 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3105), t3106), t3110), t3119), t3120), t3124), t3125), t3129), t3137), t3141), t3143), t3144), t3147), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t3148), @tactics.conj_tac), t3154)
  thm_store.set("EXPONENTIAL_PRODUCT_DECAY_SEQ", @tactics.prove(@term_syntax.parse_term("∀ l : Real, real_of_num(0) < l → op_minus_minus_minus_gt((k : Num) => (pow(real_of_num(k), 2) + (real_of_num(2) * (real_of_num(k) * inv(l)) + real_of_num(2) * pow(inv(l), 2))) * exp(-l * real_of_num(k)), real_of_num(0), sequentially)"), t3155))
}

///|
/// EXPONENTIAL_SECOND_MOMENT_ANTIDERIV
fn step_113() -> Unit raise {
  let t3168 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_MUL_LINV"), @realarith.thm("REAL_MUL_RID")]))
  let t3167 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_MUL_ASSOC"))]))
  let t3166 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POW_2")]))
  let t3165 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_MUL_LINV"), @realarith.thm("REAL_MUL_RID")]))
  let t3164 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_MUL_ASSOC"))]))
  let t3163 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_MUL_ASSOC")]))
  let t3162 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ADD_RDISTRIB")]))
  let t3161 = @simp.rewrite_tac(@list.List([@real.thm("REAL_NEG_MUL2")]))
  let t3160 = @tactics.subgoal_then(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, ∀ c : Real, a * c + b * c == (a + b) * c"), fn(x3158 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x3158
    @simp.once_rewrite_tac(@list.List([th]))
  })
  let t3157 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_ASSOC")]))
  let t3156 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_MUL_RID"), @calc_int.thm("REAL_ADD_RID"), @realax.thm("REAL_MUL_LID"), @int.arith_rule(@term_syntax.parse_term("2 - 1 == 1")), @real.thm("REAL_POW_1")]))
  let t3169 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), @realanalysis.real_diff_tac), t3156), t3157), t3160), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), @tactics.ap_thm_tac), @tactics.ap_term_tac), t3161), t3162), t3163), t3164), t3165), t3166), t3167), t3168), @calc_rat.real_arith_tac)
  thm_store.set("EXPONENTIAL_SECOND_MOMENT_ANTIDERIV", @tactics.prove(@term_syntax.parse_term("∀ l : Real, ∀ x : Real, !(l == real_of_num(0)) → has_real_derivative((x : Real) => -(pow(x, 2) + (real_of_num(2) * (x * inv(l)) + real_of_num(2) * pow(inv(l), 2))) * exp(-l * x), l * (pow(x, 2) * exp(-l * x)), atreal(x))"), t3169))
}

///|
/// EXPONENTIAL_SECOND_MOMENT_INTEGRAL_INTERVAL
fn step_114() -> Unit raise {
  let t3182 = @simp.abbrev_tac(@term_syntax.parse_term("(e : Real) == exp(-(l : Real) * (a : Real))"))
  let t3181 = @tactics.subgoal_then(@term_syntax.parse_term("-(pow((a : Real), 2) + (real_of_num(2) * (a * inv((l : Real))) + real_of_num(2) * pow(inv(l), 2))) * exp(-l * a) - -(real_of_num(2) * pow(inv(l), 2)) == real_of_num(2) * pow(inv(l), 2) - (pow(a, 2) + (real_of_num(2) * (a * inv(l)) + real_of_num(2) * pow(inv(l), 2))) * exp(-l * a)"), fn(x3179 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x3179
    @simp.rewrite_tac(@list.List([th]))
  })
  let t3183 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_POW_ZERO"), @calc_num.thm("ARITH_EQ"), @calc_int.thm("REAL_MUL_LZERO"), @calc_int.thm("REAL_MUL_RZERO"), @realax.thm("REAL_ADD_LID"), @calc_int.thm("REAL_NEG_0"), @transcendentals.thm("REAL_EXP_0"), @realarith.thm("REAL_MUL_RID")])), t3181), t3182), @calc_rat.real_arith_tac)
  let t3178 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_IMP_NZ")]))
  let t3176 = @term_syntax.parse_term("(x : Real)")
  let t3177 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(l : Real)"), t3176]), thm_store.get("EXPONENTIAL_SECOND_MOMENT_ANTIDERIV")))
  let t3175 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_DERIVATIVE_ATREAL_WITHIN"))
  let t3184 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3175), t3177), t3178), t3183])
  let t3174 = @simp.asm_rewrite_tac(@list.List([]))
  let t3170 = @term_syntax.parse_term("(a : Real)")
  let t3171 = @term_syntax.parse_term("real_of_num(0)")
  let t3172 = @term_syntax.parse_term("(x : Real) => (l : Real) * (pow(x, 2) * exp(-l * x))")
  let t3173 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Real) => -(pow(x, 2) + (real_of_num(2) * (x * inv((l : Real))) + real_of_num(2) * pow(inv(l), 2))) * exp(-l * x)"), t3172, t3171, t3170]), @realanalysis.thm("REAL_FUNDAMENTAL_THEOREM_OF_CALCULUS")))
  let t3185 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3173), t3174), @tactics.ants_tac), t3184)
  thm_store.set("EXPONENTIAL_SECOND_MOMENT_INTEGRAL_INTERVAL", @tactics.prove(@term_syntax.parse_term("∀ l : Real, ∀ a : Real, real_of_num(0) < l && real_of_num(0) <= a → has_real_integral((x : Real) => l * (pow(x, 2) * exp(-l * x)), real_of_num(2) * pow(inv(l), 2) - (pow(a, 2) + (real_of_num(2) * (a * inv(l)) + real_of_num(2) * pow(inv(l), 2))) * exp(-l * a), real_interval([(real_of_num(0), a)]))"), t3185))
}

///|
/// EXPONENTIAL_SECOND_MOMENT_SEQ_TENDS
fn step_115() -> Unit raise {
  let t3193 = @simp.asm_simp_tac(@list.List([thm_store.get("EXPONENTIAL_PRODUCT_DECAY_SEQ")]))
  let t3192 = @simp.rewrite_tac(@list.List([@real.thm("REAL_SUB_RZERO")]))
  let t3191 = @list.List([@simp.rewrite_tac(@list.List([@real.thm("REAL_SUB_RZERO"), @realanalysis.thm("REALLIM_CONST")])), @tactics.all_tac])
  let t3190 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_SUB"))
  let t3189 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(2) * pow(inv((l : Real)), 2) == real_of_num(2) * pow(inv(l), 2) - real_of_num(0)"), (x3186 : @kernel.Thm) => @tactics.subst1_tac(x3186))
  let t3194 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3189), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t3190), @tactics.conj_tac), t3191), t3192), t3193)
  thm_store.set("EXPONENTIAL_SECOND_MOMENT_SEQ_TENDS", @tactics.prove(@term_syntax.parse_term("∀ l : Real, real_of_num(0) < l → op_minus_minus_minus_gt((k : Num) => real_of_num(2) * pow(inv(l), 2) - (pow(real_of_num(k), 2) + (real_of_num(2) * (real_of_num(k) * inv(l)) + real_of_num(2) * pow(inv(l), 2))) * exp(-l * real_of_num(k)), real_of_num(2) * pow(inv(l), 2), sequentially)"), t3194))
}

///|
/// EXPONENTIAL_SECOND_MOMENT
fn step_116() -> Unit raise {
  let t3339 = @simp.asm_simp_tac(@list.List([thm_store.get("EXPONENTIAL_SECOND_MOMENT_SEQ_TENDS")]))
  let t3336 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_POS")]))
  let t3335 = @tactics.match_mp_tac(thm_store.get("EXPONENTIAL_SECOND_MOMENT_INTEGRAL_INTERVAL"))
  let t3337 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realanalysis.thm("HAS_REAL_INTEGRAL_RESTRICT_UNIV")])), t3335), t3336)
  let t3334 = @meson.meson_tac(@list.List([]))
  let t3338 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @misc.thm("IN_REAL_INTERVAL")])), t3334), t3337])
  let t3333 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Real) => if real_of_num(0) <= x && x <= real_of_num((k : Num)) { (l : Real) * (pow(x, 2) * exp(-l * x)) } else { real_of_num(0) }) == ((x : Real) => if IN(x, real_interval([(real_of_num(0), real_of_num(k))])) { l * (pow(x, 2) * exp(-l * x)) } else { real_of_num(0) })"), (x3330 : @kernel.Thm) => @tactics.subst1_tac(x3330))
  let t3329 = @tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRAL_UNIQUE"))
  let t3328 = @simp.expand_tac("f")
  let t3327 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t3340 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), t3327), t3328), t3329), t3333), t3338), t3339])
  let t3326 = @tactics.subgoal_then(@term_syntax.parse_term("((k : Num) => real_integral(UNIV, (f : (Num, Real) -> Real)(k))) == ((k : Num) => real_of_num(2) * pow(inv((l : Real)), 2) - (pow(real_of_num(k), 2) + (real_of_num(2) * (real_of_num(k) * inv(l)) + real_of_num(2) * pow(inv(l), 2))) * exp(-l * real_of_num(k)))"), (x3323 : @kernel.Thm) => @tactics.subst1_tac(x3323))
  let t3322 = @simp.asm_rewrite_tac(@list.List([@metric.thm("TRIVIAL_LIMIT_SEQUENTIALLY")]))
  let t3321 = @tactics.exists_tac(@term_syntax.parse_term("(k : Num) => real_integral(UNIV, (f : (Num, Real) -> Real)(k))"))
  let t3320 = @tactics.match_mp_tac(@bool.ispec(@term_syntax.parse_term("sequentially"), @realanalysis.thm("REALLIM_UNIQUE")))
  let t3319 = @tactics.subgoal_then(@term_syntax.parse_term("real_integral(UNIV, (g : (Real) -> Real)) == real_of_num(2) * pow(inv((l : Real)), 2)"), fn(x3315 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x3315
    let t3318 = @simp.asm_rewrite_tac(@list.List([]))
    let t3317 = @simp.rewrite_tac(@list.List([@equal.gsym(@realanalysis.thm("HAS_REAL_INTEGRAL_INTEGRAL"))]))
    @tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.sym(th)])), t3317), t3318)
  })
  let t3302 = @list.List([@calc_rat.real_arith_tac, @simp.rewrite_tac(@list.List([@real.thm("REAL_LE_POW_2")]))])
  let t3303 = @tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), @tactics.conj_tac), t3302)
  let t3299 = @tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_INV")), @calc_rat.asm_real_arith_tac)
  let t3300 = @list.List([@simp.rewrite_tac(@list.List([@realarith.thm("REAL_POS")])), t3299])
  let t3301 = @list.List([@calc_rat.real_arith_tac, @tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), @tactics.conj_tac), t3300)])
  let t3304 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), @tactics.conj_tac), t3301), t3303])
  let t3298 = @tactics.match_mp_tac(@realarith.thm("REAL_LE_ADD"))
  let t3297 = @list.List([@simp.rewrite_tac(@list.List([@real.thm("REAL_LE_POW_2")])), @tactics.all_tac])
  let t3296 = @tactics.match_mp_tac(@realarith.thm("REAL_LE_ADD"))
  let t3295 = @simp.rewrite_tac(@list.List([@transcendentals.thm("REAL_EXP_POS_LE")]))
  let t3305 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), t3295), t3296), @tactics.conj_tac), t3297), t3298), @tactics.conj_tac), t3304), @calc_rat.real_arith_tac])
  let t3306 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (pow(real_of_num((k : Num)), 2) + (real_of_num(2) * (real_of_num(k) * inv((l : Real))) + real_of_num(2) * pow(inv(l), 2))) * exp(-l * real_of_num(k))"), (x3292 : @kernel.Thm) => @tactics.mp_tac(x3292)), t3305)
  let t3287 = @simp.rewrite_tac(@list.List([@transcendentals.thm("REAL_EXP_POS_LE")]))
  let t3288 = @list.List([@simp.rewrite_tac(@list.List([@real.thm("REAL_LE_POW_2")])), t3287])
  let t3289 = @list.List([@calc_rat.asm_real_arith_tac, @tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), @tactics.conj_tac), t3288)])
  let t3286 = @tactics.match_mp_tac(@realax.thm("REAL_LE_MUL"))
  let t3285 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3290 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.thm("IN_REAL_INTERVAL")])), t3285), t3286), @tactics.conj_tac), t3289)
  let t3284 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_POS")]))
  let t3291 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("EXPONENTIAL_SECOND_MOMENT_INTEGRAL_INTERVAL")), t3284), t3290])
  let t3283 = @tactics.exists_tac(@term_syntax.parse_term("real_interval([(real_of_num(0), real_of_num((k : Num)))])"))
  let t3282 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real) => (l : Real) * (pow(x, 2) * exp(-l * x))"))
  let t3307 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_POS")), t3282), t3283), @tactics.conj_tac), t3291), t3306])
  let t3308 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= real_of_num(2) * pow(inv((l : Real)), 2) - (pow(real_of_num((k : Num)), 2) + (real_of_num(2) * (real_of_num(k) * inv(l)) + real_of_num(2) * pow(inv(l), 2))) * exp(-l * real_of_num(k))"), (x3279 : @kernel.Thm) => @tactics.mp_tac(x3279)), t3307)
  let t3276 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_POS")]))
  let t3275 = @tactics.match_mp_tac(thm_store.get("EXPONENTIAL_SECOND_MOMENT_INTEGRAL_INTERVAL"))
  let t3277 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realanalysis.thm("HAS_REAL_INTEGRAL_RESTRICT_UNIV")])), t3275), t3276)
  let t3274 = @meson.meson_tac(@list.List([]))
  let t3278 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @misc.thm("IN_REAL_INTERVAL")])), t3274), t3277])
  let t3273 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Real) => if real_of_num(0) <= x && x <= real_of_num((k : Num)) { (l : Real) * (pow(x, 2) * exp(-l * x)) } else { real_of_num(0) }) == ((x : Real) => if IN(x, real_interval([(real_of_num(0), real_of_num(k))])) { l * (pow(x, 2) * exp(-l * x)) } else { real_of_num(0) })"), (x3270 : @kernel.Thm) => @tactics.subst1_tac(x3270))
  let t3269 = @tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRAL_UNIQUE"))
  let t3309 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("f"), t3269), t3273), t3278), t3308])
  let t3268 = @tactics.subgoal_then(@term_syntax.parse_term("real_integral(UNIV, (f : (Num, Real) -> Real)((k : Num))) == real_of_num(2) * pow(inv((l : Real)), 2) - (pow(real_of_num(k), 2) + (real_of_num(2) * (real_of_num(k) * inv(l)) + real_of_num(2) * pow(inv(l), 2))) * exp(-l * real_of_num(k))"), (x3265 : @kernel.Thm) => @tactics.subst1_tac(x3265))
  let t3264 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t3263 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(2) * pow(inv((l : Real)), 2)"))
  let t3310 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.thm("real_bounded"), @sets.thm("FORALL_IN_GSPEC"), @sets.thm("IN_UNIV")])), t3263), t3264), t3268), t3309)
  let t3260 = @simp.asm_rewrite_tac(@list.List([]))
  let t3259 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t3258 = @tactics.exists_tac(@term_syntax.parse_term("0"))
  let t3257 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t3256 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_SEQUENTIALLY")]))
  let t3261 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t3256), t3257), @tactics.disch_tac), t3258), t3259), @tactics.disch_tac), t3260), @calc_rat.asm_real_arith_tac)
  let t3254 = @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@real.thm("REAL_SUB_REFL"), @calc_int.thm("REAL_ABS_NUM")])), @calc_rat.asm_real_arith_tac)
  let t3253 = @simp.asm_rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")]))
  let t3252 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((N : Num))"))
  let t3255 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS")), t3252), t3253), t3254])
  let t3251 = @tactics.subgoal_then(@term_syntax.parse_term("(x : Real) <= real_of_num((n : Num))"), (x3248 : @kernel.Thm) => @tactics.assume_tac(x3248))
  let t3247 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t3246 = @tactics.exists_tac(@term_syntax.parse_term("(N : Num)"))
  let t3243 = @term_syntax.parse_term("(N : Num)")
  let t3245 = @tactics.disch_then((x3244 : @kernel.Thm) => @tactics.x_choose_tac(t3243, x3244))
  let t3242 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), @real.thm("REAL_ARCH_SIMPLE")))
  let t3241 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t3240 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_SEQUENTIALLY")]))
  let t3262 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t3240), t3241), @tactics.disch_tac), t3242), t3245), t3246), t3247), @tactics.disch_tac), t3251), t3255), t3261])
  let t3239 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))
  let t3238 = @simp.expand_tac("g")
  let t3237 = @simp.expand_tac("f")
  let t3311 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)")), @tactics.disch_tac), t3237), t3238), t3239), t3262)
  let t3233 = @simp.rewrite_tac(@list.List([@transcendentals.thm("REAL_EXP_POS_LE")]))
  let t3234 = @list.List([@simp.rewrite_tac(@list.List([@real.thm("REAL_LE_POW_2")])), t3233])
  let t3235 = @list.List([@calc_rat.asm_real_arith_tac, @tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), @tactics.conj_tac), t3234)])
  let t3236 = @tactics.try_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), @tactics.conj_tac), t3235))
  let t3232 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([@realax.thm("REAL_LE_REFL")]))))
  let t3231 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_OF_NUM_SUC"))]))
  let t3230 = @simp.expand_tac("f")
  let t3229 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t3312 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)")), t3229), @tactics.disch_tac), t3230), t3231), t3232), t3236), @calc_rat.asm_real_arith_tac)
  let t3226 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_POS")]))
  let t3225 = @tactics.match_mp_tac(thm_store.get("EXPONENTIAL_SECOND_MOMENT_INTEGRAL_INTERVAL"))
  let t3224 = @simp.rewrite_tac(@list.List([@realanalysis.thm("HAS_REAL_INTEGRAL_RESTRICT_UNIV")]))
  let t3223 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(2) * pow(inv((l : Real)), 2) - (pow(real_of_num((k : Num)), 2) + (real_of_num(2) * (real_of_num(k) * inv(l)) + real_of_num(2) * pow(inv(l), 2))) * exp(-l * real_of_num(k))"))
  let t3227 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realanalysis.thm("real_integrable_on")])), t3223), t3224), t3225), t3226)
  let t3222 = @meson.meson_tac(@list.List([]))
  let t3228 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @misc.thm("IN_REAL_INTERVAL")])), t3222), t3227])
  let t3221 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Real) => if real_of_num(0) <= x && x <= real_of_num((k : Num)) { (l : Real) * (pow(x, 2) * exp(-l * x)) } else { real_of_num(0) }) == ((x : Real) => if IN(x, real_interval([(real_of_num(0), real_of_num(k))])) { l * (pow(x, 2) * exp(-l * x)) } else { real_of_num(0) })"), (x3218 : @kernel.Thm) => @tactics.subst1_tac(x3218))
  let t3217 = @simp.expand_tac("f")
  let t3313 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)")), t3217), t3221), t3228), t3312, t3311, t3310])
  let t3216 = @tactics.repeat_tac(@tactics.conj_tac)
  let t3314 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_MONOTONE_CONVERGENCE_INCREASING")), t3216), t3313), @tactics.all_tac])
  let t3215 = @tactics.subgoal_then(@term_syntax.parse_term("real_integrable_on((g : (Real) -> Real), UNIV) && op_minus_minus_minus_gt((k : Num) => real_integral(UNIV, (f : (Num, Real) -> Real)(k)), real_integral(UNIV, g), sequentially)"), @tactics.strip_assume_tac)
  let t3213 = @simp.rewrite_tac(@list.List([@real.thm("REAL_MUL_AC")]))
  let t3212 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t3214 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("g"), t3212), @tactics.gen_tac), @class.cond_cases_tac), t3213), @tactics.all_tac])
  let t3211 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Real) => if real_of_num(0) <= x { pow(x, 2) * ((l : Real) * exp(-l * x)) } else { real_of_num(0) }) == (g : (Real) -> Real)"), (x3208 : @kernel.Thm) => @tactics.subst1_tac(x3208))
  let t3207 = @simp.abbrev_tac(@term_syntax.parse_term("(f : (Num, Real) -> Real) == ((k : Num) => (x : Real) => if real_of_num(0) <= x && x <= real_of_num(k) { (l : Real) * (pow(x, 2) * exp(-l * x)) } else { real_of_num(0) })"))
  let t3206 = @simp.abbrev_tac(@term_syntax.parse_term("(g : (Real) -> Real) == ((x : Real) => if real_of_num(0) <= x { (l : Real) * (pow(x, 2) * exp(-l * x)) } else { real_of_num(0) })"))
  let t3204 = @simp.rewrite_tac(@list.List([]))
  let t3205 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @tactics.gen_tac), @class.cond_cases_tac), t3204), @tactics.all_tac])
  let t3203 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Real) => if real_of_num(0) <= x { if real_of_num(0) <= x { pow(x, 2) * ((l : Real) * exp(-l * x)) } else { real_of_num(0) } } else { real_of_num(0) }) == ((x : Real) => if real_of_num(0) <= x { pow(x, 2) * (l * exp(-l * x)) } else { real_of_num(0) })"), (x3200 : @kernel.Thm) => @tactics.subst1_tac(x3200))
  let t3199 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t3198 = @tactics.conv_tac(@equal.once_depth_conv(@equal.beta_conv))
  let t3197 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@realanalysis.thm("HAS_REAL_INTEGRAL_RESTRICT_UNIV"))]))
  let t3196 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x2 : Real) * (if real_of_num(0) <= (x : Real) { (l : Real) * (e : Real) } else { real_of_num(0) }) == (if real_of_num(0) <= x { x2 * (l * e) } else { real_of_num(0) })"))]))
  let t3195 = @simp.rewrite_tac(@list.List([thm_store.get("exponential_density")]))
  let t3341 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3195), t3196), t3197), t3198), t3199), t3203), t3205), t3206), t3207), t3211), t3214), t3215), t3314), t3319), t3320), t3321), t3322), t3326), t3340)
  thm_store.set("EXPONENTIAL_SECOND_MOMENT", @tactics.prove(@term_syntax.parse_term("∀ l : Real, real_of_num(0) < l → has_real_integral((x : Real) => pow(x, 2) * exponential_density(l, x), real_of_num(2) * pow(inv(l), 2), {(x : Real) | real_of_num(0) <= x})"), t3341))
}

///|
/// EXPONENTIAL_SECOND_MOMENT_INTEGRAL
fn step_117() -> Unit raise {
  let t3343 = @simp.asm_simp_tac(@list.List([thm_store.get("EXPONENTIAL_SECOND_MOMENT")]))
  let t3342 = @tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRAL_UNIQUE"))
  let t3344 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3342), t3343)
  thm_store.set("EXPONENTIAL_SECOND_MOMENT_INTEGRAL", @tactics.prove(@term_syntax.parse_term("∀ l : Real, real_of_num(0) < l → real_integral({(x : Real) | real_of_num(0) <= x}, (x : Real) => pow(x, 2) * exponential_density(l, x)) == real_of_num(2) * pow(inv(l), 2)"), t3344))
}

///|
/// EXPONENTIAL_VARIANCE_INTEGRAL
fn step_118() -> Unit raise {
  let t3385 = @simp.asm_rewrite_tac(@list.List([]))
  let t3384 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t3386 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_LMUL")), t3384), t3385)
  let t3381 = @simp.asm_rewrite_tac(@list.List([]))
  let t3380 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_LMUL"))
  let t3382 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_LMUL")), t3380), t3381)
  let t3383 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t3382])
  let t3387 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_SUB")), @tactics.conj_tac), t3383), t3386])
  let t3379 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_ADD"))
  let t3378 = @tactics.subgoal_then(@term_syntax.parse_term("has_real_integral((x : Real) => pow(x, 2) * exponential_density((l : Real), x) - real_of_num(2) * (inv(l) * (x * exponential_density(l, x))) + pow(inv(l), 2) * exponential_density(l, x), real_of_num(2) * pow(inv(l), 2) - real_of_num(2) * (inv(l) * inv(l)) + pow(inv(l), 2) * real_of_num(1), {(x : Real) | real_of_num(0) <= x})"), fn(x3370 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x3370
    let t3376 = @simp.simp_tac(@list.List([]))
    let t3377 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@realarith.thm("REAL_POW_2"), @realarith.thm("REAL_MUL_RID")])), @calc_rat.real_arith_tac), t3376])
    let t3375 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(2) * pow(inv((l : Real)), 2) - real_of_num(2) * (inv(l) * inv(l)) + pow(inv(l), 2) * real_of_num(1) == pow(inv(l), 2)"), (x3372 : @kernel.Thm) => @tactics.subst1_tac(x3372))
    @tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@drule.match_mp(@realanalysis.thm("REAL_INTEGRAL_UNIQUE"))(th)), t3375), t3377)
  })
  let t3367 = @simp.asm_simp_tac(@list.List([thm_store.get("EXPONENTIAL_DENSITY_INTEGRAL")]))
  let t3366 = @meson.meson_tac(@list.List([]))
  let t3368 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), thm_store.get("exponential_density")])), t3366), t3367])
  let t3365 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real) => (l : Real) * exp(-l * x)"))
  let t3369 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_EQ")), t3365), @tactics.conj_tac), t3368), @tactics.all_tac])
  let t3364 = @tactics.subgoal_then(@term_syntax.parse_term("has_real_integral(exponential_density((l : Real)), real_of_num(1), {(x : Real) | real_of_num(0) <= x})"), (x3361 : @kernel.Thm) => @tactics.assume_tac(x3361))
  let t3360 = @list.List([@simp.asm_simp_tac(@list.List([thm_store.get("EXPONENTIAL_MEAN")])), @tactics.all_tac])
  let t3359 = @tactics.subgoal_then(@term_syntax.parse_term("has_real_integral((x : Real) => x * exponential_density((l : Real), x), inv(l), {(x : Real) | real_of_num(0) <= x})"), (x3356 : @kernel.Thm) => @tactics.assume_tac(x3356))
  let t3355 = @list.List([@simp.asm_simp_tac(@list.List([thm_store.get("EXPONENTIAL_SECOND_MOMENT")])), @tactics.all_tac])
  let t3354 = @tactics.subgoal_then(@term_syntax.parse_term("has_real_integral((x : Real) => pow(x, 2) * exponential_density((l : Real), x), real_of_num(2) * pow(inv(l), 2), {(x : Real) | real_of_num(0) <= x})"), (x3351 : @kernel.Thm) => @tactics.assume_tac(x3351))
  let t3349 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POW_2"), @calc_rat.real_arith(@term_syntax.parse_term("((x : Real) - (c : Real)) * (x - c) == x * x - real_of_num(2) * (c * x) + c * c"))]))
  let t3350 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @tactics.gen_tac), t3349), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t3348 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Real) => pow(x - inv((l : Real)), 2) * exponential_density(l, x)) == ((x : Real) => pow(x, 2) * exponential_density(l, x) - real_of_num(2) * (inv(l) * (x * exponential_density(l, x))) + pow(inv(l), 2) * exponential_density(l, x))"), (x3345 : @kernel.Thm) => @tactics.subst1_tac(x3345))
  let t3388 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3348), t3350), t3354), t3355), t3359), t3360), t3364), t3369), t3378), t3379), @tactics.conj_tac), t3387)
  thm_store.set("EXPONENTIAL_VARIANCE_INTEGRAL", @tactics.prove(@term_syntax.parse_term("∀ l : Real, real_of_num(0) < l → real_integral({(x : Real) | real_of_num(0) <= x}, (x : Real) => pow(x - inv(l), 2) * exponential_density(l, x)) == pow(inv(l), 2)"), t3388))
}

///|
/// uniform_density
fn step_119() -> Unit raise {
  thm_store.set("uniform_density", @pair.new_definition(@term_syntax.parse_term("(uniform_density : (Real, Real, Real) -> Real)((a : Real), (b : Real), (x : Real)) == (if a <= x && x <= b { inv(b - a) } else { real_of_num(0) })")))
}

///|
/// uniform_cdf
fn step_120() -> Unit raise {
  thm_store.set("uniform_cdf", @pair.new_definition(@term_syntax.parse_term("(uniform_cdf : (Real, Real, Real) -> Real)((a : Real), (b : Real), (x : Real)) == (if x < a { real_of_num(0) } else { if b <= x { real_of_num(1) } else { (x - a) / (b - a) } })")))
}

///|
/// UNIFORM_DENSITY_NONNEG
fn step_121() -> Unit raise {
  let t3391 = @tactics.match_mp_tac(@real.thm("REAL_LE_INV"))
  let t3390 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_LE_REFL")]))
  let t3389 = @simp.rewrite_tac(@list.List([thm_store.get("uniform_density")]))
  let t3392 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3389), @class.cond_cases_tac), t3390), t3391), @calc_rat.asm_real_arith_tac)
  thm_store.set("UNIFORM_DENSITY_NONNEG", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, ∀ x : Real, a < b → real_of_num(0) <= uniform_density(a, b, x)"), t3392))
}

///|
/// UNIFORM_DENSITY_POS
fn step_122() -> Unit raise {
  let t3395 = @tactics.match_mp_tac(@real.thm("REAL_LT_INV"))
  let t3394 = @simp.asm_rewrite_tac(@list.List([]))
  let t3393 = @simp.rewrite_tac(@list.List([thm_store.get("uniform_density")]))
  let t3396 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3393), t3394), t3395), @calc_rat.asm_real_arith_tac)
  thm_store.set("UNIFORM_DENSITY_POS", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, ∀ x : Real, a < b && a <= x && x <= b → real_of_num(0) < uniform_density(a, b, x)"), t3396))
}

///|
/// UNIFORM_DENSITY_ZERO
fn step_123() -> Unit raise {
  let t3398 = @simp.rewrite_tac(@list.List([]))
  let t3397 = @simp.rewrite_tac(@list.List([thm_store.get("uniform_density")]))
  let t3399 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3397), @class.cond_cases_tac), t3398), @calc_rat.asm_real_arith_tac)
  thm_store.set("UNIFORM_DENSITY_ZERO", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, ∀ x : Real, x < a || b < x → uniform_density(a, b, x) == real_of_num(0)"), t3399))
}

///|
/// UNIFORM_DENSITY_VALUE
fn step_124() -> Unit raise {
  let t3401 = @simp.asm_rewrite_tac(@list.List([]))
  let t3400 = @simp.rewrite_tac(@list.List([thm_store.get("uniform_density")]))
  let t3402 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3400), t3401)
  thm_store.set("UNIFORM_DENSITY_VALUE", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, ∀ x : Real, a <= x && x <= b → uniform_density(a, b, x) == inv(b - a)"), t3402))
}

///|
/// UNIFORM_DENSITY_INTEGRAL
fn step_125() -> Unit raise {
  let t3418 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_CONST"))
  let t3417 = @list.List([@simp.asm_simp_tac(@list.List([@realax.thm("REAL_MUL_LINV")])), @tactics.all_tac])
  let t3416 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(1) == inv((b : Real) - (a : Real)) * (b - a)"), (x3413 : @kernel.Thm) => @tactics.subst1_tac(x3413))
  let t3412 = @simp.rewrite_tac(@list.List([@realanalysis.thm("HAS_REAL_INTEGRAL_RESTRICT_UNIV")]))
  let t3411 = @list.List([@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @misc.thm("IN_REAL_INTERVAL"), thm_store.get("uniform_density")])), @tactics.all_tac])
  let t3410 = @tactics.subgoal_then(@term_syntax.parse_term("uniform_density((a : Real), (b : Real)) == ((x : Real) => if IN(x, real_interval([(a, b)])) { inv(b - a) } else { real_of_num(0) })"), (x3407 : @kernel.Thm) => @tactics.subst1_tac(x3407))
  let t3406 = @tactics.subgoal_then(@term_syntax.parse_term("!((b : Real) - (a : Real) == real_of_num(0))"), (x3403 : @kernel.Thm) => @tactics.assume_tac(x3403))
  let t3419 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3406), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t3410), t3411), t3412), t3416), t3417), t3418), @calc_rat.asm_real_arith_tac)
  thm_store.set("UNIFORM_DENSITY_INTEGRAL", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, a < b → has_real_integral(uniform_density(a, b), real_of_num(1), UNIV)"), t3419))
}

///|
/// UNIFORM_DENSITY_INTEGRABLE
fn step_126() -> Unit raise {
  let t3422 = @simp.asm_simp_tac(@list.List([thm_store.get("UNIFORM_DENSITY_INTEGRAL")]))
  let t3421 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t3420 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_INTEGRABLE"))
  let t3423 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3420), t3421), t3422)
  thm_store.set("UNIFORM_DENSITY_INTEGRABLE", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, a < b → real_integrable_on(uniform_density(a, b), UNIV)"), t3423))
}

///|
/// UNIFORM_CDF_LEFT
fn step_127() -> Unit raise {
  let t3429 = @simp.rewrite_tac(@list.List([@real.thm("REAL_SUB_REFL"), @realax.thm("real_div"), @calc_int.thm("REAL_MUL_LZERO")]))
  let t3428 = @tactics.subgoal_then(@term_syntax.parse_term("!((b : Real) <= (a : Real))"), fn(x3426 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x3426
    @simp.rewrite_tac(@list.List([th]))
  })
  let t3425 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_LT_REFL")]))
  let t3424 = @simp.rewrite_tac(@list.List([thm_store.get("uniform_cdf")]))
  let t3430 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3424), t3425), t3428), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t3429)
  thm_store.set("UNIFORM_CDF_LEFT", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, a < b → uniform_cdf(a, b, a) == real_of_num(0)"), t3430))
}

///|
/// UNIFORM_CDF_RIGHT
fn step_128() -> Unit raise {
  let t3435 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_LE_REFL")]))
  let t3434 = @tactics.subgoal_then(@term_syntax.parse_term("!((b : Real) < (a : Real))"), fn(x3432 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x3432
    @simp.rewrite_tac(@list.List([th]))
  })
  let t3431 = @simp.rewrite_tac(@list.List([thm_store.get("uniform_cdf")]))
  let t3436 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3431), t3434), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t3435)
  thm_store.set("UNIFORM_CDF_RIGHT", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, a < b → uniform_cdf(a, b, b) == real_of_num(1)"), t3436))
}

///|
/// UNIFORM_CDF_BOUNDS
fn step_129() -> Unit raise {
  let t3450 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_MUL_RINV"), @calc_rat.real_arith(@term_syntax.parse_term("(a : Real) < (b : Real) → !(b - a == real_of_num(0))"))]))
  let t3451 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_RMUL")), @tactics.conj_tac), @list.List([@calc_rat.asm_real_arith_tac, @calc_rat.asm_real_arith_tac])), t3450])
  let t3449 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Real) - (a : Real)) * inv((b : Real) - a) <= (b - a) * inv(b - a)"), (x3446 : @kernel.Thm) => @tactics.mp_tac(x3446))
  let t3445 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LT_INV")), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t3444 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < inv((b : Real) - (a : Real))"), (x3441 : @kernel.Thm) => @tactics.assume_tac(x3441))
  let t3452 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.thm("real_div")])), t3444), t3445), t3449), t3451)
  let t3453 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_DIV")), @calc_rat.asm_real_arith_tac), t3452])
  let t3440 = @tactics.try_tac(@calc_rat.real_arith_tac)
  let t3439 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_POS"), @realax.thm("REAL_LE_REFL")]))
  let t3438 = @tactics.repeat_tac(@class.cond_cases_tac)
  let t3437 = @simp.rewrite_tac(@list.List([thm_store.get("uniform_cdf")]))
  let t3454 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t3437), t3438), t3439), t3440), @tactics.conj_tac), t3453)
  thm_store.set("UNIFORM_CDF_BOUNDS", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, ∀ x : Real, a < b → real_of_num(0) <= uniform_cdf(a, b, x) && uniform_cdf(a, b, x) <= real_of_num(1)"), t3454))
}

///|
/// UNIFORM_CDF_MONO
fn step_130() -> Unit raise {
  let t3473 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_MUL_RINV"), @calc_rat.real_arith(@term_syntax.parse_term("(a : Real) < (b : Real) → !(b - a == real_of_num(0))"))]))
  let t3474 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_RMUL")), @tactics.conj_tac), @list.List([@calc_rat.asm_real_arith_tac, @calc_rat.asm_real_arith_tac])), t3473])
  let t3472 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Real) - (a : Real)) * inv((b : Real) - a) <= (b - a) * inv(b - a)"), (x3469 : @kernel.Thm) => @tactics.mp_tac(x3469))
  let t3468 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LT_INV")), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t3467 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < inv((b : Real) - (a : Real))"), (x3464 : @kernel.Thm) => @tactics.assume_tac(x3464))
  let t3462 = @list.List([@calc_rat.asm_real_arith_tac, @tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_INV")), @calc_rat.asm_real_arith_tac)])
  let t3463 = @tactics.try_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_RMUL")), @tactics.conj_tac), t3462))
  let t3461 = @simp.rewrite_tac(@list.List([@realax.thm("real_div")]))
  let t3460 = @tactics.try_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_DIV")), @calc_rat.asm_real_arith_tac))
  let t3459 = @tactics.try_tac(@calc_rat.asm_real_arith_tac)
  let t3458 = @tactics.try_tac(@calc_rat.real_arith_tac)
  let t3457 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_POS"), @realax.thm("REAL_LE_REFL")]))
  let t3456 = @tactics.repeat_tac(@class.cond_cases_tac)
  let t3455 = @simp.rewrite_tac(@list.List([thm_store.get("uniform_cdf")]))
  let t3475 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t3455), t3456), t3457), t3458), t3459), t3460), t3461), t3463), t3467), t3468), t3472), t3474)
  thm_store.set("UNIFORM_CDF_MONO", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, ∀ x : Real, ∀ y : Real, a < b && x <= y → uniform_cdf(a, b, x) <= uniform_cdf(a, b, y)"), t3475))
}

///|
/// IDENTITY_HAS_REAL_INTEGRAL
fn step_131() -> Unit raise {
  let t3483 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(b : Real) / real_of_num(2) - (a : Real) / real_of_num(2) == (b - a) / real_of_num(2)"))]))
  let t3482 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t3481 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_DERIVATIVE_ATREAL_WITHIN"))
  let t3484 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3481), @realanalysis.real_diff_tac), t3482), @calc_rat.real_arith_tac), t3483])
  let t3480 = @simp.asm_rewrite_tac(@list.List([]))
  let t3476 = @term_syntax.parse_term("(b : Real)")
  let t3477 = @term_syntax.parse_term("(a : Real)")
  let t3478 = @term_syntax.parse_term("(x : Real) => x")
  let t3479 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Real) => pow(x, 2) / real_of_num(2)"), t3478, t3477, t3476]), @realanalysis.thm("REAL_FUNDAMENTAL_THEOREM_OF_CALCULUS")))
  let t3485 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3479), t3480), @tactics.ants_tac), t3484)
  thm_store.set("IDENTITY_HAS_REAL_INTEGRAL", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, a <= b → has_real_integral((x : Real) => x, (pow(b, 2) - pow(a, 2)) / real_of_num(2), real_interval([(a, b)]))"), t3485))
}

///|
/// UNIFORM_MEAN
fn step_132() -> Unit raise {
  let t3502 = @tactics.match_mp_tac(thm_store.get("IDENTITY_HAS_REAL_INTEGRAL"))
  let t3503 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_LMUL")), t3502), @calc_rat.asm_real_arith_tac)
  let t3501 = @simp.asm_rewrite_tac(@list.List([]))
  let t3504 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_field(@term_syntax.parse_term("!((b : Real) - (a : Real) == real_of_num(0)) → (a + b) / real_of_num(2) == inv(b - a) * ((pow(b, 2) - pow(a, 2)) / real_of_num(2))"))), t3501), t3503])
  let t3500 = @tactics.subgoal_then(@term_syntax.parse_term("((a : Real) + (b : Real)) / real_of_num(2) == inv(b - a) * ((pow(b, 2) - pow(a, 2)) / real_of_num(2))"), (x3497 : @kernel.Thm) => @tactics.subst1_tac(x3497))
  let t3496 = @simp.rewrite_tac(@list.List([@realanalysis.thm("HAS_REAL_INTEGRAL_RESTRICT_UNIV")]))
  let t3494 = @simp.asm_rewrite_tac(@list.List([]))
  let t3495 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @misc.thm("IN_REAL_INTERVAL"), thm_store.get("uniform_density")])), @tactics.gen_tac), @class.cond_cases_tac), t3494), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t3493 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Real) => x * uniform_density((a : Real), (b : Real), x)) == ((x : Real) => if IN(x, real_interval([(a, b)])) { inv(b - a) * x } else { real_of_num(0) })"), (x3490 : @kernel.Thm) => @tactics.subst1_tac(x3490))
  let t3489 = @tactics.subgoal_then(@term_syntax.parse_term("!((b : Real) - (a : Real) == real_of_num(0))"), (x3486 : @kernel.Thm) => @tactics.assume_tac(x3486))
  let t3505 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3489), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t3493), t3495), t3496), t3500), t3504)
  thm_store.set("UNIFORM_MEAN", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, a < b → has_real_integral((x : Real) => x * uniform_density(a, b, x), (a + b) / real_of_num(2), UNIV)"), t3505))
}

///|
/// UNIFORM_MEAN_INTEGRAL
fn step_133() -> Unit raise {
  let t3507 = @simp.asm_simp_tac(@list.List([thm_store.get("UNIFORM_MEAN")]))
  let t3506 = @tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRAL_UNIQUE"))
  let t3508 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3506), t3507)
  thm_store.set("UNIFORM_MEAN_INTEGRAL", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, a < b → real_integral(UNIV, (x : Real) => x * uniform_density(a, b, x)) == (a + b) / real_of_num(2)"), t3508))
}

///|
/// SQUARE_HAS_REAL_INTEGRAL
fn step_134() -> Unit raise {
  let t3516 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(b : Real) / real_of_num(3) - (a : Real) / real_of_num(3) == (b - a) / real_of_num(3)"))]))
  let t3515 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t3514 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_DERIVATIVE_ATREAL_WITHIN"))
  let t3517 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3514), @realanalysis.real_diff_tac), t3515), @calc_rat.real_arith_tac), t3516])
  let t3513 = @simp.asm_rewrite_tac(@list.List([]))
  let t3509 = @term_syntax.parse_term("(b : Real)")
  let t3510 = @term_syntax.parse_term("(a : Real)")
  let t3511 = @term_syntax.parse_term("(x : Real) => pow(x, 2)")
  let t3512 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Real) => pow(x, 3) / real_of_num(3)"), t3511, t3510, t3509]), @realanalysis.thm("REAL_FUNDAMENTAL_THEOREM_OF_CALCULUS")))
  let t3518 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3512), t3513), @tactics.ants_tac), t3517)
  thm_store.set("SQUARE_HAS_REAL_INTEGRAL", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, a <= b → has_real_integral((x : Real) => pow(x, 2), (pow(b, 3) - pow(a, 3)) / real_of_num(3), real_interval([(a, b)]))"), t3518))
}

///|
/// UNIFORM_SECOND_MOMENT
fn step_135() -> Unit raise {
  let t3535 = @tactics.match_mp_tac(thm_store.get("SQUARE_HAS_REAL_INTEGRAL"))
  let t3536 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_LMUL")), t3535), @calc_rat.asm_real_arith_tac)
  let t3534 = @simp.asm_rewrite_tac(@list.List([]))
  let t3537 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_field(@term_syntax.parse_term("!((b : Real) - (a : Real) == real_of_num(0)) → (pow(a, 2) + (a * b + pow(b, 2))) / real_of_num(3) == inv(b - a) * ((pow(b, 3) - pow(a, 3)) / real_of_num(3))"))), t3534), t3536])
  let t3533 = @tactics.subgoal_then(@term_syntax.parse_term("(pow((a : Real), 2) + (a * (b : Real) + pow(b, 2))) / real_of_num(3) == inv(b - a) * ((pow(b, 3) - pow(a, 3)) / real_of_num(3))"), (x3530 : @kernel.Thm) => @tactics.subst1_tac(x3530))
  let t3529 = @simp.rewrite_tac(@list.List([@realanalysis.thm("HAS_REAL_INTEGRAL_RESTRICT_UNIV")]))
  let t3527 = @simp.asm_rewrite_tac(@list.List([]))
  let t3528 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @misc.thm("IN_REAL_INTERVAL"), thm_store.get("uniform_density")])), @tactics.gen_tac), @class.cond_cases_tac), t3527), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t3526 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Real) => pow(x, 2) * uniform_density((a : Real), (b : Real), x)) == ((x : Real) => if IN(x, real_interval([(a, b)])) { inv(b - a) * pow(x, 2) } else { real_of_num(0) })"), (x3523 : @kernel.Thm) => @tactics.subst1_tac(x3523))
  let t3522 = @tactics.subgoal_then(@term_syntax.parse_term("!((b : Real) - (a : Real) == real_of_num(0))"), (x3519 : @kernel.Thm) => @tactics.assume_tac(x3519))
  let t3538 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3522), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t3526), t3528), t3529), t3533), t3537)
  thm_store.set("UNIFORM_SECOND_MOMENT", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, a < b → has_real_integral((x : Real) => pow(x, 2) * uniform_density(a, b, x), (pow(a, 2) + (a * b + pow(b, 2))) / real_of_num(3), UNIV)"), t3538))
}

///|
/// UNIFORM_SECOND_MOMENT_INTEGRAL
fn step_136() -> Unit raise {
  let t3540 = @simp.asm_simp_tac(@list.List([thm_store.get("UNIFORM_SECOND_MOMENT")]))
  let t3539 = @tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRAL_UNIQUE"))
  let t3541 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3539), t3540)
  thm_store.set("UNIFORM_SECOND_MOMENT_INTEGRAL", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, a < b → real_integral(UNIV, (x : Real) => pow(x, 2) * uniform_density(a, b, x)) == (pow(a, 2) + (a * b + pow(b, 2))) / real_of_num(3)"), t3541))
}

///|
/// UNIFORM_VARIANCE_INTEGRAL
fn step_137() -> Unit raise {
  let t3584 = @simp.asm_rewrite_tac(@list.List([]))
  let t3583 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t3585 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_LMUL")), t3583), t3584)
  let t3580 = @simp.asm_rewrite_tac(@list.List([]))
  let t3579 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_LMUL"))
  let t3581 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_LMUL")), t3579), t3580)
  let t3582 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t3581])
  let t3586 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_SUB")), @tactics.conj_tac), t3582), t3585])
  let t3578 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_ADD"))
  let t3577 = @tactics.subgoal_then(@term_syntax.parse_term("has_real_integral((x : Real) => pow(x, 2) * uniform_density((a : Real), (b : Real), x) - real_of_num(2) * ((mu : Real) * (x * uniform_density(a, b, x))) + pow(mu, 2) * uniform_density(a, b, x), (pow(a, 2) + (a * b + pow(b, 2))) / real_of_num(3) - real_of_num(2) * (mu * ((a + b) / real_of_num(2))) + pow(mu, 2) * real_of_num(1), UNIV)"), fn(x3568 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x3568
    let t3575 = @simp.simp_tac(@list.List([]))
    let t3576 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@realarith.thm("REAL_POW_2"), @realarith.thm("REAL_MUL_RID")])), @calc_rat.real_arith_tac), t3575])
    let t3574 = @tactics.subgoal_then(@term_syntax.parse_term("(pow((a : Real), 2) + (a * (b : Real) + pow(b, 2))) / real_of_num(3) - real_of_num(2) * ((a + b) / real_of_num(2) * ((a + b) / real_of_num(2))) + pow((a + b) / real_of_num(2), 2) * real_of_num(1) == pow(b - a, 2) / real_of_num(12)"), (x3571 : @kernel.Thm) => @tactics.subst1_tac(x3571))
    let t3570 = @simp.expand_tac("mu")
    @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@drule.match_mp(@realanalysis.thm("REAL_INTEGRAL_UNIQUE"))(th)), t3570), t3574), t3576)
  })
  let t3567 = @list.List([@simp.asm_simp_tac(@list.List([thm_store.get("UNIFORM_DENSITY_INTEGRAL")])), @tactics.all_tac])
  let t3566 = @tactics.subgoal_then(@term_syntax.parse_term("has_real_integral(uniform_density((a : Real), (b : Real)), real_of_num(1), UNIV)"), (x3563 : @kernel.Thm) => @tactics.assume_tac(x3563))
  let t3562 = @list.List([@simp.asm_simp_tac(@list.List([thm_store.get("UNIFORM_MEAN")])), @tactics.all_tac])
  let t3561 = @tactics.subgoal_then(@term_syntax.parse_term("has_real_integral((x : Real) => x * uniform_density((a : Real), (b : Real), x), (a + b) / real_of_num(2), UNIV)"), (x3558 : @kernel.Thm) => @tactics.assume_tac(x3558))
  let t3557 = @list.List([@simp.asm_simp_tac(@list.List([thm_store.get("UNIFORM_SECOND_MOMENT")])), @tactics.all_tac])
  let t3556 = @tactics.subgoal_then(@term_syntax.parse_term("has_real_integral((x : Real) => pow(x, 2) * uniform_density((a : Real), (b : Real), x), (pow(a, 2) + (a * b + pow(b, 2))) / real_of_num(3), UNIV)"), (x3553 : @kernel.Thm) => @tactics.assume_tac(x3553))
  let t3551 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POW_2"), @calc_rat.real_arith(@term_syntax.parse_term("((x : Real) - (c : Real)) * (x - c) == x * x - real_of_num(2) * (c * x) + c * c"))]))
  let t3552 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @tactics.gen_tac), t3551), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t3550 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Real) => pow(x - (mu : Real), 2) * uniform_density((a : Real), (b : Real), x)) == ((x : Real) => pow(x, 2) * uniform_density(a, b, x) - real_of_num(2) * (mu * (x * uniform_density(a, b, x))) + pow(mu, 2) * uniform_density(a, b, x))"), (x3547 : @kernel.Thm) => @tactics.subst1_tac(x3547))
  let t3546 = @simp.abbrev_tac(@term_syntax.parse_term("(mu : Real) == ((a : Real) + (b : Real)) / real_of_num(2)"))
  let t3545 = @tactics.subgoal_then(@term_syntax.parse_term("!((b : Real) - (a : Real) == real_of_num(0))"), (x3542 : @kernel.Thm) => @tactics.assume_tac(x3542))
  let t3587 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3545), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t3546), t3550), t3552), t3556), t3557), t3561), t3562), t3566), t3567), t3577), t3578), @tactics.conj_tac), t3586)
  thm_store.set("UNIFORM_VARIANCE_INTEGRAL", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, a < b → real_integral(UNIV, (x : Real) => pow(x - (a + b) / real_of_num(2), 2) * uniform_density(a, b, x)) == pow(b - a, 2) / real_of_num(12)"), t3587))
}

///|
/// NORMAL_SHIFTED_COS_INTEGRAL
fn step_138() -> Unit raise {
  let t3640 = @list.List([@calc_rat.asm_real_arith_tac, @simp.asm_simp_tac(@list.List([@real.thm("REAL_INV_INV"), @realax.thm("REAL_MUL_LID")]))])
  let t3639 = @tactics.subgoal_then(@term_syntax.parse_term("abs((sigma : Real)) == sigma"), fn(x3637 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_4 = x3637
    @simp.rewrite_tac(@list.List([th_4]))
  })
  let t3636 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_INV")]))
  let t3635 = @tactics.subgoal_then(@term_syntax.parse_term("inv(abs(inv((sigma : Real)))) * exp(-(pow(sigma, 2) * (pow((t : Real), 2) / real_of_num(2)))) == sigma * exp(-(pow(sigma, 2) * (pow(t, 2) / real_of_num(2))))"), fn(x3633 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_3 = x3633
    @simp.rewrite_tac(@list.List([th_3]))
  })
  let t3631 = @tactics.conv_tac(@calc_rat.real_field)
  let t3630 = @tactics.undisch_tac(@term_syntax.parse_term("!((sigma : Real) == real_of_num(0))"))
  let t3632 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)")), t3630), t3631), @tactics.all_tac])
  let t3629 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, (t : Real) * (sigma : Real) * ((x - (mu : Real)) / sigma) == t * (x - mu)"), fn(x3627 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_2 = x3627
    @simp.rewrite_tac(@list.List([th_2]))
  })
  let t3625 = @tactics.conv_tac(@calc_rat.real_field)
  let t3624 = @tactics.undisch_tac(@term_syntax.parse_term("!((sigma : Real) == real_of_num(0))"))
  let t3626 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)")), t3624), t3625), @tactics.all_tac])
  let t3623 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, inv((sigma : Real)) * x + -((mu : Real) / sigma) == (x - mu) / sigma"), fn(x3621 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_1 = x3621
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t3620 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_INV_EQ_0")]))
  let t3616 = @term_syntax.parse_term("-((mu : Real) / (sigma : Real))")
  let t3617 = @term_syntax.parse_term("inv((sigma : Real))")
  let t3618 = @term_syntax.parse_term("exp(-(pow((sigma : Real), 2) * (pow((t : Real), 2) / real_of_num(2))))")
  let t3619 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(u : Real) => std_normal_density(u) * cos((t : Real) * (sigma : Real) * u)"), t3618, t3617, t3616]), thm_store.get("HAS_REAL_INTEGRAL_AFFINITY_UNIV")))
  let t3615 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_POW_MUL")])), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t3614 = @tactics.subgoal_then(@term_syntax.parse_term("pow((t : Real) * (sigma : Real), 2) / real_of_num(2) == pow(sigma, 2) * (pow(t, 2) / real_of_num(2))"), fn(x3612 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x3612
    @simp.rewrite_tac(@list.List([th]))
  })
  let t3611 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(t : Real) * (sigma : Real)"), @characteristic_functions.thm("STD_NORMAL_CHAR_FN_RE")))
  let t3610 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_LMUL"))
  let t3608 = @tactics.conv_tac(@calc_rat.real_field)
  let t3609 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!((sigma : Real) == real_of_num(0))")), t3608), @tactics.all_tac])
  let t3607 = @tactics.subgoal_then(@term_syntax.parse_term("exp(-(pow((sigma : Real), 2) * (pow((t : Real), 2) / real_of_num(2)))) == inv(sigma) * (sigma * exp(-(pow(sigma, 2) * (pow(t, 2) / real_of_num(2)))))"), (x3604 : @kernel.Thm) => @tactics.subst1_tac(x3604))
  let t3602 = @simp.asm_simp_tac(@list.List([thm_store.get("NORMAL_DENSITY_STANDARDIZE")]))
  let t3601 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t3603 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), t3601), t3602), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t3600 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Real) => normal_density((mu : Real), (sigma : Real), x) * cos((t : Real) * (x - mu))) == ((x : Real) => inv(sigma) * (std_normal_density((x - mu) / sigma) * cos(t * (x - mu))))"), (x3597 : @kernel.Thm) => @tactics.subst1_tac(x3597))
  let t3596 = @list.List([@simp.asm_simp_tac(@list.List([@real.thm("REAL_INV_EQ_0")])), @tactics.all_tac])
  let t3595 = @tactics.subgoal_then(@term_syntax.parse_term("!(inv((sigma : Real)) == real_of_num(0))"), (x3592 : @kernel.Thm) => @tactics.assume_tac(x3592))
  let t3591 = @tactics.subgoal_then(@term_syntax.parse_term("!((sigma : Real) == real_of_num(0))"), (x3588 : @kernel.Thm) => @tactics.assume_tac(x3588))
  let t3641 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3591), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t3595), t3596), t3600), t3603), t3607), t3609), t3610), t3611), t3614), t3615), @tactics.disch_tac), t3619), t3620), t3623), t3626), t3629), t3632), t3635), t3636), t3639), t3640)
  thm_store.set("NORMAL_SHIFTED_COS_INTEGRAL", @tactics.prove(@term_syntax.parse_term("∀ mu : Real, ∀ sigma : Real, ∀ t : Real, real_of_num(0) < sigma → has_real_integral((x : Real) => normal_density(mu, sigma, x) * cos(t * (x - mu)), exp(-(pow(sigma, 2) * (pow(t, 2) / real_of_num(2)))), UNIV)"), t3641))
}

///|
/// NORMAL_SHIFTED_SIN_INTEGRAL
fn step_139() -> Unit raise {
  let t3681 = @tactics.conv_tac(@calc_rat.real_field)
  let t3680 = @tactics.undisch_tac(@term_syntax.parse_term("!((sigma : Real) == real_of_num(0))"))
  let t3679 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t3678 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, (t : Real) * (sigma : Real) * ((x - (mu : Real)) / sigma) == t * (x - mu)"), fn(x3676 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_1 = x3676
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t3674 = @tactics.conv_tac(@calc_rat.real_field)
  let t3673 = @tactics.undisch_tac(@term_syntax.parse_term("!((sigma : Real) == real_of_num(0))"))
  let t3675 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)")), t3673), t3674), @tactics.all_tac])
  let t3672 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, inv((sigma : Real)) * x + -((mu : Real) / sigma) == (x - mu) / sigma"), fn(x3670 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x3670
    @simp.rewrite_tac(@list.List([th]))
  })
  let t3669 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_RZERO")]))
  let t3668 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_INV_EQ_0")]))
  let t3664 = @term_syntax.parse_term("-((mu : Real) / (sigma : Real))")
  let t3665 = @term_syntax.parse_term("inv((sigma : Real))")
  let t3666 = @term_syntax.parse_term("real_of_num(0)")
  let t3667 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(u : Real) => std_normal_density(u) * sin((t : Real) * (sigma : Real) * u)"), t3666, t3665, t3664]), thm_store.get("HAS_REAL_INTEGRAL_AFFINITY_UNIV")))
  let t3663 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(t : Real) * (sigma : Real)"), @characteristic_functions.thm("STD_NORMAL_CHAR_FN_IM")))
  let t3662 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_LMUL"))
  let t3661 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) == inv((sigma : Real)) * real_of_num(0)"), (x3658 : @kernel.Thm) => @tactics.subst1_tac(x3658))
  let t3656 = @simp.asm_simp_tac(@list.List([thm_store.get("NORMAL_DENSITY_STANDARDIZE")]))
  let t3655 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t3657 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), t3655), t3656), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t3654 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Real) => normal_density((mu : Real), (sigma : Real), x) * sin((t : Real) * (x - mu))) == ((x : Real) => inv(sigma) * (std_normal_density((x - mu) / sigma) * sin(t * (x - mu))))"), (x3651 : @kernel.Thm) => @tactics.subst1_tac(x3651))
  let t3650 = @list.List([@simp.asm_simp_tac(@list.List([@real.thm("REAL_INV_EQ_0")])), @tactics.all_tac])
  let t3649 = @tactics.subgoal_then(@term_syntax.parse_term("!(inv((sigma : Real)) == real_of_num(0))"), (x3646 : @kernel.Thm) => @tactics.assume_tac(x3646))
  let t3645 = @tactics.subgoal_then(@term_syntax.parse_term("!((sigma : Real) == real_of_num(0))"), (x3642 : @kernel.Thm) => @tactics.assume_tac(x3642))
  let t3682 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3645), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t3649), t3650), t3654), t3657), t3661), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t3662), t3663), @tactics.disch_tac), t3667), t3668), t3669), t3672), t3675), t3678), t3679), t3680), t3681)
  thm_store.set("NORMAL_SHIFTED_SIN_INTEGRAL", @tactics.prove(@term_syntax.parse_term("∀ mu : Real, ∀ sigma : Real, ∀ t : Real, real_of_num(0) < sigma → has_real_integral((x : Real) => normal_density(mu, sigma, x) * sin(t * (x - mu)), real_of_num(0), UNIV)"), t3682))
}

///|
/// NORMAL_CHAR_FN_RE
fn step_140() -> Unit raise {
  let t3702 = @simp.asm_simp_tac(@list.List([thm_store.get("NORMAL_SHIFTED_SIN_INTEGRAL")]))
  let t3701 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_RMUL"))
  let t3703 = @tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(d : Real) * ((s : Real) * (sm : Real)) == d * s * sm"))])), t3701), t3702)
  let t3700 = @simp.asm_simp_tac(@list.List([thm_store.get("NORMAL_SHIFTED_COS_INTEGRAL")]))
  let t3699 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_RMUL"))
  let t3704 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(d : Real) * ((c : Real) * (cm : Real)) == d * c * cm"))])), t3699), t3700), t3703])
  let t3698 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_SUB"))
  let t3697 = @list.List([@simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LZERO"), @real.thm("REAL_SUB_RZERO"), @real.thm("REAL_MUL_AC")])), @tactics.all_tac])
  let t3696 = @tactics.subgoal_then(@term_syntax.parse_term("exp(-(pow((sigma : Real), 2) * (pow((t : Real), 2) / real_of_num(2)))) * cos((mu : Real) * t) == exp(-(pow(sigma, 2) * (pow(t, 2) / real_of_num(2)))) * cos(t * mu) - real_of_num(0) * sin(t * mu)"), (x3693 : @kernel.Thm) => @tactics.subst1_tac(x3693))
  let t3692 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(d : Real) * ((c1 : Real) * (cm : Real) - (s1 : Real) * (sm : Real)) == d * (c1 * cm) - d * (s1 * sm)"))]))
  let t3690 = @tactics.disch_then(fn(x3688 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_1 = x3688
    @simp.rewrite_tac(@list.List([@equal.gsym(th_1)]))
  })
  let t3686 = @term_syntax.parse_term("(t : Real) * (mu : Real)")
  let t3687 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(t : Real) * ((x : Real) - (mu : Real))"), t3686]), @transcendentals.thm("COS_ADD")))
  let t3691 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)")), t3687), t3690), @tactics.ap_term_tac), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t3685 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, cos((t : Real) * x) == cos(t * (x - (mu : Real))) * cos(t * mu) - sin(t * (x - mu)) * sin(t * mu)"), fn(x3683 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x3683
    @simp.once_rewrite_tac(@list.List([th]))
  })
  let t3705 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3685), t3691), t3692), t3696), t3697), t3698), @tactics.conj_tac), t3704)
  thm_store.set("NORMAL_CHAR_FN_RE", @tactics.prove(@term_syntax.parse_term("∀ mu : Real, ∀ sigma : Real, ∀ t : Real, real_of_num(0) < sigma → has_real_integral((x : Real) => normal_density(mu, sigma, x) * cos(t * x), exp(-(pow(sigma, 2) * (pow(t, 2) / real_of_num(2)))) * cos(mu * t), UNIV)"), t3705))
}

///|
/// NORMAL_CHAR_FN_IM
fn step_141() -> Unit raise {
  let t3725 = @simp.asm_simp_tac(@list.List([thm_store.get("NORMAL_SHIFTED_COS_INTEGRAL")]))
  let t3724 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_RMUL"))
  let t3726 = @tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(d : Real) * ((c : Real) * (sm : Real)) == d * c * sm"))])), t3724), t3725)
  let t3723 = @simp.asm_simp_tac(@list.List([thm_store.get("NORMAL_SHIFTED_SIN_INTEGRAL")]))
  let t3722 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_RMUL"))
  let t3727 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(d : Real) * ((s : Real) * (cm : Real)) == d * s * cm"))])), t3722), t3723), t3726])
  let t3721 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_ADD"))
  let t3720 = @list.List([@simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LZERO"), @realax.thm("REAL_ADD_LID"), @real.thm("REAL_MUL_AC")])), @tactics.all_tac])
  let t3719 = @tactics.subgoal_then(@term_syntax.parse_term("exp(-(pow((sigma : Real), 2) * (pow((t : Real), 2) / real_of_num(2)))) * sin((mu : Real) * t) == real_of_num(0) * cos(t * mu) + exp(-(pow(sigma, 2) * (pow(t, 2) / real_of_num(2)))) * sin(t * mu)"), (x3716 : @kernel.Thm) => @tactics.subst1_tac(x3716))
  let t3715 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(d : Real) * ((s1 : Real) * (cm : Real) + (c1 : Real) * (sm : Real)) == d * (s1 * cm) + d * (c1 * sm)"))]))
  let t3713 = @tactics.disch_then(fn(x3711 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_1 = x3711
    @simp.rewrite_tac(@list.List([@equal.gsym(th_1)]))
  })
  let t3709 = @term_syntax.parse_term("(t : Real) * (mu : Real)")
  let t3710 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(t : Real) * ((x : Real) - (mu : Real))"), t3709]), @transcendentals.thm("SIN_ADD")))
  let t3714 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)")), t3710), t3713), @tactics.ap_term_tac), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t3708 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, sin((t : Real) * x) == sin(t * (x - (mu : Real))) * cos(t * mu) + cos(t * (x - mu)) * sin(t * mu)"), fn(x3706 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x3706
    @simp.once_rewrite_tac(@list.List([th]))
  })
  let t3728 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3708), t3714), t3715), t3719), t3720), t3721), @tactics.conj_tac), t3727)
  thm_store.set("NORMAL_CHAR_FN_IM", @tactics.prove(@term_syntax.parse_term("∀ mu : Real, ∀ sigma : Real, ∀ t : Real, real_of_num(0) < sigma → has_real_integral((x : Real) => normal_density(mu, sigma, x) * sin(t * x), exp(-(pow(sigma, 2) * (pow(t, 2) / real_of_num(2)))) * sin(mu * t), UNIV)"), t3728))
}

///|
/// COS_HAS_REAL_INTEGRAL
fn step_142() -> Unit raise {
  let t3737 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(b : Real) / (t : Real) - (a : Real) / t == (b - a) / t"))]))
  let t3736 = @tactics.conv_tac(@calc_rat.real_field)
  let t3735 = @tactics.undisch_tac(@term_syntax.parse_term("!((t : Real) == real_of_num(0))"))
  let t3734 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_DERIVATIVE_ATREAL_WITHIN"))
  let t3738 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3734), @realanalysis.real_diff_tac), t3735), t3736), t3737])
  let t3733 = @simp.asm_rewrite_tac(@list.List([]))
  let t3729 = @term_syntax.parse_term("(b : Real)")
  let t3730 = @term_syntax.parse_term("(a : Real)")
  let t3731 = @term_syntax.parse_term("(x : Real) => cos((t : Real) * x)")
  let t3732 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Real) => sin((t : Real) * x) / t"), t3731, t3730, t3729]), @realanalysis.thm("REAL_FUNDAMENTAL_THEOREM_OF_CALCULUS")))
  let t3739 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3732), t3733), @tactics.ants_tac), t3738)
  thm_store.set("COS_HAS_REAL_INTEGRAL", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, ∀ t : Real, a <= b && !(t == real_of_num(0)) → has_real_integral((x : Real) => cos(t * x), (sin(t * b) - sin(t * a)) / t, real_interval([(a, b)]))"), t3739))
}

///|
/// SIN_HAS_REAL_INTEGRAL
fn step_143() -> Unit raise {
  let t3748 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("-(c2 : Real) / (t : Real) - -(c1 : Real) / t == (c1 - c2) / t"))]))
  let t3747 = @tactics.conv_tac(@calc_rat.real_field)
  let t3746 = @tactics.undisch_tac(@term_syntax.parse_term("!((t : Real) == real_of_num(0))"))
  let t3745 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_DERIVATIVE_ATREAL_WITHIN"))
  let t3749 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3745), @realanalysis.real_diff_tac), t3746), t3747), t3748])
  let t3744 = @simp.asm_rewrite_tac(@list.List([]))
  let t3740 = @term_syntax.parse_term("(b : Real)")
  let t3741 = @term_syntax.parse_term("(a : Real)")
  let t3742 = @term_syntax.parse_term("(x : Real) => sin((t : Real) * x)")
  let t3743 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Real) => -cos((t : Real) * x) / t"), t3742, t3741, t3740]), @realanalysis.thm("REAL_FUNDAMENTAL_THEOREM_OF_CALCULUS")))
  let t3750 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3743), t3744), @tactics.ants_tac), t3749)
  thm_store.set("SIN_HAS_REAL_INTEGRAL", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, ∀ t : Real, a <= b && !(t == real_of_num(0)) → has_real_integral((x : Real) => sin(t * x), (cos(t * a) - cos(t * b)) / t, real_interval([(a, b)]))"), t3750))
}

///|
/// UNIFORM_CHAR_FN_RE
fn step_144() -> Unit raise {
  let t3768 = @tactics.match_mp_tac(thm_store.get("COS_HAS_REAL_INTEGRAL"))
  let t3769 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_LMUL")), t3768), @calc_rat.asm_real_arith_tac)
  let t3767 = @tactics.conv_tac(@calc_rat.real_field)
  let t3766 = @tactics.undisch_tac(@term_syntax.parse_term("!((t : Real) == real_of_num(0))"))
  let t3770 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!((b : Real) - (a : Real) == real_of_num(0))")), t3766), t3767), t3769])
  let t3765 = @tactics.subgoal_then(@term_syntax.parse_term("(sin((t : Real) * (b : Real)) - sin(t * (a : Real))) / (t * (b - a)) == inv(b - a) * ((sin(t * b) - sin(t * a)) / t)"), (x3762 : @kernel.Thm) => @tactics.subst1_tac(x3762))
  let t3761 = @simp.rewrite_tac(@list.List([@realanalysis.thm("HAS_REAL_INTEGRAL_RESTRICT_UNIV")]))
  let t3759 = @simp.asm_rewrite_tac(@list.List([]))
  let t3760 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @misc.thm("IN_REAL_INTERVAL"), thm_store.get("uniform_density")])), @tactics.gen_tac), @class.cond_cases_tac), t3759), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t3758 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Real) => uniform_density((a : Real), (b : Real), x) * cos((t : Real) * x)) == ((x : Real) => if IN(x, real_interval([(a, b)])) { inv(b - a) * cos(t * x) } else { real_of_num(0) })"), (x3755 : @kernel.Thm) => @tactics.subst1_tac(x3755))
  let t3754 = @tactics.subgoal_then(@term_syntax.parse_term("!((b : Real) - (a : Real) == real_of_num(0))"), (x3751 : @kernel.Thm) => @tactics.assume_tac(x3751))
  let t3771 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3754), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t3758), t3760), t3761), t3765), t3770)
  thm_store.set("UNIFORM_CHAR_FN_RE", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, ∀ t : Real, a < b && !(t == real_of_num(0)) → has_real_integral((x : Real) => uniform_density(a, b, x) * cos(t * x), (sin(t * b) - sin(t * a)) / (t * (b - a)), UNIV)"), t3771))
}

///|
/// UNIFORM_CHAR_FN_IM
fn step_145() -> Unit raise {
  let t3789 = @tactics.match_mp_tac(thm_store.get("SIN_HAS_REAL_INTEGRAL"))
  let t3790 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_LMUL")), t3789), @calc_rat.asm_real_arith_tac)
  let t3788 = @tactics.conv_tac(@calc_rat.real_field)
  let t3787 = @tactics.undisch_tac(@term_syntax.parse_term("!((t : Real) == real_of_num(0))"))
  let t3791 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!((b : Real) - (a : Real) == real_of_num(0))")), t3787), t3788), t3790])
  let t3786 = @tactics.subgoal_then(@term_syntax.parse_term("(cos((t : Real) * (a : Real)) - cos(t * (b : Real))) / (t * (b - a)) == inv(b - a) * ((cos(t * a) - cos(t * b)) / t)"), (x3783 : @kernel.Thm) => @tactics.subst1_tac(x3783))
  let t3782 = @simp.rewrite_tac(@list.List([@realanalysis.thm("HAS_REAL_INTEGRAL_RESTRICT_UNIV")]))
  let t3780 = @simp.asm_rewrite_tac(@list.List([]))
  let t3781 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @misc.thm("IN_REAL_INTERVAL"), thm_store.get("uniform_density")])), @tactics.gen_tac), @class.cond_cases_tac), t3780), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t3779 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Real) => uniform_density((a : Real), (b : Real), x) * sin((t : Real) * x)) == ((x : Real) => if IN(x, real_interval([(a, b)])) { inv(b - a) * sin(t * x) } else { real_of_num(0) })"), (x3776 : @kernel.Thm) => @tactics.subst1_tac(x3776))
  let t3775 = @tactics.subgoal_then(@term_syntax.parse_term("!((b : Real) - (a : Real) == real_of_num(0))"), (x3772 : @kernel.Thm) => @tactics.assume_tac(x3772))
  let t3792 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3775), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t3779), t3781), t3782), t3786), t3791)
  thm_store.set("UNIFORM_CHAR_FN_IM", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, ∀ t : Real, a < b && !(t == real_of_num(0)) → has_real_integral((x : Real) => uniform_density(a, b, x) * sin(t * x), (cos(t * a) - cos(t * b)) / (t * (b - a)), UNIV)"), t3792))
}

///|
/// EXP_COS_ANTIDERIV
fn step_146() -> Unit raise {
  let t3802 = @tactics.conv_tac(@calc_rat.real_field)
  let t3801 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) < (l : Real)"))
  let t3800 = @tactics.undisch_tac(@term_syntax.parse_term("!(pow((l : Real), 2) + pow((t : Real), 2) == real_of_num(0))"))
  let t3797 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LE_POW_2")]))
  let t3798 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_POW_LT")), @calc_rat.asm_real_arith_tac), t3797])
  let t3799 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (a : Real) && real_of_num(0) <= (b : Real) → !(a + b == real_of_num(0))"))), @tactics.conj_tac), t3798), @tactics.all_tac])
  let t3796 = @tactics.subgoal_then(@term_syntax.parse_term("!(pow((l : Real), 2) + pow((t : Real), 2) == real_of_num(0))"), (x3793 : @kernel.Thm) => @tactics.assume_tac(x3793))
  let t3803 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3796), t3799), @realanalysis.real_diff_tac), t3800), t3801), t3802)
  thm_store.set("EXP_COS_ANTIDERIV", @tactics.prove(@term_syntax.parse_term("∀ l : Real, ∀ t : Real, ∀ x : Real, real_of_num(0) < l → has_real_derivative((x : Real) => exp(-l * x) * ((-l * cos(t * x) + t * sin(t * x)) / (pow(l, 2) + pow(t, 2))), exp(-l * x) * cos(t * x), atreal(x))"), t3803))
}

///|
/// EXP_SIN_ANTIDERIV
fn step_147() -> Unit raise {
  let t3813 = @tactics.conv_tac(@calc_rat.real_field)
  let t3812 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) < (l : Real)"))
  let t3811 = @tactics.undisch_tac(@term_syntax.parse_term("!(pow((l : Real), 2) + pow((t : Real), 2) == real_of_num(0))"))
  let t3808 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LE_POW_2")]))
  let t3809 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_POW_LT")), @calc_rat.asm_real_arith_tac), t3808])
  let t3810 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (a : Real) && real_of_num(0) <= (b : Real) → !(a + b == real_of_num(0))"))), @tactics.conj_tac), t3809), @tactics.all_tac])
  let t3807 = @tactics.subgoal_then(@term_syntax.parse_term("!(pow((l : Real), 2) + pow((t : Real), 2) == real_of_num(0))"), (x3804 : @kernel.Thm) => @tactics.assume_tac(x3804))
  let t3814 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3807), t3810), @realanalysis.real_diff_tac), t3811), t3812), t3813)
  thm_store.set("EXP_SIN_ANTIDERIV", @tactics.prove(@term_syntax.parse_term("∀ l : Real, ∀ t : Real, ∀ x : Real, real_of_num(0) < l → has_real_derivative((x : Real) => exp(-l * x) * ((-l * sin(t * x) - t * cos(t * x)) / (pow(l, 2) + pow(t, 2))), exp(-l * x) * sin(t * x), atreal(x))"), t3814))
}

///|
/// EXP_COS_INTEGRAL_INTERVAL
fn step_148() -> Unit raise {
  let t3834 = @tactics.conv_tac(@calc_rat.real_field)
  let t3833 = @tactics.undisch_tac(@term_syntax.parse_term("!(pow((l : Real), 2) + pow((t : Real), 2) == real_of_num(0))"))
  let t3832 = @simp.rewrite_tac(@list.List([@transcendentals.thm("COS_0"), @transcendentals.thm("SIN_0"), @transcendentals.thm("REAL_EXP_0"), @calc_int.thm("REAL_MUL_RZERO"), @calc_int.thm("REAL_NEG_0"), @realax.thm("REAL_MUL_LID"), @calc_int.thm("REAL_ADD_RID"), @realarith.thm("REAL_MUL_RID")]))
  let t3835 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("exp(-(l : Real) * (k : Real)) * ((-l * cos((t : Real) * k) + t * sin(t * k)) / (pow(l, 2) + pow(t, 2))) - exp(-l * real_of_num(0)) * ((-l * cos(t * real_of_num(0)) + t * sin(t * real_of_num(0))) / (pow(l, 2) + pow(t, 2))) == (l - exp(-l * k) * (l * cos(t * k) - t * sin(t * k))) / (pow(l, 2) + pow(t, 2))"), fn(x3830 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x3830
    @simp.rewrite_tac(@list.List([th]))
  }), t3832), t3833), t3834)
  let t3829 = @simp.asm_rewrite_tac(@list.List([]))
  let t3828 = @tactics.match_mp_tac(thm_store.get("EXP_COS_ANTIDERIV"))
  let t3827 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_DERIVATIVE_ATREAL_WITHIN"))
  let t3836 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3827), t3828), t3829), t3835])
  let t3826 = @simp.asm_rewrite_tac(@list.List([]))
  let t3822 = @term_syntax.parse_term("(k : Real)")
  let t3823 = @term_syntax.parse_term("real_of_num(0)")
  let t3824 = @term_syntax.parse_term("(x : Real) => exp(-(l : Real) * x) * cos((t : Real) * x)")
  let t3825 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Real) => exp(-(l : Real) * x) * ((-l * cos((t : Real) * x) + t * sin(t * x)) / (pow(l, 2) + pow(t, 2)))"), t3824, t3823, t3822]), @realanalysis.thm("REAL_FUNDAMENTAL_THEOREM_OF_CALCULUS")))
  let t3819 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LE_POW_2")]))
  let t3820 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_POW_LT")), @calc_rat.asm_real_arith_tac), t3819])
  let t3821 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (a : Real) && real_of_num(0) <= (b : Real) → !(a + b == real_of_num(0))"))), @tactics.conj_tac), t3820), @tactics.all_tac])
  let t3818 = @tactics.subgoal_then(@term_syntax.parse_term("!(pow((l : Real), 2) + pow((t : Real), 2) == real_of_num(0))"), (x3815 : @kernel.Thm) => @tactics.assume_tac(x3815))
  let t3837 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3818), t3821), t3825), t3826), @tactics.ants_tac), t3836)
  thm_store.set("EXP_COS_INTEGRAL_INTERVAL", @tactics.prove(@term_syntax.parse_term("∀ l : Real, ∀ t : Real, ∀ k : Real, real_of_num(0) < l && real_of_num(0) <= k → has_real_integral((x : Real) => exp(-l * x) * cos(t * x), (l - exp(-l * k) * (l * cos(t * k) - t * sin(t * k))) / (pow(l, 2) + pow(t, 2)), real_interval([(real_of_num(0), k)]))"), t3837))
}

///|
/// EXP_SIN_INTEGRAL_INTERVAL
fn step_149() -> Unit raise {
  let t3857 = @tactics.conv_tac(@calc_rat.real_field)
  let t3856 = @tactics.undisch_tac(@term_syntax.parse_term("!(pow((l : Real), 2) + pow((t : Real), 2) == real_of_num(0))"))
  let t3855 = @simp.rewrite_tac(@list.List([@transcendentals.thm("COS_0"), @transcendentals.thm("SIN_0"), @transcendentals.thm("REAL_EXP_0"), @calc_int.thm("REAL_MUL_RZERO"), @calc_int.thm("REAL_NEG_0"), @realax.thm("REAL_MUL_LID"), @real.thm("REAL_SUB_RZERO"), @realarith.thm("REAL_MUL_RID")]))
  let t3858 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("exp(-(l : Real) * (k : Real)) * ((-l * sin((t : Real) * k) - t * cos(t * k)) / (pow(l, 2) + pow(t, 2))) - exp(-l * real_of_num(0)) * ((-l * sin(t * real_of_num(0)) - t * cos(t * real_of_num(0))) / (pow(l, 2) + pow(t, 2))) == (t - exp(-l * k) * (l * sin(t * k) + t * cos(t * k))) / (pow(l, 2) + pow(t, 2))"), fn(x3853 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x3853
    @simp.rewrite_tac(@list.List([th]))
  }), t3855), t3856), t3857)
  let t3852 = @simp.asm_rewrite_tac(@list.List([]))
  let t3851 = @tactics.match_mp_tac(thm_store.get("EXP_SIN_ANTIDERIV"))
  let t3850 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_DERIVATIVE_ATREAL_WITHIN"))
  let t3859 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3850), t3851), t3852), t3858])
  let t3849 = @simp.asm_rewrite_tac(@list.List([]))
  let t3845 = @term_syntax.parse_term("(k : Real)")
  let t3846 = @term_syntax.parse_term("real_of_num(0)")
  let t3847 = @term_syntax.parse_term("(x : Real) => exp(-(l : Real) * x) * sin((t : Real) * x)")
  let t3848 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Real) => exp(-(l : Real) * x) * ((-l * sin((t : Real) * x) - t * cos(t * x)) / (pow(l, 2) + pow(t, 2)))"), t3847, t3846, t3845]), @realanalysis.thm("REAL_FUNDAMENTAL_THEOREM_OF_CALCULUS")))
  let t3842 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LE_POW_2")]))
  let t3843 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_POW_LT")), @calc_rat.asm_real_arith_tac), t3842])
  let t3844 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (a : Real) && real_of_num(0) <= (b : Real) → !(a + b == real_of_num(0))"))), @tactics.conj_tac), t3843), @tactics.all_tac])
  let t3841 = @tactics.subgoal_then(@term_syntax.parse_term("!(pow((l : Real), 2) + pow((t : Real), 2) == real_of_num(0))"), (x3838 : @kernel.Thm) => @tactics.assume_tac(x3838))
  let t3860 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3841), t3844), t3848), t3849), @tactics.ants_tac), t3859)
  thm_store.set("EXP_SIN_INTEGRAL_INTERVAL", @tactics.prove(@term_syntax.parse_term("∀ l : Real, ∀ t : Real, ∀ k : Real, real_of_num(0) < l && real_of_num(0) <= k → has_real_integral((x : Real) => exp(-l * x) * sin(t * x), (t - exp(-l * k) * (l * sin(t * k) + t * cos(t * k))) / (pow(l, 2) + pow(t, 2)), real_interval([(real_of_num(0), k)]))"), t3860))
}

///|
/// EXPONENTIAL_DENSITY_INTEGRABLE_NONNEG
fn step_150() -> Unit raise {
  let t3869 = @simp.asm_simp_tac(@list.List([thm_store.get("EXPONENTIAL_DENSITY_INTEGRAL")]))
  let t3868 = @simp.rewrite_tac(@list.List([@realanalysis.thm("HAS_REAL_INTEGRAL_RESTRICT_UNIV")]))
  let t3867 = @list.List([@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @sets.thm("IN_ELIM_THM")])), @tactics.all_tac])
  let t3866 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Real) => if real_of_num(0) <= x { (l : Real) * exp(-l * x) } else { real_of_num(0) }) == ((x : Real) => if IN(x, {(x : Real) | real_of_num(0) <= x}) { l * exp(-l * x) } else { real_of_num(0) })"), (x3863 : @kernel.Thm) => @tactics.subst1_tac(x3863))
  let t3862 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t3861 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_INTEGRABLE"))
  let t3870 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3861), t3862), t3866), t3867), t3868), t3869)
  thm_store.set("EXPONENTIAL_DENSITY_INTEGRABLE_NONNEG", @tactics.prove(@term_syntax.parse_term("∀ l : Real, real_of_num(0) < l → real_integrable_on((x : Real) => if real_of_num(0) <= x { l * exp(-l * x) } else { real_of_num(0) }, UNIV)"), t3870))
}

///|
/// EXPONENTIAL_CHAR_FN_RE
fn step_151() -> Unit raise {
  let t4071 = @simp.rewrite_tac(@list.List([]))
  let t4068 = @drule.match_mp(@realanalysis.thm("REALLIM_POSINFINITY_SEQUENTIALLY"))
  let t4070 = @tactics.disch_then(fn(x4069 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x4065 : @kernel.Thm) => @tactics.mp_tac(x4065))(t4068(x4069))
  })
  let t4064 = @simp.asm_rewrite_tac(@list.List([]))
  let t4063 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(l : Real)"), thm_store.get("EXPONENTIAL_LIMIT_POSINFINITY")))
  let t4072 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REALLIM_NULL_LMUL")), t4063), t4064), t4070), t4071)
  let t4062 = @simp.rewrite_tac(@list.List([@transcendentals.thm("COS_BOUND"), @transcendentals.thm("SIN_BOUND")]))
  let t4061 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_POS")]))
  let t4060 = @tactics.match_mp_tac(@real.thm("REAL_LE_LMUL"))
  let t4059 = @simp.gen_rewrite_tac(fn(x4056 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s4057 = @equal.rand_conv(x4056)
    fn(x4058 : @kernel.Term) -> @kernel.Thm raise {
      s4057(x4058)
    }
  }, @list.List([@equal.gsym(@realarith.thm("REAL_MUL_RID"))]))
  let t4055 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_MUL")]))
  let t4054 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("abs((a : Real) * (c : Real)) <= abs(a) && abs((b : Real) * (s : Real)) <= abs(b) → abs(a * c - b * s) <= abs(a) + abs(b)")))
  let t4053 = @simp.rewrite_tac(@list.List([@transcendentals.thm("REAL_EXP_POS_LE")]))
  let t4052 = @tactics.match_mp_tac(@real.thm("REAL_LE_LMUL"))
  let t4051 = @simp.gen_rewrite_tac(fn(x4048 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s4049 = @equal.rand_conv(x4048)
    fn(x4050 : @kernel.Term) -> @kernel.Thm raise {
      s4049(x4050)
    }
  }, @list.List([@realax.thm("REAL_MUL_SYM")]))
  let t4047 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_MUL"), @transcendentals.thm("REAL_ABS_EXP")]))
  let t4046 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t4045 = @tactics.exists_tac(@term_syntax.parse_term("0"))
  let t4073 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.thm("EVENTUALLY_SEQUENTIALLY")])), t4045), t4046), @tactics.disch_tac), t4047), t4051), t4052), t4053), t4054), @tactics.conj_tac), t4055), t4059), t4060), t4061), t4062), t4072])
  let t4044 = @tactics.exists_tac(@term_syntax.parse_term("(k : Num) => (abs((l : Real)) + abs((t : Real))) * exp(-l * real_of_num(k))"))
  let t4043 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_NULL_COMPARISON"))
  let t4042 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_CONST")]))
  let t4041 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_SUB"))
  let t4040 = @simp.asm_rewrite_tac(@list.List([@realanalysis.thm("REALLIM_CONST")]))
  let t4039 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_DIV"))
  let t4038 = @list.List([@simp.rewrite_tac(@list.List([@real.thm("REAL_SUB_RZERO")])), @tactics.all_tac])
  let t4037 = @tactics.subgoal_then(@term_syntax.parse_term("(l : Real) / (pow(l, 2) + pow((t : Real), 2)) == (l - real_of_num(0)) / (pow(l, 2) + pow(t, 2))"), (x4034 : @kernel.Thm) => @tactics.subst1_tac(x4034))
  let t4033 = @simp.gen_rewrite_tac(fn(x4032 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x4026 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s4027 = @equal.rator_conv(x4026)
      fn(x4028 : @kernel.Term) -> @kernel.Thm raise {
        s4027(x4028)
      }
    })((fn(x4029 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s4030 = @equal.rand_conv(x4029)
      fn(x4031 : @kernel.Term) -> @kernel.Thm raise {
        s4030(x4031)
      }
    })(x4032))
  }, @list.List([@equal.gsym(@realax.thm("real_div"))]))
  let t4025 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_LMUL"))
  let t4024 = @simp.gen_rewrite_tac(fn(x4023 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x4017 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s4018 = @equal.rator_conv(x4017)
      fn(x4019 : @kernel.Term) -> @kernel.Thm raise {
        s4018(x4019)
      }
    })((fn(x4020 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s4021 = @equal.rand_conv(x4020)
      fn(x4022 : @kernel.Term) -> @kernel.Thm raise {
        s4021(x4022)
      }
    })(x4023))
  }, @list.List([@equal.gsym(@realax.thm("REAL_MUL_ASSOC"))]))
  let t4016 = @simp.gen_rewrite_tac(fn(x4015 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x4011 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x4007 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x4001 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s4002 = @equal.rator_conv(x4001)
          fn(x4003 : @kernel.Term) -> @kernel.Thm raise {
            s4002(x4003)
          }
        })((fn(x4004 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s4005 = @equal.rand_conv(x4004)
          fn(x4006 : @kernel.Term) -> @kernel.Thm raise {
            s4005(x4006)
          }
        })(x4007))
      })((fn(x4008 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s4009 = @equal.rator_conv(x4008)
        fn(x4010 : @kernel.Term) -> @kernel.Thm raise {
          s4009(x4010)
        }
      })(x4011))
    })((fn(x4012 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s4013 = @equal.rand_conv(x4012)
      fn(x4014 : @kernel.Term) -> @kernel.Thm raise {
        s4013(x4014)
      }
    })(x4015))
  }, @list.List([@realarith.thm("REAL_POW_2")]))
  let t4000 = @simp.gen_rewrite_tac(fn(x3999 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x3993 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s3994 = @equal.rator_conv(x3993)
      fn(x3995 : @kernel.Term) -> @kernel.Thm raise {
        s3994(x3995)
      }
    })((fn(x3996 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s3997 = @equal.rand_conv(x3996)
      fn(x3998 : @kernel.Term) -> @kernel.Thm raise {
        s3997(x3998)
      }
    })(x3999))
  }, @list.List([@realax.thm("real_div")]))
  let t3989 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_POS")]))
  let t3988 = @tactics.match_mp_tac(thm_store.get("EXP_COS_INTEGRAL_INTERVAL"))
  let t3987 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_LMUL"))
  let t3986 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(l : Real) * ((e : Real) * (c : Real)) == l * (e * c)"))]))
  let t3990 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realanalysis.thm("HAS_REAL_INTEGRAL_RESTRICT_UNIV")])), t3986), t3987), t3988), t3989)
  let t3985 = @meson.meson_tac(@list.List([]))
  let t3991 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @misc.thm("IN_REAL_INTERVAL")])), t3985), t3990])
  let t3984 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Real) => if real_of_num(0) <= x && x <= real_of_num((k : Num)) { (l : Real) * (exp(-l * x) * cos((t : Real) * x)) } else { real_of_num(0) }) == ((x : Real) => if IN(x, real_interval([(real_of_num(0), real_of_num(k))])) { l * (exp(-l * x) * cos(t * x)) } else { real_of_num(0) })"), (x3981 : @kernel.Thm) => @tactics.subst1_tac(x3981))
  let t3980 = @tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRAL_UNIQUE"))
  let t3979 = @simp.expand_tac("f")
  let t3978 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t3992 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), t3978), t3979), t3980), t3984), t3991), @tactics.all_tac])
  let t3977 = @tactics.subgoal_then(@term_syntax.parse_term("((k : Num) => real_integral(UNIV, (f : (Num, Real) -> Real)(k))) == ((k : Num) => (l : Real) * ((l - exp(-l * real_of_num(k)) * (l * cos((t : Real) * real_of_num(k)) - t * sin(t * real_of_num(k)))) / (pow(l, 2) + pow(t, 2))))"), (x3974 : @kernel.Thm) => @tactics.subst1_tac(x3974))
  let t3973 = @simp.asm_rewrite_tac(@list.List([@metric.thm("TRIVIAL_LIMIT_SEQUENTIALLY")]))
  let t3972 = @tactics.exists_tac(@term_syntax.parse_term("(k : Num) => real_integral(UNIV, (f : (Num, Real) -> Real)(k))"))
  let t3971 = @tactics.match_mp_tac(@bool.ispec(@term_syntax.parse_term("sequentially"), @realanalysis.thm("REALLIM_UNIQUE")))
  let t3970 = @tactics.subgoal_then(@term_syntax.parse_term("real_integral(UNIV, (g : (Real) -> Real)) == pow((l : Real), 2) / (pow(l, 2) + pow((t : Real), 2))"), fn(x3966 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_2 = x3966
    let t3969 = @simp.asm_rewrite_tac(@list.List([]))
    let t3968 = @simp.rewrite_tac(@list.List([@equal.gsym(@realanalysis.thm("HAS_REAL_INTEGRAL_INTEGRAL"))]))
    @tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.sym(th_2)])), t3968), t3969)
  })
  let t3958 = @simp.asm_rewrite_tac(@list.List([]))
  let t3957 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t3956 = @tactics.exists_tac(@term_syntax.parse_term("0"))
  let t3955 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t3954 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_SEQUENTIALLY")]))
  let t3959 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t3954), t3955), @tactics.disch_tac), t3956), t3957), @tactics.disch_tac), t3958), @calc_rat.asm_real_arith_tac)
  let t3952 = @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@real.thm("REAL_SUB_REFL"), @calc_int.thm("REAL_ABS_NUM")])), @calc_rat.asm_real_arith_tac)
  let t3951 = @simp.asm_rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")]))
  let t3950 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((N : Num))"))
  let t3953 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS")), t3950), t3951), t3952])
  let t3949 = @tactics.subgoal_then(@term_syntax.parse_term("(x : Real) <= real_of_num((n : Num))"), (x3946 : @kernel.Thm) => @tactics.assume_tac(x3946))
  let t3945 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t3944 = @tactics.exists_tac(@term_syntax.parse_term("(N : Num)"))
  let t3941 = @term_syntax.parse_term("(N : Num)")
  let t3943 = @tactics.disch_then((x3942 : @kernel.Thm) => @tactics.x_choose_tac(t3941, x3942))
  let t3940 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), @real.thm("REAL_ARCH_SIMPLE")))
  let t3939 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t3938 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_SEQUENTIALLY")]))
  let t3960 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t3938), t3939), @tactics.disch_tac), t3940), t3943), t3944), t3945), @tactics.disch_tac), t3949), t3953), t3959])
  let t3937 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))
  let t3936 = @simp.expand_tac("g")
  let t3935 = @simp.expand_tac("f")
  let t3961 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)")), @tactics.disch_tac), t3935), t3936), t3937), t3960)
  let t3933 = @simp.asm_rewrite_tac(@list.List([@calc_int.thm("REAL_ABS_NUM"), @realax.thm("REAL_LE_REFL")]))
  let t3930 = @list.List([@calc_rat.asm_real_arith_tac, @simp.rewrite_tac(@list.List([@transcendentals.thm("REAL_EXP_POS_LE")]))])
  let t3929 = @tactics.match_mp_tac(@realax.thm("REAL_LE_MUL"))
  let t3931 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_int.thm("REAL_ABS_NUM")])), t3929), @tactics.conj_tac), t3930)
  let t3927 = @simp.rewrite_tac(@list.List([@transcendentals.thm("COS_BOUND")]))
  let t3926 = @list.List([@calc_rat.asm_real_arith_tac, @simp.rewrite_tac(@list.List([@transcendentals.thm("REAL_EXP_POS_LE")]))])
  let t3928 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), @tactics.conj_tac), t3926), t3927])
  let t3925 = @tactics.match_mp_tac(@real.thm("REAL_LE_LMUL"))
  let t3924 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_MUL_ASSOC")]))
  let t3923 = @simp.gen_rewrite_tac(fn(x3920 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s3921 = @equal.rand_conv(x3920)
    fn(x3922 : @kernel.Term) -> @kernel.Thm raise {
      s3921(x3922)
    }
  }, @list.List([@equal.gsym(@realarith.thm("REAL_MUL_RID"))]))
  let t3919 = @list.List([@simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_REFL"), @transcendentals.thm("REAL_EXP_POS_LE")])), @tactics.all_tac])
  let t3918 = @tactics.subgoal_then(@term_syntax.parse_term("abs(exp(-(l : Real) * (x : Real))) == exp(-l * x)"), fn(x3916 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_1 = x3916
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t3915 = @tactics.subgoal_then(@term_syntax.parse_term("abs((l : Real)) == l"), fn(x3913 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x3913
    @simp.rewrite_tac(@list.List([th]))
  })
  let t3932 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_MUL")])), t3915), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t3918), t3919), t3923), t3924), t3925), @tactics.conj_tac), t3928), t3931])
  let t3934 = @list.List([@tactics.thenl(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @class.cond_cases_tac), t3932), t3933])
  let t3912 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))
  let t3911 = @simp.expand_tac("h")
  let t3910 = @simp.expand_tac("f")
  let t3909 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t3962 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)")), t3909), @tactics.disch_tac), t3910), t3911), t3912), t3934)
  let t3908 = @simp.asm_simp_tac(@list.List([thm_store.get("EXPONENTIAL_DENSITY_INTEGRABLE_NONNEG")]))
  let t3963 = @tactics.then_tac(@simp.expand_tac("h"), t3908)
  let t3905 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_POS")]))
  let t3904 = @tactics.match_mp_tac(thm_store.get("EXP_COS_INTEGRAL_INTERVAL"))
  let t3903 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_LMUL"))
  let t3902 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(l : Real) * ((e : Real) * (c : Real)) == l * (e * c)"))]))
  let t3901 = @simp.rewrite_tac(@list.List([@realanalysis.thm("HAS_REAL_INTEGRAL_RESTRICT_UNIV")]))
  let t3900 = @tactics.exists_tac(@term_syntax.parse_term("(l : Real) * ((l - exp(-l * real_of_num((k : Num))) * (l * cos((t : Real) * real_of_num(k)) - t * sin(t * real_of_num(k)))) / (pow(l, 2) + pow(t, 2)))"))
  let t3906 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realanalysis.thm("real_integrable_on")])), t3900), t3901), t3902), t3903), t3904), t3905)
  let t3899 = @meson.meson_tac(@list.List([]))
  let t3907 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @misc.thm("IN_REAL_INTERVAL")])), t3899), t3906])
  let t3898 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Real) => if real_of_num(0) <= x && x <= real_of_num((k : Num)) { (l : Real) * (exp(-l * x) * cos((t : Real) * x)) } else { real_of_num(0) }) == ((x : Real) => if IN(x, real_interval([(real_of_num(0), real_of_num(k))])) { l * (exp(-l * x) * cos(t * x)) } else { real_of_num(0) })"), (x3895 : @kernel.Thm) => @tactics.subst1_tac(x3895))
  let t3894 = @simp.expand_tac("f")
  let t3964 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)")), t3894), t3898), t3907), t3963, t3962, t3961])
  let t3893 = @tactics.repeat_tac(@tactics.conj_tac)
  let t3892 = @tactics.exists_tac(@term_syntax.parse_term("(h : (Real) -> Real)"))
  let t3965 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_DOMINATED_CONVERGENCE")), t3892), t3893), t3964), @tactics.all_tac])
  let t3891 = @tactics.subgoal_then(@term_syntax.parse_term("real_integrable_on((g : (Real) -> Real), UNIV) && op_minus_minus_minus_gt((k : Num) => real_integral(UNIV, (f : (Num, Real) -> Real)(k)), real_integral(UNIV, g), sequentially)"), @tactics.strip_assume_tac)
  let t3890 = @simp.abbrev_tac(@term_syntax.parse_term("(h : (Real) -> Real) == ((x : Real) => if real_of_num(0) <= x { (l : Real) * exp(-l * x) } else { real_of_num(0) })"))
  let t3889 = @simp.abbrev_tac(@term_syntax.parse_term("(f : (Num, Real) -> Real) == ((k : Num) => (x : Real) => if real_of_num(0) <= x && x <= real_of_num(k) { (l : Real) * (exp(-l * x) * cos((t : Real) * x)) } else { real_of_num(0) })"))
  let t3888 = @simp.abbrev_tac(@term_syntax.parse_term("(g : (Real) -> Real) == ((x : Real) => if real_of_num(0) <= x { (l : Real) * (exp(-l * x) * cos((t : Real) * x)) } else { real_of_num(0) })"))
  let t3886 = @simp.rewrite_tac(@list.List([]))
  let t3887 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @tactics.gen_tac), @class.cond_cases_tac), t3886), @tactics.all_tac])
  let t3885 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Real) => if real_of_num(0) <= x { if real_of_num(0) <= x { (l : Real) * (exp(-l * x) * cos((t : Real) * x)) } else { real_of_num(0) } } else { real_of_num(0) }) == ((x : Real) => if real_of_num(0) <= x { l * (exp(-l * x) * cos(t * x)) } else { real_of_num(0) })"), (x3882 : @kernel.Thm) => @tactics.subst1_tac(x3882))
  let t3881 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t3880 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@realanalysis.thm("HAS_REAL_INTEGRAL_RESTRICT_UNIV"))]))
  let t3879 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(if real_of_num(0) <= (x : Real) { (l : Real) * (e : Real) } else { real_of_num(0) }) * (c : Real) == (if real_of_num(0) <= x { l * (e * c) } else { real_of_num(0) })"))]))
  let t3878 = @simp.rewrite_tac(@list.List([thm_store.get("exponential_density")]))
  let t3875 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LE_POW_2")]))
  let t3876 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_POW_LT")), @calc_rat.asm_real_arith_tac), t3875])
  let t3877 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (a : Real) && real_of_num(0) <= (b : Real) → !(a + b == real_of_num(0))"))), @tactics.conj_tac), t3876), @tactics.all_tac])
  let t3874 = @tactics.subgoal_then(@term_syntax.parse_term("!(pow((l : Real), 2) + pow((t : Real), 2) == real_of_num(0))"), (x3871 : @kernel.Thm) => @tactics.assume_tac(x3871))
  let t4074 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3874), t3877), t3878), t3879), t3880), t3881), t3885), t3887), t3888), t3889), t3890), t3891), t3965), t3970), t3971), t3972), t3973), t3977), t3992), t4000), t4016), t4024), t4025), t4033), t4037), t4038), t4039), t4040), t4041), t4042), t4043), t4044), @tactics.conj_tac), t4073)
  thm_store.set("EXPONENTIAL_CHAR_FN_RE", @tactics.prove(@term_syntax.parse_term("∀ l : Real, ∀ t : Real, real_of_num(0) < l → has_real_integral((x : Real) => exponential_density(l, x) * cos(t * x), pow(l, 2) / (pow(l, 2) + pow(t, 2)), {(x : Real) | real_of_num(0) <= x})"), t4074))
}

///|
/// EXPONENTIAL_CHAR_FN_IM
fn step_152() -> Unit raise {
  let t4235 = @simp.rewrite_tac(@list.List([]))
  let t4232 = @drule.match_mp(@realanalysis.thm("REALLIM_POSINFINITY_SEQUENTIALLY"))
  let t4234 = @tactics.disch_then(fn(x4233 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x4229 : @kernel.Thm) => @tactics.mp_tac(x4229))(t4232(x4233))
  })
  let t4228 = @simp.asm_rewrite_tac(@list.List([]))
  let t4227 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(l : Real)"), thm_store.get("EXPONENTIAL_LIMIT_POSINFINITY")))
  let t4236 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REALLIM_NULL_LMUL")), t4227), t4228), t4234), t4235)
  let t4226 = @simp.rewrite_tac(@list.List([@transcendentals.thm("SIN_BOUND"), @transcendentals.thm("COS_BOUND")]))
  let t4225 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_POS")]))
  let t4224 = @tactics.match_mp_tac(@real.thm("REAL_LE_LMUL"))
  let t4223 = @simp.gen_rewrite_tac(fn(x4220 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s4221 = @equal.rand_conv(x4220)
    fn(x4222 : @kernel.Term) -> @kernel.Thm raise {
      s4221(x4222)
    }
  }, @list.List([@equal.gsym(@realarith.thm("REAL_MUL_RID"))]))
  let t4219 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_MUL")]))
  let t4218 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("abs((a : Real) * (s : Real)) <= abs(a) && abs((b : Real) * (c : Real)) <= abs(b) → abs(a * s + b * c) <= abs(a) + abs(b)")))
  let t4217 = @simp.rewrite_tac(@list.List([@transcendentals.thm("REAL_EXP_POS_LE")]))
  let t4216 = @tactics.match_mp_tac(@real.thm("REAL_LE_LMUL"))
  let t4215 = @simp.gen_rewrite_tac(fn(x4212 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s4213 = @equal.rand_conv(x4212)
    fn(x4214 : @kernel.Term) -> @kernel.Thm raise {
      s4213(x4214)
    }
  }, @list.List([@realax.thm("REAL_MUL_SYM")]))
  let t4211 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_MUL"), @transcendentals.thm("REAL_ABS_EXP")]))
  let t4210 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t4209 = @tactics.exists_tac(@term_syntax.parse_term("0"))
  let t4237 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.thm("EVENTUALLY_SEQUENTIALLY")])), t4209), t4210), @tactics.disch_tac), t4211), t4215), t4216), t4217), t4218), @tactics.conj_tac), t4219), t4223), t4224), t4225), t4226), t4236])
  let t4208 = @tactics.exists_tac(@term_syntax.parse_term("(k : Num) => (abs((l : Real)) + abs((t : Real))) * exp(-l * real_of_num(k))"))
  let t4207 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_NULL_COMPARISON"))
  let t4206 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_CONST")]))
  let t4205 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_SUB"))
  let t4204 = @simp.asm_rewrite_tac(@list.List([@realanalysis.thm("REALLIM_CONST")]))
  let t4203 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_DIV"))
  let t4202 = @list.List([@simp.rewrite_tac(@list.List([@real.thm("REAL_SUB_RZERO")])), @tactics.all_tac])
  let t4201 = @tactics.subgoal_then(@term_syntax.parse_term("(t : Real) / (pow((l : Real), 2) + pow(t, 2)) == (t - real_of_num(0)) / (pow(l, 2) + pow(t, 2))"), (x4198 : @kernel.Thm) => @tactics.subst1_tac(x4198))
  let t4197 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_LMUL"))
  let t4193 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_POS")]))
  let t4192 = @tactics.match_mp_tac(thm_store.get("EXP_SIN_INTEGRAL_INTERVAL"))
  let t4191 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_LMUL"))
  let t4190 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(l : Real) * ((e : Real) * (s : Real)) == l * (e * s)"))]))
  let t4194 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realanalysis.thm("HAS_REAL_INTEGRAL_RESTRICT_UNIV")])), t4190), t4191), t4192), t4193)
  let t4189 = @meson.meson_tac(@list.List([]))
  let t4195 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @misc.thm("IN_REAL_INTERVAL")])), t4189), t4194])
  let t4188 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Real) => if real_of_num(0) <= x && x <= real_of_num((k : Num)) { (l : Real) * (exp(-l * x) * sin((t : Real) * x)) } else { real_of_num(0) }) == ((x : Real) => if IN(x, real_interval([(real_of_num(0), real_of_num(k))])) { l * (exp(-l * x) * sin(t * x)) } else { real_of_num(0) })"), (x4185 : @kernel.Thm) => @tactics.subst1_tac(x4185))
  let t4184 = @tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRAL_UNIQUE"))
  let t4183 = @simp.expand_tac("f")
  let t4182 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t4196 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), t4182), t4183), t4184), t4188), t4195), @tactics.all_tac])
  let t4181 = @tactics.subgoal_then(@term_syntax.parse_term("((k : Num) => real_integral(UNIV, (f : (Num, Real) -> Real)(k))) == ((k : Num) => (l : Real) * (((t : Real) - exp(-l * real_of_num(k)) * (l * sin(t * real_of_num(k)) + t * cos(t * real_of_num(k)))) / (pow(l, 2) + pow(t, 2))))"), (x4178 : @kernel.Thm) => @tactics.subst1_tac(x4178))
  let t4177 = @simp.asm_rewrite_tac(@list.List([@metric.thm("TRIVIAL_LIMIT_SEQUENTIALLY")]))
  let t4176 = @tactics.exists_tac(@term_syntax.parse_term("(k : Num) => real_integral(UNIV, (f : (Num, Real) -> Real)(k))"))
  let t4175 = @tactics.match_mp_tac(@bool.ispec(@term_syntax.parse_term("sequentially"), @realanalysis.thm("REALLIM_UNIQUE")))
  let t4174 = @tactics.subgoal_then(@term_syntax.parse_term("real_integral(UNIV, (g : (Real) -> Real)) == (l : Real) * ((t : Real) / (pow(l, 2) + pow(t, 2)))"), fn(x4170 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_2 = x4170
    let t4173 = @simp.asm_rewrite_tac(@list.List([]))
    let t4172 = @simp.rewrite_tac(@list.List([@equal.gsym(@realanalysis.thm("HAS_REAL_INTEGRAL_INTEGRAL"))]))
    @tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.sym(th_2)])), t4172), t4173)
  })
  let t4162 = @simp.asm_rewrite_tac(@list.List([]))
  let t4161 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t4160 = @tactics.exists_tac(@term_syntax.parse_term("0"))
  let t4159 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t4158 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_SEQUENTIALLY")]))
  let t4163 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t4158), t4159), @tactics.disch_tac), t4160), t4161), @tactics.disch_tac), t4162), @calc_rat.asm_real_arith_tac)
  let t4156 = @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@real.thm("REAL_SUB_REFL"), @calc_int.thm("REAL_ABS_NUM")])), @calc_rat.asm_real_arith_tac)
  let t4155 = @simp.asm_rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")]))
  let t4154 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((N : Num))"))
  let t4157 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS")), t4154), t4155), t4156])
  let t4153 = @tactics.subgoal_then(@term_syntax.parse_term("(x : Real) <= real_of_num((n : Num))"), (x4150 : @kernel.Thm) => @tactics.assume_tac(x4150))
  let t4149 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t4148 = @tactics.exists_tac(@term_syntax.parse_term("(N : Num)"))
  let t4145 = @term_syntax.parse_term("(N : Num)")
  let t4147 = @tactics.disch_then((x4146 : @kernel.Thm) => @tactics.x_choose_tac(t4145, x4146))
  let t4144 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), @real.thm("REAL_ARCH_SIMPLE")))
  let t4143 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t4142 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_SEQUENTIALLY")]))
  let t4164 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t4142), t4143), @tactics.disch_tac), t4144), t4147), t4148), t4149), @tactics.disch_tac), t4153), t4157), t4163])
  let t4141 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))
  let t4140 = @simp.expand_tac("g")
  let t4139 = @simp.expand_tac("f")
  let t4165 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)")), @tactics.disch_tac), t4139), t4140), t4141), t4164)
  let t4137 = @simp.asm_rewrite_tac(@list.List([@calc_int.thm("REAL_ABS_NUM"), @realax.thm("REAL_LE_REFL")]))
  let t4134 = @list.List([@calc_rat.asm_real_arith_tac, @simp.rewrite_tac(@list.List([@transcendentals.thm("REAL_EXP_POS_LE")]))])
  let t4133 = @tactics.match_mp_tac(@realax.thm("REAL_LE_MUL"))
  let t4135 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_int.thm("REAL_ABS_NUM")])), t4133), @tactics.conj_tac), t4134)
  let t4131 = @simp.rewrite_tac(@list.List([@transcendentals.thm("SIN_BOUND")]))
  let t4130 = @list.List([@calc_rat.asm_real_arith_tac, @simp.rewrite_tac(@list.List([@transcendentals.thm("REAL_EXP_POS_LE")]))])
  let t4132 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), @tactics.conj_tac), t4130), t4131])
  let t4129 = @tactics.match_mp_tac(@real.thm("REAL_LE_LMUL"))
  let t4128 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_MUL_ASSOC")]))
  let t4127 = @simp.gen_rewrite_tac(fn(x4124 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s4125 = @equal.rand_conv(x4124)
    fn(x4126 : @kernel.Term) -> @kernel.Thm raise {
      s4125(x4126)
    }
  }, @list.List([@equal.gsym(@realarith.thm("REAL_MUL_RID"))]))
  let t4123 = @list.List([@simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_REFL"), @transcendentals.thm("REAL_EXP_POS_LE")])), @tactics.all_tac])
  let t4122 = @tactics.subgoal_then(@term_syntax.parse_term("abs(exp(-(l : Real) * (x : Real))) == exp(-l * x)"), fn(x4120 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_1 = x4120
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t4119 = @tactics.subgoal_then(@term_syntax.parse_term("abs((l : Real)) == l"), fn(x4117 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x4117
    @simp.rewrite_tac(@list.List([th]))
  })
  let t4136 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_MUL")])), t4119), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t4122), t4123), t4127), t4128), t4129), @tactics.conj_tac), t4132), t4135])
  let t4138 = @list.List([@tactics.thenl(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @class.cond_cases_tac), t4136), t4137])
  let t4116 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"))
  let t4115 = @simp.expand_tac("h")
  let t4114 = @simp.expand_tac("f")
  let t4113 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t4166 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)")), t4113), @tactics.disch_tac), t4114), t4115), t4116), t4138)
  let t4112 = @simp.asm_simp_tac(@list.List([thm_store.get("EXPONENTIAL_DENSITY_INTEGRABLE_NONNEG")]))
  let t4167 = @tactics.then_tac(@simp.expand_tac("h"), t4112)
  let t4109 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_POS")]))
  let t4108 = @tactics.match_mp_tac(thm_store.get("EXP_SIN_INTEGRAL_INTERVAL"))
  let t4107 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_LMUL"))
  let t4106 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(l : Real) * ((e : Real) * (s : Real)) == l * (e * s)"))]))
  let t4105 = @simp.rewrite_tac(@list.List([@realanalysis.thm("HAS_REAL_INTEGRAL_RESTRICT_UNIV")]))
  let t4104 = @tactics.exists_tac(@term_syntax.parse_term("(l : Real) * (((t : Real) - exp(-l * real_of_num((k : Num))) * (l * sin(t * real_of_num(k)) + t * cos(t * real_of_num(k)))) / (pow(l, 2) + pow(t, 2)))"))
  let t4110 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realanalysis.thm("real_integrable_on")])), t4104), t4105), t4106), t4107), t4108), t4109)
  let t4103 = @meson.meson_tac(@list.List([]))
  let t4111 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @misc.thm("IN_REAL_INTERVAL")])), t4103), t4110])
  let t4102 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Real) => if real_of_num(0) <= x && x <= real_of_num((k : Num)) { (l : Real) * (exp(-l * x) * sin((t : Real) * x)) } else { real_of_num(0) }) == ((x : Real) => if IN(x, real_interval([(real_of_num(0), real_of_num(k))])) { l * (exp(-l * x) * sin(t * x)) } else { real_of_num(0) })"), (x4099 : @kernel.Thm) => @tactics.subst1_tac(x4099))
  let t4098 = @simp.expand_tac("f")
  let t4168 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)")), t4098), t4102), t4111), t4167, t4166, t4165])
  let t4097 = @tactics.repeat_tac(@tactics.conj_tac)
  let t4096 = @tactics.exists_tac(@term_syntax.parse_term("(h : (Real) -> Real)"))
  let t4169 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_DOMINATED_CONVERGENCE")), t4096), t4097), t4168), @tactics.all_tac])
  let t4095 = @tactics.subgoal_then(@term_syntax.parse_term("real_integrable_on((g : (Real) -> Real), UNIV) && op_minus_minus_minus_gt((k : Num) => real_integral(UNIV, (f : (Num, Real) -> Real)(k)), real_integral(UNIV, g), sequentially)"), @tactics.strip_assume_tac)
  let t4094 = @simp.abbrev_tac(@term_syntax.parse_term("(h : (Real) -> Real) == ((x : Real) => if real_of_num(0) <= x { (l : Real) * exp(-l * x) } else { real_of_num(0) })"))
  let t4093 = @simp.abbrev_tac(@term_syntax.parse_term("(f : (Num, Real) -> Real) == ((k : Num) => (x : Real) => if real_of_num(0) <= x && x <= real_of_num(k) { (l : Real) * (exp(-l * x) * sin((t : Real) * x)) } else { real_of_num(0) })"))
  let t4092 = @simp.abbrev_tac(@term_syntax.parse_term("(g : (Real) -> Real) == ((x : Real) => if real_of_num(0) <= x { (l : Real) * (exp(-l * x) * sin((t : Real) * x)) } else { real_of_num(0) })"))
  let t4090 = @simp.rewrite_tac(@list.List([]))
  let t4091 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @tactics.gen_tac), @class.cond_cases_tac), t4090), @tactics.all_tac])
  let t4089 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Real) => if real_of_num(0) <= x { if real_of_num(0) <= x { (l : Real) * (exp(-l * x) * sin((t : Real) * x)) } else { real_of_num(0) } } else { real_of_num(0) }) == ((x : Real) => if real_of_num(0) <= x { l * (exp(-l * x) * sin(t * x)) } else { real_of_num(0) })"), (x4086 : @kernel.Thm) => @tactics.subst1_tac(x4086))
  let t4085 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t4084 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@realanalysis.thm("HAS_REAL_INTEGRAL_RESTRICT_UNIV"))]))
  let t4083 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(if real_of_num(0) <= (x : Real) { (l : Real) * (e : Real) } else { real_of_num(0) }) * (s : Real) == (if real_of_num(0) <= x { l * (e * s) } else { real_of_num(0) })"))]))
  let t4082 = @simp.rewrite_tac(@list.List([thm_store.get("exponential_density")]))
  let t4079 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LE_POW_2")]))
  let t4080 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_POW_LT")), @calc_rat.asm_real_arith_tac), t4079])
  let t4081 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (a : Real) && real_of_num(0) <= (b : Real) → !(a + b == real_of_num(0))"))), @tactics.conj_tac), t4080), @tactics.all_tac])
  let t4078 = @tactics.subgoal_then(@term_syntax.parse_term("!(pow((l : Real), 2) + pow((t : Real), 2) == real_of_num(0))"), (x4075 : @kernel.Thm) => @tactics.assume_tac(x4075))
  let t4238 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4078), t4081), t4082), t4083), t4084), t4085), t4089), t4091), t4092), t4093), t4094), t4095), t4169), t4174), t4175), t4176), t4177), t4181), t4196), t4197), t4201), t4202), t4203), t4204), t4205), t4206), t4207), t4208), @tactics.conj_tac), t4237)
  thm_store.set("EXPONENTIAL_CHAR_FN_IM", @tactics.prove(@term_syntax.parse_term("∀ l : Real, ∀ t : Real, real_of_num(0) < l → has_real_integral((x : Real) => exponential_density(l, x) * sin(t * x), l * (t / (pow(l, 2) + pow(t, 2))), {(x : Real) | real_of_num(0) <= x})"), t4238))
}

///|
/// BERNOULLI_CHAR_FN_RE
fn step_153() -> Unit raise {
  let t4288 = @simp.asm_rewrite_tac(@list.List([]))
  let t4286 = @simp.asm_rewrite_tac(@list.List([]))
  let t4287 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("BERNOULLI_RV_PROB_ZERO")), t4286), @tactics.all_tac])
  let t4285 = @tactics.subgoal_then(@term_syntax.parse_term("prob((p : Prob_space[A]), {(x : A) | IN(x, prob_carrier(p)) && (X : (A) -> Real)(x) == real_of_num(0)}) == real_of_num(1) - (q : Real)"), (x4282 : @kernel.Thm) => @tactics.subst1_tac(x4282))
  let t4281 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_RZERO"), @transcendentals.thm("COS_0"), @realax.thm("REAL_MUL_LID"), @realarith.thm("REAL_MUL_RID")]))
  let t4280 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t4279 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("1 == SUC(0)")), @iterate.thm("SUM_CLAUSES_NUMSEG"), @arith.thm("LE_0")]))
  let t4278 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t4277 = @simp.simp_tac(@list.List([@iterate.thm("FINITE_NUMSEG"), @iterate.thm("SUM_IMAGE"), @iterate.thm("IN_NUMSEG"), @arith.thm("LE_0"), @realax.thm("REAL_OF_NUM_EQ")]))
  let t4273 = @meson.asm_meson_tac(@list.List([]))
  let t4272 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM"), @sets.thm("NOT_IN_EMPTY")]))
  let t4271 = @tactics.subgoal_then(@term_syntax.parse_term("{(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (X : (A) -> Real)(x) == (v : Real)} == {}"), fn(x4269 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_1 = x4269
    @simp.rewrite_tac(@list.List([th_1, @probability_measure.thm("PROB_EMPTY"), @calc_int.thm("REAL_MUL_RZERO")]))
  })
  let t4268 = @simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE"), @iterate.thm("IN_NUMSEG"), @arith.thm("LE_0")]))
  let t4274 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(v : Real)")), t4268), @tactics.strip_tac), t4271), t4272), t4273)
  let t4275 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t4274])
  let t4267 = @tactics.match_mp_tac(@iterate.thm("SUM_SUPERSET"))
  let t4276 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@equal.sym_conv), t4267), @tactics.conj_tac), t4275), @tactics.all_tac])
  let t4266 = @tactics.subgoal_then(@term_syntax.parse_term("sum(IMAGE((X : (A) -> Real), prob_carrier((p : Prob_space[A]))), (u : Real) => cos((t : Real) * u) * prob(p, {(x : A) | IN(x, prob_carrier(p)) && X(x) == u})) == sum(IMAGE((k : Num) => real_of_num(k), op_dot_dot(0, 1)), (u : Real) => cos(t * u) * prob(p, {(x : A) | IN(x, prob_carrier(p)) && X(x) == u}))"), (x4263 : @kernel.Thm) => @tactics.subst1_tac(x4263))
  let t4261 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("0 <= 1")), @arith.thm("LE_REFL")]))
  let t4262 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_IMAGE"), @iterate.thm("IN_NUMSEG"), @arith.thm("LE_0")])), t4261), @tactics.all_tac])
  let t4260 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET(IMAGE((X : (A) -> Real), prob_carrier((p : Prob_space[A]))), IMAGE((k : Num) => real_of_num(k), op_dot_dot(0, 1)))"), (x4257 : @kernel.Thm) => @tactics.assume_tac(x4257))
  let t4256 = @tactics.disch_then((x4253 : @kernel.Thm) => @tactics.subst1_tac(x4253))
  let t4249 = @term_syntax.parse_term("(u : Real) => cos((t : Real) * u)")
  let t4252 = @tactics.disch_then(fn(x4251 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x4246 : @kernel.Thm) => @tactics.mp_tac(x4246))(((x4250 : @kernel.Thm) => @bool.spec(t4249, x4250))(x4251))
  })
  let t4245 = @tactics.first_assum(fn(x4243 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x4243
    @tactics.mp_tac(@drule.match_mp(@characteristic_functions.thm("SIMPLE_EXPECTATION_COMPOSE_SUM"))(th))
  })
  let t4242 = @simp.rewrite_tac(@list.List([@characteristic_functions.thm("simple_char_fn_re")]))
  let t4239 = @simp.rewrite_rule(@list.List([thm_store.get("bernoulli_rv")]))
  let t4241 = @tactics.first_assum(fn(x4240 : @kernel.Thm) -> (@tactics.Tactic) raise {
    @tactics.strip_assume_tac(t4239(x4240))
  })
  let t4289 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t4241), t4242), t4245), t4252), @tactics.beta_tac), t4256), t4260), t4262), t4266), t4276), t4277), t4278), @tactics.beta_tac), t4279), t4280), t4281), t4285), t4287), t4288), @calc_rat.real_arith_tac)
  thm_store.set("BERNOULLI_CHAR_FN_RE", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ q : Real, ∀ t : Real, bernoulli_rv(p, X, q) → simple_char_fn_re(p, X, t) == real_of_num(1) - q + q * cos(t)"), t4289))
}

///|
/// BERNOULLI_CHAR_FN_IM
fn step_154() -> Unit raise {
  let t4333 = @simp.asm_rewrite_tac(@list.List([]))
  let t4332 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_RZERO"), @transcendentals.thm("SIN_0"), @calc_int.thm("REAL_MUL_LZERO"), @realax.thm("REAL_ADD_LID"), @realarith.thm("REAL_MUL_RID")]))
  let t4331 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t4330 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("1 == SUC(0)")), @iterate.thm("SUM_CLAUSES_NUMSEG"), @arith.thm("LE_0")]))
  let t4329 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t4328 = @simp.simp_tac(@list.List([@iterate.thm("FINITE_NUMSEG"), @iterate.thm("SUM_IMAGE"), @iterate.thm("IN_NUMSEG"), @arith.thm("LE_0"), @realax.thm("REAL_OF_NUM_EQ")]))
  let t4324 = @meson.asm_meson_tac(@list.List([]))
  let t4323 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM"), @sets.thm("NOT_IN_EMPTY")]))
  let t4322 = @tactics.subgoal_then(@term_syntax.parse_term("{(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (X : (A) -> Real)(x) == (v : Real)} == {}"), fn(x4320 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_1 = x4320
    @simp.rewrite_tac(@list.List([th_1, @probability_measure.thm("PROB_EMPTY"), @calc_int.thm("REAL_MUL_RZERO")]))
  })
  let t4319 = @simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE"), @iterate.thm("IN_NUMSEG"), @arith.thm("LE_0")]))
  let t4325 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(v : Real)")), t4319), @tactics.strip_tac), t4322), t4323), t4324)
  let t4326 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t4325])
  let t4318 = @tactics.match_mp_tac(@iterate.thm("SUM_SUPERSET"))
  let t4327 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@equal.sym_conv), t4318), @tactics.conj_tac), t4326), @tactics.all_tac])
  let t4317 = @tactics.subgoal_then(@term_syntax.parse_term("sum(IMAGE((X : (A) -> Real), prob_carrier((p : Prob_space[A]))), (u : Real) => sin((t : Real) * u) * prob(p, {(x : A) | IN(x, prob_carrier(p)) && X(x) == u})) == sum(IMAGE((k : Num) => real_of_num(k), op_dot_dot(0, 1)), (u : Real) => sin(t * u) * prob(p, {(x : A) | IN(x, prob_carrier(p)) && X(x) == u}))"), (x4314 : @kernel.Thm) => @tactics.subst1_tac(x4314))
  let t4312 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("0 <= 1")), @arith.thm("LE_REFL")]))
  let t4313 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_IMAGE"), @iterate.thm("IN_NUMSEG"), @arith.thm("LE_0")])), t4312), @tactics.all_tac])
  let t4311 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET(IMAGE((X : (A) -> Real), prob_carrier((p : Prob_space[A]))), IMAGE((k : Num) => real_of_num(k), op_dot_dot(0, 1)))"), (x4308 : @kernel.Thm) => @tactics.assume_tac(x4308))
  let t4307 = @tactics.disch_then((x4304 : @kernel.Thm) => @tactics.subst1_tac(x4304))
  let t4300 = @term_syntax.parse_term("(u : Real) => sin((t : Real) * u)")
  let t4303 = @tactics.disch_then(fn(x4302 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x4297 : @kernel.Thm) => @tactics.mp_tac(x4297))(((x4301 : @kernel.Thm) => @bool.spec(t4300, x4301))(x4302))
  })
  let t4296 = @tactics.first_assum(fn(x4294 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x4294
    @tactics.mp_tac(@drule.match_mp(@characteristic_functions.thm("SIMPLE_EXPECTATION_COMPOSE_SUM"))(th))
  })
  let t4293 = @simp.rewrite_tac(@list.List([@characteristic_functions.thm("simple_char_fn_im")]))
  let t4290 = @simp.rewrite_rule(@list.List([thm_store.get("bernoulli_rv")]))
  let t4292 = @tactics.first_assum(fn(x4291 : @kernel.Thm) -> (@tactics.Tactic) raise {
    @tactics.strip_assume_tac(t4290(x4291))
  })
  let t4334 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t4292), t4293), t4296), t4303), @tactics.beta_tac), t4307), t4311), t4313), t4317), t4327), t4328), t4329), @tactics.beta_tac), t4330), t4331), t4332), t4333), @calc_rat.real_arith_tac)
  thm_store.set("BERNOULLI_CHAR_FN_IM", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ q : Real, ∀ t : Real, bernoulli_rv(p, X, q) → simple_char_fn_im(p, X, t) == q * sin(t)"), t4334))
}

///|
/// BINOMIAL_CHAR_FN_RE
fn step_155() -> Unit raise {
  let t4384 = @simp.asm_rewrite_tac(@list.List([]))
  let t4385 = @list.List([@tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), t4384), @calc_rat.real_arith_tac])
  let t4383 = @tactics.subgoal_then(@term_syntax.parse_term("prob((p : Prob_space[A]), {(x : A) | IN(x, prob_carrier(p)) && (X : (A) -> Real)(x) == real_of_num((k : Num))}) == real_of_num(binom(((n : Num), k))) * (pow((q : Real), k) * pow(real_of_num(1) - q, n - k))"), (x4380 : @kernel.Thm) => @tactics.subst1_tac(x4380))
  let t4379 = @simp.rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG"), @arith.thm("LE_0")]))
  let t4378 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t4377 = @tactics.match_mp_tac(@iterate.thm("SUM_EQ"))
  let t4376 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t4375 = @simp.simp_tac(@list.List([@iterate.thm("FINITE_NUMSEG"), @iterate.thm("SUM_IMAGE"), @iterate.thm("IN_NUMSEG"), @arith.thm("LE_0"), @realax.thm("REAL_OF_NUM_EQ")]))
  let t4371 = @meson.asm_meson_tac(@list.List([]))
  let t4370 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM"), @sets.thm("NOT_IN_EMPTY")]))
  let t4369 = @tactics.subgoal_then(@term_syntax.parse_term("{(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (X : (A) -> Real)(x) == (v : Real)} == {}"), fn(x4367 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_1 = x4367
    @simp.rewrite_tac(@list.List([th_1, @probability_measure.thm("PROB_EMPTY"), @calc_int.thm("REAL_MUL_RZERO")]))
  })
  let t4366 = @simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE"), @iterate.thm("IN_NUMSEG"), @arith.thm("LE_0")]))
  let t4372 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(v : Real)")), t4366), @tactics.strip_tac), t4369), t4370), t4371)
  let t4365 = @meson.meson_tac(@list.List([]))
  let t4364 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_IMAGE"), @iterate.thm("IN_NUMSEG"), @arith.thm("LE_0")]))
  let t4362 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@sets.thm("SUBSET_TRANS")))
  let t4373 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x4363 : @kernel.Thm) -> (@tactics.Tactic) raise {
    @tactics.match_mp_tac(t4362(x4363))
  }), t4364), t4365), t4372])
  let t4361 = @tactics.match_mp_tac(@iterate.thm("SUM_SUPERSET"))
  let t4374 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@equal.sym_conv), t4361), @tactics.conj_tac), t4373), @tactics.all_tac])
  let t4360 = @tactics.subgoal_then(@term_syntax.parse_term("sum(IMAGE((X : (A) -> Real), prob_carrier((p : Prob_space[A]))), (u : Real) => cos((t : Real) * u) * prob(p, {(x : A) | IN(x, prob_carrier(p)) && X(x) == u})) == sum(IMAGE((k : Num) => real_of_num(k), op_dot_dot(0, (n : Num))), (u : Real) => cos(t * u) * prob(p, {(x : A) | IN(x, prob_carrier(p)) && X(x) == u}))"), (x4357 : @kernel.Thm) => @tactics.subst1_tac(x4357))
  let t4355 = @meson.asm_meson_tac(@list.List([]))
  let t4356 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_IMAGE"), @sets.thm("IN_ELIM_THM")])), t4355), @tactics.all_tac])
  let t4354 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET(IMAGE((X : (A) -> Real), prob_carrier((p : Prob_space[A]))), {real_of_num((k : Num)) | k <= (n : Num)})"), (x4351 : @kernel.Thm) => @tactics.assume_tac(x4351))
  let t4350 = @tactics.disch_then((x4347 : @kernel.Thm) => @tactics.subst1_tac(x4347))
  let t4343 = @term_syntax.parse_term("(u : Real) => cos((t : Real) * u)")
  let t4346 = @tactics.disch_then(fn(x4345 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x4340 : @kernel.Thm) => @tactics.mp_tac(x4340))(((x4344 : @kernel.Thm) => @bool.spec(t4343, x4344))(x4345))
  })
  let t4339 = @tactics.first_assum(fn(x4337 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x4337
    @tactics.mp_tac(@drule.match_mp(@characteristic_functions.thm("SIMPLE_EXPECTATION_COMPOSE_SUM"))(th))
  })
  let t4336 = @simp.rewrite_tac(@list.List([@characteristic_functions.thm("simple_char_fn_re")]))
  let t4335 = @simp.rewrite_tac(@list.List([thm_store.get("binomial_rv")]))
  let t4386 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t4335), @tactics.strip_tac), t4336), t4339), t4346), @tactics.beta_tac), t4350), t4354), t4356), t4360), t4374), t4375), t4376), @tactics.beta_tac), t4377), t4378), t4379), @tactics.disch_tac), t4383), t4385)
  thm_store.set("BINOMIAL_CHAR_FN_RE", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ n : Num, ∀ q : Real, ∀ t : Real, binomial_rv(p, X, n, q) → simple_char_fn_re(p, X, t) == sum(op_dot_dot(0, n), (k : Num) => real_of_num(binom((n, k))) * (pow(q, k) * (pow(real_of_num(1) - q, n - k) * cos(t * real_of_num(k)))))"), t4386))
}

///|
/// BINOMIAL_CHAR_FN_IM
fn step_156() -> Unit raise {
  let t4436 = @simp.asm_rewrite_tac(@list.List([]))
  let t4437 = @list.List([@tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), t4436), @calc_rat.real_arith_tac])
  let t4435 = @tactics.subgoal_then(@term_syntax.parse_term("prob((p : Prob_space[A]), {(x : A) | IN(x, prob_carrier(p)) && (X : (A) -> Real)(x) == real_of_num((k : Num))}) == real_of_num(binom(((n : Num), k))) * (pow((q : Real), k) * pow(real_of_num(1) - q, n - k))"), (x4432 : @kernel.Thm) => @tactics.subst1_tac(x4432))
  let t4431 = @simp.rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG"), @arith.thm("LE_0")]))
  let t4430 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t4429 = @tactics.match_mp_tac(@iterate.thm("SUM_EQ"))
  let t4428 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t4427 = @simp.simp_tac(@list.List([@iterate.thm("FINITE_NUMSEG"), @iterate.thm("SUM_IMAGE"), @iterate.thm("IN_NUMSEG"), @arith.thm("LE_0"), @realax.thm("REAL_OF_NUM_EQ")]))
  let t4423 = @meson.asm_meson_tac(@list.List([]))
  let t4422 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM"), @sets.thm("NOT_IN_EMPTY")]))
  let t4421 = @tactics.subgoal_then(@term_syntax.parse_term("{(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (X : (A) -> Real)(x) == (v : Real)} == {}"), fn(x4419 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_1 = x4419
    @simp.rewrite_tac(@list.List([th_1, @probability_measure.thm("PROB_EMPTY"), @calc_int.thm("REAL_MUL_RZERO")]))
  })
  let t4418 = @simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE"), @iterate.thm("IN_NUMSEG"), @arith.thm("LE_0")]))
  let t4424 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(v : Real)")), t4418), @tactics.strip_tac), t4421), t4422), t4423)
  let t4417 = @meson.meson_tac(@list.List([]))
  let t4416 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_IMAGE"), @iterate.thm("IN_NUMSEG"), @arith.thm("LE_0")]))
  let t4414 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@sets.thm("SUBSET_TRANS")))
  let t4425 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x4415 : @kernel.Thm) -> (@tactics.Tactic) raise {
    @tactics.match_mp_tac(t4414(x4415))
  }), t4416), t4417), t4424])
  let t4413 = @tactics.match_mp_tac(@iterate.thm("SUM_SUPERSET"))
  let t4426 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@equal.sym_conv), t4413), @tactics.conj_tac), t4425), @tactics.all_tac])
  let t4412 = @tactics.subgoal_then(@term_syntax.parse_term("sum(IMAGE((X : (A) -> Real), prob_carrier((p : Prob_space[A]))), (u : Real) => sin((t : Real) * u) * prob(p, {(x : A) | IN(x, prob_carrier(p)) && X(x) == u})) == sum(IMAGE((k : Num) => real_of_num(k), op_dot_dot(0, (n : Num))), (u : Real) => sin(t * u) * prob(p, {(x : A) | IN(x, prob_carrier(p)) && X(x) == u}))"), (x4409 : @kernel.Thm) => @tactics.subst1_tac(x4409))
  let t4407 = @meson.asm_meson_tac(@list.List([]))
  let t4408 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_IMAGE"), @sets.thm("IN_ELIM_THM")])), t4407), @tactics.all_tac])
  let t4406 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET(IMAGE((X : (A) -> Real), prob_carrier((p : Prob_space[A]))), {real_of_num((k : Num)) | k <= (n : Num)})"), (x4403 : @kernel.Thm) => @tactics.assume_tac(x4403))
  let t4402 = @tactics.disch_then((x4399 : @kernel.Thm) => @tactics.subst1_tac(x4399))
  let t4395 = @term_syntax.parse_term("(u : Real) => sin((t : Real) * u)")
  let t4398 = @tactics.disch_then(fn(x4397 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x4392 : @kernel.Thm) => @tactics.mp_tac(x4392))(((x4396 : @kernel.Thm) => @bool.spec(t4395, x4396))(x4397))
  })
  let t4391 = @tactics.first_assum(fn(x4389 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x4389
    @tactics.mp_tac(@drule.match_mp(@characteristic_functions.thm("SIMPLE_EXPECTATION_COMPOSE_SUM"))(th))
  })
  let t4388 = @simp.rewrite_tac(@list.List([@characteristic_functions.thm("simple_char_fn_im")]))
  let t4387 = @simp.rewrite_tac(@list.List([thm_store.get("binomial_rv")]))
  let t4438 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t4387), @tactics.strip_tac), t4388), t4391), t4398), @tactics.beta_tac), t4402), t4406), t4408), t4412), t4426), t4427), t4428), @tactics.beta_tac), t4429), t4430), t4431), @tactics.disch_tac), t4435), t4437)
  thm_store.set("BINOMIAL_CHAR_FN_IM", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ n : Num, ∀ q : Real, ∀ t : Real, binomial_rv(p, X, n, q) → simple_char_fn_im(p, X, t) == sum(op_dot_dot(0, n), (k : Num) => real_of_num(binom((n, k))) * (pow(q, k) * (pow(real_of_num(1) - q, n - k) * sin(t * real_of_num(k)))))"), t4438))
}

///|
/// POISSON_CHAR_FN_RE
fn step_157() -> Unit raise {
  let t4473 = @simp.rewrite_tac(@list.List([thm_store.get("poisson_pmf"), @realax.thm("real_div"), @real.thm("REAL_MUL_AC")]))
  let t4472 = @simp.rewrite_tac(@list.List([@transcendentals.thm("RE_CEXP"), @complexes.thm("IM_MUL_CX"), @complexes.thm("RE_MUL_CX"), @complexes.thm("RE_MUL_II"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX"), @calc_int.thm("REAL_NEG_0"), @calc_int.thm("REAL_MUL_RZERO"), @transcendentals.thm("REAL_EXP_0"), @realarith.thm("REAL_MUL_RID"), @realax.thm("REAL_MUL_LID")]))
  let t4469 = @equal.gsym(@complexes.thm("CX_INV"))
  let t4470 = @equal.gsym(@transcendentals.thm("CEXP_N"))
  let t4471 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_POW_MUL"), @equal.gsym(@complexes.thm("CX_POW")), t4470, @complexes.thm("complex_div"), t4469, @complexes.thm("RE_MUL_CX")]))
  let t4468 = @simp.rewrite_tac(@list.List([@trivia.thm("o_THM")]))
  let t4467 = @simp.rewrite_tac(@list.List([@misc.thm("IN_FROM")]))
  let t4466 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t4465 = @simp.asm_rewrite_tac(@list.List([]))
  let t4464 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => exp(-(lam : Real)) * o(Re, (n : Num) => pow(Cx(lam) * cexp(ii * Cx((t : Real))), n) / Cx(real_of_num(FACT(n))), n)"))
  let t4463 = @tactics.match_mp_tac(@realanalysis.thm("REAL_SUMS_EQ"))
  let t4462 = @simp.asm_rewrite_tac(@list.List([]))
  let t4460 = @simp.rewrite_tac(@list.List([@equal.gsym(@transcendentals.thm("REAL_EXP_ADD"))]))
  let t4459 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_ASSOC")]))
  let t4461 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@transcendentals.thm("RE_CEXP"), @complexes.thm("RE_MUL_CX"), @complexes.thm("IM_MUL_CX"), @transcendentals.thm("RE_CEXP"), @transcendentals.thm("IM_CEXP"), @complexes.thm("RE_MUL_II"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX"), @calc_int.thm("REAL_NEG_0"), @calc_int.thm("REAL_MUL_RZERO"), @transcendentals.thm("REAL_EXP_0"), @realarith.thm("REAL_MUL_RID"), @realax.thm("REAL_MUL_LID")])), t4459), t4460), @tactics.ap_thm_tac), @tactics.ap_term_tac), @tactics.ap_term_tac), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t4458 = @tactics.subgoal_then(@term_syntax.parse_term("exp(-(lam : Real)) * Re(cexp(Cx(lam) * cexp(ii * Cx((t : Real))))) == exp(lam * (cos(t) - real_of_num(1))) * cos(lam * sin(t))"), (x4455 : @kernel.Thm) => @tactics.assume_tac(x4455))
  let t4452 = @drule.match_mp(@realanalysis.thm("REAL_SERIES_LMUL"))
  let t4449 = @term_syntax.parse_term("exp(-(lam : Real))")
  let t4454 = @tactics.disch_then(fn(x4453 : @kernel.Thm) -> (@tactics.Tactic) raise {
    (fn(x4451 : @kernel.Thm) -> (@tactics.Tactic) raise {
      ((x4446 : @kernel.Thm) => @tactics.mp_tac(x4446))(((x4450 : @kernel.Thm) => @bool.spec(t4449, x4450))(x4451))
    })(t4452(x4453))
  })
  let t4443 = @drule.match_mp(@realanalysis.thm("REAL_SUMS_RE"))
  let t4445 = @tactics.disch_then(fn(x4444 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x4440 : @kernel.Thm) => @tactics.mp_tac(x4440))(t4443(x4444))
  })
  let t4439 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("Cx((lam : Real)) * cexp(ii * Cx((t : Real)))"), @transcendentals.thm("CEXP_CONVERGES")))
  let t4474 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t4439), t4445), t4454), t4458), t4461), t4462), @tactics.disch_tac), t4463), t4464), t4465), t4466), t4467), @tactics.disch_tac), t4468), @tactics.beta_tac), t4471), t4472), t4473)
  thm_store.set("POISSON_CHAR_FN_RE", @tactics.prove(@term_syntax.parse_term("∀ lam : Real, ∀ t : Real, real_of_num(0) <= lam → real_sums((k : Num) => cos(t * real_of_num(k)) * poisson_pmf(lam, k), exp(lam * (cos(t) - real_of_num(1))) * cos(lam * sin(t)), from(0))"), t4474))
}

///|
/// POISSON_CHAR_FN_IM
fn step_158() -> Unit raise {
  let t4509 = @simp.rewrite_tac(@list.List([thm_store.get("poisson_pmf"), @realax.thm("real_div"), @real.thm("REAL_MUL_AC")]))
  let t4508 = @simp.rewrite_tac(@list.List([@transcendentals.thm("IM_CEXP"), @complexes.thm("RE_MUL_CX"), @complexes.thm("IM_MUL_CX"), @complexes.thm("RE_MUL_II"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX"), @calc_int.thm("REAL_NEG_0"), @calc_int.thm("REAL_MUL_RZERO"), @transcendentals.thm("REAL_EXP_0"), @realarith.thm("REAL_MUL_RID"), @realax.thm("REAL_MUL_LID")]))
  let t4505 = @equal.gsym(@complexes.thm("CX_INV"))
  let t4506 = @equal.gsym(@transcendentals.thm("CEXP_N"))
  let t4507 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_POW_MUL"), @equal.gsym(@complexes.thm("CX_POW")), t4506, @complexes.thm("complex_div"), t4505, @complexes.thm("IM_MUL_CX")]))
  let t4504 = @simp.rewrite_tac(@list.List([@trivia.thm("o_THM")]))
  let t4503 = @simp.rewrite_tac(@list.List([@misc.thm("IN_FROM")]))
  let t4502 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t4501 = @simp.asm_rewrite_tac(@list.List([]))
  let t4500 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => exp(-(lam : Real)) * o(Im, (n : Num) => pow(Cx(lam) * cexp(ii * Cx((t : Real))), n) / Cx(real_of_num(FACT(n))), n)"))
  let t4499 = @tactics.match_mp_tac(@realanalysis.thm("REAL_SUMS_EQ"))
  let t4498 = @simp.asm_rewrite_tac(@list.List([]))
  let t4496 = @simp.rewrite_tac(@list.List([@equal.gsym(@transcendentals.thm("REAL_EXP_ADD"))]))
  let t4495 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_ASSOC")]))
  let t4497 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@transcendentals.thm("IM_CEXP"), @complexes.thm("RE_MUL_CX"), @complexes.thm("IM_MUL_CX"), @transcendentals.thm("RE_CEXP"), @transcendentals.thm("IM_CEXP"), @complexes.thm("RE_MUL_II"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX"), @calc_int.thm("REAL_NEG_0"), @calc_int.thm("REAL_MUL_RZERO"), @transcendentals.thm("REAL_EXP_0"), @realarith.thm("REAL_MUL_RID"), @realax.thm("REAL_MUL_LID")])), t4495), t4496), @tactics.ap_thm_tac), @tactics.ap_term_tac), @tactics.ap_term_tac), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t4494 = @tactics.subgoal_then(@term_syntax.parse_term("exp(-(lam : Real)) * Im(cexp(Cx(lam) * cexp(ii * Cx((t : Real))))) == exp(lam * (cos(t) - real_of_num(1))) * sin(lam * sin(t))"), (x4491 : @kernel.Thm) => @tactics.assume_tac(x4491))
  let t4488 = @drule.match_mp(@realanalysis.thm("REAL_SERIES_LMUL"))
  let t4485 = @term_syntax.parse_term("exp(-(lam : Real))")
  let t4490 = @tactics.disch_then(fn(x4489 : @kernel.Thm) -> (@tactics.Tactic) raise {
    (fn(x4487 : @kernel.Thm) -> (@tactics.Tactic) raise {
      ((x4482 : @kernel.Thm) => @tactics.mp_tac(x4482))(((x4486 : @kernel.Thm) => @bool.spec(t4485, x4486))(x4487))
    })(t4488(x4489))
  })
  let t4479 = @drule.match_mp(@realanalysis.thm("REAL_SUMS_IM"))
  let t4481 = @tactics.disch_then(fn(x4480 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x4476 : @kernel.Thm) => @tactics.mp_tac(x4476))(t4479(x4480))
  })
  let t4475 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("Cx((lam : Real)) * cexp(ii * Cx((t : Real)))"), @transcendentals.thm("CEXP_CONVERGES")))
  let t4510 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t4475), t4481), t4490), t4494), t4497), t4498), @tactics.disch_tac), t4499), t4500), t4501), t4502), t4503), @tactics.disch_tac), t4504), @tactics.beta_tac), t4507), t4508), t4509)
  thm_store.set("POISSON_CHAR_FN_IM", @tactics.prove(@term_syntax.parse_term("∀ lam : Real, ∀ t : Real, real_of_num(0) <= lam → real_sums((k : Num) => sin(t * real_of_num(k)) * poisson_pmf(lam, k), exp(lam * (cos(t) - real_of_num(1))) * sin(lam * sin(t)), from(0))"), t4510))
}

///|
/// GEOMETRIC_CHAR_FN_RE
fn step_159() -> Unit raise {
  let t4568 = @meson.asm_meson_tac(@list.List([]))
  let t4567 = @simp.rewrite_tac(@list.List([thm_store.get("geometric_pmf"), @real.thm("REAL_MUL_AC")]))
  let t4565 = @equal.gsym(@transcendentals.thm("CEXP_N"))
  let t4566 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_POW_MUL"), @equal.gsym(@complexes.thm("CX_POW")), t4565, @complexes.thm("RE_MUL_CX"), @transcendentals.thm("RE_CEXP"), @complexes.thm("IM_MUL_CX"), @complexes.thm("RE_MUL_II"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX"), @calc_int.thm("REAL_NEG_0"), @calc_int.thm("REAL_MUL_RZERO"), @transcendentals.thm("REAL_EXP_0"), @realarith.thm("REAL_MUL_RID"), @realax.thm("REAL_MUL_LID")]))
  let t4564 = @simp.rewrite_tac(@list.List([@trivia.thm("o_THM")]))
  let t4563 = @simp.rewrite_tac(@list.List([@misc.thm("IN_FROM")]))
  let t4569 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)")), t4563), @tactics.disch_tac), t4564), @tactics.beta_tac), t4566), t4567), t4568])
  let t4562 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => (p : Real) * o(Re, (k : Num) => pow(Cx(real_of_num(1) - p) * cexp(ii * Cx((t : Real))), k), n)"))
  let t4561 = @tactics.match_mp_tac(@realanalysis.thm("REAL_SUMS_EQ"))
  let t4560 = @simp.asm_rewrite_tac(@list.List([]))
  let t4557 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @real.thm("REAL_MUL_AC")]))
  let t4556 = @tactics.conv_tac(@calc_rat.real_ring)
  let t4558 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(t : Real)"), @transcendentals.thm("SIN_CIRCLE"))), t4556), t4557])
  let t4555 = @tactics.subgoal_then(@term_syntax.parse_term("pow(real_of_num(1) - (real_of_num(1) - (p : Real)) * cos((t : Real)), 2) + pow(real_of_num(0) - (real_of_num(1) - p) * sin(t), 2) == real_of_num(1) - real_of_num(2) * ((real_of_num(1) - p) * cos(t)) + pow(real_of_num(1) - p, 2)"), (x4552 : @kernel.Thm) => @tactics.subst1_tac(x4552))
  let t4551 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_SQNORM"), @complexes.thm("RE_SUB"), @complexes.thm("IM_SUB"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX"), @complexes.thm("RE_MUL_CX"), @complexes.thm("IM_MUL_CX"), @transcendentals.thm("RE_CEXP"), @transcendentals.thm("IM_CEXP"), @complexes.thm("RE_MUL_II"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX"), @calc_int.thm("REAL_NEG_0"), @transcendentals.thm("REAL_EXP_0"), @realax.thm("REAL_MUL_LID")]))
  let t4550 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_SUB"), @complexes.thm("RE_CX"), @complexes.thm("RE_MUL_CX"), @transcendentals.thm("RE_CEXP"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_MUL_II"), @complexes.thm("IM_CX"), @complexes.thm("RE_CX"), @calc_int.thm("REAL_NEG_0"), @transcendentals.thm("REAL_EXP_0"), @realax.thm("REAL_MUL_LID")]))
  let t4548 = @equal.gsym(@complexes.thm("CX_INV"))
  let t4549 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_POW")), t4548, @complexes.thm("RE_MUL_CX"), @complexes.thm("RE_CNJ")]))
  let t4547 = @simp.once_rewrite_tac(@list.List([@complexes.thm("complex_div")]))
  let t4546 = @simp.once_rewrite_tac(@list.List([@complexes.thm("COMPLEX_INV_CNJ")]))
  let t4545 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_LID")]))
  let t4559 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@complexes.thm("complex_div")])), t4545), t4546), t4547), t4549), t4550), t4551), t4555), t4558), @tactics.all_tac])
  let t4544 = @tactics.subgoal_then(@term_syntax.parse_term("(p : Real) * Re(Cx(real_of_num(1)) / (Cx(real_of_num(1)) - Cx(real_of_num(1) - p) * cexp(ii * Cx((t : Real))))) == p * ((real_of_num(1) - (real_of_num(1) - p) * cos(t)) / (real_of_num(1) - real_of_num(2) * ((real_of_num(1) - p) * cos(t)) + pow(real_of_num(1) - p, 2)))"), (x4541 : @kernel.Thm) => @tactics.assume_tac(x4541))
  let t4538 = @drule.match_mp(@realanalysis.thm("REAL_SERIES_LMUL"))
  let t4535 = @term_syntax.parse_term("(p : Real)")
  let t4540 = @tactics.disch_then(fn(x4539 : @kernel.Thm) -> (@tactics.Tactic) raise {
    (fn(x4537 : @kernel.Thm) -> (@tactics.Tactic) raise {
      ((x4532 : @kernel.Thm) => @tactics.mp_tac(x4532))(((x4536 : @kernel.Thm) => @bool.spec(t4535, x4536))(x4537))
    })(t4538(x4539))
  })
  let t4529 = @drule.match_mp(@realanalysis.thm("REAL_SUMS_RE"))
  let t4531 = @tactics.disch_then(fn(x4530 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x4526 : @kernel.Thm) => @tactics.mp_tac(x4526))(t4529(x4530))
  })
  let t4525 = @simp.rewrite_tac(@list.List([@complexes.thm("complex_pow"), @complexes.thm("COMPLEX_DIV_1")]))
  let t4522 = @drule.match_mp(@canal.thm("SUMS_GP"))
  let t4519 = @term_syntax.parse_term("0")
  let t4524 = @tactics.first_assum(fn(x4523 : @kernel.Thm) -> (@tactics.Tactic) raise {
    (fn(x4521 : @kernel.Thm) -> (@tactics.Tactic) raise {
      ((x4516 : @kernel.Thm) => @tactics.mp_tac(x4516))(((x4520 : @kernel.Thm) => @bool.spec(t4519, x4520))(x4521))
    })(t4522(x4523))
  })
  let t4515 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_MUL"), @transcendentals.thm("NORM_CEXP_II"), @realarith.thm("REAL_MUL_RID"), @complexes.thm("COMPLEX_NORM_CX")])), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t4514 = @tactics.subgoal_then(@term_syntax.parse_term("norm(Cx(real_of_num(1) - (p : Real)) * cexp(ii * Cx((t : Real)))) < real_of_num(1)"), (x4511 : @kernel.Thm) => @tactics.assume_tac(x4511))
  let t4570 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t4514), t4515), t4524), t4525), t4531), t4540), @tactics.disch_tac), t4544), t4559), t4560), t4561), t4562), @tactics.conj_tac), t4569)
  thm_store.set("GEOMETRIC_CHAR_FN_RE", @tactics.prove(@term_syntax.parse_term("∀ p : Real, ∀ t : Real, real_of_num(0) < p && p <= real_of_num(1) → real_sums((k : Num) => cos(t * real_of_num(k)) * geometric_pmf(p, k), p * ((real_of_num(1) - (real_of_num(1) - p) * cos(t)) / (real_of_num(1) - real_of_num(2) * ((real_of_num(1) - p) * cos(t)) + pow(real_of_num(1) - p, 2))), from(0))"), t4570))
}

///|
/// GEOMETRIC_CHAR_FN_IM
fn step_160() -> Unit raise {
  let t4628 = @meson.asm_meson_tac(@list.List([]))
  let t4627 = @simp.rewrite_tac(@list.List([thm_store.get("geometric_pmf"), @real.thm("REAL_MUL_AC")]))
  let t4625 = @equal.gsym(@transcendentals.thm("CEXP_N"))
  let t4626 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_POW_MUL"), @equal.gsym(@complexes.thm("CX_POW")), t4625, @complexes.thm("IM_MUL_CX"), @transcendentals.thm("IM_CEXP"), @complexes.thm("RE_MUL_CX"), @complexes.thm("IM_MUL_CX"), @complexes.thm("RE_MUL_II"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX"), @calc_int.thm("REAL_NEG_0"), @calc_int.thm("REAL_MUL_RZERO"), @transcendentals.thm("REAL_EXP_0"), @realarith.thm("REAL_MUL_RID"), @realax.thm("REAL_MUL_LID")]))
  let t4624 = @simp.rewrite_tac(@list.List([@trivia.thm("o_THM")]))
  let t4623 = @simp.rewrite_tac(@list.List([@misc.thm("IN_FROM")]))
  let t4629 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)")), t4623), @tactics.disch_tac), t4624), @tactics.beta_tac), t4626), t4627), t4628])
  let t4622 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => (p : Real) * o(Im, (k : Num) => pow(Cx(real_of_num(1) - p) * cexp(ii * Cx((t : Real))), k), n)"))
  let t4621 = @tactics.match_mp_tac(@realanalysis.thm("REAL_SUMS_EQ"))
  let t4620 = @simp.asm_rewrite_tac(@list.List([]))
  let t4617 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.thm("real_div"), @real.thm("REAL_MUL_AC")])), @calc_rat.real_arith_tac)
  let t4616 = @tactics.conv_tac(@calc_rat.real_ring)
  let t4618 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(t : Real)"), @transcendentals.thm("SIN_CIRCLE"))), t4616), t4617])
  let t4615 = @tactics.subgoal_then(@term_syntax.parse_term("pow(real_of_num(1) - (real_of_num(1) - (p : Real)) * cos((t : Real)), 2) + pow(real_of_num(0) - (real_of_num(1) - p) * sin(t), 2) == real_of_num(1) - real_of_num(2) * ((real_of_num(1) - p) * cos(t)) + pow(real_of_num(1) - p, 2)"), (x4612 : @kernel.Thm) => @tactics.subst1_tac(x4612))
  let t4611 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_SQNORM"), @complexes.thm("RE_SUB"), @complexes.thm("IM_SUB"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX"), @complexes.thm("RE_MUL_CX"), @complexes.thm("IM_MUL_CX"), @transcendentals.thm("RE_CEXP"), @transcendentals.thm("IM_CEXP"), @complexes.thm("RE_MUL_II"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX"), @calc_int.thm("REAL_NEG_0"), @transcendentals.thm("REAL_EXP_0"), @realax.thm("REAL_MUL_LID")]))
  let t4610 = @simp.rewrite_tac(@list.List([@complexes.thm("IM_SUB"), @complexes.thm("IM_CX"), @complexes.thm("IM_MUL_CX"), @transcendentals.thm("IM_CEXP"), @complexes.thm("RE_MUL_II"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX"), @calc_int.thm("REAL_NEG_0"), @transcendentals.thm("REAL_EXP_0"), @realax.thm("REAL_MUL_LID")]))
  let t4608 = @equal.gsym(@complexes.thm("CX_INV"))
  let t4609 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_POW")), t4608, @complexes.thm("IM_MUL_CX"), @complexes.thm("IM_CNJ")]))
  let t4607 = @simp.once_rewrite_tac(@list.List([@complexes.thm("complex_div")]))
  let t4606 = @simp.once_rewrite_tac(@list.List([@complexes.thm("COMPLEX_INV_CNJ")]))
  let t4605 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_LID")]))
  let t4619 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@complexes.thm("complex_div")])), t4605), t4606), t4607), t4609), t4610), t4611), t4615), t4618), @tactics.all_tac])
  let t4604 = @tactics.subgoal_then(@term_syntax.parse_term("(p : Real) * Im(Cx(real_of_num(1)) / (Cx(real_of_num(1)) - Cx(real_of_num(1) - p) * cexp(ii * Cx((t : Real))))) == p * ((real_of_num(1) - p) * (sin(t) / (real_of_num(1) - real_of_num(2) * ((real_of_num(1) - p) * cos(t)) + pow(real_of_num(1) - p, 2))))"), (x4601 : @kernel.Thm) => @tactics.assume_tac(x4601))
  let t4598 = @drule.match_mp(@realanalysis.thm("REAL_SERIES_LMUL"))
  let t4595 = @term_syntax.parse_term("(p : Real)")
  let t4600 = @tactics.disch_then(fn(x4599 : @kernel.Thm) -> (@tactics.Tactic) raise {
    (fn(x4597 : @kernel.Thm) -> (@tactics.Tactic) raise {
      ((x4592 : @kernel.Thm) => @tactics.mp_tac(x4592))(((x4596 : @kernel.Thm) => @bool.spec(t4595, x4596))(x4597))
    })(t4598(x4599))
  })
  let t4589 = @drule.match_mp(@realanalysis.thm("REAL_SUMS_IM"))
  let t4591 = @tactics.disch_then(fn(x4590 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x4586 : @kernel.Thm) => @tactics.mp_tac(x4586))(t4589(x4590))
  })
  let t4585 = @simp.rewrite_tac(@list.List([@complexes.thm("complex_pow"), @complexes.thm("COMPLEX_DIV_1")]))
  let t4582 = @drule.match_mp(@canal.thm("SUMS_GP"))
  let t4579 = @term_syntax.parse_term("0")
  let t4584 = @tactics.first_assum(fn(x4583 : @kernel.Thm) -> (@tactics.Tactic) raise {
    (fn(x4581 : @kernel.Thm) -> (@tactics.Tactic) raise {
      ((x4576 : @kernel.Thm) => @tactics.mp_tac(x4576))(((x4580 : @kernel.Thm) => @bool.spec(t4579, x4580))(x4581))
    })(t4582(x4583))
  })
  let t4575 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_MUL"), @transcendentals.thm("NORM_CEXP_II"), @realarith.thm("REAL_MUL_RID"), @complexes.thm("COMPLEX_NORM_CX")])), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t4574 = @tactics.subgoal_then(@term_syntax.parse_term("norm(Cx(real_of_num(1) - (p : Real)) * cexp(ii * Cx((t : Real)))) < real_of_num(1)"), (x4571 : @kernel.Thm) => @tactics.assume_tac(x4571))
  let t4630 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t4574), t4575), t4584), t4585), t4591), t4600), @tactics.disch_tac), t4604), t4619), t4620), t4621), t4622), @tactics.conj_tac), t4629)
  thm_store.set("GEOMETRIC_CHAR_FN_IM", @tactics.prove(@term_syntax.parse_term("∀ p : Real, ∀ t : Real, real_of_num(0) < p && p <= real_of_num(1) → real_sums((k : Num) => sin(t * real_of_num(k)) * geometric_pmf(p, k), p * ((real_of_num(1) - p) * (sin(t) / (real_of_num(1) - real_of_num(2) * ((real_of_num(1) - p) * cos(t)) + pow(real_of_num(1) - p, 2)))), from(0))"), t4630))
}

///|
/// has_density
fn step_161() -> Unit raise {
  thm_store.set("has_density", @pair.new_definition(@term_syntax.parse_term("(has_density : (Prob_space[A], (A) -> Real, (Real) -> Real) -> Bool)((p : Prob_space[A]), (X : (A) -> Real), (f : (Real) -> Real)) == (random_variable(p, X) && (∀ u : Real, real_of_num(0) <= f(u)) && has_real_integral(f, real_of_num(1), UNIV) && (∀ a : Real, ∀ b : Real, a <= b → prob(p, {(x : A) | IN(x, prob_carrier(p)) && a < X(x) && X(x) <= b}) == real_integral(real_interval([(a, b)]), f)) && (∀ g : (Real) -> Real, ∀ M : Real, (∀ u : Real, abs(g(u)) <= M) && real_continuous_on(g, UNIV) && random_variable(p, (x : A) => g(X(x))) → integrable(p, (x : A) => g(X(x))) && expectation(p, (x : A) => g(X(x))) == real_integral(UNIV, (u : Real) => g(u) * f(u))))")))
}

///|
/// HAS_DENSITY_RV
fn step_162() -> Unit raise {
  let t4631 = @meson.meson_tac(@list.List([]))
  let t4632 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("has_density")])), t4631)
  thm_store.set("HAS_DENSITY_RV", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ f : (Real) -> Real, has_density(p, X, f) → random_variable(p, X)"), t4632))
}

///|
/// HAS_DENSITY_NONNEG
fn step_163() -> Unit raise {
  let t4633 = @meson.meson_tac(@list.List([]))
  let t4634 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("has_density")])), t4633)
  thm_store.set("HAS_DENSITY_NONNEG", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ f : (Real) -> Real, has_density(p, X, f) → (∀ u : Real, real_of_num(0) <= f(u))"), t4634))
}

///|
/// HAS_DENSITY_INTEGRAL_ONE
fn step_164() -> Unit raise {
  let t4635 = @meson.meson_tac(@list.List([]))
  let t4636 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("has_density")])), t4635)
  thm_store.set("HAS_DENSITY_INTEGRAL_ONE", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ f : (Real) -> Real, has_density(p, X, f) → has_real_integral(f, real_of_num(1), UNIV)"), t4636))
}

///|
/// HAS_DENSITY_INTERVAL_PROB
fn step_165() -> Unit raise {
  let t4637 = @meson.meson_tac(@list.List([]))
  let t4638 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("has_density")])), t4637)
  thm_store.set("HAS_DENSITY_INTERVAL_PROB", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ f : (Real) -> Real, ∀ a : Real, ∀ b : Real, has_density(p, X, f) && a <= b → prob(p, {(x : A) | IN(x, prob_carrier(p)) && a < X(x) && X(x) <= b}) == real_integral(real_interval([(a, b)]), f)"), t4638))
}

///|
/// HAS_DENSITY_INTEGRABLE
fn step_166() -> Unit raise {
  let t4641 = @meson.asm_meson_tac(@list.List([thm_store.get("HAS_DENSITY_INTEGRAL_ONE")]))
  let t4640 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t4639 = @simp.rewrite_tac(@list.List([@realanalysis.thm("real_integrable_on")]))
  let t4642 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4639), t4640), t4641)
  thm_store.set("HAS_DENSITY_INTEGRABLE", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ f : (Real) -> Real, has_density(p, X, f) → real_integrable_on(f, UNIV)"), t4642))
}

///|
/// LOTUS_BOUNDED_CONTINUOUS
fn step_167() -> Unit raise {
  let t4653 = @meson.meson_tac(@list.List([]))
  let t4652 = @simp.asm_rewrite_tac(@list.List([]))
  let t4647 = @term_syntax.parse_term("(M : Real)")
  let t4648 = @list.List([@term_syntax.parse_term("(g : (Real) -> Real)"), t4647])
  let t4651 = @tactics.first_x_assum(fn(x4650 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x4644 : @kernel.Thm) => @tactics.mp_tac(x4644))(((x4649 : @kernel.Thm) => @bool.specl(t4648, x4649))(x4650))
  })
  let t4643 = @tactics.repeat_tac(@tactics.strip_tac)
  let t4654 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("has_density")])), t4643), t4651), t4652), t4653)
  thm_store.set("LOTUS_BOUNDED_CONTINUOUS", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ f : (Real) -> Real, ∀ g : (Real) -> Real, ∀ M : Real, has_density(p, X, f) && (∀ u : Real, abs(g(u)) <= M) && real_continuous_on(g, UNIV) && random_variable(p, (x : A) => g(X(x))) → integrable(p, (x : A) => g(X(x))) && expectation(p, (x : A) => g(X(x))) == real_integral(UNIV, (u : Real) => g(u) * f(u))"), t4654))
}

///|
/// LOTUS_NONNEG_CONTINUOUS
fn step_168() -> Unit raise {
  let t4815 = @simp.asm_rewrite_tac(@list.List([]))
  let t4813 = @tactics.then_tac(@tactics.strip_tac, @simp.asm_rewrite_tac(@list.List([])))
  let t4805 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@realarith.thm("REAL_NOT_LT"))]))
  let t4806 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.thm("real_min")])), t4805), @calc_rat.asm_real_arith_tac), @calc_rat.asm_real_arith_tac])
  let t4807 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("min((g : (Real) -> Real)((X : (A) -> Real)((x : A))), real_of_num((m : Num))) == g(X(x))"), (x4802 : @kernel.Thm) => @tactics.subst1_tac(x4802)), t4806)
  let t4801 = @simp.asm_rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")]))
  let t4800 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((N : Num))"))
  let t4808 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS")), t4800), t4801), t4807])
  let t4799 = @tactics.subgoal_then(@term_syntax.parse_term("(g : (Real) -> Real)((X : (A) -> Real)((x : A))) <= real_of_num((m : Num))"), (x4796 : @kernel.Thm) => @tactics.assume_tac(x4796))
  let t4795 = @tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)"))
  let t4794 = @tactics.exists_tac(@term_syntax.parse_term("(N : Num)"))
  let t4791 = @term_syntax.parse_term("(N : Num)")
  let t4793 = @tactics.disch_then((x4792 : @kernel.Thm) => @tactics.x_choose_tac(t4791, x4792))
  let t4790 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(g : (Real) -> Real)((X : (A) -> Real)((x : A)))"), @real.thm("REAL_ARCH_SIMPLE")))
  let t4789 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t4788 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_SEQUENTIALLY")]))
  let t4809 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t4788), t4789), @tactics.disch_tac), t4790), t4793), t4794), t4795), @tactics.disch_tac), t4799), t4808)
  let t4786 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_MIN_LE")])), @tactics.disj1_tac), @calc_rat.real_arith_tac)
  let t4785 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_POS")]))
  let t4787 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_LE_MIN")])), t4785), t4786])
  let t4784 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && x <= (y : Real) → abs(x) <= y")))
  let t4810 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4784), @tactics.conj_tac), t4787)
  let t4811 = @simp.asm_rewrite_tac(@list.List([]))
  let t4780 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_MIN_LE")])), @tactics.disj2_tac), @calc_rat.real_arith_tac)
  let t4779 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_POS")]))
  let t4781 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_LE_MIN")])), t4779), t4780])
  let t4778 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && x <= (n : Real) → abs(x) <= n")))
  let t4782 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t4778), @tactics.conj_tac), t4781)
  let t4777 = @simp.asm_rewrite_tac(@list.List([]))
  let t4776 = @tactics.match_mp_tac(@expectation.thm("RANDOM_VARIABLE_COMP_CONTINUOUS"))
  let t4775 = @simp.asm_rewrite_tac(@list.List([@random_variables.thm("RANDOM_VARIABLE_CONST")]))
  let t4783 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("RANDOM_VARIABLE_MIN")), t4775), t4776), t4777), t4782])
  let t4774 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((n : Num))"))
  let t4812 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@expectation.thm("INTEGRABLE_BOUNDED"))), t4774), @tactics.beta_tac), @tactics.conj_tac), t4783), t4811, t4810, t4809])
  let t4814 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t4812), t4813])
  let t4771 = @term_syntax.parse_term("(x : A) => (g : (Real) -> Real)((X : (A) -> Real)(x))")
  let t4772 = @term_syntax.parse_term("(x : A) => (g : (Real) -> Real)((X : (A) -> Real)(x))")
  let t4773 = @term_syntax.parse_term("(n : Num) => (x : A) => min((g : (Real) -> Real)((X : (A) -> Real)(x)), real_of_num(n))")
  let t4816 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t4773, t4772, t4771]), @expectation.thm("DOMINATED_CONVERGENCE"))), @tactics.beta_tac), @tactics.ants_tac), t4814), t4815])
  let t4770 = @simp.rewrite_tac(@list.List([@metric.thm("TRIVIAL_LIMIT_SEQUENTIALLY")]))
  let t4769 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => expectation((p : Prob_space[A]), (x : A) => min((g : (Real) -> Real)((X : (A) -> Real)(x)), real_of_num(n)))"))
  let t4768 = @tactics.match_mp_tac(@bool.ispec(@term_syntax.parse_term("sequentially"), @realanalysis.thm("REALLIM_UNIQUE")))
  let t4767 = @list.List([@simp.asm_rewrite_tac(@list.List([])), @tactics.all_tac])
  let t4766 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("∀ n : Num, expectation((p : Prob_space[A]), (x : A) => min((g : (Real) -> Real)((X : (A) -> Real)(x)), real_of_num(n))) == real_integral(UNIV, (u : Real) => min(g(u), real_of_num(n)) * (f : (Real) -> Real)(u))")))]))
  let t4756 = @simp.rewrite_tac(@list.List([@real.thm("REAL_MIN_LE")]))
  let t4757 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t4756), @tactics.disj1_tac), @calc_rat.real_arith_tac)
  let t4752 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_MIN_LE")])), @tactics.disj2_tac), @calc_rat.real_arith_tac)
  let t4751 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_POS")]))
  let t4753 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_LE_MIN")])), t4751), t4752])
  let t4750 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && x <= (n : Real) → abs(x) <= n")))
  let t4754 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t4750), @tactics.conj_tac), t4753)
  let t4749 = @simp.asm_rewrite_tac(@list.List([]))
  let t4748 = @tactics.match_mp_tac(@expectation.thm("RANDOM_VARIABLE_COMP_CONTINUOUS"))
  let t4747 = @simp.asm_rewrite_tac(@list.List([@random_variables.thm("RANDOM_VARIABLE_CONST")]))
  let t4755 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("RANDOM_VARIABLE_MIN")), t4747), t4748), t4749), t4754])
  let t4746 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((k : Num))"))
  let t4758 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("INTEGRABLE_BOUNDED")), t4746), @tactics.beta_tac), @tactics.conj_tac), t4755), t4757])
  let t4745 = @simp.asm_rewrite_tac(@list.List([]))
  let t4759 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("EXPECTATION_MONO")), @tactics.beta_tac), t4745), @tactics.conj_tac), t4758)
  let t4742 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_POS")]))
  let t4741 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LE_MIN")]))
  let t4743 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t4741), t4742)
  let t4737 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_MIN_LE")])), @tactics.disj2_tac), @calc_rat.real_arith_tac)
  let t4736 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_POS")]))
  let t4738 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_LE_MIN")])), t4736), t4737])
  let t4735 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && x <= (n : Real) → abs(x) <= n")))
  let t4739 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t4735), @tactics.conj_tac), t4738)
  let t4734 = @simp.asm_rewrite_tac(@list.List([]))
  let t4733 = @tactics.match_mp_tac(@expectation.thm("RANDOM_VARIABLE_COMP_CONTINUOUS"))
  let t4732 = @simp.asm_rewrite_tac(@list.List([@random_variables.thm("RANDOM_VARIABLE_CONST")]))
  let t4740 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("RANDOM_VARIABLE_MIN")), t4732), t4733), t4734), t4739])
  let t4731 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((k : Num))"))
  let t4744 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("INTEGRABLE_BOUNDED")), t4731), @tactics.beta_tac), @tactics.conj_tac), t4740), t4743])
  let t4760 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("EXPECTATION_POS")), @tactics.beta_tac), @tactics.conj_tac), t4744), t4759])
  let t4730 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && x <= (y : Real) → abs(x) <= y")))
  let t4729 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@kernel.assume_rule(@term_syntax.parse_term("∀ n : Num, expectation((p : Prob_space[A]), (x : A) => min((g : (Real) -> Real)((X : (A) -> Real)(x)), real_of_num(n))) == real_integral(UNIV, (u : Real) => min(g(u), real_of_num(n)) * (f : (Real) -> Real)(u))")))]))
  let t4728 = @tactics.exists_tac(@term_syntax.parse_term("expectation((p : Prob_space[A]), (x : A) => (g : (Real) -> Real)((X : (A) -> Real)(x)))"))
  let t4761 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.thm("real_bounded"), @sets.thm("FORALL_IN_GSPEC"), @sets.thm("IN_UNIV")])), t4728), @tactics.gen_tac), t4729), t4730), @tactics.conj_tac), t4760)
  let t4727 = @list.List([@tactics.refl_tac, @meson.asm_meson_tac(@list.List([@realax.thm("REAL_LE_ANTISYM"), @realarith.thm("REAL_NOT_LT"), @realax.thm("REAL_LE_TRANS"), @realax.thm("REAL_OF_NUM_LE")]))])
  let t4726 = @simp.rewrite_tac(@list.List([@realax.thm("real_min")]))
  let t4725 = @tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)"))
  let t4724 = @tactics.exists_tac(@term_syntax.parse_term("(N : Num)"))
  let t4721 = @term_syntax.parse_term("(N : Num)")
  let t4723 = @tactics.disch_then((x4722 : @kernel.Thm) => @tactics.x_choose_tac(t4721, x4722))
  let t4720 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(g : (Real) -> Real)((u : Real))"), @real.thm("REAL_ARCH_SIMPLE")))
  let t4719 = @simp.rewrite_tac(@list.List([@metric.thm("EVENTUALLY_SEQUENTIALLY")]))
  let t4718 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_EVENTUALLY"))
  let t4717 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNIV")]))
  let t4762 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(u : Real)")), t4717), t4718), t4719), t4720), t4723), t4724), t4725), @tactics.disch_tac), @tactics.ap_thm_tac), @tactics.ap_term_tac), t4726), @class.cond_cases_tac), t4727)
  let t4716 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")]))
  let t4715 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= (b : Real) → min((x : Real), a) <= min(x, b)")))
  let t4714 = @simp.asm_simp_tac(@list.List([@sets.thm("IN_UNIV")]))
  let t4713 = @tactics.match_mp_tac(@real.thm("REAL_LE_RMUL"))
  let t4763 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4713), t4714), t4715), t4716), @int.arith_tac)
  let t4709 = @simp.asm_simp_tac(@list.List([@sets.thm("IN_UNIV"), @realax.thm("REAL_LE_MUL"), @realarith.thm("REAL_POS")]))
  let t4710 = @tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("NONNEGATIVE_ABSOLUTELY_REAL_INTEGRABLE")), t4709)
  let t4707 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_MIN_LE")])), @tactics.disj2_tac), @calc_rat.real_arith_tac)
  let t4706 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_POS")]))
  let t4708 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_LE_MIN")])), t4706), t4707])
  let t4705 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && x <= (n : Real) → abs(x) <= n")))
  let t4704 = @tactics.disch_then(@tactics.choose_then((x4701 : @kernel.Thm) => @tactics.subst1_tac(x4701)))
  let t4700 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((k : Num))"))
  let t4711 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.thm("real_bounded"), @sets.thm("IN_IMAGE"), @sets.thm("IN_UNIV")])), t4700), @tactics.gen_tac), t4704), t4705), @tactics.conj_tac), t4708)
  let t4699 = @simp.asm_rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_CONST")]))
  let t4698 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_MIN"))
  let t4697 = @simp.rewrite_tac(@list.List([@metric.thm("REAL_CLOSED_UNIV")]))
  let t4712 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("CONTINUOUS_IMP_REAL_MEASURABLE_ON_CLOSED_SUBSET")), t4697), t4698), t4699), t4711, t4710])
  let t4696 = @tactics.repeat_tac(@tactics.conj_tac)
  let t4695 = @tactics.match_mp_tac(@realanalysis.thm("ABSOLUTELY_REAL_INTEGRABLE_BOUNDED_MEASURABLE_PRODUCT"))
  let t4764 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@realanalysis.thm("ABSOLUTELY_REAL_INTEGRABLE_IMP_INTEGRABLE"))), t4695), t4696), t4712), t4763, t4762, t4761])
  let t4765 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t4764), @tactics.all_tac])
  let t4692 = @term_syntax.parse_term("(UNIV : (Real) -> Bool)")
  let t4693 = @term_syntax.parse_term("(u : Real) => (g : (Real) -> Real)(u) * (f : (Real) -> Real)(u)")
  let t4694 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(n : Num) => (u : Real) => min((g : (Real) -> Real)(u), real_of_num(n)) * (f : (Real) -> Real)(u)"), t4693, t4692]), @realanalysis.thm("REAL_MONOTONE_CONVERGENCE_INCREASING")))
  let t4689 = @tactics.then_tac(@tactics.strip_tac, @simp.asm_rewrite_tac(@list.List([])))
  let t4685 = @simp.asm_rewrite_tac(@list.List([]))
  let t4684 = @tactics.match_mp_tac(@expectation.thm("RANDOM_VARIABLE_COMP_CONTINUOUS"))
  let t4683 = @simp.asm_rewrite_tac(@list.List([@random_variables.thm("RANDOM_VARIABLE_CONST")]))
  let t4686 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("RANDOM_VARIABLE_MIN")), t4683), t4684), t4685)
  let t4682 = @simp.asm_rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_CONST")]))
  let t4687 = @tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_MIN")), t4682)
  let t4680 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_MIN_LE")])), @tactics.disj2_tac), @calc_rat.real_arith_tac)
  let t4679 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_POS")]))
  let t4681 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_LE_MIN")])), t4679), t4680])
  let t4688 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && x <= (n : Real) → abs(x) <= n")))), @tactics.conj_tac), t4681), t4687, t4686])
  let t4678 = @tactics.repeat_tac(@tactics.conj_tac)
  let t4690 = @list.List([@tactics.thenl(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t4678), t4688), t4689])
  let t4674 = @term_syntax.parse_term("real_of_num((n : Num))")
  let t4675 = @term_syntax.parse_term("(u : Real) => min((g : (Real) -> Real)(u), real_of_num((n : Num)))")
  let t4676 = @term_syntax.parse_term("(f : (Real) -> Real)")
  let t4677 = @term_syntax.parse_term("(X : (A) -> Real)")
  let t4691 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t4677, t4676, t4675, t4674]), thm_store.get("LOTUS_BOUNDED_CONTINUOUS")))), @tactics.beta_tac), @tactics.ants_tac), t4690), @tactics.all_tac])
  let t4673 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, expectation((p : Prob_space[A]), (x : A) => min((g : (Real) -> Real)((X : (A) -> Real)(x)), real_of_num(n))) == real_integral(UNIV, (u : Real) => min(g(u), real_of_num(n)) * (f : (Real) -> Real)(u))"), (x4670 : @kernel.Thm) => @tactics.assume_tac(x4670))
  let t4669 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("HAS_DENSITY_INTEGRABLE")])), @tactics.all_tac])
  let t4668 = @tactics.subgoal_then(@term_syntax.parse_term("real_integrable_on((f : (Real) -> Real), UNIV)"), (x4665 : @kernel.Thm) => @tactics.assume_tac(x4665))
  let t4664 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("HAS_DENSITY_NONNEG")])), @tactics.all_tac])
  let t4663 = @tactics.subgoal_then(@term_syntax.parse_term("∀ u : Real, real_of_num(0) <= (f : (Real) -> Real)(u)"), (x4660 : @kernel.Thm) => @tactics.assume_tac(x4660))
  let t4659 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("HAS_DENSITY_RV")])), @tactics.all_tac])
  let t4658 = @tactics.subgoal_then(@term_syntax.parse_term("random_variable((p : Prob_space[A]), (X : (A) -> Real))"), (x4655 : @kernel.Thm) => @tactics.assume_tac(x4655))
  let t4817 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t4658), t4659), t4663), t4664), t4668), t4669), t4673), t4691), t4694), @tactics.beta_tac), @tactics.ants_tac), t4765), t4766), @tactics.strip_tac), @tactics.conj_tac), t4767), t4768), t4769), t4770), @tactics.conj_tac), t4816)
  thm_store.set("LOTUS_NONNEG_CONTINUOUS", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ f : (Real) -> Real, ∀ g : (Real) -> Real, has_density(p, X, f) && real_continuous_on(g, UNIV) && (∀ u : Real, real_of_num(0) <= g(u)) && integrable(p, (x : A) => g(X(x))) → real_integrable_on((u : Real) => g(u) * f(u), UNIV) && expectation(p, (x : A) => g(X(x))) == real_integral(UNIV, (u : Real) => g(u) * f(u))"), t4817))
}

///|
/// LOTUS_CONTINUOUS
fn step_169() -> Unit raise {
  let t4875 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_SUB_RDISTRIB"))]))
  let t4876 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.ap_term_tac, @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))), @tactics.gen_tac), t4875), @tactics.ap_thm_tac), @tactics.ap_term_tac), @calc_rat.real_arith_tac)
  let t4874 = @simp.asm_rewrite_tac(@list.List([]))
  let t4873 = @tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRAL_SUB"))
  let t4877 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@equal.sym_conv), t4873), t4874), t4876])
  let t4872 = @tactics.subgoal_then(@term_syntax.parse_term("real_integral(UNIV, (u : Real) => max((g : (Real) -> Real)(u), real_of_num(0)) * (f : (Real) -> Real)(u)) - real_integral(UNIV, (u : Real) => max(-g(u), real_of_num(0)) * f(u)) == real_integral(UNIV, (u : Real) => max(g(u), real_of_num(0)) * f(u) - max(-g(u), real_of_num(0)) * f(u))"), (x4869 : @kernel.Thm) => @tactics.subst1_tac(x4869))
  let t4878 = @tactics.thenl(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t4872), t4877)
  let t4868 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t4867 = @tactics.disch_then(fn(x4866 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x4863 : @kernel.Thm) => @tactics.subst1_tac(x4863))(@equal.gsym(x4866))
  })
  let t4862 = @simp.asm_rewrite_tac(@list.List([]))
  let t4860 = @term_syntax.parse_term("(x : A) => max(-(g : (Real) -> Real)((X : (A) -> Real)(x)), real_of_num(0))")
  let t4861 = @term_syntax.parse_term("(x : A) => max((g : (Real) -> Real)((X : (A) -> Real)(x)), real_of_num(0))")
  let t4879 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t4861, t4860]), @expectation.thm("EXPECTATION_SUB"))), @tactics.beta_tac), t4862), t4867), @tactics.ap_term_tac), t4868), @tactics.gen_tac), @calc_rat.real_arith_tac), t4878])
  let t4880 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("expectation((p : Prob_space[A]), (x : A) => (g : (Real) -> Real)((X : (A) -> Real)(x))) == expectation(p, (x : A) => max(g(X(x)), real_of_num(0))) - expectation(p, (x : A) => max(-g(X(x)), real_of_num(0)))"), (x4857 : @kernel.Thm) => @tactics.subst1_tac(x4857)), t4879)
  let t4854 = @simp.asm_rewrite_tac(@list.List([]))
  let t4855 = @tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRABLE_SUB")), t4854)
  let t4853 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_SUB_RDISTRIB"))]))
  let t4856 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @tactics.gen_tac), t4853), @tactics.ap_thm_tac), @tactics.ap_term_tac), @calc_rat.real_arith_tac), t4855])
  let t4881 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("((u : Real) => (g : (Real) -> Real)(u) * (f : (Real) -> Real)(u)) == ((u : Real) => max(g(u), real_of_num(0)) * f(u) - max(-g(u), real_of_num(0)) * f(u))"), (x4850 : @kernel.Thm) => @tactics.subst1_tac(x4850)), t4856), t4880])
  let t4847 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@real.thm("REAL_LE_MAX")]))), @tactics.disj2_tac), @calc_rat.real_arith_tac)
  let t4846 = @simp.asm_rewrite_tac(@list.List([]))
  let t4845 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_NEG"))
  let t4844 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_CONST")]))
  let t4848 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_MAX")), t4844), t4845), t4846), t4847])
  let t4849 = @list.List([@tactics.thenl(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @tactics.conj_tac), t4848), @tactics.all_tac])
  let t4840 = @term_syntax.parse_term("(u : Real) => max(-(g : (Real) -> Real)(u), real_of_num(0))")
  let t4841 = @term_syntax.parse_term("(f : (Real) -> Real)")
  let t4842 = @term_syntax.parse_term("(X : (A) -> Real)")
  let t4843 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t4842, t4841, t4840]), thm_store.get("LOTUS_NONNEG_CONTINUOUS")))
  let t4837 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@real.thm("REAL_LE_MAX")]))), @tactics.disj2_tac), @calc_rat.real_arith_tac)
  let t4836 = @simp.asm_rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_CONST")]))
  let t4838 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_MAX")), t4836), t4837])
  let t4839 = @list.List([@tactics.thenl(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @tactics.conj_tac), t4838), @tactics.all_tac])
  let t4832 = @term_syntax.parse_term("(u : Real) => max((g : (Real) -> Real)(u), real_of_num(0))")
  let t4833 = @term_syntax.parse_term("(f : (Real) -> Real)")
  let t4834 = @term_syntax.parse_term("(X : (A) -> Real)")
  let t4835 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t4834, t4833, t4832]), thm_store.get("LOTUS_NONNEG_CONTINUOUS")))
  let t4830 = @simp.asm_rewrite_tac(@list.List([]))
  let t4829 = @tactics.match_mp_tac(@expectation.thm("INTEGRABLE_NEG"))
  let t4828 = @simp.asm_rewrite_tac(@list.List([@expectation.thm("INTEGRABLE_CONST")]))
  let t4831 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("INTEGRABLE_MAX")), t4828), t4829), t4830), @tactics.all_tac])
  let t4827 = @tactics.subgoal_then(@term_syntax.parse_term("integrable((p : Prob_space[A]), (x : A) => max(-(g : (Real) -> Real)((X : (A) -> Real)(x)), real_of_num(0)))"), (x4824 : @kernel.Thm) => @tactics.assume_tac(x4824))
  let t4822 = @simp.asm_rewrite_tac(@list.List([@expectation.thm("INTEGRABLE_CONST")]))
  let t4823 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("INTEGRABLE_MAX")), t4822), @tactics.all_tac])
  let t4821 = @tactics.subgoal_then(@term_syntax.parse_term("integrable((p : Prob_space[A]), (x : A) => max((g : (Real) -> Real)((X : (A) -> Real)(x)), real_of_num(0)))"), (x4818 : @kernel.Thm) => @tactics.assume_tac(x4818))
  let t4882 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t4821), t4823), t4827), t4831), t4835), @tactics.beta_tac), @tactics.ants_tac), t4839), @tactics.strip_tac), t4843), @tactics.beta_tac), @tactics.ants_tac), t4849), @tactics.strip_tac), @tactics.conj_tac), t4881)
  thm_store.set("LOTUS_CONTINUOUS", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ f : (Real) -> Real, ∀ g : (Real) -> Real, has_density(p, X, f) && real_continuous_on(g, UNIV) && integrable(p, (x : A) => g(X(x))) → real_integrable_on((u : Real) => g(u) * f(u), UNIV) && expectation(p, (x : A) => g(X(x))) == real_integral(UNIV, (u : Real) => g(u) * f(u))"), t4882))
}

///|
/// LOTUS_COS
fn step_170() -> Unit raise {
  let t4927 = @simp.simp_tac(@list.List([]))
  let t4925 = @simp.asm_rewrite_tac(@list.List([]))
  let t4924 = @tactics.match_mp_tac(@expectation.thm("RANDOM_VARIABLE_CMUL"))
  let t4926 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("RANDOM_VARIABLE_COS")), t4924), t4925)
  let t4922 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_COS")]))
  let t4921 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_ID")]))
  let t4923 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_LMUL")), t4921), t4922])
  let t4920 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_COMPOSE"))
  let t4928 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x4917 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s4918 = @equal.land_conv(x4917)
    fn(x4919 : @kernel.Term) -> @kernel.Thm raise {
      s4918(x4919)
    }
  }, @list.List([@equal.gsym(@trivia.thm("o_DEF"))])), t4920), @tactics.conj_tac), t4923), t4926])), t4927])
  let t4916 = @simp.rewrite_tac(@list.List([@transcendentals.thm("COS_BOUND")]))
  let t4911 = @term_syntax.parse_term("real_of_num(1)")
  let t4912 = @list.List([@term_syntax.parse_term("(u : Real) => cos((t : Real) * u)"), t4911])
  let t4915 = @tactics.first_x_assum(fn(x4914 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x4908 : @kernel.Thm) => @tactics.mp_tac(x4908))(((x4913 : @kernel.Thm) => @bool.specl(t4912, x4913))(x4914))
  })
  let t4906 = @simp.rewrite_rule(@list.List([thm_store.get("has_density")]))
  let t4929 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(fn(x4907 : @kernel.Thm) -> (@tactics.Tactic) raise {
    @tactics.strip_assume_tac(t4906(x4907))
  }), t4915), t4916), @tactics.ants_tac), t4928)
  let t4904 = @simp.simp_tac(@list.List([]))
  let t4902 = @simp.asm_rewrite_tac(@list.List([]))
  let t4901 = @tactics.match_mp_tac(@expectation.thm("RANDOM_VARIABLE_CMUL"))
  let t4903 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("RANDOM_VARIABLE_COS")), t4901), t4902)
  let t4899 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_COS")]))
  let t4898 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_ID")]))
  let t4900 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_LMUL")), t4898), t4899])
  let t4897 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_COMPOSE"))
  let t4905 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x4894 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s4895 = @equal.land_conv(x4894)
    fn(x4896 : @kernel.Term) -> @kernel.Thm raise {
      s4895(x4896)
    }
  }, @list.List([@equal.gsym(@trivia.thm("o_DEF"))])), t4897), @tactics.conj_tac), t4900), t4903])), t4904])
  let t4893 = @simp.rewrite_tac(@list.List([@transcendentals.thm("COS_BOUND")]))
  let t4888 = @term_syntax.parse_term("real_of_num(1)")
  let t4889 = @list.List([@term_syntax.parse_term("(u : Real) => cos((t : Real) * u)"), t4888])
  let t4892 = @tactics.first_x_assum(fn(x4891 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x4885 : @kernel.Thm) => @tactics.mp_tac(x4885))(((x4890 : @kernel.Thm) => @bool.specl(t4889, x4890))(x4891))
  })
  let t4883 = @simp.rewrite_rule(@list.List([thm_store.get("has_density")]))
  let t4930 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(fn(x4884 : @kernel.Thm) -> (@tactics.Tactic) raise {
    @tactics.strip_assume_tac(t4883(x4884))
  }), t4892), t4893), @tactics.ants_tac), t4905), t4929])
  let t4931 = @tactics.thenl(@tactics.repeat_tac(@tactics.strip_tac), t4930)
  thm_store.set("LOTUS_COS", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ f : (Real) -> Real, ∀ t : Real, has_density(p, X, f) → integrable(p, (x : A) => cos(t * X(x))) && expectation(p, (x : A) => cos(t * X(x))) == real_integral(UNIV, (u : Real) => cos(t * u) * f(u))"), t4931))
}

///|
/// LOTUS_SIN
fn step_171() -> Unit raise {
  let t4976 = @simp.simp_tac(@list.List([]))
  let t4974 = @simp.asm_rewrite_tac(@list.List([]))
  let t4973 = @tactics.match_mp_tac(@expectation.thm("RANDOM_VARIABLE_CMUL"))
  let t4975 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("RANDOM_VARIABLE_SIN")), t4973), t4974)
  let t4971 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_SIN")]))
  let t4970 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_ID")]))
  let t4972 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_LMUL")), t4970), t4971])
  let t4969 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_COMPOSE"))
  let t4977 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x4966 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s4967 = @equal.land_conv(x4966)
    fn(x4968 : @kernel.Term) -> @kernel.Thm raise {
      s4967(x4968)
    }
  }, @list.List([@equal.gsym(@trivia.thm("o_DEF"))])), t4969), @tactics.conj_tac), t4972), t4975])), t4976])
  let t4965 = @simp.rewrite_tac(@list.List([@transcendentals.thm("SIN_BOUND")]))
  let t4960 = @term_syntax.parse_term("real_of_num(1)")
  let t4961 = @list.List([@term_syntax.parse_term("(u : Real) => sin((t : Real) * u)"), t4960])
  let t4964 = @tactics.first_x_assum(fn(x4963 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x4957 : @kernel.Thm) => @tactics.mp_tac(x4957))(((x4962 : @kernel.Thm) => @bool.specl(t4961, x4962))(x4963))
  })
  let t4955 = @simp.rewrite_rule(@list.List([thm_store.get("has_density")]))
  let t4978 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(fn(x4956 : @kernel.Thm) -> (@tactics.Tactic) raise {
    @tactics.strip_assume_tac(t4955(x4956))
  }), t4964), t4965), @tactics.ants_tac), t4977)
  let t4953 = @simp.simp_tac(@list.List([]))
  let t4951 = @simp.asm_rewrite_tac(@list.List([]))
  let t4950 = @tactics.match_mp_tac(@expectation.thm("RANDOM_VARIABLE_CMUL"))
  let t4952 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("RANDOM_VARIABLE_SIN")), t4950), t4951)
  let t4948 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_SIN")]))
  let t4947 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_ID")]))
  let t4949 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_LMUL")), t4947), t4948])
  let t4946 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_COMPOSE"))
  let t4954 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x4943 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s4944 = @equal.land_conv(x4943)
    fn(x4945 : @kernel.Term) -> @kernel.Thm raise {
      s4944(x4945)
    }
  }, @list.List([@equal.gsym(@trivia.thm("o_DEF"))])), t4946), @tactics.conj_tac), t4949), t4952])), t4953])
  let t4942 = @simp.rewrite_tac(@list.List([@transcendentals.thm("SIN_BOUND")]))
  let t4937 = @term_syntax.parse_term("real_of_num(1)")
  let t4938 = @list.List([@term_syntax.parse_term("(u : Real) => sin((t : Real) * u)"), t4937])
  let t4941 = @tactics.first_x_assum(fn(x4940 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x4934 : @kernel.Thm) => @tactics.mp_tac(x4934))(((x4939 : @kernel.Thm) => @bool.specl(t4938, x4939))(x4940))
  })
  let t4932 = @simp.rewrite_rule(@list.List([thm_store.get("has_density")]))
  let t4979 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(fn(x4933 : @kernel.Thm) -> (@tactics.Tactic) raise {
    @tactics.strip_assume_tac(t4932(x4933))
  }), t4941), t4942), @tactics.ants_tac), t4954), t4978])
  let t4980 = @tactics.thenl(@tactics.repeat_tac(@tactics.strip_tac), t4979)
  thm_store.set("LOTUS_SIN", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ f : (Real) -> Real, ∀ t : Real, has_density(p, X, f) → integrable(p, (x : A) => sin(t * X(x))) && expectation(p, (x : A) => sin(t * X(x))) == real_integral(UNIV, (u : Real) => sin(t * u) * f(u))"), t4980))
}

///|
/// normal_distributed
fn step_172() -> Unit raise {
  thm_store.set("normal_distributed", @pair.new_definition(@term_syntax.parse_term("(normal_distributed : (Prob_space[A], (A) -> Real, Real, Real) -> Bool)((p : Prob_space[A]), (X : (A) -> Real), (mu : Real), (sigma : Real)) == (has_density(p, X, normal_density(mu, sigma)) && real_of_num(0) < sigma)")))
}

///|
/// uniform_distributed
fn step_173() -> Unit raise {
  thm_store.set("uniform_distributed", @pair.new_definition(@term_syntax.parse_term("(uniform_distributed : (Prob_space[A], (A) -> Real, Real, Real) -> Bool)((p : Prob_space[A]), (X : (A) -> Real), (a : Real), (b : Real)) == (has_density(p, X, uniform_density(a, b)) && a < b)")))
}

///|
/// exponential_distributed
fn step_174() -> Unit raise {
  thm_store.set("exponential_distributed", @pair.new_definition(@term_syntax.parse_term("(exponential_distributed : (Prob_space[A], (A) -> Real, Real) -> Bool)((p : Prob_space[A]), (X : (A) -> Real), (l : Real)) == (has_density(p, X, exponential_density(l)) && real_of_num(0) < l)")))
}

///|
/// CHAR_FN_RE_NORMAL_DIST
fn step_175() -> Unit raise {
  let t4991 = @simp.asm_simp_tac(@list.List([thm_store.get("NORMAL_CHAR_FN_RE")]))
  let t4992 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @tactics.gen_tac), @calc_rat.real_arith_tac), t4991])
  let t4990 = @tactics.subgoal_then(@term_syntax.parse_term("((u : Real) => cos((t : Real) * u) * normal_density((mu : Real), (sigma : Real), u)) == ((u : Real) => normal_density(mu, sigma, u) * cos(t * u))"), (x4987 : @kernel.Thm) => @tactics.subst1_tac(x4987))
  let t4986 = @tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRAL_UNIQUE"))
  let t4985 = @tactics.first_assum(fn(x4983 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x4983
    @simp.rewrite_tac(@list.List([@drule.match_mp(thm_store.get("LOTUS_COS"))(th)]))
  })
  let t4982 = @simp.rewrite_tac(@list.List([@expectation.thm("char_fn_re")]))
  let t4981 = @simp.rewrite_tac(@list.List([thm_store.get("normal_distributed")]))
  let t4993 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t4981), @tactics.strip_tac), t4982), t4985), t4986), t4990), t4992)
  thm_store.set("CHAR_FN_RE_NORMAL_DIST", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ mu : Real, ∀ sigma : Real, ∀ t : Real, normal_distributed(p, X, mu, sigma) → char_fn_re(p, X, t) == exp(-(pow(sigma, 2) * (pow(t, 2) / real_of_num(2)))) * cos(mu * t)"), t4993))
}

///|
/// CHAR_FN_IM_NORMAL_DIST
fn step_176() -> Unit raise {
  let t5004 = @simp.asm_simp_tac(@list.List([thm_store.get("NORMAL_CHAR_FN_IM")]))
  let t5005 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @tactics.gen_tac), @calc_rat.real_arith_tac), t5004])
  let t5003 = @tactics.subgoal_then(@term_syntax.parse_term("((u : Real) => sin((t : Real) * u) * normal_density((mu : Real), (sigma : Real), u)) == ((u : Real) => normal_density(mu, sigma, u) * sin(t * u))"), (x5000 : @kernel.Thm) => @tactics.subst1_tac(x5000))
  let t4999 = @tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRAL_UNIQUE"))
  let t4998 = @tactics.first_assum(fn(x4996 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x4996
    @simp.rewrite_tac(@list.List([@drule.match_mp(thm_store.get("LOTUS_SIN"))(th)]))
  })
  let t4995 = @simp.rewrite_tac(@list.List([@expectation.thm("char_fn_im")]))
  let t4994 = @simp.rewrite_tac(@list.List([thm_store.get("normal_distributed")]))
  let t5006 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t4994), @tactics.strip_tac), t4995), t4998), t4999), t5003), t5005)
  thm_store.set("CHAR_FN_IM_NORMAL_DIST", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ mu : Real, ∀ sigma : Real, ∀ t : Real, normal_distributed(p, X, mu, sigma) → char_fn_im(p, X, t) == exp(-(pow(sigma, 2) * (pow(t, 2) / real_of_num(2)))) * sin(mu * t)"), t5006))
}

///|
/// CHAR_FN_RE_UNIFORM_DIST
fn step_177() -> Unit raise {
  let t5017 = @simp.asm_simp_tac(@list.List([thm_store.get("UNIFORM_CHAR_FN_RE")]))
  let t5018 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @tactics.gen_tac), @calc_rat.real_arith_tac), t5017])
  let t5016 = @tactics.subgoal_then(@term_syntax.parse_term("((u : Real) => cos((t : Real) * u) * uniform_density((a : Real), (b : Real), u)) == ((u : Real) => uniform_density(a, b, u) * cos(t * u))"), (x5013 : @kernel.Thm) => @tactics.subst1_tac(x5013))
  let t5012 = @tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRAL_UNIQUE"))
  let t5011 = @tactics.first_assum(fn(x5009 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x5009
    @simp.rewrite_tac(@list.List([@drule.match_mp(thm_store.get("LOTUS_COS"))(th)]))
  })
  let t5008 = @simp.rewrite_tac(@list.List([@expectation.thm("char_fn_re")]))
  let t5007 = @simp.rewrite_tac(@list.List([thm_store.get("uniform_distributed")]))
  let t5019 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5007), @tactics.strip_tac), t5008), t5011), t5012), t5016), t5018)
  thm_store.set("CHAR_FN_RE_UNIFORM_DIST", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ a : Real, ∀ b : Real, ∀ t : Real, uniform_distributed(p, X, a, b) && !(t == real_of_num(0)) → char_fn_re(p, X, t) == (sin(t * b) - sin(t * a)) / (t * (b - a))"), t5019))
}

///|
/// CHAR_FN_IM_UNIFORM_DIST
fn step_178() -> Unit raise {
  let t5030 = @simp.asm_simp_tac(@list.List([thm_store.get("UNIFORM_CHAR_FN_IM")]))
  let t5031 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @tactics.gen_tac), @calc_rat.real_arith_tac), t5030])
  let t5029 = @tactics.subgoal_then(@term_syntax.parse_term("((u : Real) => sin((t : Real) * u) * uniform_density((a : Real), (b : Real), u)) == ((u : Real) => uniform_density(a, b, u) * sin(t * u))"), (x5026 : @kernel.Thm) => @tactics.subst1_tac(x5026))
  let t5025 = @tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRAL_UNIQUE"))
  let t5024 = @tactics.first_assum(fn(x5022 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x5022
    @simp.rewrite_tac(@list.List([@drule.match_mp(thm_store.get("LOTUS_SIN"))(th)]))
  })
  let t5021 = @simp.rewrite_tac(@list.List([@expectation.thm("char_fn_im")]))
  let t5020 = @simp.rewrite_tac(@list.List([thm_store.get("uniform_distributed")]))
  let t5032 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5020), @tactics.strip_tac), t5021), t5024), t5025), t5029), t5031)
  thm_store.set("CHAR_FN_IM_UNIFORM_DIST", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ a : Real, ∀ b : Real, ∀ t : Real, uniform_distributed(p, X, a, b) && !(t == real_of_num(0)) → char_fn_im(p, X, t) == (cos(t * a) - cos(t * b)) / (t * (b - a))"), t5032))
}

///|
/// CHAR_FN_RE_EXPONENTIAL_DIST
fn step_179() -> Unit raise {
  let t5045 = @simp.asm_simp_tac(@list.List([thm_store.get("EXPONENTIAL_CHAR_FN_RE")]))
  let t5046 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@realanalysis.thm("HAS_REAL_INTEGRAL_RESTRICT_UNIV")])), t5045)
  let t5043 = @simp.asm_rewrite_tac(@list.List([]))
  let t5044 = @list.List([@calc_rat.real_arith_tac, @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("exponential_density")])), t5043), @calc_rat.real_arith_tac)])
  let t5047 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @sets.thm("IN_ELIM_THM")])), @tactics.gen_tac), @class.cond_cases_tac), t5044), t5046])
  let t5042 = @tactics.subgoal_then(@term_syntax.parse_term("((u : Real) => cos((t : Real) * u) * exponential_density((l : Real), u)) == ((x : Real) => if IN(x, {(x : Real) | real_of_num(0) <= x}) { exponential_density(l, x) * cos(t * x) } else { real_of_num(0) })"), (x5039 : @kernel.Thm) => @tactics.subst1_tac(x5039))
  let t5038 = @tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRAL_UNIQUE"))
  let t5037 = @tactics.first_assum(fn(x5035 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x5035
    @simp.rewrite_tac(@list.List([@drule.match_mp(thm_store.get("LOTUS_COS"))(th)]))
  })
  let t5034 = @simp.rewrite_tac(@list.List([@expectation.thm("char_fn_re")]))
  let t5033 = @simp.rewrite_tac(@list.List([thm_store.get("exponential_distributed")]))
  let t5048 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5033), @tactics.strip_tac), t5034), t5037), t5038), t5042), t5047)
  thm_store.set("CHAR_FN_RE_EXPONENTIAL_DIST", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ l : Real, ∀ t : Real, exponential_distributed(p, X, l) → char_fn_re(p, X, t) == pow(l, 2) / (pow(l, 2) + pow(t, 2))"), t5048))
}

///|
/// CHAR_FN_IM_EXPONENTIAL_DIST
fn step_180() -> Unit raise {
  let t5061 = @simp.asm_simp_tac(@list.List([thm_store.get("EXPONENTIAL_CHAR_FN_IM")]))
  let t5062 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@realanalysis.thm("HAS_REAL_INTEGRAL_RESTRICT_UNIV")])), t5061)
  let t5059 = @simp.asm_rewrite_tac(@list.List([]))
  let t5060 = @list.List([@calc_rat.real_arith_tac, @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("exponential_density")])), t5059), @calc_rat.real_arith_tac)])
  let t5063 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @sets.thm("IN_ELIM_THM")])), @tactics.gen_tac), @class.cond_cases_tac), t5060), t5062])
  let t5058 = @tactics.subgoal_then(@term_syntax.parse_term("((u : Real) => sin((t : Real) * u) * exponential_density((l : Real), u)) == ((x : Real) => if IN(x, {(x : Real) | real_of_num(0) <= x}) { exponential_density(l, x) * sin(t * x) } else { real_of_num(0) })"), (x5055 : @kernel.Thm) => @tactics.subst1_tac(x5055))
  let t5054 = @tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRAL_UNIQUE"))
  let t5053 = @tactics.first_assum(fn(x5051 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x5051
    @simp.rewrite_tac(@list.List([@drule.match_mp(thm_store.get("LOTUS_SIN"))(th)]))
  })
  let t5050 = @simp.rewrite_tac(@list.List([@expectation.thm("char_fn_im")]))
  let t5049 = @simp.rewrite_tac(@list.List([thm_store.get("exponential_distributed")]))
  let t5064 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5049), @tactics.strip_tac), t5050), t5053), t5054), t5058), t5063)
  thm_store.set("CHAR_FN_IM_EXPONENTIAL_DIST", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ l : Real, ∀ t : Real, exponential_distributed(p, X, l) → char_fn_im(p, X, t) == l * (t / (pow(l, 2) + pow(t, 2)))"), t5064))
}

///|
/// EXPECTATION_NORMAL_DIST
fn step_181() -> Unit raise {
  let t5073 = @simp.asm_rewrite_tac(@list.List([]))
  let t5071 = @term_syntax.parse_term("(sigma : Real)")
  let t5072 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(mu : Real)"), t5071]), thm_store.get("NORMAL_MEAN_INTEGRAL")))
  let t5070 = @simp.asm_rewrite_tac(@list.List([]))
  let t5074 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("ETA_AX")])), @tactics.strip_tac), t5070), t5072), t5073)
  let t5075 = @list.List([@simp.asm_rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_ID"), @class.thm("ETA_AX")])), t5074])
  let t5066 = @term_syntax.parse_term("(u : Real) => u")
  let t5067 = @term_syntax.parse_term("normal_density((mu : Real), (sigma : Real))")
  let t5068 = @term_syntax.parse_term("(X : (A) -> Real)")
  let t5069 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t5068, t5067, t5066]), thm_store.get("LOTUS_CONTINUOUS")))
  let t5065 = @simp.rewrite_tac(@list.List([thm_store.get("normal_distributed")]))
  let t5076 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5065), @tactics.strip_tac), t5069), @tactics.beta_tac), @tactics.ants_tac), t5075)
  thm_store.set("EXPECTATION_NORMAL_DIST", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ mu : Real, ∀ sigma : Real, normal_distributed(p, X, mu, sigma) && integrable(p, X) → expectation(p, X) == mu"), t5076))
}

///|
/// VARIANCE_NORMAL_DIST
fn step_182() -> Unit raise {
  let t5096 = @simp.asm_rewrite_tac(@list.List([]))
  let t5094 = @term_syntax.parse_term("(sigma : Real)")
  let t5095 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(mu : Real)"), t5094]), thm_store.get("NORMAL_VARIANCE_INTEGRAL")))
  let t5093 = @simp.asm_rewrite_tac(@list.List([]))
  let t5097 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("ETA_AX")])), @tactics.strip_tac), t5093), t5095), t5096)
  let t5092 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_ID"), @realanalysis.thm("REAL_CONTINUOUS_ON_CONST")]))
  let t5091 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_SUB"))
  let t5090 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_POW"))
  let t5098 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t5090), t5091), t5092), t5097])
  let t5087 = @term_syntax.parse_term("(u : Real) => pow(u - (mu : Real), 2)")
  let t5088 = @term_syntax.parse_term("normal_density((mu : Real), (sigma : Real))")
  let t5089 = @term_syntax.parse_term("(X : (A) -> Real)")
  let t5099 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t5089, t5088, t5087]), thm_store.get("LOTUS_CONTINUOUS"))), @tactics.beta_tac), @tactics.ants_tac), t5098)
  let t5086 = @simp.asm_rewrite_tac(@list.List([thm_store.get("normal_distributed")]))
  let t5083 = @term_syntax.parse_term("(sigma : Real)")
  let t5084 = @term_syntax.parse_term("(mu : Real)")
  let t5085 = @term_syntax.parse_term("(X : (A) -> Real)")
  let t5100 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t5085, t5084, t5083]), thm_store.get("EXPECTATION_NORMAL_DIST"))), t5086), t5099])
  let t5082 = @tactics.subgoal_then(@term_syntax.parse_term("expectation((p : Prob_space[A]), (X : (A) -> Real)) == (mu : Real)"), (x5079 : @kernel.Thm) => @tactics.subst1_tac(x5079))
  let t5078 = @simp.rewrite_tac(@list.List([@expectation.thm("variance")]))
  let t5077 = @simp.rewrite_tac(@list.List([thm_store.get("normal_distributed")]))
  let t5101 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5077), @tactics.strip_tac), t5078), t5082), t5100)
  thm_store.set("VARIANCE_NORMAL_DIST", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ mu : Real, ∀ sigma : Real, normal_distributed(p, X, mu, sigma) && integrable(p, X) && integrable(p, (x : A) => pow(X(x) - mu, 2)) → variance(p, X) == pow(sigma, 2)"), t5101))
}

///|
/// EXPECTATION_UNIFORM_DIST
fn step_183() -> Unit raise {
  let t5110 = @simp.asm_rewrite_tac(@list.List([]))
  let t5108 = @term_syntax.parse_term("(b : Real)")
  let t5109 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(a : Real)"), t5108]), thm_store.get("UNIFORM_MEAN_INTEGRAL")))
  let t5107 = @simp.asm_rewrite_tac(@list.List([]))
  let t5111 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("ETA_AX")])), @tactics.strip_tac), t5107), t5109), t5110)
  let t5112 = @list.List([@simp.asm_rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_ID"), @class.thm("ETA_AX")])), t5111])
  let t5103 = @term_syntax.parse_term("(u : Real) => u")
  let t5104 = @term_syntax.parse_term("uniform_density((a : Real), (b : Real))")
  let t5105 = @term_syntax.parse_term("(X : (A) -> Real)")
  let t5106 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t5105, t5104, t5103]), thm_store.get("LOTUS_CONTINUOUS")))
  let t5102 = @simp.rewrite_tac(@list.List([thm_store.get("uniform_distributed")]))
  let t5113 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5102), @tactics.strip_tac), t5106), @tactics.beta_tac), @tactics.ants_tac), t5112)
  thm_store.set("EXPECTATION_UNIFORM_DIST", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ a : Real, ∀ b : Real, uniform_distributed(p, X, a, b) && integrable(p, X) → expectation(p, X) == (a + b) / real_of_num(2)"), t5113))
}

///|
/// VARIANCE_UNIFORM_DIST
fn step_184() -> Unit raise {
  let t5133 = @simp.asm_rewrite_tac(@list.List([]))
  let t5131 = @term_syntax.parse_term("(b : Real)")
  let t5132 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(a : Real)"), t5131]), thm_store.get("UNIFORM_VARIANCE_INTEGRAL")))
  let t5130 = @simp.asm_rewrite_tac(@list.List([]))
  let t5134 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("ETA_AX")])), @tactics.strip_tac), t5130), t5132), t5133)
  let t5129 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_ID"), @realanalysis.thm("REAL_CONTINUOUS_ON_CONST")]))
  let t5128 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_SUB"))
  let t5127 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_POW"))
  let t5135 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t5127), t5128), t5129), t5134])
  let t5124 = @term_syntax.parse_term("(u : Real) => pow(u - ((a : Real) + (b : Real)) / real_of_num(2), 2)")
  let t5125 = @term_syntax.parse_term("uniform_density((a : Real), (b : Real))")
  let t5126 = @term_syntax.parse_term("(X : (A) -> Real)")
  let t5136 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t5126, t5125, t5124]), thm_store.get("LOTUS_CONTINUOUS"))), @tactics.beta_tac), @tactics.ants_tac), t5135)
  let t5123 = @simp.asm_rewrite_tac(@list.List([thm_store.get("uniform_distributed")]))
  let t5120 = @term_syntax.parse_term("(b : Real)")
  let t5121 = @term_syntax.parse_term("(a : Real)")
  let t5122 = @term_syntax.parse_term("(X : (A) -> Real)")
  let t5137 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t5122, t5121, t5120]), thm_store.get("EXPECTATION_UNIFORM_DIST"))), t5123), t5136])
  let t5119 = @tactics.subgoal_then(@term_syntax.parse_term("expectation((p : Prob_space[A]), (X : (A) -> Real)) == ((a : Real) + (b : Real)) / real_of_num(2)"), (x5116 : @kernel.Thm) => @tactics.subst1_tac(x5116))
  let t5115 = @simp.rewrite_tac(@list.List([@expectation.thm("variance")]))
  let t5114 = @simp.rewrite_tac(@list.List([thm_store.get("uniform_distributed")]))
  let t5138 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5114), @tactics.strip_tac), t5115), t5119), t5137)
  thm_store.set("VARIANCE_UNIFORM_DIST", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ a : Real, ∀ b : Real, uniform_distributed(p, X, a, b) && integrable(p, X) && integrable(p, (x : A) => pow(X(x) - (a + b) / real_of_num(2), 2)) → variance(p, X) == pow(b - a, 2) / real_of_num(12)"), t5138))
}

///|
/// EXPECTATION_EXPONENTIAL_DIST
fn step_185() -> Unit raise {
  let t5153 = @simp.asm_rewrite_tac(@list.List([]))
  let t5152 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(l : Real)"), thm_store.get("EXPONENTIAL_MEAN_INTEGRAL")))
  let t5154 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_INTEGRAL_RESTRICT_UNIV")])), t5152), t5153)
  let t5151 = @simp.asm_rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_RZERO")]))
  let t5150 = @simp.rewrite_tac(@list.List([thm_store.get("exponential_density")]))
  let t5149 = @simp.asm_rewrite_tac(@list.List([]))
  let t5155 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @sets.thm("IN_ELIM_THM")])), @tactics.gen_tac), @class.cond_cases_tac), t5149), t5150), @class.cond_cases_tac), t5151), @calc_rat.asm_real_arith_tac), t5154])
  let t5148 = @tactics.subgoal_then(@term_syntax.parse_term("((u : Real) => u * exponential_density((l : Real), u)) == ((u : Real) => if IN(u, {(x : Real) | real_of_num(0) <= x}) { u * exponential_density(l, u) } else { real_of_num(0) })"), (x5145 : @kernel.Thm) => @tactics.subst1_tac(x5145))
  let t5144 = @simp.asm_rewrite_tac(@list.List([]))
  let t5156 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("ETA_AX")])), @tactics.strip_tac), t5144), t5148), t5155)
  let t5157 = @list.List([@simp.asm_rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_ID"), @class.thm("ETA_AX")])), t5156])
  let t5140 = @term_syntax.parse_term("(u : Real) => u")
  let t5141 = @term_syntax.parse_term("exponential_density((l : Real))")
  let t5142 = @term_syntax.parse_term("(X : (A) -> Real)")
  let t5143 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t5142, t5141, t5140]), thm_store.get("LOTUS_CONTINUOUS")))
  let t5139 = @simp.rewrite_tac(@list.List([thm_store.get("exponential_distributed")]))
  let t5158 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5139), @tactics.strip_tac), t5143), @tactics.beta_tac), @tactics.ants_tac), t5157)
  thm_store.set("EXPECTATION_EXPONENTIAL_DIST", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ l : Real, exponential_distributed(p, X, l) && integrable(p, X) → expectation(p, X) == inv(l)"), t5158))
}

///|
/// VARIANCE_EXPONENTIAL_DIST
fn step_186() -> Unit raise {
  let t5183 = @simp.asm_rewrite_tac(@list.List([]))
  let t5182 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(l : Real)"), thm_store.get("EXPONENTIAL_VARIANCE_INTEGRAL")))
  let t5184 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_INTEGRAL_RESTRICT_UNIV")])), t5182), t5183)
  let t5181 = @simp.asm_rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_RZERO")]))
  let t5180 = @simp.rewrite_tac(@list.List([thm_store.get("exponential_density")]))
  let t5179 = @simp.asm_rewrite_tac(@list.List([]))
  let t5185 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @sets.thm("IN_ELIM_THM")])), @tactics.gen_tac), @class.cond_cases_tac), t5179), t5180), @class.cond_cases_tac), t5181), @calc_rat.asm_real_arith_tac), t5184])
  let t5178 = @tactics.subgoal_then(@term_syntax.parse_term("((u : Real) => pow(u - inv((l : Real)), 2) * exponential_density(l, u)) == ((u : Real) => if IN(u, {(x : Real) | real_of_num(0) <= x}) { pow(u - inv(l), 2) * exponential_density(l, u) } else { real_of_num(0) })"), (x5175 : @kernel.Thm) => @tactics.subst1_tac(x5175))
  let t5174 = @simp.asm_rewrite_tac(@list.List([]))
  let t5186 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("ETA_AX")])), @tactics.strip_tac), t5174), t5178), t5185)
  let t5173 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_ID"), @realanalysis.thm("REAL_CONTINUOUS_ON_CONST")]))
  let t5172 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_SUB"))
  let t5171 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_POW"))
  let t5187 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t5171), t5172), t5173), t5186])
  let t5168 = @term_syntax.parse_term("(u : Real) => pow(u - inv((l : Real)), 2)")
  let t5169 = @term_syntax.parse_term("exponential_density((l : Real))")
  let t5170 = @term_syntax.parse_term("(X : (A) -> Real)")
  let t5188 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t5170, t5169, t5168]), thm_store.get("LOTUS_CONTINUOUS"))), @tactics.beta_tac), @tactics.ants_tac), t5187)
  let t5167 = @simp.asm_rewrite_tac(@list.List([thm_store.get("exponential_distributed")]))
  let t5165 = @term_syntax.parse_term("(l : Real)")
  let t5166 = @term_syntax.parse_term("(X : (A) -> Real)")
  let t5189 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t5166, t5165]), thm_store.get("EXPECTATION_EXPONENTIAL_DIST"))), t5167), t5188])
  let t5164 = @tactics.subgoal_then(@term_syntax.parse_term("expectation((p : Prob_space[A]), (X : (A) -> Real)) == inv((l : Real))"), (x5161 : @kernel.Thm) => @tactics.subst1_tac(x5161))
  let t5160 = @simp.rewrite_tac(@list.List([@expectation.thm("variance")]))
  let t5159 = @simp.rewrite_tac(@list.List([thm_store.get("exponential_distributed")]))
  let t5190 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5159), @tactics.strip_tac), t5160), t5164), t5189)
  thm_store.set("VARIANCE_EXPONENTIAL_DIST", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ l : Real, exponential_distributed(p, X, l) && integrable(p, X) && integrable(p, (x : A) => pow(X(x) - inv(l), 2)) → variance(p, X) == pow(inv(l), 2)"), t5190))
}

///|
/// POISSON_PMF_RECURSION
fn step_187() -> Unit raise {
  let t5203 = @simp.asm_simp_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("!((fk : Real) == real_of_num(0)) && !((sk : Real) == real_of_num(0)) → sk * ((e : Real) * ((l : Real) * (lp : Real) / (sk * fk))) == l * (e * (lp / fk))"))]))
  let t5202 = @simp.rewrite_tac(@list.List([@arith.thm("FACT"), @equal.gsym(@realax.thm("REAL_OF_NUM_MUL")), @realax.thm("real_pow")]))
  let t5201 = @list.List([@simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_EQ"), @nums.thm("NOT_SUC")])), @tactics.all_tac])
  let t5200 = @tactics.subgoal_then(@term_syntax.parse_term("!(real_of_num(SUC((k : Num))) == real_of_num(0))"), (x5197 : @kernel.Thm) => @tactics.assume_tac(x5197))
  let t5196 = @list.List([@simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_EQ"), @arith.thm("FACT_NZ")])), @tactics.all_tac])
  let t5195 = @tactics.subgoal_then(@term_syntax.parse_term("!(real_of_num(FACT((k : Num))) == real_of_num(0))"), (x5192 : @kernel.Thm) => @tactics.assume_tac(x5192))
  let t5191 = @simp.rewrite_tac(@list.List([thm_store.get("poisson_pmf")]))
  let t5204 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5191), t5195), t5196), t5200), t5201), t5202), t5203)
  thm_store.set("POISSON_PMF_RECURSION", @tactics.prove(@term_syntax.parse_term("∀ lam : Real, ∀ k : Num, real_of_num(SUC(k)) * poisson_pmf(lam, SUC(k)) == lam * poisson_pmf(lam, k)"), t5204))
}

///|
/// POISSON_MEAN_SERIES
fn step_188() -> Unit raise {
  let t5265 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_MUL_RID")]))
  let t5261 = @term_syntax.parse_term("from(1)")
  let t5262 = @term_syntax.parse_term("(lam : Real)")
  let t5263 = @term_syntax.parse_term("real_of_num(1)")
  let t5264 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(k : Num) => poisson_pmf((lam : Real), k - 1)"), t5263, t5262, t5261]), @realanalysis.thm("REAL_SERIES_LMUL")))
  let t5259 = @list.List([@int.asm_arith_tac, @simp.rewrite_tac(@list.List([]))])
  let t5255 = @term_syntax.parse_term("(n : Num) - 1")
  let t5258 = @tactics.first_x_assum(fn(x5257 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x5252 : @kernel.Thm) => @tactics.mp_tac(x5252))(((x5256 : @kernel.Thm) => @bool.spec(t5255, x5256))(x5257))
  })
  let t5250 = @simp.rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG"), @arith.thm("LE_0")]))
  let t5249 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t5248 = @tactics.match_mp_tac(@iterate.thm("SUM_EQ"))
  let t5251 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@iterate.thm("SUM_OFFSET_0")])), t5248), t5249), t5250), @tactics.disch_tac), @tactics.beta_tac), @tactics.ap_term_tac), @int.arith_tac), @tactics.all_tac])
  let t5247 = @tactics.subgoal_then(@term_syntax.parse_term("sum(op_dot_dot(1, (n : Num)), (k : Num) => poisson_pmf((lam : Real), k - 1)) == sum(op_dot_dot(0, n - 1), poisson_pmf(lam))"), (x5244 : @kernel.Thm) => @tactics.subst1_tac(x5244))
  let t5243 = @tactics.subgoal_then(@term_syntax.parse_term("1 <= (n : Num)"), (x5240 : @kernel.Thm) => @tactics.assume_tac(x5240))
  let t5239 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t5238 = @tactics.exists_tac(@term_syntax.parse_term("(M : Num) + 1"))
  let t5235 = @term_syntax.parse_term("(M : Num)")
  let t5237 = @tactics.disch_then((x5236 : @kernel.Thm) => @tactics.x_choose_tac(t5235, x5236))
  let t5234 = @simp.asm_rewrite_tac(@list.List([]))
  let t5230 = @term_syntax.parse_term("(e : Real)")
  let t5233 = @tactics.first_x_assum(fn(x5232 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x5227 : @kernel.Thm) => @tactics.mp_tac(x5227))(((x5231 : @kernel.Thm) => @bool.spec(t5230, x5231))(x5232))
  })
  let t5226 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t5225 = @simp.rewrite_tac(@list.List([@realanalysis.thm("real_sums"), @misc.thm("FROM_INTER_NUMSEG"), @realanalysis.thm("REALLIM_SEQUENTIALLY")]))
  let t5224 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(lam : Real)"), thm_store.get("POISSON_PMF_SUMS")))
  let t5260 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realanalysis.thm("real_sums"), @misc.thm("FROM_INTER_NUMSEG"), @realanalysis.thm("REALLIM_SEQUENTIALLY")])), t5224), t5225), @tactics.disch_tac), t5226), @tactics.disch_tac), t5233), t5234), t5237), t5238), t5239), @tactics.disch_tac), t5243), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t5247), t5251), t5258), @tactics.ants_tac), t5259), @tactics.all_tac])
  let t5223 = @tactics.subgoal_then(@term_syntax.parse_term("real_sums((k : Num) => poisson_pmf((lam : Real), k - 1), real_of_num(1), from(1))"), (x5220 : @kernel.Thm) => @tactics.mp_tac(x5220))
  let t5217 = @equal.gsym(thm_store.get("POISSON_PMF_RECURSION"))
  let t5218 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("SUC((k : Num)) - 1 == k")), t5217]))
  let t5216 = @tactics.subgoal_then(@term_syntax.parse_term("(k : Num) == SUC(k - 1)"), (x5213 : @kernel.Thm) => @tactics.subst1_tac(x5213))
  let t5212 = @simp.rewrite_tac(@list.List([@misc.thm("IN_FROM")]))
  let t5219 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)")), t5212), @tactics.disch_tac), @tactics.beta_tac), t5216), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t5218), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t5211 = @tactics.exists_tac(@term_syntax.parse_term("(k : Num) => (lam : Real) * poisson_pmf(lam, k - 1)"))
  let t5210 = @tactics.match_mp_tac(@realanalysis.thm("REAL_SUMS_EQ"))
  let t5205 = @term_syntax.parse_term("0")
  let t5206 = @term_syntax.parse_term("1")
  let t5207 = @term_syntax.parse_term("(lam : Real)")
  let t5208 = @bool.specl(@list.List([@term_syntax.parse_term("(k : Num) => real_of_num(k) * poisson_pmf((lam : Real), k)"), t5207, t5206, t5205]), @realanalysis.thm("REAL_SUMS_OFFSET_REV"))
  let t5209 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@calc_int.thm("REAL_MUL_LZERO"), @calc_int.thm("REAL_ADD_RID"), @iterate.thm("SUM_SING_NUMSEG"), @int.arith_rule(@term_syntax.parse_term("1 - 1 == 0"))]))(t5208))
  let t5266 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t5209), @tactics.conj_tac), @list.List([@tactics.all_tac, @int.arith_tac])), t5210), t5211), @tactics.conj_tac), t5219), t5223), t5260), @tactics.disch_tac), t5264), t5265)
  thm_store.set("POISSON_MEAN_SERIES", @tactics.prove(@term_syntax.parse_term("∀ lam : Real, real_of_num(0) <= lam → real_sums((k : Num) => real_of_num(k) * poisson_pmf(lam, k), lam, from(0))"), t5266))
}

///|
/// POISSON_SECOND_FACTORIAL_MOMENT
fn step_189() -> Unit raise {
  let t5321 = @tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @tactics.conv_tac(@calc_num.num_reduce_conv)), @calc_rat.real_arith_tac)
  let t5322 = @tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @tactics.conv_tac(@calc_num.num_reduce_conv)), @calc_rat.real_arith_tac)
  let t5320 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t5316 = @bool.spec(@term_syntax.parse_term("(lam : Real)"), thm_store.get("POISSON_PMF_SUMS"))
  let t5317 = @drule.match_mp(@realanalysis.thm("REAL_SERIES_LMUL"))(t5316)
  let t5318 = @bool.spec(@term_syntax.parse_term("pow((lam : Real), 2)"), t5317)
  let t5319 = @tactics.mp_tac(@simp.rewrite_rule(@list.List([@realarith.thm("REAL_MUL_RID")]))(t5318))
  let t5314 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POW_2"), @equal.gsym(@realax.thm("REAL_MUL_ASSOC"))]))
  let t5313 = @simp.rewrite_tac(@list.List([thm_store.get("POISSON_PMF_RECURSION")]))
  let t5311 = @tactics.match_accept_tac(@realax.thm("REAL_MUL_SYM"))
  let t5312 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.thm("REAL_MUL_ASSOC")])), @tactics.ap_thm_tac), @tactics.ap_term_tac), t5311), @tactics.all_tac])
  let t5310 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(SUC((k : Num))) * ((lam : Real) * poisson_pmf(lam, SUC(k))) == lam * (real_of_num(SUC(k)) * poisson_pmf(lam, SUC(k)))"), (x5307 : @kernel.Thm) => @tactics.subst1_tac(x5307))
  let t5306 = @simp.rewrite_tac(@list.List([thm_store.get("POISSON_PMF_RECURSION")]))
  let t5304 = @tactics.match_accept_tac(@realax.thm("REAL_MUL_SYM"))
  let t5305 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.thm("REAL_MUL_ASSOC")])), @tactics.ap_thm_tac), @tactics.ap_term_tac), t5304), @tactics.all_tac])
  let t5303 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(SUC(SUC((k : Num)))) * (real_of_num(SUC(k)) * poisson_pmf((lam : Real), SUC(SUC(k)))) == real_of_num(SUC(k)) * (real_of_num(SUC(SUC(k))) * poisson_pmf(lam, SUC(SUC(k))))"), (x5300 : @kernel.Thm) => @tactics.subst1_tac(x5300))
  let t5299 = @tactics.conv_tac(@equal.sym_conv)
  let t5298 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_OF_NUM_SUC"))])), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t5297 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(SUC(SUC((k : Num)))) - real_of_num(1) == real_of_num(SUC(k))"), fn(x5295 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_4 = x5295
    @simp.rewrite_tac(@list.List([th_4]))
  })
  let t5294 = @tactics.subgoal_then(@term_syntax.parse_term("(k : Num) + 2 == SUC(SUC(k))"), fn(x5292 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_3 = x5292
    @simp.rewrite_tac(@list.List([th_3]))
  })
  let t5291 = @simp.rewrite_tac(@list.List([@misc.thm("IN_FROM")]))
  let t5315 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)")), t5291), @tactics.disch_tac), @tactics.beta_tac), t5294), @list.List([@int.arith_tac, @tactics.all_tac])), t5297), t5298), t5299), t5303), t5305), t5306), t5310), t5312), t5313), t5314), @tactics.all_tac])
  let t5290 = @tactics.exists_tac(@term_syntax.parse_term("(k : Num) => pow((lam : Real), 2) * poisson_pmf(lam, k)"))
  let t5289 = @tactics.match_mp_tac(@realanalysis.thm("REAL_SUMS_EQ"))
  let t5288 = @simp.rewrite_tac(@list.List([@equal.gsym(@bool.spec(@term_syntax.parse_term("2"), @realanalysis.thm("REAL_SUMS_REINDEX")))]))
  let t5287 = @list.List([@simp.rewrite_tac(@list.List([@arith.thm("ADD")])), @tactics.all_tac])
  let t5323 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("from(2) == from(0 + 2)"), fn(x5285 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_2 = x5285
    @simp.rewrite_tac(@list.List([th_2]))
  }), t5287), t5288), t5289), t5290), @tactics.conj_tac), t5315), t5319), t5320), t5322, t5321])
  let t5284 = @tactics.repeat_tac(@tactics.conj_tac)
  let t5282 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_ADD_LID"), @calc_int.thm("REAL_ADD_RID")]))
  let t5281 = @list.List([@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("SUC(0) == 1"), fn(x5279 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_1 = x5279
    @simp.asm_rewrite_tac(@list.List([th_1]))
  }), @int.arith_tac), @tactics.all_tac])
  let t5278 = @tactics.subgoal_then(@term_syntax.parse_term("(f : (Num) -> Real)(SUC(0)) == real_of_num(0)"), fn(x5276 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x5276
    @simp.rewrite_tac(@list.List([th]))
  })
  let t5275 = @simp.asm_rewrite_tac(@list.List([]))
  let t5274 = @simp.rewrite_tac(@list.List([@calc_num.num_conv(@term_syntax.parse_term("1")), @iterate.thm("SUM_CLAUSES_NUMSEG"), @arith.thm("LE_0")]))
  let t5272 = @int.arith_rule(@term_syntax.parse_term("2 - 1 == 1"))
  let t5273 = @simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("0 < 2")), t5272]))
  let t5268 = @term_syntax.parse_term("0")
  let t5269 = @term_syntax.parse_term("2")
  let t5270 = @term_syntax.parse_term("(l : Real)")
  let t5271 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(f : (Num) -> Real)"), t5270, t5269, t5268]), @realanalysis.thm("REAL_SUMS_OFFSET_REV")))
  let t5283 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t5271), t5273), t5274), t5275), t5278), t5281), t5282), @tactics.all_tac])
  let t5267 = @tactics.subgoal_then(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ l : Real, real_sums(f, l, from(2)) && f(0) == real_of_num(0) && f(1) == real_of_num(0) → real_sums(f, l, from(0))"), @tactics.match_mp_tac)
  let t5324 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t5267), t5283), t5284), t5323)
  thm_store.set("POISSON_SECOND_FACTORIAL_MOMENT", @tactics.prove(@term_syntax.parse_term("∀ lam : Real, real_of_num(0) <= lam → real_sums((k : Num) => real_of_num(k) * ((real_of_num(k) - real_of_num(1)) * poisson_pmf(lam, k)), pow(lam, 2), from(0))"), t5324))
}

///|
/// POISSON_SECOND_MOMENT
fn step_190() -> Unit raise {
  let t5344 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POW_2")]))
  let t5343 = @simp.rewrite_tac(@list.List([@misc.thm("IN_FROM")]))
  let t5342 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t5341 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@realanalysis.thm("REAL_SUMS_EQ")))
  let t5339 = @simp.asm_rewrite_tac(@list.List([]))
  let t5340 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_SERIES_ADD")), t5339), @tactics.all_tac])
  let t5338 = @tactics.subgoal_then(@term_syntax.parse_term("real_sums((k : Num) => real_of_num(k) * ((real_of_num(k) - real_of_num(1)) * poisson_pmf((lam : Real), k)) + real_of_num(k) * poisson_pmf(lam, k), pow(lam, 2) + lam, from(0))"), (x5335 : @kernel.Thm) => @tactics.mp_tac(x5335))
  let t5334 = @list.List([@simp.asm_simp_tac(@list.List([thm_store.get("POISSON_MEAN_SERIES")])), @tactics.all_tac])
  let t5333 = @tactics.subgoal_then(@term_syntax.parse_term("real_sums((k : Num) => real_of_num(k) * poisson_pmf((lam : Real), k), lam, from(0))"), (x5330 : @kernel.Thm) => @tactics.assume_tac(x5330))
  let t5329 = @list.List([@simp.asm_simp_tac(@list.List([thm_store.get("POISSON_SECOND_FACTORIAL_MOMENT")])), @tactics.all_tac])
  let t5328 = @tactics.subgoal_then(@term_syntax.parse_term("real_sums((k : Num) => real_of_num(k) * ((real_of_num(k) - real_of_num(1)) * poisson_pmf((lam : Real), k)), pow(lam, 2), from(0))"), (x5325 : @kernel.Thm) => @tactics.assume_tac(x5325))
  let t5345 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t5328), t5329), t5333), t5334), t5338), t5340), t5341), t5342), t5343), @tactics.disch_tac), t5344), @calc_rat.real_arith_tac)
  thm_store.set("POISSON_SECOND_MOMENT", @tactics.prove(@term_syntax.parse_term("∀ lam : Real, real_of_num(0) <= lam → real_sums((k : Num) => pow(real_of_num(k), 2) * poisson_pmf(lam, k), pow(lam, 2) + lam, from(0))"), t5345))
}

///|
/// POISSON_VARIANCE_SERIES
fn step_191() -> Unit raise {
  let t5394 = @simp.asm_rewrite_tac(@list.List([]))
  let t5393 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POW_2")]))
  let t5395 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @tactics.gen_tac), t5393), @calc_rat.real_arith_tac), t5394])
  let t5392 = @tactics.subgoal_then(@term_syntax.parse_term("((k : Num) => pow(real_of_num(k) - (lam : Real), 2) * poisson_pmf(lam, k)) == ((k : Num) => pow(real_of_num(k), 2) * poisson_pmf(lam, k) + -real_of_num(2) * lam * (real_of_num(k) * poisson_pmf(lam, k)) + pow(lam, 2) * poisson_pmf(lam, k))"), (x5389 : @kernel.Thm) => @tactics.subst1_tac(x5389))
  let t5388 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@realarith.thm("REAL_MUL_RID"), @realarith.thm("REAL_POW_2")])), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t5387 = @tactics.subgoal_then(@term_syntax.parse_term("pow((lam : Real), 2) + lam + -real_of_num(2) * lam * lam + pow(lam, 2) * real_of_num(1) == lam"), fn(x5385 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x5385
    @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([th])))
  })
  let t5383 = @simp.asm_rewrite_tac(@list.List([]))
  let t5384 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_SERIES_ADD")), t5383), @tactics.all_tac])
  let t5382 = @tactics.subgoal_then(@term_syntax.parse_term("real_sums((k : Num) => pow(real_of_num(k), 2) * poisson_pmf((lam : Real), k) + -real_of_num(2) * lam * (real_of_num(k) * poisson_pmf(lam, k)) + pow(lam, 2) * poisson_pmf(lam, k), pow(lam, 2) + lam + -real_of_num(2) * lam * lam + pow(lam, 2) * real_of_num(1), from(0))"), (x5379 : @kernel.Thm) => @tactics.assume_tac(x5379))
  let t5377 = @simp.asm_rewrite_tac(@list.List([]))
  let t5378 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_SERIES_ADD")), t5377), @tactics.all_tac])
  let t5376 = @tactics.subgoal_then(@term_syntax.parse_term("real_sums((k : Num) => pow(real_of_num(k), 2) * poisson_pmf((lam : Real), k) + -real_of_num(2) * lam * (real_of_num(k) * poisson_pmf(lam, k)), pow(lam, 2) + lam + -real_of_num(2) * lam * lam, from(0))"), (x5373 : @kernel.Thm) => @tactics.assume_tac(x5373))
  let t5371 = @simp.asm_rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t5372 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_SERIES_LMUL")), t5371), @tactics.all_tac])
  let t5370 = @tactics.subgoal_then(@term_syntax.parse_term("real_sums((k : Num) => pow((lam : Real), 2) * poisson_pmf(lam, k), pow(lam, 2) * real_of_num(1), from(0))"), (x5367 : @kernel.Thm) => @tactics.assume_tac(x5367))
  let t5365 = @simp.asm_rewrite_tac(@list.List([]))
  let t5366 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_SERIES_LMUL")), t5365), @tactics.all_tac])
  let t5364 = @tactics.subgoal_then(@term_syntax.parse_term("real_sums((k : Num) => -real_of_num(2) * (lam : Real) * (real_of_num(k) * poisson_pmf(lam, k)), -real_of_num(2) * lam * lam, from(0))"), (x5361 : @kernel.Thm) => @tactics.assume_tac(x5361))
  let t5360 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("POISSON_PMF_SUMS")])), @tactics.all_tac])
  let t5359 = @tactics.subgoal_then(@term_syntax.parse_term("real_sums(poisson_pmf((lam : Real)), real_of_num(1), from(0))"), (x5356 : @kernel.Thm) => @tactics.assume_tac(x5356))
  let t5355 = @list.List([@simp.asm_simp_tac(@list.List([thm_store.get("POISSON_MEAN_SERIES")])), @tactics.all_tac])
  let t5354 = @tactics.subgoal_then(@term_syntax.parse_term("real_sums((k : Num) => real_of_num(k) * poisson_pmf((lam : Real), k), lam, from(0))"), (x5351 : @kernel.Thm) => @tactics.assume_tac(x5351))
  let t5350 = @list.List([@simp.asm_simp_tac(@list.List([thm_store.get("POISSON_SECOND_MOMENT")])), @tactics.all_tac])
  let t5349 = @tactics.subgoal_then(@term_syntax.parse_term("real_sums((k : Num) => pow(real_of_num(k), 2) * poisson_pmf((lam : Real), k), pow(lam, 2) + lam, from(0))"), (x5346 : @kernel.Thm) => @tactics.assume_tac(x5346))
  let t5396 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t5349), t5350), t5354), t5355), t5359), t5360), t5364), t5366), t5370), t5372), t5376), t5378), t5382), t5384), t5387), t5388), t5392), t5395)
  thm_store.set("POISSON_VARIANCE_SERIES", @tactics.prove(@term_syntax.parse_term("∀ lam : Real, real_of_num(0) <= lam → real_sums((k : Num) => pow(real_of_num(k) - lam, 2) * poisson_pmf(lam, k), lam, from(0))"), t5396))
}

///|
/// has_pmf
fn step_192() -> Unit raise {
  thm_store.set("has_pmf", @pair.new_definition(@term_syntax.parse_term("(has_pmf : (Prob_space[A], (A) -> Real, (Num) -> Real) -> Bool)((p : Prob_space[A]), (X : (A) -> Real), (pmf : (Num) -> Real)) == (random_variable(p, X) && (∀ k : Num, real_of_num(0) <= pmf(k)) && real_sums(pmf, real_of_num(1), from(0)) && (∀ k : Num, prob(p, {(x : A) | IN(x, prob_carrier(p)) && X(x) == real_of_num(k)}) == pmf(k)) && (∀ g : (Real) -> Real, ∀ M : Real, (∀ u : Real, abs(g(u)) <= M) && random_variable(p, (x : A) => g(X(x))) → integrable(p, (x : A) => g(X(x))) && real_sums((k : Num) => g(real_of_num(k)) * pmf(k), expectation(p, (x : A) => g(X(x))), from(0))) && (∀ g : (Real) -> Real, integrable(p, (x : A) => g(X(x))) → real_sums((k : Num) => g(real_of_num(k)) * pmf(k), expectation(p, (x : A) => g(X(x))), from(0))))")))
}

///|
/// HAS_PMF_RV
fn step_193() -> Unit raise {
  let t5397 = @meson.meson_tac(@list.List([]))
  let t5398 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("has_pmf")])), t5397)
  thm_store.set("HAS_PMF_RV", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ pmf : (Num) -> Real, has_pmf(p, X, pmf) → random_variable(p, X)"), t5398))
}

///|
/// HAS_PMF_NONNEG
fn step_194() -> Unit raise {
  let t5399 = @meson.meson_tac(@list.List([]))
  let t5400 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("has_pmf")])), t5399)
  thm_store.set("HAS_PMF_NONNEG", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ pmf : (Num) -> Real, has_pmf(p, X, pmf) → (∀ k : Num, real_of_num(0) <= pmf(k))"), t5400))
}

///|
/// HAS_PMF_SUMS_ONE
fn step_195() -> Unit raise {
  let t5401 = @meson.meson_tac(@list.List([]))
  let t5402 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("has_pmf")])), t5401)
  thm_store.set("HAS_PMF_SUMS_ONE", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ pmf : (Num) -> Real, has_pmf(p, X, pmf) → real_sums(pmf, real_of_num(1), from(0))"), t5402))
}

///|
/// HAS_PMF_PROB
fn step_196() -> Unit raise {
  let t5403 = @meson.meson_tac(@list.List([]))
  let t5404 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("has_pmf")])), t5403)
  thm_store.set("HAS_PMF_PROB", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ pmf : (Num) -> Real, ∀ k : Num, has_pmf(p, X, pmf) → prob(p, {(x : A) | IN(x, prob_carrier(p)) && X(x) == real_of_num(k)}) == pmf(k)"), t5404))
}

///|
/// LOTUS_PMF_COS
fn step_197() -> Unit raise {
  let t5419 = @simp.simp_tac(@list.List([]))
  let t5418 = @simp.asm_rewrite_tac(@list.List([]))
  let t5417 = @tactics.match_mp_tac(@expectation.thm("RANDOM_VARIABLE_CMUL"))
  let t5420 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("RANDOM_VARIABLE_COS")), t5417), t5418), t5419])
  let t5416 = @simp.rewrite_tac(@list.List([@transcendentals.thm("COS_BOUND")]))
  let t5411 = @term_syntax.parse_term("real_of_num(1)")
  let t5412 = @list.List([@term_syntax.parse_term("(u : Real) => cos((t : Real) * u)"), t5411])
  let t5415 = @tactics.first_x_assum(fn(x5414 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x5408 : @kernel.Thm) => @tactics.mp_tac(x5408))(((x5413 : @kernel.Thm) => @bool.specl(t5412, x5413))(x5414))
  })
  let t5405 = @simp.rewrite_rule(@list.List([thm_store.get("has_pmf")]))
  let t5407 = @tactics.first_assum(fn(x5406 : @kernel.Thm) -> (@tactics.Tactic) raise {
    @tactics.strip_assume_tac(t5405(x5406))
  })
  let t5421 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t5407), t5415), t5416), @tactics.ants_tac), t5420)
  thm_store.set("LOTUS_PMF_COS", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ pmf : (Num) -> Real, ∀ t : Real, has_pmf(p, X, pmf) → integrable(p, (x : A) => cos(t * X(x))) && real_sums((k : Num) => cos(t * real_of_num(k)) * pmf(k), expectation(p, (x : A) => cos(t * X(x))), from(0))"), t5421))
}

///|
/// LOTUS_PMF_SIN
fn step_198() -> Unit raise {
  let t5436 = @simp.simp_tac(@list.List([]))
  let t5435 = @simp.asm_rewrite_tac(@list.List([]))
  let t5434 = @tactics.match_mp_tac(@expectation.thm("RANDOM_VARIABLE_CMUL"))
  let t5437 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("RANDOM_VARIABLE_SIN")), t5434), t5435), t5436])
  let t5433 = @simp.rewrite_tac(@list.List([@transcendentals.thm("SIN_BOUND")]))
  let t5428 = @term_syntax.parse_term("real_of_num(1)")
  let t5429 = @list.List([@term_syntax.parse_term("(u : Real) => sin((t : Real) * u)"), t5428])
  let t5432 = @tactics.first_x_assum(fn(x5431 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x5425 : @kernel.Thm) => @tactics.mp_tac(x5425))(((x5430 : @kernel.Thm) => @bool.specl(t5429, x5430))(x5431))
  })
  let t5422 = @simp.rewrite_rule(@list.List([thm_store.get("has_pmf")]))
  let t5424 = @tactics.first_assum(fn(x5423 : @kernel.Thm) -> (@tactics.Tactic) raise {
    @tactics.strip_assume_tac(t5422(x5423))
  })
  let t5438 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t5424), t5432), t5433), @tactics.ants_tac), t5437)
  thm_store.set("LOTUS_PMF_SIN", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ pmf : (Num) -> Real, ∀ t : Real, has_pmf(p, X, pmf) → integrable(p, (x : A) => sin(t * X(x))) && real_sums((k : Num) => sin(t * real_of_num(k)) * pmf(k), expectation(p, (x : A) => sin(t * X(x))), from(0))"), t5438))
}

///|
/// LOTUS_PMF_INTEGRABLE
fn step_199() -> Unit raise {
  let t5441 = @simp.asm_rewrite_tac(@list.List([]))
  let t5440 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t5439 = @tactics.repeat_tac(@tactics.strip_tac)
  let t5442 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("has_pmf")])), t5439), t5440), t5441)
  thm_store.set("LOTUS_PMF_INTEGRABLE", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ pmf : (Num) -> Real, ∀ g : (Real) -> Real, has_pmf(p, X, pmf) && integrable(p, (x : A) => g(X(x))) → real_sums((k : Num) => g(real_of_num(k)) * pmf(k), expectation(p, (x : A) => g(X(x))), from(0))"), t5442))
}

///|
/// poisson_distributed
fn step_200() -> Unit raise {
  thm_store.set("poisson_distributed", @pair.new_definition(@term_syntax.parse_term("(poisson_distributed : (Prob_space[A], (A) -> Real, Real) -> Bool)((p : Prob_space[A]), (X : (A) -> Real), (lam : Real)) == (has_pmf(p, X, poisson_pmf(lam)) && real_of_num(0) <= lam && integrable(p, X) && integrable(p, (x : A) => pow(X(x) - lam, 2)))")))
}

///|
/// geometric_distributed
fn step_201() -> Unit raise {
  thm_store.set("geometric_distributed", @pair.new_definition(@term_syntax.parse_term("(geometric_distributed : (Prob_space[A], (A) -> Real, Real) -> Bool)((p : Prob_space[A]), (X : (A) -> Real), (q : Real)) == (has_pmf(p, X, geometric_pmf(q)) && real_of_num(0) < q && q <= real_of_num(1) && integrable(p, X) && integrable(p, (x : A) => pow(X(x) - (real_of_num(1) - q) / q, 2)))")))
}

///|
/// CHAR_FN_RE_POISSON_DIST
fn step_202() -> Unit raise {
  let t5457 = @simp.asm_rewrite_tac(@list.List([]))
  let t5458 = @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("POISSON_CHAR_FN_RE")), t5457)
  let t5459 = @list.List([@tactics.first_assum((x5454 : @kernel.Thm) => @tactics.accept_tac(x5454)), t5458])
  let t5453 = @tactics.exists_tac(@term_syntax.parse_term("from(0)"))
  let t5452 = @tactics.exists_tac(@term_syntax.parse_term("(k : Num) => cos((t : Real) * real_of_num(k)) * poisson_pmf((lam : Real), k)"))
  let t5451 = @tactics.match_mp_tac(@realanalysis.thm("REAL_SERIES_UNIQUE"))
  let t5448 = @drule.match_mp(thm_store.get("LOTUS_PMF_COS"))
  let t5445 = @term_syntax.parse_term("(t : Real)")
  let t5450 = @tactics.first_assum(fn(x5449 : @kernel.Thm) -> (@tactics.Tactic) raise {
    (fn(x5447 : @kernel.Thm) -> (@tactics.Tactic) raise {
      @tactics.strip_assume_tac(((x5446 : @kernel.Thm) => @bool.spec(t5445, x5446))(x5447))
    })(t5448(x5449))
  })
  let t5444 = @simp.rewrite_tac(@list.List([@expectation.thm("char_fn_re")]))
  let t5443 = @simp.rewrite_tac(@list.List([thm_store.get("poisson_distributed")]))
  let t5460 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5443), @tactics.strip_tac), t5444), t5450), t5451), t5452), t5453), @tactics.conj_tac), t5459)
  thm_store.set("CHAR_FN_RE_POISSON_DIST", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ lam : Real, ∀ t : Real, poisson_distributed(p, X, lam) → char_fn_re(p, X, t) == exp(lam * (cos(t) - real_of_num(1))) * cos(lam * sin(t))"), t5460))
}

///|
/// CHAR_FN_IM_POISSON_DIST
fn step_203() -> Unit raise {
  let t5475 = @simp.asm_rewrite_tac(@list.List([]))
  let t5476 = @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("POISSON_CHAR_FN_IM")), t5475)
  let t5477 = @list.List([@tactics.first_assum((x5472 : @kernel.Thm) => @tactics.accept_tac(x5472)), t5476])
  let t5471 = @tactics.exists_tac(@term_syntax.parse_term("from(0)"))
  let t5470 = @tactics.exists_tac(@term_syntax.parse_term("(k : Num) => sin((t : Real) * real_of_num(k)) * poisson_pmf((lam : Real), k)"))
  let t5469 = @tactics.match_mp_tac(@realanalysis.thm("REAL_SERIES_UNIQUE"))
  let t5466 = @drule.match_mp(thm_store.get("LOTUS_PMF_SIN"))
  let t5463 = @term_syntax.parse_term("(t : Real)")
  let t5468 = @tactics.first_assum(fn(x5467 : @kernel.Thm) -> (@tactics.Tactic) raise {
    (fn(x5465 : @kernel.Thm) -> (@tactics.Tactic) raise {
      @tactics.strip_assume_tac(((x5464 : @kernel.Thm) => @bool.spec(t5463, x5464))(x5465))
    })(t5466(x5467))
  })
  let t5462 = @simp.rewrite_tac(@list.List([@expectation.thm("char_fn_im")]))
  let t5461 = @simp.rewrite_tac(@list.List([thm_store.get("poisson_distributed")]))
  let t5478 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5461), @tactics.strip_tac), t5462), t5468), t5469), t5470), t5471), @tactics.conj_tac), t5477)
  thm_store.set("CHAR_FN_IM_POISSON_DIST", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ lam : Real, ∀ t : Real, poisson_distributed(p, X, lam) → char_fn_im(p, X, t) == exp(lam * (cos(t) - real_of_num(1))) * sin(lam * sin(t))"), t5478))
}

///|
/// CHAR_FN_RE_GEOMETRIC_DIST
fn step_204() -> Unit raise {
  let t5493 = @simp.asm_rewrite_tac(@list.List([]))
  let t5494 = @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("GEOMETRIC_CHAR_FN_RE")), t5493)
  let t5495 = @list.List([@tactics.first_assum((x5490 : @kernel.Thm) => @tactics.accept_tac(x5490)), t5494])
  let t5489 = @tactics.exists_tac(@term_syntax.parse_term("from(0)"))
  let t5488 = @tactics.exists_tac(@term_syntax.parse_term("(k : Num) => cos((t : Real) * real_of_num(k)) * geometric_pmf((q : Real), k)"))
  let t5487 = @tactics.match_mp_tac(@realanalysis.thm("REAL_SERIES_UNIQUE"))
  let t5484 = @drule.match_mp(thm_store.get("LOTUS_PMF_COS"))
  let t5481 = @term_syntax.parse_term("(t : Real)")
  let t5486 = @tactics.first_assum(fn(x5485 : @kernel.Thm) -> (@tactics.Tactic) raise {
    (fn(x5483 : @kernel.Thm) -> (@tactics.Tactic) raise {
      @tactics.strip_assume_tac(((x5482 : @kernel.Thm) => @bool.spec(t5481, x5482))(x5483))
    })(t5484(x5485))
  })
  let t5480 = @simp.rewrite_tac(@list.List([@expectation.thm("char_fn_re")]))
  let t5479 = @simp.rewrite_tac(@list.List([thm_store.get("geometric_distributed")]))
  let t5496 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5479), @tactics.strip_tac), t5480), t5486), t5487), t5488), t5489), @tactics.conj_tac), t5495)
  thm_store.set("CHAR_FN_RE_GEOMETRIC_DIST", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ q : Real, ∀ t : Real, geometric_distributed(p, X, q) → char_fn_re(p, X, t) == q * ((real_of_num(1) - (real_of_num(1) - q) * cos(t)) / (real_of_num(1) - real_of_num(2) * ((real_of_num(1) - q) * cos(t)) + pow(real_of_num(1) - q, 2)))"), t5496))
}

///|
/// CHAR_FN_IM_GEOMETRIC_DIST
fn step_205() -> Unit raise {
  let t5511 = @simp.asm_rewrite_tac(@list.List([]))
  let t5512 = @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("GEOMETRIC_CHAR_FN_IM")), t5511)
  let t5513 = @list.List([@tactics.first_assum((x5508 : @kernel.Thm) => @tactics.accept_tac(x5508)), t5512])
  let t5507 = @tactics.exists_tac(@term_syntax.parse_term("from(0)"))
  let t5506 = @tactics.exists_tac(@term_syntax.parse_term("(k : Num) => sin((t : Real) * real_of_num(k)) * geometric_pmf((q : Real), k)"))
  let t5505 = @tactics.match_mp_tac(@realanalysis.thm("REAL_SERIES_UNIQUE"))
  let t5502 = @drule.match_mp(thm_store.get("LOTUS_PMF_SIN"))
  let t5499 = @term_syntax.parse_term("(t : Real)")
  let t5504 = @tactics.first_assum(fn(x5503 : @kernel.Thm) -> (@tactics.Tactic) raise {
    (fn(x5501 : @kernel.Thm) -> (@tactics.Tactic) raise {
      @tactics.strip_assume_tac(((x5500 : @kernel.Thm) => @bool.spec(t5499, x5500))(x5501))
    })(t5502(x5503))
  })
  let t5498 = @simp.rewrite_tac(@list.List([@expectation.thm("char_fn_im")]))
  let t5497 = @simp.rewrite_tac(@list.List([thm_store.get("geometric_distributed")]))
  let t5514 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5497), @tactics.strip_tac), t5498), t5504), t5505), t5506), t5507), @tactics.conj_tac), t5513)
  thm_store.set("CHAR_FN_IM_GEOMETRIC_DIST", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ q : Real, ∀ t : Real, geometric_distributed(p, X, q) → char_fn_im(p, X, t) == q * ((real_of_num(1) - q) * (sin(t) / (real_of_num(1) - real_of_num(2) * ((real_of_num(1) - q) * cos(t)) + pow(real_of_num(1) - q, 2))))"), t5514))
}

///|
/// EXPECTATION_POISSON_DIST
fn step_206() -> Unit raise {
  let t5526 = @simp.asm_simp_tac(@list.List([thm_store.get("POISSON_MEAN_SERIES")]))
  let t5524 = @simp.asm_rewrite_tac(@list.List([]))
  let t5523 = @simp.asm_rewrite_tac(@list.List([]))
  let t5522 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t5519 = @term_syntax.parse_term("(u : Real) => u")
  let t5520 = @term_syntax.parse_term("poisson_pmf((lam : Real))")
  let t5521 = @term_syntax.parse_term("(X : (A) -> Real)")
  let t5525 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t5521, t5520, t5519]), thm_store.get("LOTUS_PMF_INTEGRABLE"))), @tactics.beta_tac), t5522), t5523), @tactics.disch_tac), t5524), @tactics.all_tac])
  let t5518 = @tactics.exists_tac(@term_syntax.parse_term("from(0)"))
  let t5517 = @tactics.exists_tac(@term_syntax.parse_term("(k : Num) => real_of_num(k) * poisson_pmf((lam : Real), k)"))
  let t5516 = @tactics.match_mp_tac(@realanalysis.thm("REAL_SERIES_UNIQUE"))
  let t5515 = @simp.rewrite_tac(@list.List([thm_store.get("poisson_distributed")]))
  let t5527 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5515), @tactics.strip_tac), t5516), t5517), t5518), @tactics.conj_tac), t5525), t5526)
  thm_store.set("EXPECTATION_POISSON_DIST", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ lam : Real, poisson_distributed(p, X, lam) → expectation(p, X) == lam"), t5527))
}

///|
/// VARIANCE_POISSON_DIST
fn step_207() -> Unit raise {
  let t5546 = @simp.asm_simp_tac(@list.List([thm_store.get("POISSON_VARIANCE_SERIES")]))
  let t5544 = @simp.asm_rewrite_tac(@list.List([]))
  let t5543 = @simp.asm_rewrite_tac(@list.List([]))
  let t5540 = @term_syntax.parse_term("(u : Real) => pow(u - (lam : Real), 2)")
  let t5541 = @term_syntax.parse_term("poisson_pmf((lam : Real))")
  let t5542 = @term_syntax.parse_term("(X : (A) -> Real)")
  let t5545 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t5542, t5541, t5540]), thm_store.get("LOTUS_PMF_INTEGRABLE"))), @tactics.beta_tac), t5543), @tactics.disch_tac), t5544), @tactics.all_tac])
  let t5539 = @tactics.exists_tac(@term_syntax.parse_term("from(0)"))
  let t5538 = @tactics.exists_tac(@term_syntax.parse_term("(k : Num) => pow(real_of_num(k) - (lam : Real), 2) * poisson_pmf(lam, k)"))
  let t5537 = @tactics.match_mp_tac(@realanalysis.thm("REAL_SERIES_UNIQUE"))
  let t5536 = @simp.rewrite_tac(@list.List([thm_store.get("poisson_distributed")]))
  let t5535 = @tactics.undisch_tac(@term_syntax.parse_term("poisson_distributed((p : Prob_space[A]), (X : (A) -> Real), (lam : Real))"))
  let t5534 = @simp.asm_rewrite_tac(@list.List([]))
  let t5533 = @simp.rewrite_tac(@list.List([@expectation.thm("variance")]))
  let t5532 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("EXPECTATION_POISSON_DIST")])), @tactics.all_tac])
  let t5531 = @tactics.subgoal_then(@term_syntax.parse_term("expectation((p : Prob_space[A]), (X : (A) -> Real)) == (lam : Real)"), (x5528 : @kernel.Thm) => @tactics.assume_tac(x5528))
  let t5547 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t5531), t5532), t5533), t5534), t5535), t5536), @tactics.strip_tac), t5537), t5538), t5539), @tactics.conj_tac), t5545), t5546)
  thm_store.set("VARIANCE_POISSON_DIST", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ lam : Real, poisson_distributed(p, X, lam) → variance(p, X) == lam"), t5547))
}

///|
/// EXPECTATION_GEOMETRIC_DIST
fn step_208() -> Unit raise {
  let t5559 = @simp.asm_simp_tac(@list.List([thm_store.get("GEOMETRIC_MEAN_SERIES")]))
  let t5557 = @simp.asm_rewrite_tac(@list.List([]))
  let t5556 = @simp.asm_rewrite_tac(@list.List([]))
  let t5555 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t5552 = @term_syntax.parse_term("(u : Real) => u")
  let t5553 = @term_syntax.parse_term("geometric_pmf((q : Real))")
  let t5554 = @term_syntax.parse_term("(X : (A) -> Real)")
  let t5558 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t5554, t5553, t5552]), thm_store.get("LOTUS_PMF_INTEGRABLE"))), @tactics.beta_tac), t5555), t5556), @tactics.disch_tac), t5557), @tactics.all_tac])
  let t5551 = @tactics.exists_tac(@term_syntax.parse_term("from(0)"))
  let t5550 = @tactics.exists_tac(@term_syntax.parse_term("(k : Num) => real_of_num(k) * geometric_pmf((q : Real), k)"))
  let t5549 = @tactics.match_mp_tac(@realanalysis.thm("REAL_SERIES_UNIQUE"))
  let t5548 = @simp.rewrite_tac(@list.List([thm_store.get("geometric_distributed")]))
  let t5560 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5548), @tactics.strip_tac), t5549), t5550), t5551), @tactics.conj_tac), t5558), t5559)
  thm_store.set("EXPECTATION_GEOMETRIC_DIST", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ q : Real, geometric_distributed(p, X, q) → expectation(p, X) == (real_of_num(1) - q) / q"), t5560))
}

///|
/// VARIANCE_GEOMETRIC_DIST
fn step_209() -> Unit raise {
  let t5579 = @simp.asm_simp_tac(@list.List([thm_store.get("GEOMETRIC_VARIANCE_SERIES")]))
  let t5577 = @simp.asm_rewrite_tac(@list.List([]))
  let t5576 = @simp.asm_rewrite_tac(@list.List([]))
  let t5573 = @term_syntax.parse_term("(u : Real) => pow(u - (real_of_num(1) - (q : Real)) / q, 2)")
  let t5574 = @term_syntax.parse_term("geometric_pmf((q : Real))")
  let t5575 = @term_syntax.parse_term("(X : (A) -> Real)")
  let t5578 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t5575, t5574, t5573]), thm_store.get("LOTUS_PMF_INTEGRABLE"))), @tactics.beta_tac), t5576), @tactics.disch_tac), t5577), @tactics.all_tac])
  let t5572 = @tactics.exists_tac(@term_syntax.parse_term("from(0)"))
  let t5571 = @tactics.exists_tac(@term_syntax.parse_term("(k : Num) => pow(real_of_num(k) - (real_of_num(1) - (q : Real)) / q, 2) * geometric_pmf(q, k)"))
  let t5570 = @tactics.match_mp_tac(@realanalysis.thm("REAL_SERIES_UNIQUE"))
  let t5569 = @simp.rewrite_tac(@list.List([thm_store.get("geometric_distributed")]))
  let t5568 = @tactics.undisch_tac(@term_syntax.parse_term("geometric_distributed((p : Prob_space[A]), (X : (A) -> Real), (q : Real))"))
  let t5567 = @simp.asm_rewrite_tac(@list.List([]))
  let t5566 = @simp.rewrite_tac(@list.List([@expectation.thm("variance")]))
  let t5565 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("EXPECTATION_GEOMETRIC_DIST")])), @tactics.all_tac])
  let t5564 = @tactics.subgoal_then(@term_syntax.parse_term("expectation((p : Prob_space[A]), (X : (A) -> Real)) == (real_of_num(1) - (q : Real)) / q"), (x5561 : @kernel.Thm) => @tactics.assume_tac(x5561))
  let t5580 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t5564), t5565), t5566), t5567), t5568), t5569), @tactics.strip_tac), t5570), t5571), t5572), @tactics.conj_tac), t5578), t5579)
  thm_store.set("VARIANCE_GEOMETRIC_DIST", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ q : Real, geometric_distributed(p, X, q) → variance(p, X) == (real_of_num(1) - q) / pow(q, 2)"), t5580))
}

///|
/// CHAR_FN_RE_BINOMIAL_RV
fn step_210() -> Unit raise {
  let t5591 = @simp.asm_simp_tac(@list.List([thm_store.get("BINOMIAL_CHAR_FN_RE")]))
  let t5590 = @list.List([@simp.asm_simp_tac(@list.List([@characteristic_functions.thm("CHAR_FN_RE_SIMPLE")])), @tactics.all_tac])
  let t5589 = @tactics.subgoal_then(@term_syntax.parse_term("char_fn_re((p : Prob_space[A]), (X : (A) -> Real), (t : Real)) == simple_char_fn_re(p, X, t)"), (x5586 : @kernel.Thm) => @tactics.subst1_tac(x5586))
  let t5585 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("binomial_rv")])), @tactics.all_tac])
  let t5584 = @tactics.subgoal_then(@term_syntax.parse_term("simple_rv((p : Prob_space[A]), (X : (A) -> Real))"), (x5581 : @kernel.Thm) => @tactics.assume_tac(x5581))
  let t5592 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t5584), t5585), t5589), t5590), t5591)
  thm_store.set("CHAR_FN_RE_BINOMIAL_RV", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ n : Num, ∀ q : Real, ∀ t : Real, binomial_rv(p, X, n, q) → char_fn_re(p, X, t) == sum(op_dot_dot(0, n), (k : Num) => real_of_num(binom((n, k))) * (pow(q, k) * (pow(real_of_num(1) - q, n - k) * cos(t * real_of_num(k)))))"), t5592))
}

///|
/// CHAR_FN_IM_BINOMIAL_RV
fn step_211() -> Unit raise {
  let t5603 = @simp.asm_simp_tac(@list.List([thm_store.get("BINOMIAL_CHAR_FN_IM")]))
  let t5602 = @list.List([@simp.asm_simp_tac(@list.List([@characteristic_functions.thm("CHAR_FN_IM_SIMPLE")])), @tactics.all_tac])
  let t5601 = @tactics.subgoal_then(@term_syntax.parse_term("char_fn_im((p : Prob_space[A]), (X : (A) -> Real), (t : Real)) == simple_char_fn_im(p, X, t)"), (x5598 : @kernel.Thm) => @tactics.subst1_tac(x5598))
  let t5597 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("binomial_rv")])), @tactics.all_tac])
  let t5596 = @tactics.subgoal_then(@term_syntax.parse_term("simple_rv((p : Prob_space[A]), (X : (A) -> Real))"), (x5593 : @kernel.Thm) => @tactics.assume_tac(x5593))
  let t5604 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t5596), t5597), t5601), t5602), t5603)
  thm_store.set("CHAR_FN_IM_BINOMIAL_RV", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, ∀ n : Num, ∀ q : Real, ∀ t : Real, binomial_rv(p, X, n, q) → char_fn_im(p, X, t) == sum(op_dot_dot(0, n), (k : Num) => real_of_num(binom((n, k))) * (pow(q, k) * (pow(real_of_num(1) - q, n - k) * sin(t * real_of_num(k)))))"), t5604))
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
}
