// Translated from upstream Probability/martingales.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Probability/martingales")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// sub_sigma_algebra
fn step_1() -> Unit raise {
  thm_store.set("sub_sigma_algebra", @pair.new_definition(@term_syntax.parse_term("(sub_sigma_algebra : (Prob_space[A], ((A) -> Bool) -> Bool) -> Bool)((p : Prob_space[A]), (G : ((A) -> Bool) -> Bool)) == (sigma_algebra(G) && SUBSET(G, prob_events(p)) && UNIONS(G) == prob_carrier(p))")))
}

///|
/// SUB_SIGMA_ALGEBRA_CARRIER_IN
fn step_2() -> Unit raise {
  let t1 = @meson.meson_tac(@list.List([thm_store.get("sub_sigma_algebra"), @probability_measure.thm("SIGMA_ALGEBRA_CARRIER")]))
  thm_store.set("SUB_SIGMA_ALGEBRA_CARRIER_IN", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ G : ((A) -> Bool) -> Bool, sub_sigma_algebra(p, G) → IN(prob_carrier(p), G)"), t1))
}

///|
/// SUB_SIGMA_ALGEBRA_IN_EVENTS
fn step_3() -> Unit raise {
  let t2 = @sets.set_tac(@list.List([]))
  let t3 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("sub_sigma_algebra")])), t2)
  thm_store.set("SUB_SIGMA_ALGEBRA_IN_EVENTS", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ G : ((A) -> Bool) -> Bool, ∀ a : (A) -> Bool, sub_sigma_algebra(p, G) && IN(a, G) → IN(a, prob_events(p))"), t3))
}

///|
/// measurable_wrt
fn step_4() -> Unit raise {
  thm_store.set("measurable_wrt", @pair.new_definition(@term_syntax.parse_term("(measurable_wrt : (Prob_space[A], ((A) -> Bool) -> Bool, (A) -> Real) -> Bool)((p : Prob_space[A]), (G : ((A) -> Bool) -> Bool), (X : (A) -> Real)) == (∀ v : Real, IN({(x : A) | IN(x, prob_carrier(p)) && X(x) <= v}, G))")))
}

///|
/// MEASURABLE_WRT_IMP_RV
fn step_5() -> Unit raise {
  let t4 = @sets.set_tac(@list.List([]))
  let t5 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("measurable_wrt"), @random_variables.thm("random_variable"), thm_store.get("sub_sigma_algebra")])), t4)
  thm_store.set("MEASURABLE_WRT_IMP_RV", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ G : ((A) -> Bool) -> Bool, ∀ X : (A) -> Real, sub_sigma_algebra(p, G) && measurable_wrt(p, G, X) → random_variable(p, X)"), t5))
}

///|
/// MEASURABLE_WRT_EVENTS
fn step_6() -> Unit raise {
  let t6 = @simp.rewrite_tac(@list.List([thm_store.get("measurable_wrt"), @random_variables.thm("random_variable")]))
  thm_store.set("MEASURABLE_WRT_EVENTS", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ X : (A) -> Real, measurable_wrt(p, prob_events(p), X) == random_variable(p, X)"), t6))
}

///|
/// MEASURABLE_WRT_CONST
fn step_7() -> Unit raise {
  let t19 = @meson.asm_meson_tac(@list.List([thm_store.get("sub_sigma_algebra"), @probability_measure.thm("SIGMA_ALGEBRA_EMPTY")]))
  let t20 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM"), @sets.thm("NOT_IN_EMPTY")])), @calc_rat.asm_real_arith_tac), t19])
  let t21 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("{(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (c : Real) <= (v : Real)} == {}"), (x16 : @kernel.Thm) => @tactics.subst1_tac(x16)), t20)
  let t14 = @meson.asm_meson_tac(@list.List([thm_store.get("sub_sigma_algebra"), @probability_measure.thm("SIGMA_ALGEBRA_CARRIER")]))
  let t13 = @meson.asm_meson_tac(@list.List([]))
  let t15 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM")])), t13), t14])
  let t22 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("{(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (c : Real) <= (v : Real)} == prob_carrier(p)"), (x10 : @kernel.Thm) => @tactics.subst1_tac(x10)), t15), t21])
  let t9 = @class.asm_cases_tac(@term_syntax.parse_term("(c : Real) <= (v : Real)"))
  let t8 = @tactics.x_gen_tac(@term_syntax.parse_term("(v : Real)"))
  let t7 = @simp.rewrite_tac(@list.List([thm_store.get("measurable_wrt")]))
  let t23 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t7), t8), t9), t22)
  thm_store.set("MEASURABLE_WRT_CONST", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ G : ((A) -> Bool) -> Bool, ∀ c : Real, sub_sigma_algebra(p, G) → measurable_wrt(p, G, (x : A) => c)"), t23))
}

///|
/// simple_rv_wrt
fn step_8() -> Unit raise {
  thm_store.set("simple_rv_wrt", @pair.new_definition(@term_syntax.parse_term("(simple_rv_wrt : (Prob_space[A], ((A) -> Bool) -> Bool, (A) -> Real) -> Bool)((p : Prob_space[A]), (G : ((A) -> Bool) -> Bool), (X : (A) -> Real)) == (measurable_wrt(p, G, X) && FINITE({X((x : A)) | IN(x, prob_carrier(p))}))")))
}

///|
/// SIMPLE_RV_WRT_IMP_SIMPLE_RV
fn step_9() -> Unit raise {
  let t24 = @meson.meson_tac(@list.List([thm_store.get("MEASURABLE_WRT_IMP_RV")]))
  let t25 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("simple_rv_wrt"), @expectation.thm("simple_rv")])), t24)
  thm_store.set("SIMPLE_RV_WRT_IMP_SIMPLE_RV", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ G : ((A) -> Bool) -> Bool, ∀ X : (A) -> Real, sub_sigma_algebra(p, G) && simple_rv_wrt(p, G, X) → simple_rv(p, X)"), t25))
}

///|
/// SUB_SIGMA_ALGEBRA_INTER
fn step_10() -> Unit raise {
  let t26 = @meson.meson_tac(@list.List([thm_store.get("sub_sigma_algebra"), @probability_measure.thm("SIGMA_ALGEBRA_INTER")]))
  thm_store.set("SUB_SIGMA_ALGEBRA_INTER", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ G : ((A) -> Bool) -> Bool, ∀ a : (A) -> Bool, ∀ b : (A) -> Bool, sub_sigma_algebra(p, G) && IN(a, G) && IN(b, G) → IN(INTER(a, b), G)"), t26))
}

///|
/// SUB_SIGMA_ALGEBRA_UNION
fn step_11() -> Unit raise {
  let t27 = @meson.meson_tac(@list.List([thm_store.get("sub_sigma_algebra"), @probability_measure.thm("SIGMA_ALGEBRA_UNION")]))
  thm_store.set("SUB_SIGMA_ALGEBRA_UNION", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ G : ((A) -> Bool) -> Bool, ∀ a : (A) -> Bool, ∀ b : (A) -> Bool, sub_sigma_algebra(p, G) && IN(a, G) && IN(b, G) → IN(UNION(a, b), G)"), t27))
}

///|
/// SUB_SIGMA_ALGEBRA_DIFF
fn step_12() -> Unit raise {
  let t28 = @meson.meson_tac(@list.List([thm_store.get("sub_sigma_algebra"), @probability_measure.thm("SIGMA_ALGEBRA_DIFF")]))
  thm_store.set("SUB_SIGMA_ALGEBRA_DIFF", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ G : ((A) -> Bool) -> Bool, ∀ a : (A) -> Bool, ∀ b : (A) -> Bool, sub_sigma_algebra(p, G) && IN(a, G) && IN(b, G) → IN(DIFF(a, b), G)"), t28))
}

///|
/// SUB_SIGMA_ALGEBRA_COMPL
fn step_13() -> Unit raise {
  let t34 = @meson.asm_meson_tac(@list.List([thm_store.get("sub_sigma_algebra"), @probability_measure.thm("SIGMA_ALGEBRA_COMPL")]))
  let t33 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("sub_sigma_algebra")])), @tactics.all_tac])
  let t32 = @tactics.subgoal_then(@term_syntax.parse_term("prob_carrier((p : Prob_space[A])) == UNIONS((G : ((A) -> Bool) -> Bool))"), (x29 : @kernel.Thm) => @tactics.subst1_tac(x29))
  let t35 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t32), t33), t34)
  thm_store.set("SUB_SIGMA_ALGEBRA_COMPL", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ G : ((A) -> Bool) -> Bool, ∀ a : (A) -> Bool, sub_sigma_algebra(p, G) && IN(a, G) → IN(DIFF(prob_carrier(p), a), G)"), t35))
}

///|
/// filtration
fn step_14() -> Unit raise {
  thm_store.set("filtration", @pair.new_definition(@term_syntax.parse_term("(filtration : (Prob_space[A], (Num, (A) -> Bool) -> Bool) -> Bool)((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool)) == ((∀ n : Num, sub_sigma_algebra(p, FF(n))) && (∀ m : Num, ∀ n : Num, m <= n → SUBSET(FF(m), FF(n))))")))
}

///|
/// adapted
fn step_15() -> Unit raise {
  thm_store.set("adapted", @pair.new_definition(@term_syntax.parse_term("(adapted : (Prob_space[A], (Num, (A) -> Bool) -> Bool, (Num, A) -> Real) -> Bool)((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool), (X : (Num, A) -> Real)) == (∀ n : Num, measurable_wrt(p, FF(n), X(n)))")))
}

///|
/// simple_adapted
fn step_16() -> Unit raise {
  thm_store.set("simple_adapted", @pair.new_definition(@term_syntax.parse_term("(simple_adapted : (Prob_space[A], (Num, (A) -> Bool) -> Bool, (Num, A) -> Real) -> Bool)((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool), (X : (Num, A) -> Real)) == (adapted(p, FF, X) && (∀ n : Num, FINITE({X(n, (x : A)) | IN(x, prob_carrier(p))})))")))
}

///|
/// natural_filtration
fn step_17() -> Unit raise {
  thm_store.set("natural_filtration", @pair.new_definition(@term_syntax.parse_term("(natural_filtration : (Prob_space[A], (Num, A) -> Real, Num, (A) -> Bool) -> Bool)((p : Prob_space[A]), (X : (Num, A) -> Real), (n : Num)) == sigma_generated(prob_carrier(p), UNIONS(IMAGE((k : Num) => {{(x : A) | IN(x, prob_carrier(p)) && X(k, x) <= (v : Real)} | IN(v, UNIV)}, op_dot_dot(0, n))))")))
}

///|
/// simple_martingale
fn step_18() -> Unit raise {
  thm_store.set("simple_martingale", @pair.new_definition(@term_syntax.parse_term("(simple_martingale : (Prob_space[A], (Num, (A) -> Bool) -> Bool, (Num, A) -> Real) -> Bool)((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool), (X : (Num, A) -> Real)) == (filtration(p, FF) && simple_adapted(p, FF, X) && (∀ n : Num, simple_rv(p, X(n))) && (∀ n : Num, ∀ a : (A) -> Bool, IN(a, FF(n)) → simple_expectation(p, (x : A) => X(SUC(n), x) * indicator_fn(a, x)) == simple_expectation(p, (x : A) => X(n, x) * indicator_fn(a, x))))")))
}

///|
/// simple_submartingale
fn step_19() -> Unit raise {
  thm_store.set("simple_submartingale", @pair.new_definition(@term_syntax.parse_term("(simple_submartingale : (Prob_space[A], (Num, (A) -> Bool) -> Bool, (Num, A) -> Real) -> Bool)((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool), (X : (Num, A) -> Real)) == (filtration(p, FF) && simple_adapted(p, FF, X) && (∀ n : Num, simple_rv(p, X(n))) && (∀ n : Num, ∀ a : (A) -> Bool, IN(a, FF(n)) → simple_expectation(p, (x : A) => X(n, x) * indicator_fn(a, x)) <= simple_expectation(p, (x : A) => X(SUC(n), x) * indicator_fn(a, x))))")))
}

///|
/// simple_supermartingale
fn step_20() -> Unit raise {
  thm_store.set("simple_supermartingale", @pair.new_definition(@term_syntax.parse_term("(simple_supermartingale : (Prob_space[A], (Num, (A) -> Bool) -> Bool, (Num, A) -> Real) -> Bool)((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool), (X : (Num, A) -> Real)) == (filtration(p, FF) && simple_adapted(p, FF, X) && (∀ n : Num, simple_rv(p, X(n))) && (∀ n : Num, ∀ a : (A) -> Bool, IN(a, FF(n)) → simple_expectation(p, (x : A) => X(SUC(n), x) * indicator_fn(a, x)) <= simple_expectation(p, (x : A) => X(n, x) * indicator_fn(a, x))))")))
}

///|
/// SIMPLE_MARTINGALE_IMP_SUBMARTINGALE
fn step_21() -> Unit raise {
  let t36 = @meson.meson_tac(@list.List([@realax.thm("REAL_LE_REFL")]))
  let t37 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("simple_martingale"), thm_store.get("simple_submartingale")])), t36)
  thm_store.set("SIMPLE_MARTINGALE_IMP_SUBMARTINGALE", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, simple_martingale(p, FF, X) → simple_submartingale(p, FF, X)"), t37))
}

///|
/// SIMPLE_MARTINGALE_IMP_SUPERMARTINGALE
fn step_22() -> Unit raise {
  let t38 = @meson.meson_tac(@list.List([@realax.thm("REAL_LE_REFL")]))
  let t39 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("simple_martingale"), thm_store.get("simple_supermartingale")])), t38)
  thm_store.set("SIMPLE_MARTINGALE_IMP_SUPERMARTINGALE", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, simple_martingale(p, FF, X) → simple_supermartingale(p, FF, X)"), t39))
}

///|
/// SIMPLE_MARTINGALE_SUB_SUPER
fn step_23() -> Unit raise {
  let t40 = @meson.meson_tac(@list.List([@realax.thm("REAL_LE_ANTISYM")]))
  let t41 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("simple_submartingale"), thm_store.get("simple_supermartingale"), thm_store.get("simple_martingale")])), t40)
  let t42 = @list.List([@meson.meson_tac(@list.List([thm_store.get("SIMPLE_MARTINGALE_IMP_SUBMARTINGALE"), thm_store.get("SIMPLE_MARTINGALE_IMP_SUPERMARTINGALE")])), t41])
  let t43 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.eq_tac), t42)
  thm_store.set("SIMPLE_MARTINGALE_SUB_SUPER", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, simple_martingale(p, FF, X) == (simple_submartingale(p, FF, X) && simple_supermartingale(p, FF, X))"), t43))
}

///|
/// FILTRATION_MONO
fn step_24() -> Unit raise {
  let t44 = @simp.simp_tac(@list.List([thm_store.get("filtration")]))
  thm_store.set("FILTRATION_MONO", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ m : Num, ∀ n : Num, filtration(p, FF) && m <= n → SUBSET(FF(m), FF(n))"), t44))
}

///|
/// SIMPLE_MARTINGALE_CONST
fn step_25() -> Unit raise {
  let t55 = @simp.rewrite_tac(@list.List([@expectation.thm("SIMPLE_RV_CONST")]))
  let t52 = @sets.set_tac(@list.List([]))
  let t53 = @tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("SUBSET({(c : Real) | x : A | IN(x, prob_carrier((p : Prob_space[A])))}, {c})"), fn(x50 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x50
    @meson.meson_tac(@list.List([th, @sets.thm("FINITE_SUBSET"), @sets.thm("FINITE_SING")]))
  }), t52)
  let t49 = @meson.asm_meson_tac(@list.List([thm_store.get("filtration")]))
  let t54 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(thm_store.get("MEASURABLE_WRT_CONST"))), t49), t53])
  let t48 = @tactics.try_tac(@tactics.beta_tac)
  let t56 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("simple_adapted"), thm_store.get("adapted")])), t48), @tactics.conj_tac), t54), t55])
  let t47 = @simp.asm_rewrite_tac(@list.List([]))
  let t46 = @tactics.try_tac(@tactics.beta_tac)
  let t45 = @simp.rewrite_tac(@list.List([thm_store.get("simple_martingale")]))
  let t57 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t45), t46), t47), @tactics.conj_tac), t56)
  thm_store.set("SIMPLE_MARTINGALE_CONST", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ c : Real, filtration(p, FF) → simple_martingale(p, FF, (n : Num) => (x : A) => c)"), t57))
}

///|
/// stopping_time
fn step_26() -> Unit raise {
  thm_store.set("stopping_time", @pair.new_definition(@term_syntax.parse_term("(stopping_time : (Prob_space[A], (Num, (A) -> Bool) -> Bool, (A) -> Num) -> Bool)((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool), (tau : (A) -> Num)) == (∀ n : Num, IN({(x : A) | IN(x, prob_carrier(p)) && tau(x) <= n}, FF(n)))")))
}

///|
/// bounded_stopping_time
fn step_27() -> Unit raise {
  thm_store.set("bounded_stopping_time", @pair.new_definition(@term_syntax.parse_term("(bounded_stopping_time : (Prob_space[A], (Num, (A) -> Bool) -> Bool, (A) -> Num, Num) -> Bool)((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool), (tau : (A) -> Num), (N : Num)) == (stopping_time(p, FF, tau) && (∀ x : A, IN(x, prob_carrier(p)) → tau(x) <= N))")))
}

///|
/// SIMPLE_MARTINGALE_EXPECTATION_CONST
fn step_28() -> Unit raise {
  let t69 = @simp.asm_simp_tac(@list.List([]))
  let t68 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("filtration"), thm_store.get("SUB_SIGMA_ALGEBRA_CARRIER_IN")])), @tactics.all_tac])
  let t67 = @tactics.subgoal_then(@term_syntax.parse_term("IN(prob_carrier((p : Prob_space[A])), (FF : (Num, (A) -> Bool) -> Bool)((n : Num)))"), (x64 : @kernel.Thm) => @tactics.assume_tac(x64))
  let t63 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@expectation.thm("SIMPLE_EXPECTATION_MUL_INDICATOR_CARRIER"))]))
  let t62 = @tactics.subgoal_then(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), (X : (Num, A) -> Real)(SUC((n : Num)))) == simple_expectation(p, X(n))"), fn(x60 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x60
    @simp.asm_rewrite_tac(@list.List([th]))
  })
  let t59 = @simp.rewrite_tac(@list.List([]))
  let t58 = @tactics.repeat_tac(@tactics.gen_tac)
  let t70 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("simple_martingale")])), t58), @tactics.strip_tac), @nums.induct_tac), t59), t62), t63), t67), t68), t69)
  thm_store.set("SIMPLE_MARTINGALE_EXPECTATION_CONST", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, simple_martingale(p, FF, X) → (∀ n : Num, simple_expectation(p, X(n)) == simple_expectation(p, X(0)))"), t70))
}

///|
/// SIMPLE_SUBMARTINGALE_EXPECTATION_MONO
fn step_29() -> Unit raise {
  let t78 = @simp.asm_simp_tac(@list.List([]))
  let t77 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("filtration"), thm_store.get("SUB_SIGMA_ALGEBRA_CARRIER_IN")])), @tactics.all_tac])
  let t76 = @tactics.subgoal_then(@term_syntax.parse_term("IN(prob_carrier((p : Prob_space[A])), (FF : (Num, (A) -> Bool) -> Bool)((n : Num)))"), (x73 : @kernel.Thm) => @tactics.assume_tac(x73))
  let t72 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@expectation.thm("SIMPLE_EXPECTATION_MUL_INDICATOR_CARRIER"))]))
  let t71 = @tactics.repeat_tac(@tactics.gen_tac)
  let t79 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("simple_submartingale")])), t71), @tactics.strip_tac), @tactics.gen_tac), t72), t76), t77), t78)
  thm_store.set("SIMPLE_SUBMARTINGALE_EXPECTATION_MONO", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, simple_submartingale(p, FF, X) → (∀ n : Num, simple_expectation(p, X(n)) <= simple_expectation(p, X(SUC(n))))"), t79))
}

///|
/// SIMPLE_SUPERMARTINGALE_EXPECTATION_MONO
fn step_30() -> Unit raise {
  let t87 = @simp.asm_simp_tac(@list.List([]))
  let t86 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("filtration"), thm_store.get("SUB_SIGMA_ALGEBRA_CARRIER_IN")])), @tactics.all_tac])
  let t85 = @tactics.subgoal_then(@term_syntax.parse_term("IN(prob_carrier((p : Prob_space[A])), (FF : (Num, (A) -> Bool) -> Bool)((n : Num)))"), (x82 : @kernel.Thm) => @tactics.assume_tac(x82))
  let t81 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@expectation.thm("SIMPLE_EXPECTATION_MUL_INDICATOR_CARRIER"))]))
  let t80 = @tactics.repeat_tac(@tactics.gen_tac)
  let t88 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("simple_supermartingale")])), t80), @tactics.strip_tac), @tactics.gen_tac), t81), t85), t86), t87)
  thm_store.set("SIMPLE_SUPERMARTINGALE_EXPECTATION_MONO", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, simple_supermartingale(p, FF, X) → (∀ n : Num, simple_expectation(p, X(SUC(n))) <= simple_expectation(p, X(n)))"), t88))
}

///|
/// SIMPLE_SUBMARTINGALE_EXPECTATION_INCREASING
fn step_31() -> Unit raise {
  let t98 = @simp.simp_tac(@list.List([]))
  let t96 = @kernel.assume_rule(@term_syntax.parse_term("simple_submartingale((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool), (X : (Num, A) -> Real))"))
  let t97 = @drule.match_mp(thm_store.get("SIMPLE_SUBMARTINGALE_EXPECTATION_MONO"))(t96)
  let t99 = @tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(m : Num) + (j : Num)"), t97)), t98)
  let t100 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t99])
  let t95 = @tactics.exists_tac(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), (X : (Num, A) -> Real)((m : Num) + (j : Num)))"))
  let t94 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t101 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES")])), t94), t95), @tactics.conj_tac), t100)
  let t102 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES")])), @calc_rat.real_arith_tac), t101])
  let t92 = @term_syntax.parse_term("(j : Num)")
  let t93 = @tactics.spec_tac(@term_syntax.parse_term("(k : Num)"), t92)
  let t91 = @simp.asm_rewrite_tac(@list.List([]))
  let t90 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(n : Num) - (m : Num)")), @int.asm_arith_tac), @tactics.all_tac])
  let t89 = @tactics.subgoal_then(@term_syntax.parse_term("∃ k : Num, (n : Num) == (m : Num) + k"), @tactics.choose_tac)
  let t103 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t89), t90), t91), t93), @nums.induct_tac), t102)
  thm_store.set("SIMPLE_SUBMARTINGALE_EXPECTATION_INCREASING", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, simple_submartingale(p, FF, X) → (∀ m : Num, ∀ n : Num, m <= n → simple_expectation(p, X(m)) <= simple_expectation(p, X(n)))"), t103))
}

///|
/// SIMPLE_SUPERMARTINGALE_EXPECTATION_DECREASING
fn step_32() -> Unit raise {
  let t114 = @simp.asm_rewrite_tac(@list.List([]))
  let t113 = @simp.simp_tac(@list.List([]))
  let t111 = @kernel.assume_rule(@term_syntax.parse_term("simple_supermartingale((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool), (X : (Num, A) -> Real))"))
  let t112 = @drule.match_mp(thm_store.get("SIMPLE_SUPERMARTINGALE_EXPECTATION_MONO"))(t111)
  let t115 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(m : Num) + (j : Num)"), t112)), t113), t114])
  let t110 = @tactics.exists_tac(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), (X : (Num, A) -> Real)((m : Num) + (j : Num)))"))
  let t109 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t116 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES")])), t109), t110), @tactics.conj_tac), t115)
  let t117 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES")])), @calc_rat.real_arith_tac), t116])
  let t107 = @term_syntax.parse_term("(j : Num)")
  let t108 = @tactics.spec_tac(@term_syntax.parse_term("(k : Num)"), t107)
  let t106 = @simp.asm_rewrite_tac(@list.List([]))
  let t105 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(n : Num) - (m : Num)")), @int.asm_arith_tac), @tactics.all_tac])
  let t104 = @tactics.subgoal_then(@term_syntax.parse_term("∃ k : Num, (n : Num) == (m : Num) + k"), @tactics.choose_tac)
  let t118 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t104), t105), t106), t108), @nums.induct_tac), t117)
  thm_store.set("SIMPLE_SUPERMARTINGALE_EXPECTATION_DECREASING", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, simple_supermartingale(p, FF, X) → (∀ m : Num, ∀ n : Num, m <= n → simple_expectation(p, X(n)) <= simple_expectation(p, X(m)))"), t118))
}

///|
/// SIMPLE_MARTINGALE_COND_EXP
fn step_33() -> Unit raise {
  let t119 = @meson.meson_tac(@list.List([]))
  let t120 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("simple_martingale")])), t119)
  thm_store.set("SIMPLE_MARTINGALE_COND_EXP", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, simple_martingale(p, FF, X) → (∀ n : Num, ∀ a : (A) -> Bool, IN(a, FF(n)) → simple_expectation(p, (x : A) => X(SUC(n), x) * indicator_fn(a, x)) == simple_expectation(p, (x : A) => X(n, x) * indicator_fn(a, x)))"), t120))
}

///|
/// martingale_transform
fn step_34() -> Unit raise {
  thm_store.set("martingale_transform", @pair.new_definition(@term_syntax.parse_term("(martingale_transform : ((Num, A) -> Real, (Num, A) -> Real, Num, A) -> Real)((H : (Num, A) -> Real), (X : (Num, A) -> Real), (n : Num), (x : A)) == sum(op_dot_dot(0, n - 1), (i : Num) => H(i, x) * (X(i + 1, x) - X(i, x)))")))
}

///|
/// predictable
fn step_35() -> Unit raise {
  thm_store.set("predictable", @pair.new_definition(@term_syntax.parse_term("(predictable : (Prob_space[A], (Num, (A) -> Bool) -> Bool, (Num, A) -> Real) -> Bool)((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool), (H : (Num, A) -> Real)) == (simple_rv_wrt(p, FF(0), H(0)) && (∀ n : Num, simple_rv_wrt(p, FF(n), H(SUC(n)))))")))
}

///|
/// stopped_process
fn step_36() -> Unit raise {
  thm_store.set("stopped_process", @pair.new_definition(@term_syntax.parse_term("(stopped_process : ((Num, A) -> Real, (A) -> Num, Num, A) -> Real)((X : (Num, A) -> Real), (tau : (A) -> Num), (n : Num), (x : A)) == X(MIN(n, tau(x)), x)")))
}

///|
/// STOPPING_TIME_INDICATOR_PREDICTABLE
fn step_37() -> Unit raise {
  let t127 = @sets.set_tac(@list.List([@arith.thm("NOT_LE"), @arith.thm("GT")]))
  let t128 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("EQ_IMP")), @tactics.ap_thm_tac), @tactics.ap_term_tac), t127)
  let t126 = @simp.asm_rewrite_tac(@list.List([]))
  let t129 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SUB_SIGMA_ALGEBRA_COMPL")), t126), t128])
  let t125 = @tactics.subgoal_then(@term_syntax.parse_term("IN(DIFF(prob_carrier((p : Prob_space[A])), {(x : A) | IN(x, prob_carrier(p)) && (tau : (A) -> Num)(x) <= (n : Num)}), (FF : (Num, (A) -> Bool) -> Bool)(n))"), (x122 : @kernel.Thm) => @tactics.mp_tac(x122))
  let t121 = @tactics.repeat_tac(@tactics.gen_tac)
  let t130 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("stopping_time"), thm_store.get("filtration")])), t121), @tactics.strip_tac), @tactics.gen_tac), t125), t129)
  thm_store.set("STOPPING_TIME_INDICATOR_PREDICTABLE", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ tau : (A) -> Num, stopping_time(p, FF, tau) && filtration(p, FF) → (∀ n : Num, IN({(x : A) | IN(x, prob_carrier(p)) && tau(x) > n}, FF(n)))"), t130))
}

///|
/// STOPPED_PROCESS_ZERO
fn step_38() -> Unit raise {
  let t131 = @simp.rewrite_tac(@list.List([thm_store.get("stopped_process"), @arith.thm("MIN"), @arith.thm("LE_0")]))
  thm_store.set("STOPPED_PROCESS_ZERO", @tactics.prove(@term_syntax.parse_term("∀ X : (Num, A) -> Real, ∀ tau : (A) -> Num, ∀ x : A, stopped_process(X, tau, 0, x) == X(0, x)"), t131))
}

///|
/// STOPPED_PROCESS_INCREMENT
fn step_39() -> Unit raise {
  let t153 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("MIN")])), @int.asm_arith_tac), @tactics.all_tac])
  let t152 = @tactics.subgoal_then(@term_syntax.parse_term("MIN((n : Num), (tau : (A) -> Num)((x : A))) == tau(x)"), (x149 : @kernel.Thm) => @tactics.subst1_tac(x149))
  let t148 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("MIN")])), @int.asm_arith_tac), @tactics.all_tac])
  let t147 = @tactics.subgoal_then(@term_syntax.parse_term("MIN(SUC((n : Num)), (tau : (A) -> Num)((x : A))) == tau(x)"), (x144 : @kernel.Thm) => @tactics.subst1_tac(x144))
  let t154 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t147), t148), t152), t153), @calc_rat.real_arith_tac)
  let t143 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("MIN")])), @int.asm_arith_tac), @tactics.all_tac])
  let t142 = @tactics.subgoal_then(@term_syntax.parse_term("MIN((n : Num), (tau : (A) -> Num)((x : A))) == n"), (x139 : @kernel.Thm) => @tactics.subst1_tac(x139))
  let t138 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("MIN")])), @int.asm_arith_tac), @tactics.all_tac])
  let t137 = @tactics.subgoal_then(@term_syntax.parse_term("MIN(SUC((n : Num)), (tau : (A) -> Num)((x : A))) == SUC(n)"), (x134 : @kernel.Thm) => @tactics.subst1_tac(x134))
  let t155 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t137), t138), t142), t143), @calc_rat.real_arith_tac), t154])
  let t133 = @class.asm_cases_tac(@term_syntax.parse_term("(tau : (A) -> Num)((x : A)) > (n : Num)"))
  let t132 = @simp.rewrite_tac(@list.List([thm_store.get("stopped_process")]))
  let t156 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t132), t133), t155)
  thm_store.set("STOPPED_PROCESS_INCREMENT", @tactics.prove(@term_syntax.parse_term("∀ X : (Num, A) -> Real, ∀ tau : (A) -> Num, ∀ n : Num, ∀ x : A, stopped_process(X, tau, SUC(n), x) - stopped_process(X, tau, n, x) == (if tau(x) > n { X(SUC(n), x) - X(n, x) } else { real_of_num(0) })"), t156))
}

///|
/// SIMPLE_RV_STOPPING_TIME_INDICATOR
fn step_40() -> Unit raise {
  let t170 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t169 = @simp.rewrite_tac(@list.List([thm_store.get("sub_sigma_algebra")]))
  let t168 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("filtration")])), @tactics.all_tac])
  let t171 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.disch_tac, @tactics.subgoal_then(@term_syntax.parse_term("sub_sigma_algebra((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool)((n : Num)))"), (x165 : @kernel.Thm) => @tactics.mp_tac(x165))), t168), t169), t170)
  let t172 = @list.List([@simp.asm_simp_tac(@list.List([thm_store.get("STOPPING_TIME_INDICATOR_PREDICTABLE")])), t171])
  let t164 = @tactics.subgoal_then(@term_syntax.parse_term("IN({(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (tau : (A) -> Num)(x) > (n : Num)}, (FF : (Num, (A) -> Bool) -> Bool)(n))"), (x161 : @kernel.Thm) => @tactics.mp_tac(x161))
  let t160 = @tactics.subgoal_then(@term_syntax.parse_term("IN({(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (tau : (A) -> Num)(x) > (n : Num)}, prob_events(p))"), fn(x158 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x158
    @simp.rewrite_tac(@list.List([th]))
  })
  let t157 = @tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_INDICATOR"))
  let t173 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t157), t160), t164), t172)
  thm_store.set("SIMPLE_RV_STOPPING_TIME_INDICATOR", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ tau : (A) -> Num, stopping_time(p, FF, tau) && filtration(p, FF) → (∀ n : Num, simple_rv(p, indicator_fn({(x : A) | IN(x, prob_carrier(p)) && tau(x) > n})))"), t173))
}

///|
/// SIMPLE_RV_EXT
fn step_41() -> Unit raise {
  let t186 = @simp.asm_rewrite_tac(@list.List([]))
  let t185 = @meson.asm_meson_tac(@list.List([]))
  let t187 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM")])), t185), t186])
  let t188 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("{(f : (A) -> Real)((x : A)) | IN(x, prob_carrier((p : Prob_space[A])))} == {(g : (A) -> Real)((x : A)) | IN(x, prob_carrier(p))}"), (x182 : @kernel.Thm) => @tactics.subst1_tac(x182)), t187)
  let t180 = @simp.asm_rewrite_tac(@list.List([]))
  let t179 = @meson.asm_meson_tac(@list.List([]))
  let t181 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM")])), t179), t180])
  let t178 = @tactics.subgoal_then(@term_syntax.parse_term("{(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (f : (A) -> Real)(x) <= (a : Real)} == {(x : A) | IN(x, prob_carrier(p)) && (g : (A) -> Real)(x) <= a}"), (x175 : @kernel.Thm) => @tactics.subst1_tac(x175))
  let t189 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(a : Real)")), t178), t181), t188])
  let t174 = @simp.rewrite_tac(@list.List([@expectation.thm("simple_rv"), @random_variables.thm("random_variable")]))
  let t190 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t174), @tactics.strip_tac), @tactics.conj_tac), t189)
  thm_store.set("SIMPLE_RV_EXT", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ f : (A) -> Real, ∀ g : (A) -> Real, (∀ x : A, IN(x, prob_carrier(p)) → f(x) == g(x)) && simple_rv(p, g) → simple_rv(p, f)"), t190))
}

///|
/// SIMPLE_RV_STOPPED_PROCESS
fn step_42() -> Unit raise {
  let t207 = @meson.asm_meson_tac(@list.List([thm_store.get("SIMPLE_RV_STOPPING_TIME_INDICATOR")]))
  let t206 = @simp.asm_rewrite_tac(@list.List([]))
  let t205 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t208 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_SUB")), t205), t206), t207])
  let t204 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t209 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_MUL")), t204), @tactics.conj_tac), t208)
  let t210 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t209])
  let t203 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t211 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_ADD")), t203), @tactics.conj_tac), t210)
  let t202 = @simp.asm_rewrite_tac(@list.List([]))
  let t201 = @simp.rewrite_tac(@list.List([@random_variables.thm("indicator_fn"), @sets.thm("IN_ELIM_THM")]))
  let t197 = @term_syntax.parse_term("(x : A)")
  let t198 = @term_syntax.parse_term("(n : Num)")
  let t199 = @term_syntax.parse_term("(tau : (A) -> Num)")
  let t200 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(X : (Num, A) -> Real)"), t199, t198, t197]), thm_store.get("STOPPED_PROCESS_INCREMENT")))
  let t212 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : A)")), @tactics.disch_tac), @tactics.beta_tac), t200), t201), t202), @class.cond_cases_tac), @calc_rat.real_arith_tac), t211])
  let t196 = @tactics.exists_tac(@term_syntax.parse_term("(x : A) => stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num), (n : Num), x) + (X(SUC(n), x) - X(n, x)) * indicator_fn({(y : A) | IN(y, prob_carrier((p : Prob_space[A]))) && tau(y) > n}, x)"))
  let t213 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SIMPLE_RV_EXT")), t196), @tactics.conj_tac), t212)
  let t194 = @simp.asm_rewrite_tac(@list.List([]))
  let t195 = @list.List([@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), thm_store.get("STOPPED_PROCESS_ZERO")])), t194])
  let t214 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num), 0) == X(0)"), (x191 : @kernel.Thm) => @tactics.subst1_tac(x191)), t195), t213])
  let t215 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), @nums.induct_tac), t214)
  thm_store.set("SIMPLE_RV_STOPPED_PROCESS", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, ∀ tau : (A) -> Num, (∀ n : Num, simple_rv(p, X(n))) && stopping_time(p, FF, tau) && filtration(p, FF) → (∀ n : Num, simple_rv(p, stopped_process(X, tau, n)))"), t215))
}

///|
/// SIMPLE_DOOB_OPTIONAL_STOPPING_BOUNDED
fn step_43() -> Unit raise {
  let t305 = @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @calc_rat.real_arith_tac)
  let t303 = @simp.simp_tac(@list.List([]))
  let t300 = @meson.asm_meson_tac(@list.List([thm_store.get("SIMPLE_RV_STOPPING_TIME_INDICATOR")]))
  let t299 = @simp.asm_rewrite_tac(@list.List([]))
  let t298 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t301 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_SUB")), t298), t299), t300])
  let t297 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t302 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_MUL")), t297), @tactics.conj_tac), t301)
  let t304 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("SIMPLE_RV_STOPPED_PROCESS")])), t302])), t303])
  let t294 = @term_syntax.parse_term("(x : A) => ((X : (Num, A) -> Real)(SUC((n : Num)), x) - X(n, x)) * indicator_fn({(y : A) | IN(y, prob_carrier((p : Prob_space[A]))) && (tau : (A) -> Num)(y) > n}, x)")
  let t295 = @term_syntax.parse_term("stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num), (n : Num))")
  let t296 = @tactics.mp_tac(@equal.beta_rule(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t295, t294]), @expectation.thm("SIMPLE_EXPECTATION_ADD"))))
  let t292 = @simp.asm_rewrite_tac(@list.List([]))
  let t291 = @simp.rewrite_tac(@list.List([@random_variables.thm("indicator_fn"), @sets.thm("IN_ELIM_THM")]))
  let t287 = @term_syntax.parse_term("(x : A)")
  let t288 = @term_syntax.parse_term("(n : Num)")
  let t289 = @term_syntax.parse_term("(tau : (A) -> Num)")
  let t290 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(X : (Num, A) -> Real)"), t289, t288, t287]), thm_store.get("STOPPED_PROCESS_INCREMENT")))
  let t286 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t293 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_EXPECTATION_EXT")), t286), @tactics.disch_tac), @tactics.beta_tac), t290), t291), t292), @class.cond_cases_tac), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t306 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num), SUC((n : Num)))) == simple_expectation(p, (x : A) => stopped_process(X, tau, n, x) + (X(SUC(n), x) - X(n, x)) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && tau(y) > n}, x))"), (x283 : @kernel.Thm) => @tactics.subst1_tac(x283)), t293), t296), @tactics.ants_tac), t304), t305])
  let t307 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num), SUC((n : Num)))) == simple_expectation(p, stopped_process(X, tau, n)) + simple_expectation(p, (x : A) => (X(SUC(n), x) - X(n, x)) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && tau(y) > n}, x))"), (x280 : @kernel.Thm) => @tactics.subst1_tac(x280)), t306)
  let t279 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_SUB_REFL")]))
  let t277 = @simp.asm_rewrite_tac(@list.List([]))
  let t278 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_EXPECTATION_SUB")), t277), @tactics.all_tac])
  let t276 = @tactics.subgoal_then(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)(SUC((n : Num)), x) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && (tau : (A) -> Num)(y) > n}, x) - X(n, x) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && tau(y) > n}, x)) == simple_expectation(p, (x : A) => X(SUC(n), x) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && tau(y) > n}, x)) - simple_expectation(p, (x : A) => X(n, x) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && tau(y) > n}, x))"), (x273 : @kernel.Thm) => @tactics.subst1_tac(x273))
  let t270 = @meson.asm_meson_tac(@list.List([thm_store.get("SIMPLE_RV_STOPPING_TIME_INDICATOR")]))
  let t271 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t270])
  let t269 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t272 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_MUL")), t269), @tactics.conj_tac), t271), @tactics.all_tac])
  let t268 = @tactics.subgoal_then(@term_syntax.parse_term("simple_rv((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)((n : Num), x) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && (tau : (A) -> Num)(y) > n}, x))"), (x265 : @kernel.Thm) => @tactics.assume_tac(x265))
  let t262 = @meson.asm_meson_tac(@list.List([thm_store.get("SIMPLE_RV_STOPPING_TIME_INDICATOR")]))
  let t263 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t262])
  let t261 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t264 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_MUL")), t261), @tactics.conj_tac), t263), @tactics.all_tac])
  let t260 = @tactics.subgoal_then(@term_syntax.parse_term("simple_rv((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)(SUC((n : Num)), x) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && (tau : (A) -> Num)(y) > n}, x))"), (x257 : @kernel.Thm) => @tactics.assume_tac(x257))
  let t254 = @term_syntax.parse_term("(c : Real)")
  let t255 = @tactics.spec_tac(@term_syntax.parse_term("indicator_fn({(y : A) | IN(y, prob_carrier((p : Prob_space[A]))) && (tau : (A) -> Num)(y) > (n : Num)}, (x : A))"), t254)
  let t253 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t256 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_EXPECTATION_EXT")), t253), @tactics.disch_tac), @tactics.beta_tac), t255), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t308 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), (x : A) => ((X : (Num, A) -> Real)(SUC((n : Num)), x) - X(n, x)) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && (tau : (A) -> Num)(y) > n}, x)) == simple_expectation(p, (x : A) => X(SUC(n), x) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && tau(y) > n}, x) - X(n, x) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && tau(y) > n}, x))"), (x250 : @kernel.Thm) => @tactics.subst1_tac(x250)), t256), t260), t264), t268), t272), t276), t278), t279), t307])
  let t249 = @tactics.subgoal_then(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), (x : A) => ((X : (Num, A) -> Real)(SUC((n : Num)), x) - X(n, x)) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && (tau : (A) -> Num)(y) > n}, x)) == real_of_num(0)"), (x246 : @kernel.Thm) => @tactics.assume_tac(x246))
  let t245 = @list.List([@simp.asm_simp_tac(@list.List([])), @tactics.all_tac])
  let t244 = @tactics.subgoal_then(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)(SUC((n : Num)), x) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && (tau : (A) -> Num)(y) > n}, x)) == simple_expectation(p, (x : A) => X(n, x) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && tau(y) > n}, x))"), (x241 : @kernel.Thm) => @tactics.assume_tac(x241))
  let t240 = @list.List([@simp.asm_simp_tac(@list.List([thm_store.get("STOPPING_TIME_INDICATOR_PREDICTABLE")])), @tactics.all_tac])
  let t239 = @tactics.subgoal_then(@term_syntax.parse_term("IN({(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (tau : (A) -> Num)(x) > (n : Num)}, (FF : (Num, (A) -> Bool) -> Bool)(n))"), (x236 : @kernel.Thm) => @tactics.assume_tac(x236))
  let t309 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t239), t240), t244), t245), t249), t308)
  let t310 = @list.List([@tactics.then_tac(@tactics.ap_term_tac, @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), thm_store.get("STOPPED_PROCESS_ZERO")]))), t309])
  let t235 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("bounded_stopping_time")])), @tactics.all_tac])
  let t234 = @tactics.subgoal_then(@term_syntax.parse_term("stopping_time((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool), (tau : (A) -> Num))"), (x231 : @kernel.Thm) => @tactics.assume_tac(x231))
  let t230 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("simple_martingale")])), @tactics.all_tac])
  let t229 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, ∀ a : (A) -> Bool, IN(a, (FF : (Num, (A) -> Bool) -> Bool)(n)) → simple_expectation((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)(SUC(n), x) * indicator_fn(a, x)) == simple_expectation(p, (x : A) => X(n, x) * indicator_fn(a, x))"), (x226 : @kernel.Thm) => @tactics.assume_tac(x226))
  let t225 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("simple_martingale")])), @tactics.all_tac])
  let t224 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, simple_rv((p : Prob_space[A]), (X : (Num, A) -> Real)(n))"), (x221 : @kernel.Thm) => @tactics.assume_tac(x221))
  let t220 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("simple_martingale")])), @tactics.all_tac])
  let t219 = @tactics.subgoal_then(@term_syntax.parse_term("filtration((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool))"), (x216 : @kernel.Thm) => @tactics.assume_tac(x216))
  let t311 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t219), t220), t224), t225), t229), t230), t234), t235), @nums.induct_tac), t310)
  thm_store.set("SIMPLE_DOOB_OPTIONAL_STOPPING_BOUNDED", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, ∀ tau : (A) -> Num, ∀ N : Num, simple_martingale(p, FF, X) && bounded_stopping_time(p, FF, tau, N) → (∀ n : Num, simple_expectation(p, stopped_process(X, tau, n)) == simple_expectation(p, X(0)))"), t311))
}

///|
/// SIMPLE_SUBMARTINGALE_OPTIONAL_STOPPING_GE
fn step_44() -> Unit raise {
  let t398 = @simp.asm_rewrite_tac(@list.List([]))
  let t397 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t396 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("simple_submartingale")])), @tactics.all_tac])
  let t395 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n' : Num, ∀ a : (A) -> Bool, IN(a, (FF : (Num, (A) -> Bool) -> Bool)(n')) → simple_expectation((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)(n', x) * indicator_fn(a, x)) <= simple_expectation(p, (x : A) => X(SUC(n'), x) * indicator_fn(a, x))"), (x392 : @kernel.Thm) => @tactics.assume_tac(x392))
  let t391 = @list.List([@simp.asm_simp_tac(@list.List([thm_store.get("STOPPING_TIME_INDICATOR_PREDICTABLE")])), @tactics.all_tac])
  let t390 = @tactics.subgoal_then(@term_syntax.parse_term("IN({(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (tau : (A) -> Num)(x) > (n : Num)}, (FF : (Num, (A) -> Bool) -> Bool)(n))"), (x387 : @kernel.Thm) => @tactics.assume_tac(x387))
  let t386 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_SUB_LE")]))
  let t384 = @simp.asm_rewrite_tac(@list.List([]))
  let t385 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_EXPECTATION_SUB")), t384), @tactics.all_tac])
  let t383 = @tactics.subgoal_then(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)(SUC((n : Num)), x) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && (tau : (A) -> Num)(y) > n}, x) - X(n, x) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && tau(y) > n}, x)) == simple_expectation(p, (x : A) => X(SUC(n), x) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && tau(y) > n}, x)) - simple_expectation(p, (x : A) => X(n, x) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && tau(y) > n}, x))"), (x380 : @kernel.Thm) => @tactics.subst1_tac(x380))
  let t377 = @meson.asm_meson_tac(@list.List([thm_store.get("SIMPLE_RV_STOPPING_TIME_INDICATOR")]))
  let t378 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t377])
  let t376 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t379 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_MUL")), t376), @tactics.conj_tac), t378), @tactics.all_tac])
  let t375 = @tactics.subgoal_then(@term_syntax.parse_term("simple_rv((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)((n : Num), x) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && (tau : (A) -> Num)(y) > n}, x))"), (x372 : @kernel.Thm) => @tactics.assume_tac(x372))
  let t369 = @meson.asm_meson_tac(@list.List([thm_store.get("SIMPLE_RV_STOPPING_TIME_INDICATOR")]))
  let t370 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t369])
  let t368 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t371 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_MUL")), t368), @tactics.conj_tac), t370), @tactics.all_tac])
  let t367 = @tactics.subgoal_then(@term_syntax.parse_term("simple_rv((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)(SUC((n : Num)), x) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && (tau : (A) -> Num)(y) > n}, x))"), (x364 : @kernel.Thm) => @tactics.assume_tac(x364))
  let t361 = @term_syntax.parse_term("(c : Real)")
  let t362 = @tactics.spec_tac(@term_syntax.parse_term("indicator_fn({(y : A) | IN(y, prob_carrier((p : Prob_space[A]))) && (tau : (A) -> Num)(y) > (n : Num)}, (x : A))"), t361)
  let t360 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t363 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_EXPECTATION_EXT")), t360), @tactics.disch_tac), @tactics.beta_tac), t362), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t359 = @tactics.subgoal_then(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), (x : A) => ((X : (Num, A) -> Real)(SUC((n : Num)), x) - X(n, x)) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && (tau : (A) -> Num)(y) > n}, x)) == simple_expectation(p, (x : A) => X(SUC(n), x) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && tau(y) > n}, x) - X(n, x) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && tau(y) > n}, x))"), (x356 : @kernel.Thm) => @tactics.subst1_tac(x356))
  let t399 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (c : Real) → (a : Real) <= a + c"))), t359), t363), t367), t371), t375), t379), t383), t385), t386), t390), t391), t395), t396), t397), t398)
  let t354 = @simp.simp_tac(@list.List([]))
  let t351 = @meson.asm_meson_tac(@list.List([thm_store.get("SIMPLE_RV_STOPPING_TIME_INDICATOR")]))
  let t350 = @simp.asm_rewrite_tac(@list.List([]))
  let t349 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t352 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_SUB")), t349), t350), t351])
  let t348 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t353 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_MUL")), t348), @tactics.conj_tac), t352)
  let t355 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("SIMPLE_RV_STOPPED_PROCESS")])), t353])), t354])
  let t345 = @term_syntax.parse_term("(x : A) => ((X : (Num, A) -> Real)(SUC((n : Num)), x) - X(n, x)) * indicator_fn({(y : A) | IN(y, prob_carrier((p : Prob_space[A]))) && (tau : (A) -> Num)(y) > n}, x)")
  let t346 = @term_syntax.parse_term("stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num), (n : Num))")
  let t347 = @tactics.mp_tac(@equal.beta_rule(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t346, t345]), @expectation.thm("SIMPLE_EXPECTATION_ADD"))))
  let t343 = @simp.asm_rewrite_tac(@list.List([]))
  let t342 = @simp.rewrite_tac(@list.List([@random_variables.thm("indicator_fn"), @sets.thm("IN_ELIM_THM")]))
  let t338 = @term_syntax.parse_term("(x : A)")
  let t339 = @term_syntax.parse_term("(n : Num)")
  let t340 = @term_syntax.parse_term("(tau : (A) -> Num)")
  let t341 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(X : (Num, A) -> Real)"), t340, t339, t338]), thm_store.get("STOPPED_PROCESS_INCREMENT")))
  let t337 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t344 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_EXPECTATION_EXT")), t337), @tactics.disch_tac), @tactics.beta_tac), t341), t342), t343), @class.cond_cases_tac), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t400 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num), SUC((n : Num)))) == simple_expectation(p, (x : A) => stopped_process(X, tau, n, x) + (X(SUC(n), x) - X(n, x)) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && tau(y) > n}, x))"), (x334 : @kernel.Thm) => @tactics.subst1_tac(x334)), t344), t347), @tactics.ants_tac), t355), t399])
  let t401 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num), SUC((n : Num)))) == simple_expectation(p, stopped_process(X, tau, n)) + simple_expectation(p, (x : A) => (X(SUC(n), x) - X(n, x)) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && tau(y) > n}, x))"), (x331 : @kernel.Thm) => @tactics.subst1_tac(x331)), t400)
  let t402 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t401])
  let t330 = @tactics.exists_tac(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num), (n : Num)))"))
  let t403 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS")), t330), @tactics.conj_tac), t402)
  let t329 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), thm_store.get("STOPPED_PROCESS_ZERO")]))
  let t404 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num), 0)) == simple_expectation(p, X(0))"), fn(x327 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x327
    @simp.rewrite_tac(@list.List([th, @realax.thm("REAL_LE_REFL")]))
  }), @tactics.ap_term_tac), t329), t403])
  let t326 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("bounded_stopping_time")])), @tactics.all_tac])
  let t325 = @tactics.subgoal_then(@term_syntax.parse_term("stopping_time((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool), (tau : (A) -> Num))"), (x322 : @kernel.Thm) => @tactics.assume_tac(x322))
  let t321 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("simple_submartingale")])), @tactics.all_tac])
  let t320 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, simple_rv((p : Prob_space[A]), (X : (Num, A) -> Real)(n))"), (x317 : @kernel.Thm) => @tactics.assume_tac(x317))
  let t316 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("simple_submartingale")])), @tactics.all_tac])
  let t315 = @tactics.subgoal_then(@term_syntax.parse_term("filtration((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool))"), (x312 : @kernel.Thm) => @tactics.assume_tac(x312))
  let t405 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t315), t316), t320), t321), t325), t326), @nums.induct_tac), t404)
  thm_store.set("SIMPLE_SUBMARTINGALE_OPTIONAL_STOPPING_GE", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, ∀ tau : (A) -> Num, ∀ N : Num, simple_submartingale(p, FF, X) && bounded_stopping_time(p, FF, tau, N) → (∀ n : Num, simple_expectation(p, X(0)) <= simple_expectation(p, stopped_process(X, tau, n)))"), t405))
}

///|
/// SIMPLE_SUPERMARTINGALE_OPTIONAL_STOPPING_LE
fn step_45() -> Unit raise {
  let t495 = @simp.asm_rewrite_tac(@list.List([]))
  let t492 = @simp.asm_rewrite_tac(@list.List([]))
  let t491 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t490 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("simple_supermartingale")])), @tactics.all_tac])
  let t489 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n' : Num, ∀ a : (A) -> Bool, IN(a, (FF : (Num, (A) -> Bool) -> Bool)(n')) → simple_expectation((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)(SUC(n'), x) * indicator_fn(a, x)) <= simple_expectation(p, (x : A) => X(n', x) * indicator_fn(a, x))"), (x486 : @kernel.Thm) => @tactics.assume_tac(x486))
  let t485 = @list.List([@simp.asm_simp_tac(@list.List([thm_store.get("STOPPING_TIME_INDICATOR_PREDICTABLE")])), @tactics.all_tac])
  let t484 = @tactics.subgoal_then(@term_syntax.parse_term("IN({(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (tau : (A) -> Num)(x) > (n : Num)}, (FF : (Num, (A) -> Bool) -> Bool)(n))"), (x481 : @kernel.Thm) => @tactics.assume_tac(x481))
  let t480 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) - (b : Real) <= real_of_num(0)) == (a <= b)"))]))
  let t478 = @simp.asm_rewrite_tac(@list.List([]))
  let t479 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_EXPECTATION_SUB")), t478), @tactics.all_tac])
  let t477 = @tactics.subgoal_then(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)(SUC((n : Num)), x) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && (tau : (A) -> Num)(y) > n}, x) - X(n, x) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && tau(y) > n}, x)) == simple_expectation(p, (x : A) => X(SUC(n), x) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && tau(y) > n}, x)) - simple_expectation(p, (x : A) => X(n, x) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && tau(y) > n}, x))"), (x474 : @kernel.Thm) => @tactics.subst1_tac(x474))
  let t471 = @meson.asm_meson_tac(@list.List([thm_store.get("SIMPLE_RV_STOPPING_TIME_INDICATOR")]))
  let t472 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t471])
  let t470 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t473 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_MUL")), t470), @tactics.conj_tac), t472), @tactics.all_tac])
  let t469 = @tactics.subgoal_then(@term_syntax.parse_term("simple_rv((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)((n : Num), x) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && (tau : (A) -> Num)(y) > n}, x))"), (x466 : @kernel.Thm) => @tactics.assume_tac(x466))
  let t463 = @meson.asm_meson_tac(@list.List([thm_store.get("SIMPLE_RV_STOPPING_TIME_INDICATOR")]))
  let t464 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t463])
  let t462 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t465 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_MUL")), t462), @tactics.conj_tac), t464), @tactics.all_tac])
  let t461 = @tactics.subgoal_then(@term_syntax.parse_term("simple_rv((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)(SUC((n : Num)), x) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && (tau : (A) -> Num)(y) > n}, x))"), (x458 : @kernel.Thm) => @tactics.assume_tac(x458))
  let t455 = @term_syntax.parse_term("(c : Real)")
  let t456 = @tactics.spec_tac(@term_syntax.parse_term("indicator_fn({(y : A) | IN(y, prob_carrier((p : Prob_space[A]))) && (tau : (A) -> Num)(y) > (n : Num)}, (x : A))"), t455)
  let t454 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t457 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_EXPECTATION_EXT")), t454), @tactics.disch_tac), @tactics.beta_tac), t456), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t453 = @tactics.subgoal_then(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), (x : A) => ((X : (Num, A) -> Real)(SUC((n : Num)), x) - X(n, x)) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && (tau : (A) -> Num)(y) > n}, x)) == simple_expectation(p, (x : A) => X(SUC(n), x) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && tau(y) > n}, x) - X(n, x) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && tau(y) > n}, x))"), (x450 : @kernel.Thm) => @tactics.subst1_tac(x450))
  let t493 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(c : Real) <= real_of_num(0) → (a : Real) + c <= a"))), t453), t457), t461), t465), t469), t473), t477), t479), t480), t484), t485), t489), t490), t491), t492)
  let t448 = @simp.simp_tac(@list.List([]))
  let t445 = @meson.asm_meson_tac(@list.List([thm_store.get("SIMPLE_RV_STOPPING_TIME_INDICATOR")]))
  let t444 = @simp.asm_rewrite_tac(@list.List([]))
  let t443 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t446 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_SUB")), t443), t444), t445])
  let t442 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t447 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_MUL")), t442), @tactics.conj_tac), t446)
  let t449 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("SIMPLE_RV_STOPPED_PROCESS")])), t447])), t448])
  let t439 = @term_syntax.parse_term("(x : A) => ((X : (Num, A) -> Real)(SUC((n : Num)), x) - X(n, x)) * indicator_fn({(y : A) | IN(y, prob_carrier((p : Prob_space[A]))) && (tau : (A) -> Num)(y) > n}, x)")
  let t440 = @term_syntax.parse_term("stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num), (n : Num))")
  let t441 = @tactics.mp_tac(@equal.beta_rule(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t440, t439]), @expectation.thm("SIMPLE_EXPECTATION_ADD"))))
  let t437 = @simp.asm_rewrite_tac(@list.List([]))
  let t436 = @simp.rewrite_tac(@list.List([@random_variables.thm("indicator_fn"), @sets.thm("IN_ELIM_THM")]))
  let t432 = @term_syntax.parse_term("(x : A)")
  let t433 = @term_syntax.parse_term("(n : Num)")
  let t434 = @term_syntax.parse_term("(tau : (A) -> Num)")
  let t435 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(X : (Num, A) -> Real)"), t434, t433, t432]), thm_store.get("STOPPED_PROCESS_INCREMENT")))
  let t431 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t438 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_EXPECTATION_EXT")), t431), @tactics.disch_tac), @tactics.beta_tac), t435), t436), t437), @class.cond_cases_tac), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t494 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num), SUC((n : Num)))) == simple_expectation(p, (x : A) => stopped_process(X, tau, n, x) + (X(SUC(n), x) - X(n, x)) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && tau(y) > n}, x))"), (x428 : @kernel.Thm) => @tactics.subst1_tac(x428)), t438), t441), @tactics.ants_tac), t449), t493])
  let t496 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num), SUC((n : Num)))) == simple_expectation(p, stopped_process(X, tau, n)) + simple_expectation(p, (x : A) => (X(SUC(n), x) - X(n, x)) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && tau(y) > n}, x))"), (x425 : @kernel.Thm) => @tactics.subst1_tac(x425)), t494), t495])
  let t424 = @tactics.exists_tac(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num), (n : Num)))"))
  let t497 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS")), t424), @tactics.conj_tac), t496)
  let t423 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), thm_store.get("STOPPED_PROCESS_ZERO")]))
  let t498 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num), 0)) == simple_expectation(p, X(0))"), fn(x421 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x421
    @simp.rewrite_tac(@list.List([th, @realax.thm("REAL_LE_REFL")]))
  }), @tactics.ap_term_tac), t423), t497])
  let t420 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("bounded_stopping_time")])), @tactics.all_tac])
  let t419 = @tactics.subgoal_then(@term_syntax.parse_term("stopping_time((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool), (tau : (A) -> Num))"), (x416 : @kernel.Thm) => @tactics.assume_tac(x416))
  let t415 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("simple_supermartingale")])), @tactics.all_tac])
  let t414 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, simple_rv((p : Prob_space[A]), (X : (Num, A) -> Real)(n))"), (x411 : @kernel.Thm) => @tactics.assume_tac(x411))
  let t410 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("simple_supermartingale")])), @tactics.all_tac])
  let t409 = @tactics.subgoal_then(@term_syntax.parse_term("filtration((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool))"), (x406 : @kernel.Thm) => @tactics.assume_tac(x406))
  let t499 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t409), t410), t414), t415), t419), t420), @nums.induct_tac), t498)
  thm_store.set("SIMPLE_SUPERMARTINGALE_OPTIONAL_STOPPING_LE", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, ∀ tau : (A) -> Num, ∀ N : Num, simple_supermartingale(p, FF, X) && bounded_stopping_time(p, FF, tau, N) → (∀ n : Num, simple_expectation(p, stopped_process(X, tau, n)) <= simple_expectation(p, X(0)))"), t499))
}

///|
/// MEASURABLE_WRT_MONO
fn step_46() -> Unit raise {
  let t500 = @sets.set_tac(@list.List([]))
  let t501 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("measurable_wrt")])), t500)
  thm_store.set("MEASURABLE_WRT_MONO", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ G1 : ((A) -> Bool) -> Bool, ∀ G2 : ((A) -> Bool) -> Bool, ∀ X : (A) -> Real, measurable_wrt(p, G1, X) && SUBSET(G1, G2) → measurable_wrt(p, G2, X)"), t501))
}

///|
/// MEASURABLE_WRT_IF
fn step_47() -> Unit raise {
  let t524 = @meson.asm_meson_tac(@list.List([thm_store.get("measurable_wrt")]))
  let t523 = @simp.asm_rewrite_tac(@list.List([]))
  let t525 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SUB_SIGMA_ALGEBRA_COMPL")), t523), t524])
  let t522 = @simp.asm_rewrite_tac(@list.List([]))
  let t521 = @tactics.exists_tac(@term_syntax.parse_term("(p : Prob_space[A])"))
  let t526 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SUB_SIGMA_ALGEBRA_INTER")), t521), t522), @tactics.conj_tac), t525)
  let t520 = @meson.asm_meson_tac(@list.List([thm_store.get("measurable_wrt")]))
  let t519 = @simp.asm_rewrite_tac(@list.List([]))
  let t518 = @tactics.exists_tac(@term_syntax.parse_term("(p : Prob_space[A])"))
  let t527 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SUB_SIGMA_ALGEBRA_INTER")), t518), t519), t520), t526])
  let t517 = @simp.asm_rewrite_tac(@list.List([]))
  let t516 = @tactics.exists_tac(@term_syntax.parse_term("(p : Prob_space[A])"))
  let t515 = @tactics.match_mp_tac(thm_store.get("SUB_SIGMA_ALGEBRA_UNION"))
  let t513 = @simp.asm_rewrite_tac(@list.List([]))
  let t512 = @class.asm_cases_tac(@term_syntax.parse_term("IN((x : A), prob_carrier((p : Prob_space[A])))"))
  let t511 = @simp.asm_rewrite_tac(@list.List([]))
  let t510 = @class.asm_cases_tac(@term_syntax.parse_term("IN((x : A), (s : (A) -> Bool))"))
  let t509 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t514 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_UNION"), @sets.thm("IN_INTER"), @sets.thm("IN_DIFF"), @sets.thm("IN_ELIM_THM")])), t509), t510), t511), t512), t513), @tactics.all_tac])
  let t508 = @tactics.subgoal_then(@term_syntax.parse_term("{(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (if IN(x, (s : (A) -> Bool)) { (f : (A) -> Real)(x) } else { (g : (A) -> Real)(x) }) <= (v : Real)} == UNION(INTER(s, {(x : A) | IN(x, prob_carrier(p)) && f(x) <= v}), INTER(DIFF(prob_carrier(p), s), {(x : A) | IN(x, prob_carrier(p)) && g(x) <= v}))"), (x505 : @kernel.Thm) => @tactics.subst1_tac(x505))
  let t504 = @tactics.try_tac(@tactics.beta_tac)
  let t503 = @tactics.x_gen_tac(@term_syntax.parse_term("(v : Real)"))
  let t502 = @simp.rewrite_tac(@list.List([thm_store.get("measurable_wrt")]))
  let t528 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t502), t503), t504), t508), t514), t515), t516), t517), @tactics.conj_tac), t527)
  thm_store.set("MEASURABLE_WRT_IF", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ G : ((A) -> Bool) -> Bool, ∀ s : (A) -> Bool, ∀ f : (A) -> Real, ∀ g : (A) -> Real, sub_sigma_algebra(p, G) && IN(s, G) && measurable_wrt(p, G, f) && measurable_wrt(p, G, g) → measurable_wrt(p, G, (x : A) => if IN(x, s) { f(x) } else { g(x) })"), t528))
}

///|
/// INDICATOR_FN_INTER
fn step_48() -> Unit raise {
  let t532 = @simp.asm_rewrite_tac(@list.List([]))
  let t531 = @class.asm_cases_tac(@term_syntax.parse_term("IN((x : A), (b : (A) -> Bool))"))
  let t530 = @class.asm_cases_tac(@term_syntax.parse_term("IN((x : A), (a : (A) -> Bool))"))
  let t529 = @simp.rewrite_tac(@list.List([@random_variables.thm("indicator_fn"), @sets.thm("IN_INTER")]))
  let t533 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t529), t530), t531), t532), @calc_rat.real_arith_tac)
  thm_store.set("INDICATOR_FN_INTER", @tactics.prove(@term_syntax.parse_term("∀ a : (A) -> Bool, ∀ b : (A) -> Bool, ∀ x : A, indicator_fn(INTER(a, b), x) == indicator_fn(a, x) * indicator_fn(b, x)"), t533))
}

///|
/// MEASURABLE_WRT_EQ_ON_CARRIER
fn step_49() -> Unit raise {
  let t543 = @meson.asm_meson_tac(@list.List([thm_store.get("measurable_wrt")]))
  let t541 = @meson.asm_meson_tac(@list.List([]))
  let t540 = @simp.asm_rewrite_tac(@list.List([]))
  let t542 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM")])), @tactics.gen_tac), @tactics.eq_tac), @tactics.strip_tac), t540), t541), @tactics.all_tac])
  let t539 = @tactics.subgoal_then(@term_syntax.parse_term("{(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (f : (A) -> Real)(x) <= (v : Real)} == {(x : A) | IN(x, prob_carrier(p)) && (g : (A) -> Real)(x) <= v}"), (x536 : @kernel.Thm) => @tactics.subst1_tac(x536))
  let t535 = @tactics.x_gen_tac(@term_syntax.parse_term("(v : Real)"))
  let t534 = @simp.rewrite_tac(@list.List([thm_store.get("measurable_wrt")]))
  let t544 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t534), t535), t539), t542), t543)
  thm_store.set("MEASURABLE_WRT_EQ_ON_CARRIER", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ G : ((A) -> Bool) -> Bool, ∀ f : (A) -> Real, ∀ g : (A) -> Real, measurable_wrt(p, G, g) && (∀ x : A, IN(x, prob_carrier(p)) → f(x) == g(x)) → measurable_wrt(p, G, f)"), t544))
}

///|
/// STOPPED_PROCESS_MEASURABLE_WRT
fn step_50() -> Unit raise {
  let t616 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("MIN")])), @int.asm_arith_tac), @tactics.refl_tac])
  let t617 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("MIN(SUC((n : Num)), (tau : (A) -> Num)((x : A))) == MIN(n, tau(x))"), (x613 : @kernel.Thm) => @tactics.subst1_tac(x613)), t616)
  let t612 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("MIN")])), @int.asm_arith_tac), @tactics.refl_tac])
  let t618 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("MIN(SUC((n : Num)), (tau : (A) -> Num)((x : A))) == SUC(n)"), (x609 : @kernel.Thm) => @tactics.subst1_tac(x609)), t612), t617])
  let t608 = @simp.asm_rewrite_tac(@list.List([]))
  let t607 = @class.asm_cases_tac(@term_syntax.parse_term("(tau : (A) -> Num)((x : A)) > (n : Num)"))
  let t606 = @simp.asm_rewrite_tac(@list.List([]))
  let t605 = @simp.rewrite_tac(@list.List([thm_store.get("stopped_process"), @sets.thm("IN_ELIM_THM")]))
  let t619 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : A)")), @tactics.disch_tac), @tactics.beta_tac), t605), t606), t607), t608), t618)
  let t601 = @tactics.disch_then(@tactics.match_mp_tac)
  let t596 = @term_syntax.parse_term("SUC((n : Num))")
  let t597 = @list.List([@term_syntax.parse_term("(n : Num)"), t596])
  let t600 = @tactics.disch_then(fn(x599 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x593 : @kernel.Thm) => @tactics.mp_tac(x593))(((x598 : @kernel.Thm) => @bool.specl(t597, x598))(x599))
  })
  let t592 = @tactics.disch_then(fn(x591 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x588 : @kernel.Thm) => @tactics.mp_tac(x588))(@bool.conjunct2(x591))
  })
  let t587 = @simp.rewrite_tac(@list.List([thm_store.get("filtration")]))
  let t586 = @tactics.undisch_tac(@term_syntax.parse_term("filtration((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool))"))
  let t585 = @simp.asm_rewrite_tac(@list.List([]))
  let t584 = @tactics.exists_tac(@term_syntax.parse_term("(FF : (Num, (A) -> Bool) -> Bool)((n : Num))"))
  let t583 = @tactics.match_mp_tac(thm_store.get("MEASURABLE_WRT_MONO"))
  let t602 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@equal.rand_conv(@class.eta_conv)), t583), t584), t585), t586), t587), t592), t600), t601), @int.arith_tac)
  let t579 = @term_syntax.parse_term("SUC((n : Num))")
  let t582 = @tactics.disch_then(fn(x581 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x576 : @kernel.Thm) => @tactics.accept_tac(x576))(((x580 : @kernel.Thm) => @bool.spec(t579, x580))(x581))
  })
  let t575 = @simp.rewrite_tac(@list.List([thm_store.get("adapted")]))
  let t574 = @tactics.undisch_tac(@term_syntax.parse_term("adapted((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool), (X : (Num, A) -> Real))"))
  let t603 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@equal.rand_conv(@class.eta_conv)), t574), t575), t582)
  let t573 = @meson.meson_tac(@list.List([]))
  let t572 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET")]))
  let t570 = @list.List([@int.arith_tac, @meson.asm_meson_tac(@list.List([thm_store.get("filtration")]))])
  let t571 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(n : Num) <= SUC(n)"), (x567 : @kernel.Thm) => @tactics.mp_tac(x567)), t570), @tactics.all_tac])
  let t566 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET((FF : (Num, (A) -> Bool) -> Bool)((n : Num)), FF(SUC(n)))"), (x563 : @kernel.Thm) => @tactics.mp_tac(x563))
  let t562 = @tactics.undisch_tac(@term_syntax.parse_term("IN({(y : A) | IN(y, prob_carrier((p : Prob_space[A]))) && (tau : (A) -> Num)(y) > (n : Num)}, (FF : (Num, (A) -> Bool) -> Bool)(n))"))
  let t561 = @list.List([@simp.asm_simp_tac(@list.List([thm_store.get("STOPPING_TIME_INDICATOR_PREDICTABLE")])), @tactics.all_tac])
  let t604 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("IN({(y : A) | IN(y, prob_carrier((p : Prob_space[A]))) && (tau : (A) -> Num)(y) > (n : Num)}, (FF : (Num, (A) -> Bool) -> Bool)(n))"), (x558 : @kernel.Thm) => @tactics.assume_tac(x558)), t561), t562), t566), t571), t572), t573), t603, t602])
  let t557 = @tactics.repeat_tac(@tactics.conj_tac)
  let t556 = @simp.asm_rewrite_tac(@list.List([]))
  let t555 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("filtration")])), @tactics.all_tac])
  let t554 = @tactics.subgoal_then(@term_syntax.parse_term("sub_sigma_algebra((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool)(SUC((n : Num))))"), (x551 : @kernel.Thm) => @tactics.assume_tac(x551))
  let t620 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("MEASURABLE_WRT_IF")), t554), t555), t556), t557), t604), t619])
  let t550 = @tactics.exists_tac(@term_syntax.parse_term("(x : A) => if IN(x, {(y : A) | IN(y, prob_carrier((p : Prob_space[A]))) && (tau : (A) -> Num)(y) > (n : Num)}) { (X : (Num, A) -> Real)(SUC(n), x) } else { stopped_process(X, tau, n, x) }"))
  let t621 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("MEASURABLE_WRT_EQ_ON_CARRIER")), t550), @tactics.conj_tac), t620)
  let t549 = @meson.asm_meson_tac(@list.List([thm_store.get("adapted")]))
  let t548 = @list.List([@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), thm_store.get("STOPPED_PROCESS_ZERO")])), @tactics.all_tac])
  let t622 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num), 0) == X(0)"), (x545 : @kernel.Thm) => @tactics.subst1_tac(x545)), t548), t549), t621])
  let t623 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), @nums.induct_tac), t622)
  thm_store.set("STOPPED_PROCESS_MEASURABLE_WRT", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, ∀ tau : (A) -> Num, adapted(p, FF, X) && stopping_time(p, FF, tau) && filtration(p, FF) → (∀ n : Num, measurable_wrt(p, FF(n), stopped_process(X, tau, n)))"), t623))
}

///|
/// SIMPLE_ADAPTED_STOPPED_PROCESS
fn step_51() -> Unit raise {
  let t653 = @meson.meson_tac(@list.List([]))
  let t652 = @simp.rewrite_tac(@list.List([@expectation.thm("simple_rv")]))
  let t648 = @term_syntax.parse_term("(n : Num)")
  let t651 = @tactics.disch_then(fn(x650 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x645 : @kernel.Thm) => @tactics.mp_tac(x645))(((x649 : @kernel.Thm) => @bool.spec(t648, x649))(x650))
  })
  let t654 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.undisch_tac(@term_syntax.parse_term("∀ n : Num, simple_rv((p : Prob_space[A]), stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num), n))"))), t651), t652), t653)
  let t644 = @simp.asm_rewrite_tac(@list.List([]))
  let t643 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("simple_adapted"), thm_store.get("adapted")])), @tactics.all_tac])
  let t642 = @tactics.match_mp_tac(thm_store.get("STOPPED_PROCESS_MEASURABLE_WRT"))
  let t655 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("adapted")])), t642), @tactics.conj_tac), t643), t644), t654])
  let t641 = @simp.rewrite_tac(@list.List([thm_store.get("simple_adapted")]))
  let t639 = @simp.asm_rewrite_tac(@list.List([]))
  let t638 = @tactics.exists_tac(@term_syntax.parse_term("(FF : (Num, (A) -> Bool) -> Bool)"))
  let t640 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SIMPLE_RV_STOPPED_PROCESS")), t638), t639), @tactics.all_tac])
  let t637 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, simple_rv((p : Prob_space[A]), stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num), n))"), (x634 : @kernel.Thm) => @tactics.assume_tac(x634))
  let t631 = @meson.asm_meson_tac(@list.List([thm_store.get("simple_adapted")]))
  let t629 = @meson.asm_meson_tac(@list.List([thm_store.get("simple_adapted"), thm_store.get("adapted")]))
  let t630 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("filtration")])), t629])
  let t628 = @tactics.exists_tac(@term_syntax.parse_term("(FF : (Num, (A) -> Bool) -> Bool)((n : Num))"))
  let t632 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("MEASURABLE_WRT_IMP_RV")), t628), @tactics.conj_tac), t630), t631])
  let t633 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@expectation.thm("simple_rv")]))), @tactics.conj_tac), t632), @tactics.all_tac])
  let t627 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, simple_rv((p : Prob_space[A]), (X : (Num, A) -> Real)(n))"), (x624 : @kernel.Thm) => @tactics.assume_tac(x624))
  let t656 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t627), t633), t637), t640), t641), @tactics.conj_tac), t655)
  thm_store.set("SIMPLE_ADAPTED_STOPPED_PROCESS", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, ∀ tau : (A) -> Num, simple_adapted(p, FF, X) && stopping_time(p, FF, tau) && filtration(p, FF) → simple_adapted(p, FF, stopped_process(X, tau))"), t656))
}

///|
/// SIMPLE_SUBMARTINGALE_STOPPED_PROCESS
fn step_52() -> Unit raise {
  let t793 = @simp.asm_rewrite_tac(@list.List([]))
  let t792 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t791 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("simple_submartingale")])), @tactics.all_tac])
  let t790 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n' : Num, ∀ s : (A) -> Bool, IN(s, (FF : (Num, (A) -> Bool) -> Bool)(n')) → simple_expectation((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)(n', x) * indicator_fn(s, x)) <= simple_expectation(p, (x : A) => X(SUC(n'), x) * indicator_fn(s, x))"), (x787 : @kernel.Thm) => @tactics.assume_tac(x787))
  let t786 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_SUB_LE")]))
  let t784 = @simp.asm_rewrite_tac(@list.List([]))
  let t785 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_EXPECTATION_SUB")), t784), @tactics.all_tac])
  let t783 = @tactics.subgoal_then(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)(SUC((n : Num)), x) * indicator_fn((B : (A) -> Bool), x) - X(n, x) * indicator_fn(B, x)) == simple_expectation(p, (x : A) => X(SUC(n), x) * indicator_fn(B, x)) - simple_expectation(p, (x : A) => X(n, x) * indicator_fn(B, x))"), (x780 : @kernel.Thm) => @tactics.subst1_tac(x780))
  let t776 = @simp.asm_rewrite_tac(@list.List([]))
  let t775 = @tactics.exists_tac(@term_syntax.parse_term("(FF : (Num, (A) -> Bool) -> Bool)((n : Num))"))
  let t774 = @tactics.match_mp_tac(thm_store.get("SUB_SIGMA_ALGEBRA_IN_EVENTS"))
  let t777 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_INDICATOR")), t774), t775), t776)
  let t778 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t777])
  let t773 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t779 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_MUL")), t773), @tactics.conj_tac), t778), @tactics.all_tac])
  let t772 = @tactics.subgoal_then(@term_syntax.parse_term("simple_rv((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)((n : Num), x) * indicator_fn((B : (A) -> Bool), x))"), (x769 : @kernel.Thm) => @tactics.assume_tac(x769))
  let t765 = @simp.asm_rewrite_tac(@list.List([]))
  let t764 = @tactics.exists_tac(@term_syntax.parse_term("(FF : (Num, (A) -> Bool) -> Bool)((n : Num))"))
  let t763 = @tactics.match_mp_tac(thm_store.get("SUB_SIGMA_ALGEBRA_IN_EVENTS"))
  let t766 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_INDICATOR")), t763), t764), t765)
  let t767 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t766])
  let t762 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t768 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_MUL")), t762), @tactics.conj_tac), t767), @tactics.all_tac])
  let t761 = @tactics.subgoal_then(@term_syntax.parse_term("simple_rv((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)(SUC((n : Num)), x) * indicator_fn((B : (A) -> Bool), x))"), (x758 : @kernel.Thm) => @tactics.assume_tac(x758))
  let t755 = @term_syntax.parse_term("(c : Real)")
  let t756 = @tactics.spec_tac(@term_syntax.parse_term("indicator_fn((B : (A) -> Bool), (x : A))"), t755)
  let t754 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t757 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_EXPECTATION_EXT")), t754), @tactics.disch_tac), @tactics.beta_tac), t756), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t753 = @tactics.subgoal_then(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), (x : A) => ((X : (Num, A) -> Real)(SUC((n : Num)), x) - X(n, x)) * indicator_fn((B : (A) -> Bool), x)) == simple_expectation(p, (x : A) => X(SUC(n), x) * indicator_fn(B, x) - X(n, x) * indicator_fn(B, x))"), (x750 : @kernel.Thm) => @tactics.subst1_tac(x750))
  let t749 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (c : Real) → (a : Real) <= a + c")))
  let t746 = @simp.simp_tac(@list.List([]))
  let t742 = @simp.asm_rewrite_tac(@list.List([]))
  let t741 = @tactics.exists_tac(@term_syntax.parse_term("(FF : (Num, (A) -> Bool) -> Bool)((n : Num))"))
  let t740 = @tactics.match_mp_tac(thm_store.get("SUB_SIGMA_ALGEBRA_IN_EVENTS"))
  let t743 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_INDICATOR")), t740), t741), t742)
  let t739 = @simp.asm_rewrite_tac(@list.List([]))
  let t738 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t744 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_SUB")), t738), t739), t743])
  let t737 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t745 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_MUL")), t737), @tactics.conj_tac), t744)
  let t734 = @simp.asm_rewrite_tac(@list.List([]))
  let t733 = @tactics.exists_tac(@term_syntax.parse_term("(FF : (Num, (A) -> Bool) -> Bool)((n : Num))"))
  let t732 = @tactics.match_mp_tac(thm_store.get("SUB_SIGMA_ALGEBRA_IN_EVENTS"))
  let t735 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_INDICATOR")), t732), t733), t734)
  let t736 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t735])
  let t731 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t747 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_MUL")), t731), @tactics.conj_tac), t736), t745])), t746])
  let t728 = @term_syntax.parse_term("(x : A) => ((X : (Num, A) -> Real)(SUC((n : Num)), x) - X(n, x)) * indicator_fn((B : (A) -> Bool), x)")
  let t729 = @term_syntax.parse_term("(x : A) => stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num), (n : Num), x) * indicator_fn((a : (A) -> Bool), x)")
  let t730 = @tactics.mp_tac(@equal.beta_rule(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t729, t728]), @expectation.thm("SIMPLE_EXPECTATION_ADD"))))
  let t726 = @simp.asm_rewrite_tac(@list.List([]))
  let t725 = @simp.rewrite_tac(@list.List([@random_variables.thm("indicator_fn"), @sets.thm("IN_INTER"), @sets.thm("IN_ELIM_THM")]))
  let t724 = @simp.expand_tac("B")
  let t720 = @term_syntax.parse_term("(x : A)")
  let t721 = @term_syntax.parse_term("(n : Num)")
  let t722 = @term_syntax.parse_term("(tau : (A) -> Num)")
  let t723 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(X : (Num, A) -> Real)"), t722, t721, t720]), thm_store.get("STOPPED_PROCESS_INCREMENT")))
  let t719 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t727 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_EXPECTATION_EXT")), t719), @tactics.disch_tac), @tactics.beta_tac), t723), t724), t725), t726), @class.cond_cases_tac), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t748 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), (x : A) => stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num), SUC((n : Num)), x) * indicator_fn((a : (A) -> Bool), x)) == simple_expectation(p, (x : A) => stopped_process(X, tau, n, x) * indicator_fn(a, x) + (X(SUC(n), x) - X(n, x)) * indicator_fn((B : (A) -> Bool), x))"), (x716 : @kernel.Thm) => @tactics.subst1_tac(x716)), t727), t730), @tactics.ants_tac), t747), @tactics.all_tac])
  let t715 = @tactics.subgoal_then(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), (x : A) => stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num), SUC((n : Num)), x) * indicator_fn((a : (A) -> Bool), x)) == simple_expectation(p, (x : A) => stopped_process(X, tau, n, x) * indicator_fn(a, x)) + simple_expectation(p, (x : A) => (X(SUC(n), x) - X(n, x)) * indicator_fn((B : (A) -> Bool), x))"), (x712 : @kernel.Thm) => @tactics.subst1_tac(x712))
  let t710 = @simp.asm_rewrite_tac(@list.List([]))
  let t709 = @tactics.exists_tac(@term_syntax.parse_term("(p : Prob_space[A])"))
  let t708 = @tactics.match_mp_tac(thm_store.get("SUB_SIGMA_ALGEBRA_INTER"))
  let t711 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("B"), t708), t709), t710), @tactics.all_tac])
  let t707 = @tactics.subgoal_then(@term_syntax.parse_term("IN((B : (A) -> Bool), (FF : (Num, (A) -> Bool) -> Bool)((n : Num)))"), (x704 : @kernel.Thm) => @tactics.assume_tac(x704))
  let t703 = @simp.abbrev_tac(@term_syntax.parse_term("(B : (A) -> Bool) == INTER((a : (A) -> Bool), {(y : A) | IN(y, prob_carrier((p : Prob_space[A]))) && (tau : (A) -> Num)(y) > (n : Num)})"))
  let t702 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("filtration")])), @tactics.all_tac])
  let t701 = @tactics.subgoal_then(@term_syntax.parse_term("sub_sigma_algebra((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool)((n : Num)))"), (x698 : @kernel.Thm) => @tactics.assume_tac(x698))
  let t697 = @list.List([@simp.asm_simp_tac(@list.List([thm_store.get("STOPPING_TIME_INDICATOR_PREDICTABLE")])), @tactics.all_tac])
  let t696 = @tactics.subgoal_then(@term_syntax.parse_term("IN({(y : A) | IN(y, prob_carrier((p : Prob_space[A]))) && (tau : (A) -> Num)(y) > (n : Num)}, (FF : (Num, (A) -> Bool) -> Bool)(n))"), (x693 : @kernel.Thm) => @tactics.assume_tac(x693))
  let t692 = @tactics.repeat_tac(@tactics.gen_tac)
  let t691 = @simp.asm_rewrite_tac(@list.List([]))
  let t690 = @simp.rewrite_tac(@list.List([thm_store.get("simple_submartingale")]))
  let t688 = @simp.asm_rewrite_tac(@list.List([]))
  let t687 = @tactics.exists_tac(@term_syntax.parse_term("(FF : (Num, (A) -> Bool) -> Bool)"))
  let t689 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SIMPLE_RV_STOPPED_PROCESS")), t687), t688), @tactics.all_tac])
  let t686 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, simple_rv((p : Prob_space[A]), stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num), n))"), (x683 : @kernel.Thm) => @tactics.assume_tac(x683))
  let t681 = @simp.asm_rewrite_tac(@list.List([]))
  let t682 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SIMPLE_ADAPTED_STOPPED_PROCESS")), t681), @tactics.all_tac])
  let t680 = @tactics.subgoal_then(@term_syntax.parse_term("simple_adapted((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool), stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num)))"), (x677 : @kernel.Thm) => @tactics.assume_tac(x677))
  let t676 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("bounded_stopping_time")])), @tactics.all_tac])
  let t675 = @tactics.subgoal_then(@term_syntax.parse_term("stopping_time((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool), (tau : (A) -> Num))"), (x672 : @kernel.Thm) => @tactics.assume_tac(x672))
  let t671 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("simple_submartingale")])), @tactics.all_tac])
  let t670 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, simple_rv((p : Prob_space[A]), (X : (Num, A) -> Real)(n))"), (x667 : @kernel.Thm) => @tactics.assume_tac(x667))
  let t666 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("simple_submartingale")])), @tactics.all_tac])
  let t665 = @tactics.subgoal_then(@term_syntax.parse_term("simple_adapted((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool), (X : (Num, A) -> Real))"), (x662 : @kernel.Thm) => @tactics.assume_tac(x662))
  let t661 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("simple_submartingale")])), @tactics.all_tac])
  let t660 = @tactics.subgoal_then(@term_syntax.parse_term("filtration((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool))"), (x657 : @kernel.Thm) => @tactics.assume_tac(x657))
  let t794 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t660), t661), t665), t666), t670), t671), t675), t676), t680), t682), t686), t689), t690), t691), t692), @tactics.disch_tac), t696), t697), t701), t702), t703), t707), t711), t715), t748), t749), t753), t757), t761), t768), t772), t779), t783), t785), t786), t790), t791), t792), t793)
  thm_store.set("SIMPLE_SUBMARTINGALE_STOPPED_PROCESS", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, ∀ tau : (A) -> Num, ∀ N : Num, simple_submartingale(p, FF, X) && bounded_stopping_time(p, FF, tau, N) → simple_submartingale(p, FF, stopped_process(X, tau))"), t794))
}

///|
/// SIMPLE_SUPERMARTINGALE_STOPPED_PROCESS
fn step_53() -> Unit raise {
  let t931 = @simp.asm_rewrite_tac(@list.List([]))
  let t930 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t929 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("simple_supermartingale")])), @tactics.all_tac])
  let t928 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n' : Num, ∀ s : (A) -> Bool, IN(s, (FF : (Num, (A) -> Bool) -> Bool)(n')) → simple_expectation((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)(SUC(n'), x) * indicator_fn(s, x)) <= simple_expectation(p, (x : A) => X(n', x) * indicator_fn(s, x))"), (x925 : @kernel.Thm) => @tactics.assume_tac(x925))
  let t924 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) - (b : Real) <= real_of_num(0)) == (a <= b)"))]))
  let t922 = @simp.asm_rewrite_tac(@list.List([]))
  let t923 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_EXPECTATION_SUB")), t922), @tactics.all_tac])
  let t921 = @tactics.subgoal_then(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)(SUC((n : Num)), x) * indicator_fn((B : (A) -> Bool), x) - X(n, x) * indicator_fn(B, x)) == simple_expectation(p, (x : A) => X(SUC(n), x) * indicator_fn(B, x)) - simple_expectation(p, (x : A) => X(n, x) * indicator_fn(B, x))"), (x918 : @kernel.Thm) => @tactics.subst1_tac(x918))
  let t914 = @simp.asm_rewrite_tac(@list.List([]))
  let t913 = @tactics.exists_tac(@term_syntax.parse_term("(FF : (Num, (A) -> Bool) -> Bool)((n : Num))"))
  let t912 = @tactics.match_mp_tac(thm_store.get("SUB_SIGMA_ALGEBRA_IN_EVENTS"))
  let t915 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_INDICATOR")), t912), t913), t914)
  let t916 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t915])
  let t911 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t917 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_MUL")), t911), @tactics.conj_tac), t916), @tactics.all_tac])
  let t910 = @tactics.subgoal_then(@term_syntax.parse_term("simple_rv((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)((n : Num), x) * indicator_fn((B : (A) -> Bool), x))"), (x907 : @kernel.Thm) => @tactics.assume_tac(x907))
  let t903 = @simp.asm_rewrite_tac(@list.List([]))
  let t902 = @tactics.exists_tac(@term_syntax.parse_term("(FF : (Num, (A) -> Bool) -> Bool)((n : Num))"))
  let t901 = @tactics.match_mp_tac(thm_store.get("SUB_SIGMA_ALGEBRA_IN_EVENTS"))
  let t904 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_INDICATOR")), t901), t902), t903)
  let t905 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t904])
  let t900 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t906 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_MUL")), t900), @tactics.conj_tac), t905), @tactics.all_tac])
  let t899 = @tactics.subgoal_then(@term_syntax.parse_term("simple_rv((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)(SUC((n : Num)), x) * indicator_fn((B : (A) -> Bool), x))"), (x896 : @kernel.Thm) => @tactics.assume_tac(x896))
  let t893 = @term_syntax.parse_term("(c : Real)")
  let t894 = @tactics.spec_tac(@term_syntax.parse_term("indicator_fn((B : (A) -> Bool), (x : A))"), t893)
  let t892 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t895 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_EXPECTATION_EXT")), t892), @tactics.disch_tac), @tactics.beta_tac), t894), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t891 = @tactics.subgoal_then(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), (x : A) => ((X : (Num, A) -> Real)(SUC((n : Num)), x) - X(n, x)) * indicator_fn((B : (A) -> Bool), x)) == simple_expectation(p, (x : A) => X(SUC(n), x) * indicator_fn(B, x) - X(n, x) * indicator_fn(B, x))"), (x888 : @kernel.Thm) => @tactics.subst1_tac(x888))
  let t887 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(c : Real) <= real_of_num(0) → (a : Real) + c <= a")))
  let t884 = @simp.simp_tac(@list.List([]))
  let t880 = @simp.asm_rewrite_tac(@list.List([]))
  let t879 = @tactics.exists_tac(@term_syntax.parse_term("(FF : (Num, (A) -> Bool) -> Bool)((n : Num))"))
  let t878 = @tactics.match_mp_tac(thm_store.get("SUB_SIGMA_ALGEBRA_IN_EVENTS"))
  let t881 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_INDICATOR")), t878), t879), t880)
  let t877 = @simp.asm_rewrite_tac(@list.List([]))
  let t876 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t882 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_SUB")), t876), t877), t881])
  let t875 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t883 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_MUL")), t875), @tactics.conj_tac), t882)
  let t872 = @simp.asm_rewrite_tac(@list.List([]))
  let t871 = @tactics.exists_tac(@term_syntax.parse_term("(FF : (Num, (A) -> Bool) -> Bool)((n : Num))"))
  let t870 = @tactics.match_mp_tac(thm_store.get("SUB_SIGMA_ALGEBRA_IN_EVENTS"))
  let t873 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_INDICATOR")), t870), t871), t872)
  let t874 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t873])
  let t869 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t885 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_MUL")), t869), @tactics.conj_tac), t874), t883])), t884])
  let t866 = @term_syntax.parse_term("(x : A) => ((X : (Num, A) -> Real)(SUC((n : Num)), x) - X(n, x)) * indicator_fn((B : (A) -> Bool), x)")
  let t867 = @term_syntax.parse_term("(x : A) => stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num), (n : Num), x) * indicator_fn((a : (A) -> Bool), x)")
  let t868 = @tactics.mp_tac(@equal.beta_rule(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t867, t866]), @expectation.thm("SIMPLE_EXPECTATION_ADD"))))
  let t864 = @simp.asm_rewrite_tac(@list.List([]))
  let t863 = @simp.rewrite_tac(@list.List([@random_variables.thm("indicator_fn"), @sets.thm("IN_INTER"), @sets.thm("IN_ELIM_THM")]))
  let t862 = @simp.expand_tac("B")
  let t858 = @term_syntax.parse_term("(x : A)")
  let t859 = @term_syntax.parse_term("(n : Num)")
  let t860 = @term_syntax.parse_term("(tau : (A) -> Num)")
  let t861 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(X : (Num, A) -> Real)"), t860, t859, t858]), thm_store.get("STOPPED_PROCESS_INCREMENT")))
  let t857 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t865 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_EXPECTATION_EXT")), t857), @tactics.disch_tac), @tactics.beta_tac), t861), t862), t863), t864), @class.cond_cases_tac), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t886 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), (x : A) => stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num), SUC((n : Num)), x) * indicator_fn((a : (A) -> Bool), x)) == simple_expectation(p, (x : A) => stopped_process(X, tau, n, x) * indicator_fn(a, x) + (X(SUC(n), x) - X(n, x)) * indicator_fn((B : (A) -> Bool), x))"), (x854 : @kernel.Thm) => @tactics.subst1_tac(x854)), t865), t868), @tactics.ants_tac), t885), @tactics.all_tac])
  let t853 = @tactics.subgoal_then(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), (x : A) => stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num), SUC((n : Num)), x) * indicator_fn((a : (A) -> Bool), x)) == simple_expectation(p, (x : A) => stopped_process(X, tau, n, x) * indicator_fn(a, x)) + simple_expectation(p, (x : A) => (X(SUC(n), x) - X(n, x)) * indicator_fn((B : (A) -> Bool), x))"), (x850 : @kernel.Thm) => @tactics.subst1_tac(x850))
  let t848 = @simp.asm_rewrite_tac(@list.List([]))
  let t847 = @tactics.exists_tac(@term_syntax.parse_term("(p : Prob_space[A])"))
  let t846 = @tactics.match_mp_tac(thm_store.get("SUB_SIGMA_ALGEBRA_INTER"))
  let t849 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("B"), t846), t847), t848), @tactics.all_tac])
  let t845 = @tactics.subgoal_then(@term_syntax.parse_term("IN((B : (A) -> Bool), (FF : (Num, (A) -> Bool) -> Bool)((n : Num)))"), (x842 : @kernel.Thm) => @tactics.assume_tac(x842))
  let t841 = @simp.abbrev_tac(@term_syntax.parse_term("(B : (A) -> Bool) == INTER((a : (A) -> Bool), {(y : A) | IN(y, prob_carrier((p : Prob_space[A]))) && (tau : (A) -> Num)(y) > (n : Num)})"))
  let t840 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("filtration")])), @tactics.all_tac])
  let t839 = @tactics.subgoal_then(@term_syntax.parse_term("sub_sigma_algebra((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool)((n : Num)))"), (x836 : @kernel.Thm) => @tactics.assume_tac(x836))
  let t835 = @list.List([@simp.asm_simp_tac(@list.List([thm_store.get("STOPPING_TIME_INDICATOR_PREDICTABLE")])), @tactics.all_tac])
  let t834 = @tactics.subgoal_then(@term_syntax.parse_term("IN({(y : A) | IN(y, prob_carrier((p : Prob_space[A]))) && (tau : (A) -> Num)(y) > (n : Num)}, (FF : (Num, (A) -> Bool) -> Bool)(n))"), (x831 : @kernel.Thm) => @tactics.assume_tac(x831))
  let t830 = @tactics.repeat_tac(@tactics.gen_tac)
  let t829 = @simp.asm_rewrite_tac(@list.List([]))
  let t828 = @simp.rewrite_tac(@list.List([thm_store.get("simple_supermartingale")]))
  let t826 = @simp.asm_rewrite_tac(@list.List([]))
  let t825 = @tactics.exists_tac(@term_syntax.parse_term("(FF : (Num, (A) -> Bool) -> Bool)"))
  let t827 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SIMPLE_RV_STOPPED_PROCESS")), t825), t826), @tactics.all_tac])
  let t824 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, simple_rv((p : Prob_space[A]), stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num), n))"), (x821 : @kernel.Thm) => @tactics.assume_tac(x821))
  let t819 = @simp.asm_rewrite_tac(@list.List([]))
  let t820 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SIMPLE_ADAPTED_STOPPED_PROCESS")), t819), @tactics.all_tac])
  let t818 = @tactics.subgoal_then(@term_syntax.parse_term("simple_adapted((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool), stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num)))"), (x815 : @kernel.Thm) => @tactics.assume_tac(x815))
  let t814 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("bounded_stopping_time")])), @tactics.all_tac])
  let t813 = @tactics.subgoal_then(@term_syntax.parse_term("stopping_time((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool), (tau : (A) -> Num))"), (x810 : @kernel.Thm) => @tactics.assume_tac(x810))
  let t809 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("simple_supermartingale")])), @tactics.all_tac])
  let t808 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, simple_rv((p : Prob_space[A]), (X : (Num, A) -> Real)(n))"), (x805 : @kernel.Thm) => @tactics.assume_tac(x805))
  let t804 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("simple_supermartingale")])), @tactics.all_tac])
  let t803 = @tactics.subgoal_then(@term_syntax.parse_term("simple_adapted((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool), (X : (Num, A) -> Real))"), (x800 : @kernel.Thm) => @tactics.assume_tac(x800))
  let t799 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("simple_supermartingale")])), @tactics.all_tac])
  let t798 = @tactics.subgoal_then(@term_syntax.parse_term("filtration((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool))"), (x795 : @kernel.Thm) => @tactics.assume_tac(x795))
  let t932 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t798), t799), t803), t804), t808), t809), t813), t814), t818), t820), t824), t827), t828), t829), t830), @tactics.disch_tac), t834), t835), t839), t840), t841), t845), t849), t853), t886), t887), t891), t895), t899), t906), t910), t917), t921), t923), t924), t928), t929), t930), t931)
  thm_store.set("SIMPLE_SUPERMARTINGALE_STOPPED_PROCESS", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, ∀ tau : (A) -> Num, ∀ N : Num, simple_supermartingale(p, FF, X) && bounded_stopping_time(p, FF, tau, N) → simple_supermartingale(p, FF, stopped_process(X, tau))"), t932))
}

///|
/// SIMPLE_MARTINGALE_STOPPED_PROCESS
fn step_54() -> Unit raise {
  let t939 = @meson.asm_meson_tac(@list.List([thm_store.get("SIMPLE_MARTINGALE_IMP_SUPERMARTINGALE")]))
  let t938 = @simp.asm_rewrite_tac(@list.List([]))
  let t937 = @tactics.exists_tac(@term_syntax.parse_term("(N : Num)"))
  let t940 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SIMPLE_SUPERMARTINGALE_STOPPED_PROCESS")), t937), t938), t939)
  let t936 = @meson.asm_meson_tac(@list.List([thm_store.get("SIMPLE_MARTINGALE_IMP_SUBMARTINGALE")]))
  let t935 = @simp.asm_rewrite_tac(@list.List([]))
  let t934 = @tactics.exists_tac(@term_syntax.parse_term("(N : Num)"))
  let t941 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SIMPLE_SUBMARTINGALE_STOPPED_PROCESS")), t934), t935), t936), t940])
  let t933 = @simp.rewrite_tac(@list.List([thm_store.get("SIMPLE_MARTINGALE_SUB_SUPER")]))
  let t942 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t933), @tactics.conj_tac), t941)
  thm_store.set("SIMPLE_MARTINGALE_STOPPED_PROCESS", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, ∀ tau : (A) -> Num, ∀ N : Num, simple_martingale(p, FF, X) && bounded_stopping_time(p, FF, tau, N) → simple_martingale(p, FF, stopped_process(X, tau))"), t942))
}

///|
/// SIMPLE_SUBMARTINGALE_LOCALIZED_INCREASING
fn step_55() -> Unit raise {
  let t996 = @simp.asm_rewrite_tac(@list.List([]))
  let t991 = @term_syntax.parse_term("(a : (A) -> Bool)")
  let t992 = @list.List([@term_syntax.parse_term("(m : Num) + (j : Num)"), t991])
  let t995 = @tactics.disch_then(fn(x994 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x988 : @kernel.Thm) => @tactics.mp_tac(x988))(((x993 : @kernel.Thm) => @bool.specl(t992, x993))(x994))
  })
  let t987 = @tactics.disch_then(fn(x986 : @kernel.Thm) -> (@tactics.Tactic) raise {
    (fn(x985 : @list.List[@kernel.Thm]) -> (@tactics.Tactic) raise {
      ((x982 : @kernel.Thm) => @tactics.mp_tac(x982))(@lib.last(x985))
    })(@bool.conjuncts_rule(x986))
  })
  let t981 = @simp.rewrite_tac(@list.List([thm_store.get("simple_submartingale")]))
  let t980 = @tactics.undisch_tac(@term_syntax.parse_term("simple_submartingale((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool), (X : (Num, A) -> Real))"))
  let t978 = @meson.meson_tac(@list.List([]))
  let t977 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET")]))
  let t976 = @tactics.undisch_tac(@term_syntax.parse_term("IN((a : (A) -> Bool), (FF : (Num, (A) -> Bool) -> Bool)((m : Num)))"))
  let t974 = @tactics.disch_then(@tactics.match_mp_tac)
  let t969 = @term_syntax.parse_term("(m : Num) + (j : Num)")
  let t970 = @list.List([@term_syntax.parse_term("(m : Num)"), t969])
  let t973 = @tactics.disch_then(fn(x972 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x966 : @kernel.Thm) => @tactics.mp_tac(x966))(((x971 : @kernel.Thm) => @bool.specl(t970, x971))(x972))
  })
  let t965 = @tactics.disch_then(fn(x964 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x961 : @kernel.Thm) => @tactics.mp_tac(x961))(@bool.conjunct2(x964))
  })
  let t960 = @tactics.disch_then(fn(x959 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x956 : @kernel.Thm) => @tactics.mp_tac(x956))(@bool.conjunct1(x959))
  })
  let t955 = @simp.rewrite_tac(@list.List([thm_store.get("simple_submartingale"), thm_store.get("filtration")]))
  let t975 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("simple_submartingale((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool), (X : (Num, A) -> Real))")), t955), t960), t965), t973), t974), @int.arith_tac), @tactics.all_tac])
  let t979 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("SUBSET((FF : (Num, (A) -> Bool) -> Bool)((m : Num)), FF(m + (j : Num)))"), (x952 : @kernel.Thm) => @tactics.mp_tac(x952)), t975), t976), t977), t978), @tactics.all_tac])
  let t997 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("IN((a : (A) -> Bool), (FF : (Num, (A) -> Bool) -> Bool)((m : Num) + (j : Num)))"), fn(x950 : @kernel.Thm) -> (@tactics.Tactic) {
    let th = x950
    @tactics.mp_tac(th)
  }), t979), @tactics.disch_tac), t980), t981), t987), t995), t996)
  let t998 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t997])
  let t949 = @tactics.exists_tac(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)((m : Num) + (j : Num), x) * indicator_fn((a : (A) -> Bool), x))"))
  let t948 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t999 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES")])), t948), t949), @tactics.conj_tac), t998)
  let t1000 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES")])), @calc_rat.real_arith_tac), t999])
  let t946 = @term_syntax.parse_term("(j : Num)")
  let t947 = @tactics.spec_tac(@term_syntax.parse_term("(k : Num)"), t946)
  let t945 = @simp.asm_rewrite_tac(@list.List([]))
  let t944 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(n : Num) - (m : Num)")), @int.asm_arith_tac), @tactics.all_tac])
  let t943 = @tactics.subgoal_then(@term_syntax.parse_term("∃ k : Num, (n : Num) == (m : Num) + k"), @tactics.choose_tac)
  let t1001 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t943), t944), t945), t947), @nums.induct_tac), t1000)
  thm_store.set("SIMPLE_SUBMARTINGALE_LOCALIZED_INCREASING", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, ∀ m : Num, ∀ n : Num, ∀ a : (A) -> Bool, simple_submartingale(p, FF, X) && IN(a, FF(m)) && m <= n → simple_expectation(p, (x : A) => X(m, x) * indicator_fn(a, x)) <= simple_expectation(p, (x : A) => X(n, x) * indicator_fn(a, x))"), t1001))
}

///|
/// running_max
fn step_56() -> Unit raise {
  thm_store.set("running_max", @define.define_(@term_syntax.parse_term("(running_max : ((Num, A) -> Real, Num, A) -> Real)((X : (Num, A) -> Real), 0, (x : A)) == X(0, x) && running_max(X, SUC((n : Num)), x) == max(running_max(X, n, x), X(SUC(n), x))")))
}

///|
/// REAL_MAX_GE
fn step_57() -> Unit raise {
  let t1003 = @meson.asm_meson_tac(@list.List([@realax.thm("REAL_LE_TRANS"), @real.thm("REAL_NOT_LE"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t1002 = @simp.rewrite_tac(@list.List([@realax.thm("real_max"), @realax.thm("real_ge")]))
  let t1004 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1002), @class.cond_cases_tac), t1003)
  thm_store.set("REAL_MAX_GE", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, ∀ c : Real, (max(a, b) >= c) == (a >= c || b >= c)"), t1004))
}

///|
/// MEASURABLE_WRT_GE
fn step_58() -> Unit raise {
  let t1039 = @simp.rewrite_tac(@list.List([@card.thm("NUM_COUNTABLE")]))
  let t1038 = @tactics.match_mp_tac(@card.thm("COUNTABLE_IMAGE"))
  let t1040 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("SIMPLE_IMAGE")])), t1038), t1039)
  let t1037 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM")]))
  let t1036 = @tactics.match_mp_tac(@theorems.thm("EQ_IMP"))
  let t1032 = @term_syntax.parse_term("(c : Real) - inv(real_of_num((n : Num)) + real_of_num(1))")
  let t1035 = @tactics.disch_then(fn(x1034 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x1029 : @kernel.Thm) => @tactics.mp_tac(x1029))(((x1033 : @kernel.Thm) => @bool.spec(t1032, x1033))(x1034))
  })
  let t1028 = @simp.rewrite_tac(@list.List([thm_store.get("measurable_wrt")]))
  let t1027 = @tactics.undisch_tac(@term_syntax.parse_term("measurable_wrt((p : Prob_space[A]), (G : ((A) -> Bool) -> Bool), (X : (A) -> Real))"))
  let t1026 = @simp.asm_rewrite_tac(@list.List([]))
  let t1023 = @term_syntax.parse_term("(n : Num)")
  let t1025 = @tactics.disch_then((x1024 : @kernel.Thm) => @tactics.x_choose_tac(t1023, x1024))
  let t1022 = @tactics.x_gen_tac(@term_syntax.parse_term("(s : (A) -> Bool)"))
  let t1041 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_UNIV")])), t1022), t1025), t1026), t1027), t1028), t1035), t1036), @tactics.ap_thm_tac), @tactics.ap_term_tac), t1037), t1040])
  let t1021 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("sub_sigma_algebra")])), @tactics.all_tac])
  let t1020 = @tactics.match_mp_tac(@probability_measure.thm("SIGMA_ALGEBRA_UNION_COUNTABLE"))
  let t1017 = @term_syntax.parse_term("prob_carrier((p : Prob_space[A]))")
  let t1018 = @term_syntax.parse_term("(c : Real)")
  let t1019 = @simp.rewrite_tac(@list.List([@bool.ispecl(@list.List([@term_syntax.parse_term("(X : (A) -> Real)"), t1018, t1017]), @expectation.thm("OPEN_HALFLINE_AS_UNION"))]))
  let t1016 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("sub_sigma_algebra")])), @tactics.all_tac])
  let t1015 = @tactics.match_mp_tac(@probability_measure.thm("SIGMA_ALGEBRA_COMPL"))
  let t1013 = @sets.set_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("∀ x : Real, ∀ c : Real, (x >= c) == !(x < c)"))]))
  let t1012 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("sub_sigma_algebra")])), @tactics.all_tac])
  let t1014 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("UNIONS((G : ((A) -> Bool) -> Bool)) == prob_carrier((p : Prob_space[A]))"), (x1009 : @kernel.Thm) => @tactics.subst1_tac(x1009)), t1012), t1013), @tactics.all_tac])
  let t1008 = @tactics.subgoal_then(@term_syntax.parse_term("{(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (X : (A) -> Real)(x) >= (c : Real)} == DIFF(UNIONS((G : ((A) -> Bool) -> Bool)), {(x : A) | IN(x, prob_carrier(p)) && X(x) < c})"), (x1005 : @kernel.Thm) => @tactics.subst1_tac(x1005))
  let t1042 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1008), t1014), t1015), @tactics.conj_tac), t1016), t1019), t1020), @tactics.conj_tac), t1021), @tactics.conj_tac), t1041)
  thm_store.set("MEASURABLE_WRT_GE", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ G : ((A) -> Bool) -> Bool, ∀ X : (A) -> Real, ∀ c : Real, sub_sigma_algebra(p, G) && measurable_wrt(p, G, X) → IN({(x : A) | IN(x, prob_carrier(p)) && X(x) >= c}, G)"), t1042))
}

///|
/// RUNNING_MAX_EXCEEDS_IN_FILTRATION
fn step_59() -> Unit raise {
  let t1069 = @tactics.disch_then(fn(x1067 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_1 = x1067
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t1066 = @simp.rewrite_tac(@list.List([thm_store.get("adapted")]))
  let t1065 = @tactics.undisch_tac(@term_syntax.parse_term("adapted((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool), (X : (Num, A) -> Real))"))
  let t1070 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("ETA_AX")])), t1065), t1066), t1069)
  let t1071 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("filtration")])), t1070])
  let t1072 = @tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("MEASURABLE_WRT_GE")), @tactics.conj_tac), t1071)
  let t1064 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t1063 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("filtration"), @arith.thm("LE"), @arith.thm("LE_REFL")])), @tactics.all_tac])
  let t1073 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("SUBSET((FF : (Num, (A) -> Bool) -> Bool)((n : Num)), FF(SUC(n)))"), (x1060 : @kernel.Thm) => @tactics.mp_tac(x1060)), t1063), t1064), t1072])
  let t1059 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("filtration"), thm_store.get("sub_sigma_algebra")])), @tactics.all_tac])
  let t1058 = @tactics.match_mp_tac(@probability_measure.thm("SIGMA_ALGEBRA_UNION"))
  let t1056 = @meson.meson_tac(@list.List([]))
  let t1057 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_UNION"), @sets.thm("IN_ELIM_THM"), thm_store.get("running_max"), thm_store.get("REAL_MAX_GE")])), t1056), @tactics.all_tac])
  let t1074 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("{(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && running_max((X : (Num, A) -> Real), SUC((n : Num)), x) >= (c : Real)} == UNION({(x : A) | IN(x, prob_carrier(p)) && running_max(X, n, x) >= c}, {(x : A) | IN(x, prob_carrier(p)) && X(SUC(n), x) >= c})"), (x1053 : @kernel.Thm) => @tactics.subst1_tac(x1053)), t1057), t1058), @tactics.conj_tac), t1059), @tactics.conj_tac), t1073)
  let t1050 = @tactics.disch_then(fn(x1048 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x1048
    @simp.rewrite_tac(@list.List([th]))
  })
  let t1047 = @simp.rewrite_tac(@list.List([thm_store.get("adapted")]))
  let t1046 = @tactics.undisch_tac(@term_syntax.parse_term("adapted((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool), (X : (Num, A) -> Real))"))
  let t1051 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("ETA_AX")])), t1046), t1047), t1050)
  let t1052 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("filtration")])), t1051])
  let t1045 = @tactics.match_mp_tac(thm_store.get("MEASURABLE_WRT_GE"))
  let t1075 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("running_max")])), t1045), @tactics.conj_tac), t1052), t1074])
  let t1043 = @term_syntax.parse_term("(n : Num)")
  let t1044 = @tactics.spec_tac(@term_syntax.parse_term("(n : Num)"), t1043)
  let t1076 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t1044), @nums.induct_tac), t1075)
  thm_store.set("RUNNING_MAX_EXCEEDS_IN_FILTRATION", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, ∀ c : Real, ∀ n : Num, filtration(p, FF) && adapted(p, FF, X) → IN({(x : A) | IN(x, prob_carrier(p)) && running_max(X, n, x) >= c}, FF(n))"), t1076))
}

///|
/// INDICATOR_FN_DISJOINT_UNION
fn step_60() -> Unit raise {
  let t1082 = @meson.asm_meson_tac(@list.List([]))
  let t1081 = @tactics.try_tac(@calc_rat.real_arith_tac)
  let t1080 = @simp.asm_rewrite_tac(@list.List([]))
  let t1079 = @class.asm_cases_tac(@term_syntax.parse_term("IN((x : A), (b : (A) -> Bool))"))
  let t1078 = @class.asm_cases_tac(@term_syntax.parse_term("IN((x : A), (a : (A) -> Bool))"))
  let t1077 = @simp.rewrite_tac(@list.List([@sets.thm("DISJOINT"), @random_variables.thm("indicator_fn"), @sets.thm("IN_UNION"), @sets.thm("IN_INTER"), @sets.thm("EXTENSION"), @sets.thm("NOT_IN_EMPTY")]))
  let t1083 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1077), @tactics.disch_tac), t1078), t1079), t1080), t1081), t1082)
  thm_store.set("INDICATOR_FN_DISJOINT_UNION", @tactics.prove(@term_syntax.parse_term("∀ a : (A) -> Bool, ∀ b : (A) -> Bool, ∀ x : A, DISJOINT(a, b) → indicator_fn(UNION(a, b), x) == indicator_fn(a, x) + indicator_fn(b, x)"), t1083))
}

///|
/// SIMPLE_DOOB_MAXIMAL_INEQUALITY_STRONG
fn step_61() -> Unit raise {
  let t1270 = @simp.rewrite_tac(@list.List([@realax.thm("real_ge")]))
  let t1269 = @simp.rewrite_tac(@list.List([@sets.thm("IN_DIFF"), @sets.thm("IN_ELIM_THM")]))
  let t1268 = @simp.expand_tac("B")
  let t1267 = @tactics.undisch_tac(@term_syntax.parse_term("IN((y : A), (B : (A) -> Bool))"))
  let t1271 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realarith.thm("REAL_MUL_RID")])), t1267), t1268), t1269), t1270), @calc_rat.real_arith_tac), @calc_rat.real_arith_tac])
  let t1266 = @simp.rewrite_tac(@list.List([]))
  let t1265 = @simp.rewrite_tac(@list.List([@random_variables.thm("indicator_fn")]))
  let t1264 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : A)"))
  let t1260 = @simp.asm_rewrite_tac(@list.List([]))
  let t1261 = @tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_INDICATOR")), t1260)
  let t1262 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t1261])
  let t1259 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t1263 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_MUL")), t1259), @tactics.conj_tac), t1262), @tactics.all_tac])
  let t1255 = @simp.asm_rewrite_tac(@list.List([]))
  let t1256 = @tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_INDICATOR")), t1255)
  let t1257 = @list.List([@simp.rewrite_tac(@list.List([@expectation.thm("SIMPLE_RV_CONST")])), t1256])
  let t1254 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t1258 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_MUL")), t1254), @tactics.conj_tac), t1257), @tactics.all_tac])
  let t1272 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_EXPECTATION_MONO")), @tactics.conj_tac), t1258), @tactics.conj_tac), t1263), t1264), @tactics.disch_tac), @tactics.beta_tac), t1265), @class.cond_cases_tac), t1266), t1271)
  let t1253 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_LE_REFL")]))
  let t1251 = @simp.asm_rewrite_tac(@list.List([]))
  let t1250 = @tactics.match_mp_tac(@expectation.thm("SIMPLE_EXPECTATION_INDICATOR"))
  let t1248 = @simp.asm_rewrite_tac(@list.List([]))
  let t1247 = @tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_INDICATOR"))
  let t1249 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_EXPECTATION_CMUL")), t1247), t1248), @tactics.all_tac])
  let t1252 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), (x : A) => (c : Real) * indicator_fn((B : (A) -> Bool), x)) == c * simple_expectation(p, indicator_fn(B))"), (x1244 : @kernel.Thm) => @tactics.subst1_tac(x1244)), t1249), @tactics.ap_term_tac), t1250), t1251), @tactics.all_tac])
  let t1273 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), (x : A) => (c : Real) * indicator_fn((B : (A) -> Bool), x)) == c * prob(p, B)"), (x1241 : @kernel.Thm) => @tactics.subst1_tac(x1241)), t1252), t1253), t1272])
  let t1240 = @tactics.exists_tac(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), (x : A) => (c : Real) * indicator_fn((B : (A) -> Bool), x))"))
  let t1274 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS")), t1240), @tactics.conj_tac), t1273), @tactics.all_tac])
  let t1239 = @tactics.subgoal_then(@term_syntax.parse_term("(c : Real) * prob((p : Prob_space[A]), (B : (A) -> Bool)) <= simple_expectation(p, (x : A) => (X : (Num, A) -> Real)(SUC((n : Num)), x) * indicator_fn(B, x))"), (x1236 : @kernel.Thm) => @tactics.assume_tac(x1236))
  let t1234 = @list.List([@tactics.first_assum((x1231 : @kernel.Thm) => @tactics.accept_tac(x1231)), @tactics.all_tac])
  let t1230 = @tactics.subgoal_then(@term_syntax.parse_term("(c : Real) * prob((p : Prob_space[A]), (A_n : (A) -> Bool)) <= simple_expectation(p, (x : A) => (X : (Num, A) -> Real)((n : Num), x) * indicator_fn(A_n, x))"), (x1227 : @kernel.Thm) => @tactics.assume_tac(x1227))
  let t1225 = @simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) <= SUC(n)"))]))
  let t1224 = @tactics.exists_tac(@term_syntax.parse_term("(FF : (Num, (A) -> Bool) -> Bool)"))
  let t1226 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SIMPLE_SUBMARTINGALE_LOCALIZED_INCREASING")), t1224), t1225), @tactics.all_tac])
  let t1235 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)((n : Num), x) * indicator_fn((A_n : (A) -> Bool), x)) <= simple_expectation(p, (x : A) => X(SUC(n), x) * indicator_fn(A_n, x))"), (x1221 : @kernel.Thm) => @tactics.assume_tac(x1221)), t1226), t1230), t1234), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t1220 = @tactics.subgoal_then(@term_syntax.parse_term("(c : Real) * prob((p : Prob_space[A]), (A_n : (A) -> Bool)) <= simple_expectation(p, (x : A) => (X : (Num, A) -> Real)(SUC((n : Num)), x) * indicator_fn(A_n, x))"), (x1217 : @kernel.Thm) => @tactics.assume_tac(x1217))
  let t1216 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_ADD_LDISTRIB")]))
  let t1208 = @simp.asm_rewrite_tac(@list.List([]))
  let t1209 = @tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_INDICATOR")), t1208)
  let t1210 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t1209])
  let t1207 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t1211 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_MUL")), t1207), @tactics.conj_tac), t1210)
  let t1204 = @simp.asm_rewrite_tac(@list.List([]))
  let t1205 = @tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_INDICATOR")), t1204)
  let t1206 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t1205])
  let t1203 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t1212 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_MUL")), t1203), @tactics.conj_tac), t1206), t1211])
  let t1213 = @tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_EXPECTATION_ADD")), @tactics.conj_tac), t1212)
  let t1202 = @simp.asm_rewrite_tac(@list.List([]))
  let t1201 = @tactics.match_mp_tac(thm_store.get("INDICATOR_FN_DISJOINT_UNION"))
  let t1200 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_ADD_LDISTRIB"))]))
  let t1199 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : A)"))
  let t1214 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_EXPECTATION_EXT")), t1199), @tactics.disch_tac), @tactics.beta_tac), t1200), @tactics.ap_term_tac), t1201), t1202), t1213])
  let t1215 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)(SUC((n : Num)), x) * indicator_fn(UNION((A_n : (A) -> Bool), (B : (A) -> Bool)), x)) == simple_expectation(p, (x : A) => X(SUC(n), x) * indicator_fn(A_n, x) + X(SUC(n), x) * indicator_fn(B, x))"), (x1196 : @kernel.Thm) => @tactics.subst1_tac(x1196)), t1214), @tactics.all_tac])
  let t1195 = @tactics.subgoal_then(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)(SUC((n : Num)), x) * indicator_fn(UNION((A_n : (A) -> Bool), (B : (A) -> Bool)), x)) == simple_expectation(p, (x : A) => X(SUC(n), x) * indicator_fn(A_n, x)) + simple_expectation(p, (x : A) => X(SUC(n), x) * indicator_fn(B, x))"), (x1192 : @kernel.Thm) => @tactics.subst1_tac(x1192))
  let t1190 = @simp.asm_rewrite_tac(@list.List([]))
  let t1191 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@probability_measure.thm("PROB_ADDITIVE")), t1190), @tactics.all_tac])
  let t1189 = @tactics.subgoal_then(@term_syntax.parse_term("prob((p : Prob_space[A]), UNION((A_n : (A) -> Bool), (B : (A) -> Bool))) == prob(p, A_n) + prob(p, B)"), (x1186 : @kernel.Thm) => @tactics.subst1_tac(x1186))
  let t1184 = @tactics.first_assum(fn(x1181 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_1 = x1181
    let t1183 = @bool.spec(@term_syntax.parse_term("SUC((n : Num))"), th_1)
    @tactics.accept_tac(@bool.conjunct1(@simp.rewrite_rule(@list.List([@expectation.thm("simple_rv")]))(t1183)))
  })
  let t1180 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t1179 = @tactics.match_mp_tac(@random_variables.thm("RV_PREIMAGE_GE"))
  let t1178 = @simp.asm_rewrite_tac(@list.List([]))
  let t1177 = @tactics.match_mp_tac(@probability_measure.thm("PROB_DIFF_IN_EVENTS"))
  let t1185 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("B"), t1177), t1178), t1179), t1180), t1184), @tactics.all_tac])
  let t1176 = @tactics.subgoal_then(@term_syntax.parse_term("IN((B : (A) -> Bool), prob_events((p : Prob_space[A])))"), (x1173 : @kernel.Thm) => @tactics.assume_tac(x1173))
  let t1172 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("filtration"), thm_store.get("sub_sigma_algebra"), @sets.thm("SUBSET")])), @tactics.all_tac])
  let t1171 = @tactics.subgoal_then(@term_syntax.parse_term("IN((A_n : (A) -> Bool), prob_events((p : Prob_space[A])))"), (x1168 : @kernel.Thm) => @tactics.assume_tac(x1168))
  let t1166 = @simp.asm_rewrite_tac(@list.List([]))
  let t1165 = @tactics.match_mp_tac(thm_store.get("RUNNING_MAX_EXCEEDS_IN_FILTRATION"))
  let t1167 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("A_n"), t1165), t1166), @tactics.all_tac])
  let t1164 = @tactics.subgoal_then(@term_syntax.parse_term("IN((A_n : (A) -> Bool), (FF : (Num, (A) -> Bool) -> Bool)((n : Num)))"), (x1161 : @kernel.Thm) => @tactics.assume_tac(x1161))
  let t1159 = @sets.set_tac(@list.List([]))
  let t1160 = @list.List([@tactics.then_tac(@simp.expand_tac("B"), t1159), @tactics.all_tac])
  let t1158 = @tactics.subgoal_then(@term_syntax.parse_term("DISJOINT((A_n : (A) -> Bool), (B : (A) -> Bool))"), (x1155 : @kernel.Thm) => @tactics.assume_tac(x1155))
  let t1153 = @simp.asm_rewrite_tac(@list.List([]))
  let t1152 = @class.asm_cases_tac(@term_syntax.parse_term("running_max((X : (Num, A) -> Real), (n : Num), (z : A)) >= (c : Real)"))
  let t1151 = @simp.asm_rewrite_tac(@list.List([]))
  let t1150 = @class.asm_cases_tac(@term_syntax.parse_term("IN((z : A), prob_carrier((p : Prob_space[A])))"))
  let t1149 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNION"), @sets.thm("IN_DIFF"), @sets.thm("IN_ELIM_THM"), thm_store.get("running_max"), thm_store.get("REAL_MAX_GE")]))
  let t1148 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : A)"))
  let t1147 = @simp.gen_rewrite_tac(fn(x1146 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1146
  }, @list.List([@sets.thm("EXTENSION")]))
  let t1145 = @simp.expand_tac("A_n")
  let t1154 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("B"), t1145), t1147), t1148), t1149), t1150), t1151), t1152), t1153), @tactics.all_tac])
  let t1144 = @tactics.subgoal_then(@term_syntax.parse_term("{(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && running_max((X : (Num, A) -> Real), SUC((n : Num)), x) >= (c : Real)} == UNION((A_n : (A) -> Bool), (B : (A) -> Bool))"), (x1141 : @kernel.Thm) => @tactics.subst1_tac(x1141))
  let t1140 = @simp.abbrev_tac(@term_syntax.parse_term("(B : (A) -> Bool) == DIFF({(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (X : (Num, A) -> Real)(SUC((n : Num)), x) >= (c : Real)}, (A_n : (A) -> Bool))"))
  let t1275 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.abbrev_tac(@term_syntax.parse_term("(A_n : (A) -> Bool) == {(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && running_max((X : (Num, A) -> Real), (n : Num), x) >= (c : Real)}")), t1140), t1144), t1154), t1158), t1160), t1164), t1167), t1171), t1172), t1176), t1185), t1189), t1191), t1195), t1215), t1216), t1220), t1235), t1239), t1274), @calc_rat.asm_real_arith_tac)
  let t1137 = @simp.rewrite_tac(@list.List([]))
  let t1136 = @simp.rewrite_tac(@list.List([@random_variables.thm("indicator_fn"), @sets.thm("IN_ELIM_THM")]))
  let t1135 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : A)"))
  let t1131 = @simp.asm_rewrite_tac(@list.List([]))
  let t1132 = @tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_INDICATOR")), t1131)
  let t1133 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t1132])
  let t1130 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t1134 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_MUL")), t1130), @tactics.conj_tac), t1133), @tactics.all_tac])
  let t1126 = @simp.asm_rewrite_tac(@list.List([]))
  let t1127 = @tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_INDICATOR")), t1126)
  let t1128 = @list.List([@simp.rewrite_tac(@list.List([@expectation.thm("SIMPLE_RV_CONST")])), t1127])
  let t1125 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t1129 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_MUL")), t1125), @tactics.conj_tac), t1128), @tactics.all_tac])
  let t1138 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_EXPECTATION_MONO")), @tactics.conj_tac), t1129), @tactics.conj_tac), t1134), t1135), @tactics.disch_tac), @tactics.beta_tac), t1136), @class.cond_cases_tac), t1137), @calc_rat.asm_real_arith_tac)
  let t1124 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_LE_REFL")]))
  let t1122 = @simp.asm_rewrite_tac(@list.List([]))
  let t1121 = @tactics.match_mp_tac(@expectation.thm("SIMPLE_EXPECTATION_INDICATOR"))
  let t1119 = @simp.asm_rewrite_tac(@list.List([]))
  let t1118 = @tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_INDICATOR"))
  let t1120 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_EXPECTATION_CMUL")), t1118), t1119), @tactics.all_tac])
  let t1123 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), (x : A) => (c : Real) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && (X : (Num, A) -> Real)(0, y) >= c}, x)) == c * simple_expectation(p, indicator_fn({(y : A) | IN(y, prob_carrier(p)) && X(0, y) >= c}))"), (x1115 : @kernel.Thm) => @tactics.subst1_tac(x1115)), t1120), @tactics.ap_term_tac), t1121), t1122), @tactics.all_tac])
  let t1139 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), (x : A) => (c : Real) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && (X : (Num, A) -> Real)(0, y) >= c}, x)) == c * prob(p, {(y : A) | IN(y, prob_carrier(p)) && X(0, y) >= c})"), (x1112 : @kernel.Thm) => @tactics.subst1_tac(x1112)), t1123), t1124), t1138])
  let t1111 = @tactics.exists_tac(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), (x : A) => (c : Real) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && (X : (Num, A) -> Real)(0, y) >= c}, x))"))
  let t1110 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t1108 = @tactics.first_assum(fn(x1105 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x1105
    let t1107 = @bool.spec(@term_syntax.parse_term("0"), th)
    @tactics.accept_tac(@bool.conjunct1(@simp.rewrite_rule(@list.List([@expectation.thm("simple_rv")]))(t1107)))
  })
  let t1104 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t1109 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@random_variables.thm("RV_PREIMAGE_GE")), t1104), t1108), @tactics.all_tac])
  let t1103 = @tactics.subgoal_then(@term_syntax.parse_term("IN({(y : A) | IN(y, prob_carrier((p : Prob_space[A]))) && (X : (Num, A) -> Real)(0, y) >= (c : Real)}, prob_events(p))"), (x1100 : @kernel.Thm) => @tactics.assume_tac(x1100))
  let t1276 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("running_max")])), t1103), t1109), t1110), t1111), @tactics.conj_tac), t1139), t1275])
  let t1099 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("simple_submartingale")])), @tactics.all_tac])
  let t1098 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, simple_rv((p : Prob_space[A]), (X : (Num, A) -> Real)(n))"), (x1095 : @kernel.Thm) => @tactics.assume_tac(x1095))
  let t1094 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("simple_submartingale"), thm_store.get("simple_adapted")])), @tactics.all_tac])
  let t1093 = @tactics.subgoal_then(@term_syntax.parse_term("adapted((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool), (X : (Num, A) -> Real))"), (x1090 : @kernel.Thm) => @tactics.assume_tac(x1090))
  let t1089 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("simple_submartingale")])), @tactics.all_tac])
  let t1088 = @tactics.subgoal_then(@term_syntax.parse_term("filtration((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool))"), (x1085 : @kernel.Thm) => @tactics.assume_tac(x1085))
  let t1084 = @tactics.repeat_tac(@tactics.gen_tac)
  let t1277 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_FORALL_IMP_THM")])), t1084), @tactics.strip_tac), t1088), t1089), t1093), t1094), t1098), t1099), @nums.induct_tac), t1276)
  thm_store.set("SIMPLE_DOOB_MAXIMAL_INEQUALITY_STRONG", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, ∀ c : Real, ∀ n : Num, simple_submartingale(p, FF, X) && real_of_num(0) < c && (∀ m : Num, ∀ x : A, IN(x, prob_carrier(p)) → real_of_num(0) <= X(m, x)) → c * prob(p, {(x : A) | IN(x, prob_carrier(p)) && running_max(X, n, x) >= c}) <= simple_expectation(p, (x : A) => X(n, x) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && running_max(X, n, y) >= c}, x))"), t1277))
}

///|
/// DOOB_MAXIMAL_INEQUALITY
fn step_62() -> Unit raise {
  let t1310 = @simp.asm_rewrite_tac(@list.List([]))
  let t1306 = @term_syntax.parse_term("(y : A)")
  let t1307 = @list.List([@term_syntax.parse_term("(n : Num)"), t1306])
  let t1311 = @tactics.then_tac(@tactics.first_x_assum(fn(x1309 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x1303 : @kernel.Thm) => @tactics.mp_tac(x1303))(((x1308 : @kernel.Thm) => @bool.specl(t1307, x1308))(x1309))
  }), t1310)
  let t1312 = @list.List([@simp.rewrite_tac(@list.List([@realax.thm("REAL_LE_REFL")])), t1311])
  let t1302 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_MUL_RID"), @calc_int.thm("REAL_MUL_RZERO")]))
  let t1301 = @simp.rewrite_tac(@list.List([@random_variables.thm("indicator_fn"), @sets.thm("IN_ELIM_THM")]))
  let t1300 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : A)"))
  let t1298 = @simp.asm_rewrite_tac(@list.List([]))
  let t1299 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("ETA_AX")])), t1298), @tactics.all_tac])
  let t1293 = @meson.asm_meson_tac(@list.List([thm_store.get("simple_submartingale"), thm_store.get("simple_adapted"), thm_store.get("filtration"), thm_store.get("sub_sigma_algebra"), @sets.thm("SUBSET")]))
  let t1292 = @meson.asm_meson_tac(@list.List([thm_store.get("simple_submartingale"), thm_store.get("simple_adapted")]))
  let t1294 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("RUNNING_MAX_EXCEEDS_IN_FILTRATION")), t1292), t1293])
  let t1291 = @tactics.subgoal_then(@term_syntax.parse_term("IN({(y : A) | IN(y, prob_carrier((p : Prob_space[A]))) && running_max((X : (Num, A) -> Real), (n : Num), y) >= (c : Real)}, (FF : (Num, (A) -> Bool) -> Bool)(n))"), (x1288 : @kernel.Thm) => @tactics.mp_tac(x1288))
  let t1295 = @tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_INDICATOR")), t1291), t1294)
  let t1296 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t1295])
  let t1287 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t1297 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_MUL")), t1287), @tactics.conj_tac), t1296), @tactics.all_tac])
  let t1286 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("simple_submartingale")])), @tactics.all_tac])
  let t1285 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, simple_rv((p : Prob_space[A]), (X : (Num, A) -> Real)(n))"), (x1282 : @kernel.Thm) => @tactics.assume_tac(x1282))
  let t1313 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_EXPECTATION_MONO")), t1285), t1286), @tactics.conj_tac), t1297), @tactics.conj_tac), t1299), t1300), @tactics.disch_tac), @tactics.beta_tac), t1301), @class.cond_cases_tac), t1302), t1312)
  let t1281 = @simp.asm_rewrite_tac(@list.List([]))
  let t1280 = @tactics.exists_tac(@term_syntax.parse_term("(FF : (Num, (A) -> Bool) -> Bool)"))
  let t1314 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SIMPLE_DOOB_MAXIMAL_INEQUALITY_STRONG")), t1280), t1281), t1313])
  let t1279 = @tactics.exists_tac(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)((n : Num), x) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && running_max(X, n, y) >= (c : Real)}, x))"))
  let t1278 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t1315 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1278), t1279), @tactics.conj_tac), t1314)
  thm_store.set("DOOB_MAXIMAL_INEQUALITY", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, ∀ c : Real, ∀ n : Num, simple_submartingale(p, FF, X) && real_of_num(0) < c && (∀ m : Num, ∀ x : A, IN(x, prob_carrier(p)) → real_of_num(0) <= X(m, x)) → c * prob(p, {(x : A) | IN(x, prob_carrier(p)) && running_max(X, n, x) >= c}) <= simple_expectation(p, X(n))"), t1315))
}

///|
/// SIMPLE_DOOB_OPTIONAL_STOPPING
fn step_63() -> Unit raise {
  let t1339 = @simp.asm_simp_tac(@list.List([@equal.gsym(@expectation.thm("EXPECTATION_SIMPLE_AGREE"))]))
  let t1337 = @meson.asm_meson_tac(@list.List([thm_store.get("simple_martingale")]))
  let t1335 = @simp.simp_tac(@list.List([]))
  let t1334 = @meson.asm_meson_tac(@list.List([thm_store.get("simple_martingale")]))
  let t1333 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("bounded_stopping_time")])), @tactics.all_tac])
  let t1336 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("simple_martingale")])), @tactics.all_tac])), @tactics.conj_tac), t1333), t1334), t1335])
  let t1330 = @term_syntax.parse_term("(tau : (A) -> Num)")
  let t1331 = @term_syntax.parse_term("(X : (Num, A) -> Real)")
  let t1332 = @term_syntax.parse_term("(FF : (Num, (A) -> Bool) -> Bool)")
  let t1338 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t1332, t1331, t1330]), thm_store.get("SIMPLE_RV_STOPPED_PROCESS"))), @tactics.ants_tac), t1336), t1337])), @tactics.all_tac])
  let t1329 = @tactics.subgoal_then(@term_syntax.parse_term("simple_rv((p : Prob_space[A]), stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num), (n : Num))) && simple_rv(p, X(0))"), @tactics.strip_assume_tac)
  let t1325 = @term_syntax.parse_term("(n : Num)")
  let t1328 = @tactics.disch_then(fn(x1327 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x1322 : @kernel.Thm) => @tactics.mp_tac(x1322))(((x1326 : @kernel.Thm) => @bool.spec(t1325, x1326))(x1327))
  })
  let t1321 = @simp.asm_rewrite_tac(@list.List([]))
  let t1316 = @term_syntax.parse_term("(N : Num)")
  let t1317 = @term_syntax.parse_term("(tau : (A) -> Num)")
  let t1318 = @term_syntax.parse_term("(X : (Num, A) -> Real)")
  let t1319 = @term_syntax.parse_term("(FF : (Num, (A) -> Bool) -> Bool)")
  let t1320 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t1319, t1318, t1317, t1316]), thm_store.get("SIMPLE_DOOB_OPTIONAL_STOPPING_BOUNDED")))
  let t1340 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1320), t1321), t1328), t1329), t1338), t1339)
  thm_store.set("SIMPLE_DOOB_OPTIONAL_STOPPING", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, ∀ tau : (A) -> Num, ∀ N : Num, simple_martingale(p, FF, X) && bounded_stopping_time(p, FF, tau, N) → (∀ n : Num, expectation(p, stopped_process(X, tau, n)) == expectation(p, X(0)))"), t1340))
}

///|
/// DOOB_MAXIMAL_INEQUALITY_GENERAL
fn step_64() -> Unit raise {
  let t1347 = @simp.asm_rewrite_tac(@list.List([]))
  let t1346 = @tactics.exists_tac(@term_syntax.parse_term("(FF : (Num, (A) -> Bool) -> Bool)"))
  let t1348 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("DOOB_MAXIMAL_INEQUALITY")), t1346), t1347)
  let t1345 = @meson.asm_meson_tac(@list.List([thm_store.get("simple_submartingale")]))
  let t1349 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("EXPECTATION_SIMPLE_AGREE")), t1345), t1348])
  let t1344 = @tactics.subgoal_then(@term_syntax.parse_term("expectation((p : Prob_space[A]), (X : (Num, A) -> Real)((n : Num))) == simple_expectation(p, X(n))"), (x1341 : @kernel.Thm) => @tactics.subst1_tac(x1341))
  let t1350 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1344), t1349)
  thm_store.set("DOOB_MAXIMAL_INEQUALITY_GENERAL", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, ∀ c : Real, ∀ n : Num, simple_submartingale(p, FF, X) && real_of_num(0) < c && (∀ m : Num, ∀ x : A, IN(x, prob_carrier(p)) → real_of_num(0) <= X(m, x)) → c * prob(p, {(x : A) | IN(x, prob_carrier(p)) && running_max(X, n, x) >= c}) <= expectation(p, X(n))"), t1350))
}

///|
/// STOPPING_TIME_GT_IN_FF
fn step_65() -> Unit raise {
  let t1372 = @sets.set_tac(@list.List([@arith.thm("NOT_LE"), @arith.thm("GT")]))
  let t1371 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(a : Bool) == (b : Bool) → a → b")))
  let t1370 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("sub_sigma_algebra")])), @tactics.all_tac])
  let t1369 = @tactics.subgoal_then(@term_syntax.parse_term("UNIONS((FF : (Num, (A) -> Bool) -> Bool)((n : Num))) == prob_carrier((p : Prob_space[A]))"), (x1366 : @kernel.Thm) => @tactics.subst1_tac(x1366))
  let t1365 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("sub_sigma_algebra"), @probability_measure.thm("sigma_algebra")])), @tactics.all_tac])
  let t1364 = @tactics.subgoal_then(@term_syntax.parse_term("IN(DIFF(UNIONS((FF : (Num, (A) -> Bool) -> Bool)((n : Num))), {(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (tau : (A) -> Num)(x) <= n}), FF(n))"), (x1361 : @kernel.Thm) => @tactics.mp_tac(x1361))
  let t1360 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("stopping_time")])), @tactics.all_tac])
  let t1359 = @tactics.subgoal_then(@term_syntax.parse_term("IN({(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (tau : (A) -> Num)(x) <= (n : Num)}, (FF : (Num, (A) -> Bool) -> Bool)(n))"), (x1356 : @kernel.Thm) => @tactics.assume_tac(x1356))
  let t1355 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("filtration")])), @tactics.all_tac])
  let t1354 = @tactics.subgoal_then(@term_syntax.parse_term("sub_sigma_algebra((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool)((n : Num)))"), (x1351 : @kernel.Thm) => @tactics.assume_tac(x1351))
  let t1373 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1354), t1355), t1359), t1360), t1364), t1365), t1369), t1370), t1371), @tactics.ap_thm_tac), @tactics.ap_term_tac), t1372)
  thm_store.set("STOPPING_TIME_GT_IN_FF", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ tau : (A) -> Num, ∀ n : Num, filtration(p, FF) && stopping_time(p, FF, tau) → IN({(x : A) | IN(x, prob_carrier(p)) && tau(x) > n}, FF(n))"), t1373))
}

///|
/// SIMPLE_RV_EQ_ON_CARRIER
fn step_66() -> Unit raise {
  let t1389 = @meson.asm_meson_tac(@list.List([@expectation.thm("simple_rv")]))
  let t1388 = @meson.asm_meson_tac(@list.List([]))
  let t1387 = @tactics.exists_tac(@term_syntax.parse_term("(x' : A)"))
  let t1390 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM")])), @tactics.gen_tac), @tactics.eq_tac), @tactics.strip_tac), t1387), t1388), t1389])
  let t1391 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("{(f : (A) -> Real)((x : A)) | IN(x, prob_carrier((p : Prob_space[A])))} == {(g : (A) -> Real)((x : A)) | IN(x, prob_carrier(p))}"), (x1384 : @kernel.Thm) => @tactics.subst1_tac(x1384)), t1390)
  let t1382 = @meson.asm_meson_tac(@list.List([@expectation.thm("simple_rv"), @random_variables.thm("random_variable")]))
  let t1381 = @meson.asm_meson_tac(@list.List([]))
  let t1380 = @simp.asm_rewrite_tac(@list.List([]))
  let t1383 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM")])), @tactics.gen_tac), @tactics.eq_tac), @tactics.strip_tac), t1380), t1381), t1382])
  let t1379 = @tactics.subgoal_then(@term_syntax.parse_term("{(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (f : (A) -> Real)(x) <= (v : Real)} == {(x : A) | IN(x, prob_carrier(p)) && (g : (A) -> Real)(x) <= v}"), (x1376 : @kernel.Thm) => @tactics.subst1_tac(x1376))
  let t1375 = @tactics.x_gen_tac(@term_syntax.parse_term("(v : Real)"))
  let t1392 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@random_variables.thm("random_variable")])), t1375), t1379), t1383), t1391])
  let t1374 = @simp.rewrite_tac(@list.List([@expectation.thm("simple_rv")]))
  let t1393 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1374), @tactics.conj_tac), t1392)
  thm_store.set("SIMPLE_RV_EQ_ON_CARRIER", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ f : (A) -> Real, ∀ g : (A) -> Real, simple_rv(p, g) && (∀ x : A, IN(x, prob_carrier(p)) → f(x) == g(x)) → simple_rv(p, f)"), t1393))
}

///|
/// SUM_RANDOM_INDEX
fn step_67() -> Unit raise {
  let t1425 = @tactics.subgoal_then(@term_syntax.parse_term("!((x' : Num) <= (tau : (B) -> Num)((x : B)))"), fn(x1423 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_1 = x1423
    @simp.rewrite_tac(@list.List([th_1, @calc_int.thm("REAL_MUL_RZERO")]))
  })
  let t1422 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1421 = @simp.rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG")]))
  let t1426 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@iterate.thm("SUM_EQ_0")), t1421), t1422), @tactics.beta_tac), t1425), @int.asm_arith_tac), @calc_rat.real_arith_tac])
  let t1420 = @tactics.subgoal_then(@term_syntax.parse_term("sum(op_dot_dot((tau : (B) -> Num)((x : B)) + 1, (M : Num)), (i : Num) => (f : (Num) -> Real)(i) * (if i <= tau(x) { real_of_num(1) } else { real_of_num(0) })) == real_of_num(0)"), (x1417 : @kernel.Thm) => @tactics.subst1_tac(x1417))
  let t1415 = @tactics.subgoal_then(@term_syntax.parse_term("(x' : Num) <= (tau : (B) -> Num)((x : B))"), fn(x1413 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x1413
    @simp.rewrite_tac(@list.List([th, @realarith.thm("REAL_MUL_RID")]))
  })
  let t1412 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1411 = @simp.rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG")]))
  let t1416 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@iterate.thm("SUM_EQ")), t1411), t1412), @tactics.beta_tac), t1415), @int.asm_arith_tac), @tactics.all_tac])
  let t1410 = @tactics.subgoal_then(@term_syntax.parse_term("sum(op_dot_dot(0, (tau : (B) -> Num)((x : B))), (i : Num) => (f : (Num) -> Real)(i) * (if i <= tau(x) { real_of_num(1) } else { real_of_num(0) })) == sum(op_dot_dot(0, tau(x)), (i : Num) => f(i))"), (x1407 : @kernel.Thm) => @tactics.subst1_tac(x1407))
  let t1406 = @simp.asm_simp_tac(@list.List([@iterate.thm("SUM_UNION"), @iterate.thm("FINITE_NUMSEG")]))
  let t1404 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t1405 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("DISJOINT"), @sets.thm("EXTENSION"), @sets.thm("IN_INTER"), @iterate.thm("IN_NUMSEG"), @sets.thm("NOT_IN_EMPTY")])), t1404), @int.asm_arith_tac), @tactics.all_tac])
  let t1403 = @tactics.subgoal_then(@term_syntax.parse_term("DISJOINT(op_dot_dot(0, (tau : (B) -> Num)((x : B))), op_dot_dot(tau(x) + 1, (M : Num)))"), (x1400 : @kernel.Thm) => @tactics.assume_tac(x1400))
  let t1398 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t1399 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_UNION"), @iterate.thm("IN_NUMSEG")])), t1398), @int.asm_arith_tac), @tactics.all_tac])
  let t1397 = @tactics.subgoal_then(@term_syntax.parse_term("op_dot_dot(0, (M : Num)) == UNION(op_dot_dot(0, (tau : (B) -> Num)((x : B))), op_dot_dot(tau(x) + 1, M))"), (x1394 : @kernel.Thm) => @tactics.subst1_tac(x1394))
  let t1427 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1397), t1399), t1403), t1405), t1406), t1410), t1416), t1420), t1426)
  thm_store.set("SUM_RANDOM_INDEX", @tactics.prove(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ tau : (B) -> Num, ∀ M : Num, ∀ x : B, tau(x) <= M → sum(op_dot_dot(0, tau(x)), (i : Num) => f(i)) == sum(op_dot_dot(0, M), (i : Num) => f(i) * (if i <= tau(x) { real_of_num(1) } else { real_of_num(0) }))"), t1427))
}

///|
/// STOPPING_TIME_GE_EVENT
fn step_68() -> Unit raise {
  let t1446 = @meson.asm_meson_tac(@list.List([thm_store.get("filtration"), thm_store.get("sub_sigma_algebra"), @sets.thm("SUBSET")]))
  let t1445 = @simp.asm_rewrite_tac(@list.List([]))
  let t1441 = @term_syntax.parse_term("(i : Num)")
  let t1442 = @term_syntax.parse_term("(tau : (A) -> Num)")
  let t1443 = @term_syntax.parse_term("(FF : (Num, (A) -> Bool) -> Bool)")
  let t1444 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t1443, t1442, t1441]), thm_store.get("STOPPING_TIME_GT_IN_FF")))
  let t1439 = @simp.rewrite_tac(@list.List([@arith.thm("GT")]))
  let t1438 = @simp.asm_rewrite_tac(@list.List([]))
  let t1437 = @class.asm_cases_tac(@term_syntax.parse_term("IN((x : A), prob_carrier((p : Prob_space[A])))"))
  let t1436 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t1440 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM")])), t1436), t1437), t1438), t1439), @int.arith_tac), @tactics.all_tac])
  let t1447 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.strip_tac, @tactics.subgoal_then(@term_syntax.parse_term("{(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && SUC((i : Num)) <= (tau : (A) -> Num)(x)} == {(x : A) | IN(x, prob_carrier(p)) && tau(x) > i}"), (x1433 : @kernel.Thm) => @tactics.subst1_tac(x1433))), t1440), t1444), t1445), @tactics.disch_tac), t1446)
  let t1432 = @simp.rewrite_tac(@list.List([@probability_measure.thm("PROB_CARRIER_IN_EVENTS")]))
  let t1431 = @list.List([@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM"), @arith.thm("LE_0")])), @tactics.all_tac])
  let t1448 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.strip_tac, @tactics.subgoal_then(@term_syntax.parse_term("{(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && 0 <= (tau : (A) -> Num)(x)} == prob_carrier(p)"), (x1428 : @kernel.Thm) => @tactics.subst1_tac(x1428))), t1431), t1432), t1447])
  let t1449 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), @tactics.gen_tac), @nums.induct_tac), t1448)
  thm_store.set("STOPPING_TIME_GE_EVENT", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ tau : (A) -> Num, ∀ i : Num, filtration(p, FF) && stopping_time(p, FF, tau) → IN({(x : A) | IN(x, prob_carrier(p)) && i <= tau(x)}, prob_events(p))"), t1449))
}

///|
/// STOPPING_TIME_SUC_GE_IN_FF
fn step_69() -> Unit raise {
  let t1458 = @simp.asm_rewrite_tac(@list.List([]))
  let t1459 = @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("STOPPING_TIME_GT_IN_FF")), t1458)
  let t1457 = @simp.rewrite_tac(@list.List([@arith.thm("GT")]))
  let t1456 = @simp.asm_rewrite_tac(@list.List([]))
  let t1455 = @class.asm_cases_tac(@term_syntax.parse_term("IN((x : A), prob_carrier((p : Prob_space[A])))"))
  let t1454 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t1460 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM")])), t1454), t1455), t1456), t1457), @int.arith_tac), t1459])
  let t1453 = @tactics.subgoal_then(@term_syntax.parse_term("{(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && SUC((n : Num)) <= (tau : (A) -> Num)(x)} == {(x : A) | IN(x, prob_carrier(p)) && tau(x) > n}"), (x1450 : @kernel.Thm) => @tactics.subst1_tac(x1450))
  let t1461 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1453), t1460)
  thm_store.set("STOPPING_TIME_SUC_GE_IN_FF", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ tau : (A) -> Num, ∀ n : Num, filtration(p, FF) && stopping_time(p, FF, tau) → IN({(x : A) | IN(x, prob_carrier(p)) && SUC(n) <= tau(x)}, FF(n))"), t1461))
}

///|
/// WALD_TERM_EXPECTATION
fn step_70() -> Unit raise {
  let t1512 = @meson.asm_meson_tac(@list.List([@arith.thm("LE_0")]))
  let t1511 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_MUL_RID"), @class.thm("ETA_AX")]))
  let t1509 = @simp.rewrite_tac(@list.List([@probability_measure.thm("PROB_SPACE")]))
  let t1508 = @list.List([@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM"), @arith.thm("LE_0")])), @tactics.all_tac])
  let t1510 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("{(y : A) | IN(y, prob_carrier((p : Prob_space[A]))) && 0 <= (tau : (A) -> Num)(y)} == prob_carrier(p)"), (x1505 : @kernel.Thm) => @tactics.subst1_tac(x1505)), t1508), t1509), @tactics.all_tac])
  let t1504 = @tactics.subgoal_then(@term_syntax.parse_term("prob((p : Prob_space[A]), {(y : A) | IN(y, prob_carrier(p)) && 0 <= (tau : (A) -> Num)(y)}) == real_of_num(1)"), (x1501 : @kernel.Thm) => @tactics.subst1_tac(x1501))
  let t1499 = @simp.asm_simp_tac(@list.List([@class.thm("ETA_AX")]))
  let t1500 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_EXPECTATION_EXT")), t1499), @tactics.all_tac])
  let t1498 = @tactics.subgoal_then(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)(0, x) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && 0 <= (tau : (A) -> Num)(y)}, x)) == simple_expectation(p, X(0))"), (x1495 : @kernel.Thm) => @tactics.subst1_tac(x1495))
  let t1493 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_MUL_RID")]))
  let t1492 = @simp.rewrite_tac(@list.List([@random_variables.thm("indicator_fn"), @sets.thm("IN_ELIM_THM"), @arith.thm("LE_0")]))
  let t1494 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : A)")), @tactics.disch_tac), t1492), t1493), @tactics.all_tac])
  let t1491 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : A, IN(x, prob_carrier((p : Prob_space[A]))) → (X : (Num, A) -> Real)(0, x) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && 0 <= (tau : (A) -> Num)(y)}, x) == X(0, x)"), (x1488 : @kernel.Thm) => @tactics.assume_tac(x1488))
  let t1487 = @list.List([@meson.asm_meson_tac(@list.List([@nums.thm("num_CASES")])), @tactics.all_tac])
  let t1513 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(i : Num) == 0"), (x1484 : @kernel.Thm) => @tactics.subst_all_tac(x1484)), t1487), t1491), t1494), t1498), t1500), t1504), t1510), t1511), t1512)
  let t1483 = @meson.asm_meson_tac(@list.List([]))
  let t1481 = @simp.asm_rewrite_tac(@list.List([]))
  let t1482 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("STOPPING_TIME_SUC_GE_IN_FF")), t1481), @tactics.all_tac])
  let t1480 = @tactics.subgoal_then(@term_syntax.parse_term("IN({(y : A) | IN(y, prob_carrier((p : Prob_space[A]))) && SUC((n : Num)) <= (tau : (A) -> Num)(y)}, (FF : (Num, (A) -> Bool) -> Bool)(n))"), (x1477 : @kernel.Thm) => @tactics.assume_tac(x1477))
  let t1475 = @simp.asm_rewrite_tac(@list.List([]))
  let t1476 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("(i : Num) <= (M : Num)")), t1475), @int.arith_tac), @tactics.all_tac])
  let t1474 = @tactics.subgoal_then(@term_syntax.parse_term("(n : Num) <= (M : Num)"), (x1471 : @kernel.Thm) => @tactics.assume_tac(x1471))
  let t1470 = @simp.asm_rewrite_tac(@list.List([]))
  let t1468 = @term_syntax.parse_term("(n : Num)")
  let t1514 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum((x1469 : @kernel.Thm) => @tactics.x_choose_tac(t1468, x1469)), t1470), t1474), t1476), t1480), t1482), t1483), t1513])
  let t1467 = @class.asm_cases_tac(@term_syntax.parse_term("∃ n : Num, (i : Num) == SUC(n)"))
  let t1466 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("bounded_stopping_time")])), @tactics.all_tac])
  let t1465 = @tactics.subgoal_then(@term_syntax.parse_term("stopping_time((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool), (tau : (A) -> Num))"), (x1462 : @kernel.Thm) => @tactics.assume_tac(x1462))
  let t1515 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t1465), t1466), t1467), t1514)
  thm_store.set("WALD_TERM_EXPECTATION", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, ∀ tau : (A) -> Num, ∀ M : Num, ∀ mu : Real, ∀ i : Num, filtration(p, FF) && (∀ n : Num, n <= M → simple_rv(p, X(n))) && (∀ n : Num, n <= M → simple_expectation(p, X(n)) == mu) && (∀ n : Num, n <= M → (∀ a : (A) -> Bool, IN(a, FF(n)) → simple_expectation(p, (x : A) => X(SUC(n), x) * indicator_fn(a, x)) == mu * prob(p, a))) && bounded_stopping_time(p, FF, tau, M) && i <= M → simple_expectation(p, (x : A) => X(i, x) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && i <= tau(y)}, x)) == mu * prob(p, {(y : A) | IN(y, prob_carrier(p)) && i <= tau(y)})"), t1515))
}

///|
/// INDICATOR_SUM_STOPPING_TIME
fn step_71() -> Unit raise {
  let t1557 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_ADD"))]))
  let t1556 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_MUL_RID"), @equal.gsym(@real.thm("REAL_OF_NUM_SUC"))]))
  let t1555 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_ADD_RID"), @iterate.thm("SUM_CONST_NUMSEG"), @arith.thm("SUB_0")]))
  let t1553 = @tactics.first_x_assum(fn(x1552 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x1549 : @kernel.Thm) => @tactics.mp_tac(x1549))(@bool.conjunct2(x1552))
  })
  let t1548 = @simp.rewrite_tac(@list.List([]))
  let t1547 = @simp.rewrite_tac(@list.List([@random_variables.thm("indicator_fn"), @sets.thm("IN_ELIM_THM")]))
  let t1546 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1545 = @simp.rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG")]))
  let t1554 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@iterate.thm("SUM_EQ_0")), t1545), t1546), t1547), @class.cond_cases_tac), t1548), t1553), @int.asm_arith_tac), @tactics.all_tac])
  let t1544 = @tactics.subgoal_then(@term_syntax.parse_term("sum(op_dot_dot((tau : (A) -> Num)((x : A)) + 1, (M : Num)), (i : Num) => indicator_fn({(y : A) | IN(y, prob_carrier((p : Prob_space[A]))) && i <= tau(y)}, x)) == real_of_num(0)"), (x1541 : @kernel.Thm) => @tactics.subst1_tac(x1541))
  let t1539 = @simp.rewrite_tac(@list.List([]))
  let t1538 = @simp.asm_rewrite_tac(@list.List([]))
  let t1537 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([]))])
  let t1536 = @class.asm_cases_tac(@term_syntax.parse_term("IN((x : A), prob_carrier((p : Prob_space[A])))"))
  let t1535 = @simp.rewrite_tac(@list.List([@random_variables.thm("indicator_fn"), @sets.thm("IN_ELIM_THM")]))
  let t1534 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1533 = @simp.rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG")]))
  let t1540 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@iterate.thm("SUM_EQ")), t1533), t1534), t1535), t1536), t1537), t1538), @class.cond_cases_tac), t1539), @int.asm_arith_tac), @tactics.all_tac])
  let t1532 = @tactics.subgoal_then(@term_syntax.parse_term("sum(op_dot_dot(0, (tau : (A) -> Num)((x : A))), (i : Num) => indicator_fn({(y : A) | IN(y, prob_carrier((p : Prob_space[A]))) && i <= tau(y)}, x)) == sum(op_dot_dot(0, tau(x)), (i : Num) => real_of_num(1))"), (x1529 : @kernel.Thm) => @tactics.subst1_tac(x1529))
  let t1528 = @simp.asm_simp_tac(@list.List([@iterate.thm("SUM_UNION"), @iterate.thm("FINITE_NUMSEG")]))
  let t1526 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t1527 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("DISJOINT"), @sets.thm("EXTENSION"), @sets.thm("IN_INTER"), @iterate.thm("IN_NUMSEG"), @sets.thm("NOT_IN_EMPTY")])), t1526), @int.asm_arith_tac), @tactics.all_tac])
  let t1525 = @tactics.subgoal_then(@term_syntax.parse_term("DISJOINT(op_dot_dot(0, (tau : (A) -> Num)((x : A))), op_dot_dot(tau(x) + 1, (M : Num)))"), (x1522 : @kernel.Thm) => @tactics.assume_tac(x1522))
  let t1520 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t1521 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_UNION"), @iterate.thm("IN_NUMSEG")])), t1520), @int.asm_arith_tac), @tactics.all_tac])
  let t1519 = @tactics.subgoal_then(@term_syntax.parse_term("op_dot_dot(0, (M : Num)) == UNION(op_dot_dot(0, (tau : (A) -> Num)((x : A))), op_dot_dot(tau(x) + 1, M))"), (x1516 : @kernel.Thm) => @tactics.subst1_tac(x1516))
  let t1558 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t1519), t1521), t1525), t1527), t1528), t1532), t1540), t1544), t1554), t1555), t1556), t1557), @calc_rat.real_arith_tac)
  thm_store.set("INDICATOR_SUM_STOPPING_TIME", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ tau : (A) -> Num, ∀ M : Num, ∀ x : A, IN(x, prob_carrier(p)) && tau(x) <= M → sum(op_dot_dot(0, M), (i : Num) => indicator_fn({(y : A) | IN(y, prob_carrier(p)) && i <= tau(y)}, x)) == real_of_num(SUC(tau(x)))"), t1558))
}

///|
/// WALD_EQUATION
fn step_72() -> Unit raise {
  let t1679 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t1675 = @simp.rewrite_tac(@list.List([]))
  let t1676 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t1675)
  let t1674 = @simp.asm_rewrite_tac(@list.List([]))
  let t1677 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_INDICATOR")), t1674), t1676])
  let t1673 = @tactics.exists_tac(@term_syntax.parse_term("indicator_fn({(y : A) | IN(y, prob_carrier((p : Prob_space[A]))) && (i : Num) <= (tau : (A) -> Num)(y)})"))
  let t1672 = @tactics.match_mp_tac(thm_store.get("SIMPLE_RV_EQ_ON_CARRIER"))
  let t1678 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1672), t1673), @tactics.conj_tac), t1677), @tactics.all_tac])
  let t1671 = @simp.rewrite_tac(@list.List([]))
  let t1668 = @term_syntax.parse_term("(M : Num)")
  let t1669 = @term_syntax.parse_term("(i : Num) => (x : A) => indicator_fn({(y : A) | IN(y, prob_carrier((p : Prob_space[A]))) && i <= (tau : (A) -> Num)(y)}, x)")
  let t1670 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t1669, t1668]), @expectation.thm("SIMPLE_EXPECTATION_SUM_NUMSEG")))
  let t1666 = @simp.asm_simp_tac(@list.List([]))
  let t1662 = @term_syntax.parse_term("(x : A)")
  let t1663 = @term_syntax.parse_term("(M : Num)")
  let t1664 = @term_syntax.parse_term("(tau : (A) -> Num)")
  let t1665 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t1664, t1663, t1662]), thm_store.get("INDICATOR_SUM_STOPPING_TIME")))
  let t1661 = @tactics.conv_tac(@equal.sym_conv)
  let t1660 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t1667 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_EXPECTATION_EXT")), t1660), @tactics.disch_tac), t1661), t1665), t1666), @tactics.all_tac])
  let t1659 = @tactics.subgoal_then(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), (x : A) => real_of_num(SUC((tau : (A) -> Num)(x)))) == simple_expectation(p, (x : A) => sum(op_dot_dot(0, (M : Num)), (i : Num) => indicator_fn({(y : A) | IN(y, prob_carrier(p)) && i <= tau(y)}, x)))"), (x1656 : @kernel.Thm) => @tactics.subst1_tac(x1656))
  let t1655 = @tactics.conv_tac(@equal.sym_conv)
  let t1653 = @simp.asm_rewrite_tac(@list.List([]))
  let t1652 = @tactics.match_mp_tac(@expectation.thm("SIMPLE_EXPECTATION_INDICATOR"))
  let t1651 = @tactics.conv_tac(@equal.sym_conv)
  let t1650 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1649 = @simp.rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG")]))
  let t1654 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@iterate.thm("SUM_EQ")), t1649), t1650), @tactics.beta_tac), t1651), t1652), t1653), @tactics.all_tac])
  let t1648 = @tactics.subgoal_then(@term_syntax.parse_term("sum(op_dot_dot(0, (M : Num)), (i : Num) => prob((p : Prob_space[A]), {(y : A) | IN(y, prob_carrier(p)) && i <= (tau : (A) -> Num)(y)})) == sum(op_dot_dot(0, M), (i : Num) => simple_expectation(p, indicator_fn({(y : A) | IN(y, prob_carrier(p)) && i <= tau(y)})))"), (x1645 : @kernel.Thm) => @tactics.subst1_tac(x1645))
  let t1644 = @simp.rewrite_tac(@list.List([@iterate.thm("SUM_LMUL")]))
  let t1642 = @simp.asm_simp_tac(@list.List([]))
  let t1641 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1640 = @simp.rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG")]))
  let t1643 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@iterate.thm("SUM_EQ")), t1640), t1641), @tactics.beta_tac), t1642), @tactics.all_tac])
  let t1639 = @tactics.subgoal_then(@term_syntax.parse_term("sum(op_dot_dot(0, (M : Num)), (i : Num) => simple_expectation((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)(i, x) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && i <= (tau : (A) -> Num)(y)}, x))) == sum(op_dot_dot(0, M), (i : Num) => (mu : Real) * prob(p, {(y : A) | IN(y, prob_carrier(p)) && i <= tau(y)}))"), (x1636 : @kernel.Thm) => @tactics.subst1_tac(x1636))
  let t1634 = @simp.asm_rewrite_tac(@list.List([]))
  let t1627 = @term_syntax.parse_term("(i : Num)")
  let t1628 = @term_syntax.parse_term("(mu : Real)")
  let t1629 = @term_syntax.parse_term("(M : Num)")
  let t1630 = @term_syntax.parse_term("(tau : (A) -> Num)")
  let t1631 = @term_syntax.parse_term("(X : (Num, A) -> Real)")
  let t1632 = @term_syntax.parse_term("(FF : (Num, (A) -> Bool) -> Bool)")
  let t1633 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t1632, t1631, t1630, t1629, t1628, t1627]), thm_store.get("WALD_TERM_EXPECTATION")))
  let t1635 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1633), t1634), @tactics.all_tac])
  let t1626 = @tactics.subgoal_then(@term_syntax.parse_term("∀ i : Num, i <= (M : Num) → simple_expectation((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)(i, x) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && i <= (tau : (A) -> Num)(y)}, x)) == (mu : Real) * prob(p, {(y : A) | IN(y, prob_carrier(p)) && i <= tau(y)})"), (x1623 : @kernel.Thm) => @tactics.assume_tac(x1623))
  let t1621 = @simp.asm_rewrite_tac(@list.List([]))
  let t1620 = @tactics.disch_then(@tactics.match_mp_tac)
  let t1619 = @simp.rewrite_tac(@list.List([]))
  let t1617 = @term_syntax.parse_term("(M : Num)")
  let t1618 = @term_syntax.parse_term("(i : Num) => (x : A) => (X : (Num, A) -> Real)(i, x) * indicator_fn({(y : A) | IN(y, prob_carrier((p : Prob_space[A]))) && i <= (tau : (A) -> Num)(y)}, x)")
  let t1622 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t1618, t1617]), @expectation.thm("SIMPLE_EXPECTATION_SUM_NUMSEG"))), t1619), t1620), t1621), @tactics.all_tac])
  let t1616 = @tactics.subgoal_then(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), (x : A) => sum(op_dot_dot(0, (M : Num)), (i : Num) => (X : (Num, A) -> Real)(i, x) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && i <= (tau : (A) -> Num)(y)}, x))) == sum(op_dot_dot(0, M), (i : Num) => simple_expectation(p, (x : A) => X(i, x) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && i <= tau(y)}, x)))"), (x1613 : @kernel.Thm) => @tactics.subst1_tac(x1613))
  let t1611 = @simp.asm_simp_tac(@list.List([]))
  let t1612 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_EXPECTATION_EXT")), t1611), @tactics.all_tac])
  let t1610 = @tactics.subgoal_then(@term_syntax.parse_term("simple_expectation((p : Prob_space[A]), (x : A) => sum(op_dot_dot(0, (tau : (A) -> Num)(x)), (i : Num) => (X : (Num, A) -> Real)(i, x))) == simple_expectation(p, (x : A) => sum(op_dot_dot(0, (M : Num)), (i : Num) => X(i, x) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && i <= tau(y)}, x)))"), (x1607 : @kernel.Thm) => @tactics.subst1_tac(x1607))
  let t1605 = @simp.asm_rewrite_tac(@list.List([]))
  let t1604 = @simp.rewrite_tac(@list.List([@random_variables.thm("indicator_fn"), @sets.thm("IN_ELIM_THM")]))
  let t1603 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1602 = @simp.rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG")]))
  let t1601 = @tactics.match_mp_tac(@iterate.thm("SUM_EQ"))
  let t1600 = @tactics.disch_then(fn(x1598 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x1598
    @simp.rewrite_tac(@list.List([th]))
  })
  let t1597 = @simp.asm_rewrite_tac(@list.List([]))
  let t1593 = @term_syntax.parse_term("(x : A)")
  let t1594 = @term_syntax.parse_term("(M : Num)")
  let t1595 = @term_syntax.parse_term("(tau : (A) -> Num)")
  let t1596 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(i : Num) => (X : (Num, A) -> Real)(i, (x : A))"), t1595, t1594, t1593]), thm_store.get("SUM_RANDOM_INDEX")))
  let t1592 = @list.List([@simp.asm_simp_tac(@list.List([])), @tactics.all_tac])
  let t1591 = @tactics.subgoal_then(@term_syntax.parse_term("(tau : (A) -> Num)((x : A)) <= (M : Num)"), (x1588 : @kernel.Thm) => @tactics.assume_tac(x1588))
  let t1606 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : A)")), @tactics.disch_tac), t1591), t1592), t1596), t1597), t1600), t1601), t1602), t1603), @tactics.beta_tac), @tactics.ap_term_tac), t1604), t1605), @tactics.all_tac])
  let t1587 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : A, IN(x, prob_carrier((p : Prob_space[A]))) → sum(op_dot_dot(0, (tau : (A) -> Num)(x)), (i : Num) => (X : (Num, A) -> Real)(i, x)) == sum(op_dot_dot(0, (M : Num)), (i : Num) => X(i, x) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && i <= tau(y)}, x))"), (x1584 : @kernel.Thm) => @tactics.assume_tac(x1584))
  let t1580 = @simp.asm_rewrite_tac(@list.List([]))
  let t1581 = @tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_INDICATOR")), t1580)
  let t1582 = @list.List([@simp.asm_simp_tac(@list.List([])), t1581])
  let t1579 = @tactics.disch_then(@tactics.match_mp_tac)
  let t1578 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t1575 = @term_syntax.parse_term("indicator_fn({(y : A) | IN(y, prob_carrier((p : Prob_space[A]))) && (i : Num) <= (tau : (A) -> Num)(y)})")
  let t1576 = @term_syntax.parse_term("(X : (Num, A) -> Real)((i : Num))")
  let t1577 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t1576, t1575]), @expectation.thm("SIMPLE_RV_MUL")))
  let t1583 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1577), t1578), t1579), @tactics.conj_tac), t1582), @tactics.all_tac])
  let t1574 = @tactics.subgoal_then(@term_syntax.parse_term("∀ i : Num, i <= (M : Num) → simple_rv((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)(i, x) * indicator_fn({(y : A) | IN(y, prob_carrier(p)) && i <= (tau : (A) -> Num)(y)}, x))"), (x1571 : @kernel.Thm) => @tactics.assume_tac(x1571))
  let t1569 = @simp.asm_rewrite_tac(@list.List([]))
  let t1566 = @term_syntax.parse_term("(i : Num)")
  let t1567 = @term_syntax.parse_term("(tau : (A) -> Num)")
  let t1568 = @term_syntax.parse_term("(FF : (Num, (A) -> Bool) -> Bool)")
  let t1570 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t1568, t1567, t1566]), thm_store.get("STOPPING_TIME_GE_EVENT")))), t1569), @tactics.all_tac])
  let t1565 = @tactics.subgoal_then(@term_syntax.parse_term("∀ i : Num, IN({(y : A) | IN(y, prob_carrier((p : Prob_space[A]))) && i <= (tau : (A) -> Num)(y)}, prob_events(p))"), (x1562 : @kernel.Thm) => @tactics.assume_tac(x1562))
  let t1560 = @simp.rewrite_tac(@list.List([thm_store.get("bounded_stopping_time")]))
  let t1561 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("bounded_stopping_time((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool), (tau : (A) -> Num), (M : Num))")), t1560), @tactics.all_tac])
  let t1559 = @tactics.subgoal_then(@term_syntax.parse_term("stopping_time((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool), (tau : (A) -> Num)) && (∀ x : A, IN(x, prob_carrier(p)) → tau(x) <= (M : Num))"), @tactics.strip_assume_tac)
  let t1680 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t1559), t1561), t1565), t1570), t1574), t1583), t1587), t1606), t1610), t1612), t1616), t1622), t1626), t1635), t1639), t1643), t1644), @tactics.ap_term_tac), t1648), t1654), t1655), t1659), t1667), t1670), t1671), @tactics.ants_tac), t1678), t1679)
  thm_store.set("WALD_EQUATION", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, ∀ tau : (A) -> Num, ∀ M : Num, ∀ mu : Real, filtration(p, FF) && (∀ n : Num, n <= M → simple_rv(p, X(n))) && (∀ n : Num, n <= M → simple_expectation(p, X(n)) == mu) && (∀ n : Num, n <= M → (∀ a : (A) -> Bool, IN(a, FF(n)) → simple_expectation(p, (x : A) => X(SUC(n), x) * indicator_fn(a, x)) == mu * prob(p, a))) && bounded_stopping_time(p, FF, tau, M) → simple_expectation(p, (x : A) => sum(op_dot_dot(0, tau(x)), (i : Num) => X(i, x))) == mu * simple_expectation(p, (x : A) => real_of_num(SUC(tau(x))))"), t1680))
}

///|
/// decreasing_filtration
fn step_73() -> Unit raise {
  thm_store.set("decreasing_filtration", @pair.new_definition(@term_syntax.parse_term("(decreasing_filtration : (Prob_space[A], (Num, (A) -> Bool) -> Bool) -> Bool)((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool)) == ((∀ n : Num, sub_sigma_algebra(p, FF(n))) && (∀ m : Num, ∀ n : Num, m <= n → SUBSET(FF(n), FF(m))))")))
}

///|
/// simple_backward_martingale
fn step_74() -> Unit raise {
  thm_store.set("simple_backward_martingale", @pair.new_definition(@term_syntax.parse_term("(simple_backward_martingale : (Prob_space[A], (Num, (A) -> Bool) -> Bool, (Num, A) -> Real) -> Bool)((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool), (X : (Num, A) -> Real)) == (decreasing_filtration(p, FF) && simple_adapted(p, FF, X) && (∀ n : Num, simple_rv(p, X(n))) && (∀ n : Num, ∀ a : (A) -> Bool, IN(a, FF(SUC(n))) → simple_expectation(p, (x : A) => X(n, x) * indicator_fn(a, x)) == simple_expectation(p, (x : A) => X(SUC(n), x) * indicator_fn(a, x))))")))
}

///|
/// martingale
fn step_75() -> Unit raise {
  thm_store.set("martingale", @pair.new_definition(@term_syntax.parse_term("(martingale : (Prob_space[A], (Num, (A) -> Bool) -> Bool, (Num, A) -> Real) -> Bool)((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool), (X : (Num, A) -> Real)) == (filtration(p, FF) && adapted(p, FF, X) && (∀ n : Num, integrable(p, X(n))) && (∀ n : Num, ∀ a : (A) -> Bool, IN(a, FF(n)) → expectation(p, (x : A) => X(SUC(n), x) * indicator_fn(a, x)) == expectation(p, (x : A) => X(n, x) * indicator_fn(a, x))))")))
}

///|
/// submartingale
fn step_76() -> Unit raise {
  thm_store.set("submartingale", @pair.new_definition(@term_syntax.parse_term("(submartingale : (Prob_space[A], (Num, (A) -> Bool) -> Bool, (Num, A) -> Real) -> Bool)((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool), (X : (Num, A) -> Real)) == (filtration(p, FF) && adapted(p, FF, X) && (∀ n : Num, integrable(p, X(n))) && (∀ n : Num, ∀ a : (A) -> Bool, IN(a, FF(n)) → expectation(p, (x : A) => X(n, x) * indicator_fn(a, x)) <= expectation(p, (x : A) => X(SUC(n), x) * indicator_fn(a, x))))")))
}

///|
/// supermartingale
fn step_77() -> Unit raise {
  thm_store.set("supermartingale", @pair.new_definition(@term_syntax.parse_term("(supermartingale : (Prob_space[A], (Num, (A) -> Bool) -> Bool, (Num, A) -> Real) -> Bool)((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool), (X : (Num, A) -> Real)) == (filtration(p, FF) && adapted(p, FF, X) && (∀ n : Num, integrable(p, X(n))) && (∀ n : Num, ∀ a : (A) -> Bool, IN(a, FF(n)) → expectation(p, (x : A) => X(SUC(n), x) * indicator_fn(a, x)) <= expectation(p, (x : A) => X(n, x) * indicator_fn(a, x))))")))
}

///|
/// backward_martingale
fn step_78() -> Unit raise {
  thm_store.set("backward_martingale", @pair.new_definition(@term_syntax.parse_term("(backward_martingale : (Prob_space[A], (Num, (A) -> Bool) -> Bool, (Num, A) -> Real) -> Bool)((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool), (X : (Num, A) -> Real)) == (decreasing_filtration(p, FF) && adapted(p, FF, X) && (∀ n : Num, integrable(p, X(n))) && (∀ n : Num, ∀ a : (A) -> Bool, IN(a, FF(SUC(n))) → expectation(p, (x : A) => X(n, x) * indicator_fn(a, x)) == expectation(p, (x : A) => X(SUC(n), x) * indicator_fn(a, x))))")))
}

///|
/// EXPECTATION_CARRIER_INDICATOR
fn step_79() -> Unit raise {
  let t1695 = @simp.rewrite_tac(@list.List([]))
  let t1694 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_MUL_RID")]))
  let t1693 = @simp.rewrite_tac(@list.List([@random_variables.thm("indicator_fn"), @sets.thm("IN_ELIM_THM")]))
  let t1696 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("NN_EXPECTATION_EXT")), @tactics.gen_tac), @tactics.disch_tac), t1693), t1694), t1695])
  let t1692 = @tactics.subgoal_then(@term_syntax.parse_term("nn_expectation((p : Prob_space[A]), (x : A) => max(-((f : (A) -> Real)(x) * indicator_fn(prob_carrier(p), x)), real_of_num(0))) == nn_expectation(p, (x : A) => max(-f(x), real_of_num(0)))"), (x1689 : @kernel.Thm) => @tactics.subst1_tac(x1689))
  let t1687 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_MUL_RID")]))
  let t1686 = @simp.rewrite_tac(@list.List([@random_variables.thm("indicator_fn"), @sets.thm("IN_ELIM_THM")]))
  let t1688 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("NN_EXPECTATION_EXT")), @tactics.gen_tac), @tactics.disch_tac), t1686), t1687), @tactics.all_tac])
  let t1685 = @tactics.subgoal_then(@term_syntax.parse_term("nn_expectation((p : Prob_space[A]), (x : A) => max((f : (A) -> Real)(x) * indicator_fn(prob_carrier(p), x), real_of_num(0))) == nn_expectation(p, (x : A) => max(f(x), real_of_num(0)))"), (x1682 : @kernel.Thm) => @tactics.subst1_tac(x1682))
  let t1681 = @simp.rewrite_tac(@list.List([@expectation.thm("expectation")]))
  let t1697 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1681), t1685), t1688), t1692), t1696)
  thm_store.set("EXPECTATION_CARRIER_INDICATOR", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ f : (A) -> Real, integrable(p, f) → expectation(p, (x : A) => f(x) * indicator_fn(prob_carrier(p), x)) == expectation(p, f)"), t1697))
}

///|
/// SIMPLE_IMP_MARTINGALE
fn step_80() -> Unit raise {
  let t1716 = @simp.asm_simp_tac(@list.List([@expectation.thm("EXPECTATION_SIMPLE_AGREE")]))
  let t1715 = @simp.asm_simp_tac(@list.List([@expectation.thm("SIMPLE_RV_INDICATOR")]))
  let t1714 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t1717 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_MUL"))), t1714), t1715), t1716])
  let t1713 = @tactics.subgoal_then(@term_syntax.parse_term("simple_rv((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)(SUC((n : Num)), x) * indicator_fn((a : (A) -> Bool), x)) && simple_rv(p, (x : A) => X(n, x) * indicator_fn(a, x))"), @tactics.strip_assume_tac)
  let t1711 = @meson.meson_tac(@list.List([]))
  let t1710 = @simp.rewrite_tac(@list.List([thm_store.get("filtration")]))
  let t1709 = @tactics.undisch_tac(@term_syntax.parse_term("filtration((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool))"))
  let t1708 = @simp.asm_rewrite_tac(@list.List([]))
  let t1707 = @tactics.exists_tac(@term_syntax.parse_term("(FF : (Num, (A) -> Bool) -> Bool)((n : Num))"))
  let t1712 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SUB_SIGMA_ALGEBRA_IN_EVENTS")), t1707), t1708), t1709), t1710), t1711), @tactics.all_tac])
  let t1706 = @tactics.subgoal_then(@term_syntax.parse_term("IN((a : (A) -> Bool), prob_events((p : Prob_space[A])))"), (x1703 : @kernel.Thm) => @tactics.assume_tac(x1703))
  let t1702 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1700 = @simp.asm_rewrite_tac(@list.List([]))
  let t1701 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@expectation.thm("INTEGRABLE_SIMPLE"))), t1700), @tactics.all_tac])
  let t1699 = @simp.asm_rewrite_tac(@list.List([]))
  let t1698 = @simp.rewrite_tac(@list.List([thm_store.get("simple_martingale"), thm_store.get("martingale"), thm_store.get("simple_adapted")]))
  let t1718 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1698), @tactics.strip_tac), t1699), @tactics.conj_tac), t1701), t1702), t1706), t1712), t1713), t1717)
  thm_store.set("SIMPLE_IMP_MARTINGALE", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, simple_martingale(p, FF, X) → martingale(p, FF, X)"), t1718))
}

///|
/// SIMPLE_IMP_SUBMARTINGALE
fn step_81() -> Unit raise {
  let t1737 = @simp.asm_simp_tac(@list.List([@expectation.thm("EXPECTATION_SIMPLE_AGREE")]))
  let t1736 = @simp.asm_simp_tac(@list.List([@expectation.thm("SIMPLE_RV_INDICATOR")]))
  let t1735 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t1738 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_MUL"))), t1735), t1736), t1737])
  let t1734 = @tactics.subgoal_then(@term_syntax.parse_term("simple_rv((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)(SUC((n : Num)), x) * indicator_fn((a : (A) -> Bool), x)) && simple_rv(p, (x : A) => X(n, x) * indicator_fn(a, x))"), @tactics.strip_assume_tac)
  let t1732 = @meson.meson_tac(@list.List([]))
  let t1731 = @simp.rewrite_tac(@list.List([thm_store.get("filtration")]))
  let t1730 = @tactics.undisch_tac(@term_syntax.parse_term("filtration((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool))"))
  let t1729 = @simp.asm_rewrite_tac(@list.List([]))
  let t1728 = @tactics.exists_tac(@term_syntax.parse_term("(FF : (Num, (A) -> Bool) -> Bool)((n : Num))"))
  let t1733 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SUB_SIGMA_ALGEBRA_IN_EVENTS")), t1728), t1729), t1730), t1731), t1732), @tactics.all_tac])
  let t1727 = @tactics.subgoal_then(@term_syntax.parse_term("IN((a : (A) -> Bool), prob_events((p : Prob_space[A])))"), (x1724 : @kernel.Thm) => @tactics.assume_tac(x1724))
  let t1723 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1721 = @simp.asm_rewrite_tac(@list.List([]))
  let t1722 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@expectation.thm("INTEGRABLE_SIMPLE"))), t1721), @tactics.all_tac])
  let t1720 = @simp.asm_rewrite_tac(@list.List([]))
  let t1719 = @simp.rewrite_tac(@list.List([thm_store.get("simple_submartingale"), thm_store.get("submartingale"), thm_store.get("simple_adapted")]))
  let t1739 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1719), @tactics.strip_tac), t1720), @tactics.conj_tac), t1722), t1723), t1727), t1733), t1734), t1738)
  thm_store.set("SIMPLE_IMP_SUBMARTINGALE", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, simple_submartingale(p, FF, X) → submartingale(p, FF, X)"), t1739))
}

///|
/// SIMPLE_IMP_SUPERMARTINGALE
fn step_82() -> Unit raise {
  let t1758 = @simp.asm_simp_tac(@list.List([@expectation.thm("EXPECTATION_SIMPLE_AGREE")]))
  let t1757 = @simp.asm_simp_tac(@list.List([@expectation.thm("SIMPLE_RV_INDICATOR")]))
  let t1756 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t1759 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_MUL"))), t1756), t1757), t1758])
  let t1755 = @tactics.subgoal_then(@term_syntax.parse_term("simple_rv((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)(SUC((n : Num)), x) * indicator_fn((a : (A) -> Bool), x)) && simple_rv(p, (x : A) => X(n, x) * indicator_fn(a, x))"), @tactics.strip_assume_tac)
  let t1753 = @meson.meson_tac(@list.List([]))
  let t1752 = @simp.rewrite_tac(@list.List([thm_store.get("filtration")]))
  let t1751 = @tactics.undisch_tac(@term_syntax.parse_term("filtration((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool))"))
  let t1750 = @simp.asm_rewrite_tac(@list.List([]))
  let t1749 = @tactics.exists_tac(@term_syntax.parse_term("(FF : (Num, (A) -> Bool) -> Bool)((n : Num))"))
  let t1754 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SUB_SIGMA_ALGEBRA_IN_EVENTS")), t1749), t1750), t1751), t1752), t1753), @tactics.all_tac])
  let t1748 = @tactics.subgoal_then(@term_syntax.parse_term("IN((a : (A) -> Bool), prob_events((p : Prob_space[A])))"), (x1745 : @kernel.Thm) => @tactics.assume_tac(x1745))
  let t1744 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1742 = @simp.asm_rewrite_tac(@list.List([]))
  let t1743 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@expectation.thm("INTEGRABLE_SIMPLE"))), t1742), @tactics.all_tac])
  let t1741 = @simp.asm_rewrite_tac(@list.List([]))
  let t1740 = @simp.rewrite_tac(@list.List([thm_store.get("simple_supermartingale"), thm_store.get("supermartingale"), thm_store.get("simple_adapted")]))
  let t1760 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1740), @tactics.strip_tac), t1741), @tactics.conj_tac), t1743), t1744), t1748), t1754), t1755), t1759)
  thm_store.set("SIMPLE_IMP_SUPERMARTINGALE", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, simple_supermartingale(p, FF, X) → supermartingale(p, FF, X)"), t1760))
}

///|
/// SIMPLE_IMP_BACKWARD_MARTINGALE
fn step_83() -> Unit raise {
  let t1779 = @simp.asm_simp_tac(@list.List([@expectation.thm("EXPECTATION_SIMPLE_AGREE")]))
  let t1778 = @simp.asm_simp_tac(@list.List([@expectation.thm("SIMPLE_RV_INDICATOR")]))
  let t1777 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t1780 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @tactics.match_mp_tac(@expectation.thm("SIMPLE_RV_MUL"))), t1777), t1778), t1779])
  let t1776 = @tactics.subgoal_then(@term_syntax.parse_term("simple_rv((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)(SUC((n : Num)), x) * indicator_fn((a : (A) -> Bool), x)) && simple_rv(p, (x : A) => X(n, x) * indicator_fn(a, x))"), @tactics.strip_assume_tac)
  let t1774 = @meson.meson_tac(@list.List([]))
  let t1773 = @simp.rewrite_tac(@list.List([thm_store.get("decreasing_filtration")]))
  let t1772 = @tactics.undisch_tac(@term_syntax.parse_term("decreasing_filtration((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool))"))
  let t1771 = @simp.asm_rewrite_tac(@list.List([]))
  let t1770 = @tactics.exists_tac(@term_syntax.parse_term("(FF : (Num, (A) -> Bool) -> Bool)(SUC((n : Num)))"))
  let t1775 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SUB_SIGMA_ALGEBRA_IN_EVENTS")), t1770), t1771), t1772), t1773), t1774), @tactics.all_tac])
  let t1769 = @tactics.subgoal_then(@term_syntax.parse_term("IN((a : (A) -> Bool), prob_events((p : Prob_space[A])))"), (x1766 : @kernel.Thm) => @tactics.assume_tac(x1766))
  let t1765 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1763 = @simp.asm_rewrite_tac(@list.List([]))
  let t1764 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@expectation.thm("INTEGRABLE_SIMPLE"))), t1763), @tactics.all_tac])
  let t1762 = @simp.asm_rewrite_tac(@list.List([]))
  let t1761 = @simp.rewrite_tac(@list.List([thm_store.get("simple_backward_martingale"), thm_store.get("backward_martingale"), thm_store.get("simple_adapted")]))
  let t1781 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1761), @tactics.strip_tac), t1762), @tactics.conj_tac), t1764), t1765), t1769), t1775), t1776), t1780)
  thm_store.set("SIMPLE_IMP_BACKWARD_MARTINGALE", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, simple_backward_martingale(p, FF, X) → backward_martingale(p, FF, X)"), t1781))
}

///|
/// MARTINGALE_IMP_SUBMARTINGALE
fn step_84() -> Unit raise {
  let t1782 = @meson.meson_tac(@list.List([@realax.thm("REAL_LE_REFL")]))
  let t1783 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("martingale"), thm_store.get("submartingale")])), t1782)
  thm_store.set("MARTINGALE_IMP_SUBMARTINGALE", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, martingale(p, FF, X) → submartingale(p, FF, X)"), t1783))
}

///|
/// MARTINGALE_IMP_SUPERMARTINGALE
fn step_85() -> Unit raise {
  let t1784 = @meson.meson_tac(@list.List([@realax.thm("REAL_LE_REFL")]))
  let t1785 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("martingale"), thm_store.get("supermartingale")])), t1784)
  thm_store.set("MARTINGALE_IMP_SUPERMARTINGALE", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, martingale(p, FF, X) → supermartingale(p, FF, X)"), t1785))
}

///|
/// MARTINGALE_SUB_SUPER
fn step_86() -> Unit raise {
  let t1786 = @meson.meson_tac(@list.List([@realax.thm("REAL_LE_ANTISYM"), @realax.thm("REAL_LE_REFL")]))
  let t1787 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("martingale"), thm_store.get("submartingale"), thm_store.get("supermartingale")])), t1786)
  thm_store.set("MARTINGALE_SUB_SUPER", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, martingale(p, FF, X) == (submartingale(p, FF, X) && supermartingale(p, FF, X))"), t1787))
}

///|
/// SUBMARTINGALE_EXPECTATION_MONO
fn step_87() -> Unit raise {
  let t1817 = @simp.asm_rewrite_tac(@list.List([]))
  let t1816 = @tactics.match_mp_tac(thm_store.get("EXPECTATION_CARRIER_INDICATOR"))
  let t1818 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("ETA_AX")])), t1816), t1817), @calc_rat.real_arith_tac])
  let t1815 = @tactics.subgoal_then(@term_syntax.parse_term("expectation((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)(SUC((n : Num)), x) * indicator_fn(prob_carrier(p), x)) == expectation(p, X(SUC(n)))"), (x1812 : @kernel.Thm) => @tactics.subst1_tac(x1812))
  let t1810 = @simp.asm_rewrite_tac(@list.List([]))
  let t1809 = @tactics.match_mp_tac(thm_store.get("EXPECTATION_CARRIER_INDICATOR"))
  let t1811 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("ETA_AX")])), t1809), t1810), @tactics.all_tac])
  let t1808 = @tactics.subgoal_then(@term_syntax.parse_term("expectation((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)((n : Num), x) * indicator_fn(prob_carrier(p), x)) == expectation(p, X(n))"), (x1805 : @kernel.Thm) => @tactics.subst1_tac(x1805))
  let t1804 = @simp.asm_rewrite_tac(@list.List([]))
  let t1799 = @term_syntax.parse_term("prob_carrier((p : Prob_space[A]))")
  let t1800 = @list.List([@term_syntax.parse_term("(n : Num)"), t1799])
  let t1803 = @tactics.first_x_assum(fn(x1802 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x1796 : @kernel.Thm) => @tactics.mp_tac(x1796))(((x1801 : @kernel.Thm) => @bool.specl(t1800, x1801))(x1802))
  })
  let t1794 = @meson.meson_tac(@list.List([]))
  let t1793 = @simp.rewrite_tac(@list.List([thm_store.get("filtration"), thm_store.get("sub_sigma_algebra"), @probability_measure.thm("sigma_algebra")]))
  let t1795 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("filtration((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool))")), t1793), t1794), @tactics.all_tac])
  let t1792 = @tactics.subgoal_then(@term_syntax.parse_term("IN(prob_carrier((p : Prob_space[A])), (FF : (Num, (A) -> Bool) -> Bool)((n : Num)))"), (x1789 : @kernel.Thm) => @tactics.assume_tac(x1789))
  let t1788 = @simp.rewrite_tac(@list.List([thm_store.get("submartingale")]))
  let t1819 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1788), @tactics.strip_tac), @tactics.gen_tac), t1792), t1795), t1803), t1804), t1808), t1811), t1815), t1818)
  thm_store.set("SUBMARTINGALE_EXPECTATION_MONO", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, submartingale(p, FF, X) → (∀ n : Num, expectation(p, X(n)) <= expectation(p, X(SUC(n))))"), t1819))
}

///|
/// SUBMARTINGALE_EXPECTATION_INCREASING
fn step_88() -> Unit raise {
  let t1839 = @meson.asm_meson_tac(@list.List([]))
  let t1838 = @tactics.exists_tac(@term_syntax.parse_term("expectation((p : Prob_space[A]), (X : (Num, A) -> Real)((m : Num) + (k : Num)))"))
  let t1837 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t1840 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES")])), t1837), t1838), t1839)
  let t1841 = @list.List([@simp.rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES"), @realax.thm("REAL_LE_REFL")])), t1840])
  let t1835 = @term_syntax.parse_term("(k : Num)")
  let t1836 = @tactics.spec_tac(@term_syntax.parse_term("(k : Num)"), t1835)
  let t1834 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (@tactics.Tactic) {
    @tactics.all_tac
  })
  let t1832 = @tactics.undisch_tac(@term_syntax.parse_term("(m : Num) <= m + (k : Num)"))
  let t1831 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(n : Num) - (m : Num)")), @int.asm_arith_tac), @tactics.all_tac])
  let t1829 = @tactics.choose_then((x1826 : @kernel.Thm) => @tactics.subst_all_tac(x1826))
  let t1830 = @tactics.subgoal_then(@term_syntax.parse_term("∃ k : Num, (n : Num) == (m : Num) + k"), t1829)
  let t1823 = @drule.match_mp(thm_store.get("SUBMARTINGALE_EXPECTATION_MONO"))
  let t1825 = @tactics.first_assum(fn(x1824 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x1820 : @kernel.Thm) => @tactics.mp_tac(x1820))(t1823(x1824))
  })
  let t1842 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1825), @tactics.disch_tac), t1830), t1831), t1832), t1834), t1836), @nums.induct_tac), t1841)
  thm_store.set("SUBMARTINGALE_EXPECTATION_INCREASING", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, submartingale(p, FF, X) → (∀ m : Num, ∀ n : Num, m <= n → expectation(p, X(m)) <= expectation(p, X(n)))"), t1842))
}

///|
/// SUPERMARTINGALE_EXPECTATION_MONO
fn step_89() -> Unit raise {
  let t1872 = @simp.asm_rewrite_tac(@list.List([]))
  let t1871 = @tactics.match_mp_tac(thm_store.get("EXPECTATION_CARRIER_INDICATOR"))
  let t1873 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("ETA_AX")])), t1871), t1872), @calc_rat.real_arith_tac])
  let t1870 = @tactics.subgoal_then(@term_syntax.parse_term("expectation((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)(SUC((n : Num)), x) * indicator_fn(prob_carrier(p), x)) == expectation(p, X(SUC(n)))"), (x1867 : @kernel.Thm) => @tactics.subst1_tac(x1867))
  let t1865 = @simp.asm_rewrite_tac(@list.List([]))
  let t1864 = @tactics.match_mp_tac(thm_store.get("EXPECTATION_CARRIER_INDICATOR"))
  let t1866 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("ETA_AX")])), t1864), t1865), @tactics.all_tac])
  let t1863 = @tactics.subgoal_then(@term_syntax.parse_term("expectation((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)((n : Num), x) * indicator_fn(prob_carrier(p), x)) == expectation(p, X(n))"), (x1860 : @kernel.Thm) => @tactics.subst1_tac(x1860))
  let t1859 = @simp.asm_rewrite_tac(@list.List([]))
  let t1854 = @term_syntax.parse_term("prob_carrier((p : Prob_space[A]))")
  let t1855 = @list.List([@term_syntax.parse_term("(n : Num)"), t1854])
  let t1858 = @tactics.first_x_assum(fn(x1857 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x1851 : @kernel.Thm) => @tactics.mp_tac(x1851))(((x1856 : @kernel.Thm) => @bool.specl(t1855, x1856))(x1857))
  })
  let t1849 = @meson.meson_tac(@list.List([]))
  let t1848 = @simp.rewrite_tac(@list.List([thm_store.get("filtration"), thm_store.get("sub_sigma_algebra"), @probability_measure.thm("sigma_algebra")]))
  let t1850 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("filtration((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool))")), t1848), t1849), @tactics.all_tac])
  let t1847 = @tactics.subgoal_then(@term_syntax.parse_term("IN(prob_carrier((p : Prob_space[A])), (FF : (Num, (A) -> Bool) -> Bool)((n : Num)))"), (x1844 : @kernel.Thm) => @tactics.assume_tac(x1844))
  let t1843 = @simp.rewrite_tac(@list.List([thm_store.get("supermartingale")]))
  let t1874 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1843), @tactics.strip_tac), @tactics.gen_tac), t1847), t1850), t1858), t1859), t1863), t1866), t1870), t1873)
  thm_store.set("SUPERMARTINGALE_EXPECTATION_MONO", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, supermartingale(p, FF, X) → (∀ n : Num, expectation(p, X(SUC(n))) <= expectation(p, X(n)))"), t1874))
}

///|
/// SUPERMARTINGALE_EXPECTATION_DECREASING
fn step_90() -> Unit raise {
  let t1894 = @meson.asm_meson_tac(@list.List([]))
  let t1893 = @tactics.exists_tac(@term_syntax.parse_term("expectation((p : Prob_space[A]), (X : (Num, A) -> Real)((m : Num) + (k : Num)))"))
  let t1892 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t1895 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES")])), t1892), t1893), t1894)
  let t1896 = @list.List([@simp.rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES"), @realax.thm("REAL_LE_REFL")])), t1895])
  let t1890 = @term_syntax.parse_term("(k : Num)")
  let t1891 = @tactics.spec_tac(@term_syntax.parse_term("(k : Num)"), t1890)
  let t1889 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (@tactics.Tactic) {
    @tactics.all_tac
  })
  let t1887 = @tactics.undisch_tac(@term_syntax.parse_term("(m : Num) <= m + (k : Num)"))
  let t1886 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(n : Num) - (m : Num)")), @int.asm_arith_tac), @tactics.all_tac])
  let t1884 = @tactics.choose_then((x1881 : @kernel.Thm) => @tactics.subst_all_tac(x1881))
  let t1885 = @tactics.subgoal_then(@term_syntax.parse_term("∃ k : Num, (n : Num) == (m : Num) + k"), t1884)
  let t1878 = @drule.match_mp(thm_store.get("SUPERMARTINGALE_EXPECTATION_MONO"))
  let t1880 = @tactics.first_assum(fn(x1879 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x1875 : @kernel.Thm) => @tactics.mp_tac(x1875))(t1878(x1879))
  })
  let t1897 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1880), @tactics.disch_tac), t1885), t1886), t1887), t1889), t1891), @nums.induct_tac), t1896)
  thm_store.set("SUPERMARTINGALE_EXPECTATION_DECREASING", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, supermartingale(p, FF, X) → (∀ m : Num, ∀ n : Num, m <= n → expectation(p, X(n)) <= expectation(p, X(m)))"), t1897))
}

///|
/// MARTINGALE_EXPECTATION_CONST
fn step_91() -> Unit raise {
  let t1925 = @meson.asm_meson_tac(@list.List([]))
  let t1924 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_LE_ANTISYM"))]))
  let t1922 = @term_syntax.parse_term("(n : Num)")
  let t1923 = @tactics.disj_cases_tac(@bool.specl(@list.List([@term_syntax.parse_term("(m : Num)"), t1922]), @arith.thm("LE_CASES")))
  let t1919 = @drule.match_mp(thm_store.get("SUPERMARTINGALE_EXPECTATION_DECREASING"))
  let t1921 = @tactics.disch_then(fn(x1920 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x1916 : @kernel.Thm) => @tactics.mp_tac(x1916))(t1919(x1920))
  })
  let t1913 = @drule.match_mp(thm_store.get("MARTINGALE_IMP_SUPERMARTINGALE"))
  let t1915 = @tactics.first_assum(fn(x1914 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x1910 : @kernel.Thm) => @tactics.mp_tac(x1910))(t1913(x1914))
  })
  let t1907 = @drule.match_mp(thm_store.get("SUBMARTINGALE_EXPECTATION_INCREASING"))
  let t1909 = @tactics.disch_then(fn(x1908 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x1904 : @kernel.Thm) => @tactics.mp_tac(x1904))(t1907(x1908))
  })
  let t1901 = @drule.match_mp(thm_store.get("MARTINGALE_IMP_SUBMARTINGALE"))
  let t1903 = @tactics.first_assum(fn(x1902 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x1898 : @kernel.Thm) => @tactics.mp_tac(x1898))(t1901(x1902))
  })
  let t1926 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1903), t1909), t1915), t1921), @tactics.disch_tac), @tactics.disch_tac), t1923), t1924), t1925)
  thm_store.set("MARTINGALE_EXPECTATION_CONST", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, martingale(p, FF, X) → (∀ m : Num, ∀ n : Num, expectation(p, X(m)) == expectation(p, X(n)))"), t1926))
}

///|
/// MARTINGALE_CONST
fn step_92() -> Unit raise {
  let t1928 = @simp.asm_simp_tac(@list.List([thm_store.get("SIMPLE_MARTINGALE_CONST")]))
  let t1927 = @tactics.match_mp_tac(thm_store.get("SIMPLE_IMP_MARTINGALE"))
  let t1929 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1927), t1928)
  thm_store.set("MARTINGALE_CONST", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ c : Real, filtration(p, FF) → martingale(p, FF, (n : Num) => (x : A) => c)"), t1929))
}

///|
/// RANDOM_VARIABLE_STOPPED_PROCESS
fn step_93() -> Unit raise {
  let t2023 = @simp.rewrite_tac(@list.List([]))
  let t2019 = @term_syntax.parse_term("(v : Real)")
  let t2022 = @tactics.disch_then(fn(x2021 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x2016 : @kernel.Thm) => @tactics.mp_tac(x2016))(((x2020 : @kernel.Thm) => @bool.spec(t2019, x2020))(x2021))
  })
  let t2015 = @simp.rewrite_tac(@list.List([@random_variables.thm("random_variable")]))
  let t2024 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("random_variable((p : Prob_space[A]), stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num), (n : Num)))")), t2015), t2022), t2023)
  let t2014 = @sets.set_tac(@list.List([]))
  let t2013 = @simp.rewrite_tac(@list.List([thm_store.get("filtration"), thm_store.get("sub_sigma_algebra")]))
  let t2012 = @tactics.undisch_tac(@term_syntax.parse_term("filtration((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool))"))
  let t2008 = @term_syntax.parse_term("(n : Num)")
  let t2011 = @tactics.disch_then(fn(x2010 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x2005 : @kernel.Thm) => @tactics.mp_tac(x2005))(((x2009 : @kernel.Thm) => @bool.spec(t2008, x2009))(x2010))
  })
  let t2004 = @simp.rewrite_tac(@list.List([thm_store.get("stopping_time")]))
  let t2025 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("stopping_time((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool), (tau : (A) -> Num))")), t2004), t2011), t2012), t2013), t2014)
  let t2003 = @sets.set_tac(@list.List([]))
  let t2002 = @simp.rewrite_tac(@list.List([thm_store.get("filtration"), thm_store.get("sub_sigma_algebra")]))
  let t2001 = @tactics.undisch_tac(@term_syntax.parse_term("filtration((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool))"))
  let t1997 = @term_syntax.parse_term("(v : Real)")
  let t2000 = @tactics.disch_then(fn(x1999 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x1994 : @kernel.Thm) => @tactics.mp_tac(x1994))(((x1998 : @kernel.Thm) => @bool.spec(t1997, x1998))(x1999))
  })
  let t1990 = @term_syntax.parse_term("SUC((n : Num))")
  let t1993 = @tactics.disch_then(fn(x1992 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x1987 : @kernel.Thm) => @tactics.mp_tac(x1987))(((x1991 : @kernel.Thm) => @bool.spec(t1990, x1991))(x1992))
  })
  let t1986 = @simp.rewrite_tac(@list.List([thm_store.get("adapted"), thm_store.get("measurable_wrt")]))
  let t2026 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("adapted((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool), (X : (Num, A) -> Real))")), t1986), t1993), t2000), t2001), t2002), t2003)
  let t1985 = @meson.asm_meson_tac(@list.List([thm_store.get("filtration"), thm_store.get("sub_sigma_algebra"), @sets.thm("SUBSET")]))
  let t1984 = @simp.asm_rewrite_tac(@list.List([]))
  let t1981 = @term_syntax.parse_term("(n : Num)")
  let t1982 = @term_syntax.parse_term("(tau : (A) -> Num)")
  let t1983 = @term_syntax.parse_term("(FF : (Num, (A) -> Bool) -> Bool)")
  let t2027 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t1983, t1982, t1981]), thm_store.get("STOPPING_TIME_GT_IN_FF"))), t1984), @tactics.disch_tac), t1985), t2026, t2025, t2024])
  let t1980 = @tactics.match_mp_tac(@probability_measure.thm("PROB_INTER_IN_EVENTS"))
  let t1979 = @tactics.match_mp_tac(@probability_measure.thm("PROB_UNION_IN_EVENTS"))
  let t1975 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("MIN")])), @int.asm_arith_tac), @int.asm_arith_tac])
  let t1974 = @tactics.subgoal_then(@term_syntax.parse_term("MIN((n : Num), (tau : (A) -> Num)((x : A))) == tau(x)"), (x1971 : @kernel.Thm) => @tactics.subst1_tac(x1971))
  let t1970 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("MIN")])), @int.asm_arith_tac), @tactics.all_tac])
  let t1969 = @tactics.subgoal_then(@term_syntax.parse_term("MIN(SUC((n : Num)), (tau : (A) -> Num)((x : A))) == tau(x)"), (x1966 : @kernel.Thm) => @tactics.subst1_tac(x1966))
  let t1976 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t1969), t1970), t1974), t1975)
  let t1965 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("MIN")])), @int.asm_arith_tac), @int.asm_arith_tac])
  let t1964 = @tactics.subgoal_then(@term_syntax.parse_term("MIN(SUC((n : Num)), (tau : (A) -> Num)((x : A))) == SUC(n)"), (x1961 : @kernel.Thm) => @tactics.subst1_tac(x1961))
  let t1977 = @list.List([@tactics.thenl(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t1964), t1965), t1976])
  let t1960 = @class.asm_cases_tac(@term_syntax.parse_term("(tau : (A) -> Num)((x : A)) > (n : Num)"))
  let t1959 = @simp.rewrite_tac(@list.List([thm_store.get("stopped_process")]))
  let t1958 = @simp.asm_rewrite_tac(@list.List([]))
  let t1957 = @class.asm_cases_tac(@term_syntax.parse_term("IN((x : A), prob_carrier((p : Prob_space[A])))"))
  let t1956 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t1978 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_INTER"), @sets.thm("IN_UNION")])), t1956), t1957), t1958), t1959), t1960), t1977), @tactics.all_tac])
  let t1955 = @tactics.subgoal_then(@term_syntax.parse_term("{(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num), SUC((n : Num)), x) <= (v : Real)} == UNION(INTER({(x : A) | IN(x, prob_carrier(p)) && tau(x) > n}, {(x : A) | IN(x, prob_carrier(p)) && X(SUC(n), x) <= v}), INTER({(x : A) | IN(x, prob_carrier(p)) && tau(x) <= n}, {(x : A) | IN(x, prob_carrier(p)) && stopped_process(X, tau, n, x) <= v}))"), (x1952 : @kernel.Thm) => @tactics.subst1_tac(x1952))
  let t1951 = @tactics.x_gen_tac(@term_syntax.parse_term("(v : Real)"))
  let t2028 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@random_variables.thm("random_variable")])), t1951), t1955), t1978), t1979), @tactics.conj_tac), t1980), @tactics.conj_tac), t2027)
  let t1950 = @sets.set_tac(@list.List([]))
  let t1949 = @simp.rewrite_tac(@list.List([thm_store.get("filtration"), thm_store.get("sub_sigma_algebra")]))
  let t1948 = @tactics.undisch_tac(@term_syntax.parse_term("filtration((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool))"))
  let t1944 = @term_syntax.parse_term("(a : Real)")
  let t1947 = @tactics.disch_then(fn(x1946 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x1941 : @kernel.Thm) => @tactics.mp_tac(x1941))(((x1945 : @kernel.Thm) => @bool.spec(t1944, x1945))(x1946))
  })
  let t1937 = @term_syntax.parse_term("0")
  let t1940 = @tactics.disch_then(fn(x1939 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x1934 : @kernel.Thm) => @tactics.mp_tac(x1934))(((x1938 : @kernel.Thm) => @bool.spec(t1937, x1938))(x1939))
  })
  let t1933 = @simp.rewrite_tac(@list.List([thm_store.get("adapted"), thm_store.get("measurable_wrt")]))
  let t1932 = @tactics.undisch_tac(@term_syntax.parse_term("adapted((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool), (X : (Num, A) -> Real))"))
  let t2029 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@random_variables.thm("random_variable"), thm_store.get("stopped_process"), @arith.thm("MIN"), @arith.thm("LE_0")])), @tactics.gen_tac), t1932), t1933), t1940), t1947), t1948), t1949), t1950), t2028])
  let t1930 = @term_syntax.parse_term("(n : Num)")
  let t1931 = @tactics.spec_tac(@term_syntax.parse_term("(n : Num)"), t1930)
  let t2030 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t1931), @nums.induct_tac), t2029)
  thm_store.set("RANDOM_VARIABLE_STOPPED_PROCESS", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, ∀ tau : (A) -> Num, ∀ n : Num, adapted(p, FF, X) && filtration(p, FF) && stopping_time(p, FF, tau) → random_variable(p, stopped_process(X, tau, n))"), t2030))
}

///|
/// INTEGRABLE_STOPPED_PROCESS
fn step_94() -> Unit raise {
  let t2064 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("MIN")])), @int.asm_arith_tac), @calc_rat.real_arith_tac])
  let t2063 = @tactics.subgoal_then(@term_syntax.parse_term("MIN((n : Num), (tau : (A) -> Num)((x : A))) == tau(x)"), (x2060 : @kernel.Thm) => @tactics.subst1_tac(x2060))
  let t2059 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("MIN")])), @int.asm_arith_tac), @tactics.all_tac])
  let t2065 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("MIN(SUC((n : Num)), (tau : (A) -> Num)((x : A))) == tau(x)"), (x2056 : @kernel.Thm) => @tactics.subst1_tac(x2056)), t2059), t2063), t2064)
  let t2055 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("MIN")])), @int.asm_arith_tac), @calc_rat.real_arith_tac])
  let t2066 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("MIN(SUC((n : Num)), (tau : (A) -> Num)((x : A))) == SUC(n)"), (x2052 : @kernel.Thm) => @tactics.subst1_tac(x2052)), t2055), t2065])
  let t2051 = @class.asm_cases_tac(@term_syntax.parse_term("(tau : (A) -> Num)((x : A)) > (n : Num)"))
  let t2050 = @simp.rewrite_tac(@list.List([thm_store.get("stopped_process")]))
  let t2067 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : A)")), @tactics.disch_tac), t2050), t2051), t2066)
  let t2049 = @simp.asm_rewrite_tac(@list.List([]))
  let t2048 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t2047 = @tactics.match_mp_tac(@expectation.thm("INTEGRABLE_ABS"))
  let t2068 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("INTEGRABLE_ADD")), @tactics.conj_tac), t2047), t2048), t2049)
  let t2046 = @simp.asm_rewrite_tac(@list.List([]))
  let t2045 = @tactics.exists_tac(@term_syntax.parse_term("(FF : (Num, (A) -> Bool) -> Bool)"))
  let t2069 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("RANDOM_VARIABLE_STOPPED_PROCESS")), t2045), t2046), t2068, t2067])
  let t2044 = @tactics.repeat_tac(@tactics.conj_tac)
  let t2043 = @tactics.exists_tac(@term_syntax.parse_term("(x : A) => abs((X : (Num, A) -> Real)(SUC((n : Num)), x)) + abs(stopped_process(X, (tau : (A) -> Num), n, x))"))
  let t2070 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("INTEGRABLE_DOMINATED")), t2043), t2044), t2069)
  let t2041 = @simp.asm_rewrite_tac(@list.List([]))
  let t2042 = @list.List([@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), thm_store.get("STOPPED_PROCESS_ZERO")])), t2041])
  let t2071 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num), 0) == X(0)"), (x2038 : @kernel.Thm) => @tactics.subst1_tac(x2038)), t2042), t2070])
  let t2036 = @term_syntax.parse_term("(n : Num)")
  let t2037 = @tactics.spec_tac(@term_syntax.parse_term("(n : Num)"), t2036)
  let t2035 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("bounded_stopping_time")])), @tactics.all_tac])
  let t2034 = @tactics.subgoal_then(@term_syntax.parse_term("stopping_time((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool), (tau : (A) -> Num))"), (x2031 : @kernel.Thm) => @tactics.assume_tac(x2031))
  let t2072 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t2034), t2035), t2037), @nums.induct_tac), t2071)
  thm_store.set("INTEGRABLE_STOPPED_PROCESS", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, ∀ tau : (A) -> Num, ∀ N : Num, ∀ n : Num, adapted(p, FF, X) && filtration(p, FF) && bounded_stopping_time(p, FF, tau, N) && (∀ k : Num, integrable(p, X(k))) → integrable(p, stopped_process(X, tau, n))"), t2072))
}

///|
/// DOOB_OPTIONAL_STOPPING
fn step_95() -> Unit raise {
  let t2161 = @simp.asm_simp_tac(@list.List([@expectation.thm("EXPECTATION_SUB")]))
  let t2159 = @simp.asm_rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t2160 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @tactics.match_mp_tac(@expectation.thm("INTEGRABLE_MUL_INDICATOR_FN"))), t2159), @tactics.all_tac])
  let t2158 = @tactics.subgoal_then(@term_syntax.parse_term("integrable((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)(SUC((n : Num)), x) * indicator_fn((A : (A) -> Bool), x)) && integrable(p, (x : A) => X(n, x) * indicator_fn(A, x))"), @tactics.strip_assume_tac)
  let t2157 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @tactics.gen_tac), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t2156 = @tactics.subgoal_then(@term_syntax.parse_term("((x : A) => ((X : (Num, A) -> Real)(SUC((n : Num)), x) - X(n, x)) * indicator_fn((A : (A) -> Bool), x)) == ((x : A) => X(SUC(n), x) * indicator_fn(A, x) - X(n, x) * indicator_fn(A, x))"), (x2153 : @kernel.Thm) => @tactics.subst1_tac(x2153))
  let t2152 = @tactics.subgoal_then(@term_syntax.parse_term("expectation((p : Prob_space[A]), (x : A) => ((X : (Num, A) -> Real)(SUC((n : Num)), x) - X(n, x)) * indicator_fn((A : (A) -> Bool), x)) == real_of_num(0)"), fn(x2150 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x2150
    @tactics.then_tac(@simp.rewrite_tac(@list.List([th])), @calc_rat.real_arith_tac)
  })
  let t2149 = @tactics.disch_then((x2146 : @kernel.Thm) => @tactics.subst1_tac(x2146))
  let t2145 = @simp.asm_rewrite_tac(@list.List([]))
  let t2142 = @term_syntax.parse_term("(x : A) => ((X : (Num, A) -> Real)(SUC((n : Num)), x) - X(n, x)) * indicator_fn((A : (A) -> Bool), x)")
  let t2143 = @term_syntax.parse_term("stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num), (n : Num))")
  let t2144 = @tactics.mp_tac(@equal.beta_rule(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t2143, t2142]), @expectation.thm("EXPECTATION_ADD"))))
  let t2140 = @simp.asm_rewrite_tac(@list.List([]))
  let t2139 = @simp.rewrite_tac(@list.List([@random_variables.thm("indicator_fn"), @sets.thm("IN_ELIM_THM")]))
  let t2138 = @simp.expand_tac("A")
  let t2134 = @term_syntax.parse_term("(x : A)")
  let t2135 = @term_syntax.parse_term("(n : Num)")
  let t2136 = @term_syntax.parse_term("(tau : (A) -> Num)")
  let t2137 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(X : (Num, A) -> Real)"), t2136, t2135, t2134]), thm_store.get("STOPPED_PROCESS_INCREMENT")))
  let t2133 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t2141 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("EXPECTATION_EXT")), t2133), @tactics.disch_tac), @tactics.beta_tac), t2137), t2138), t2139), t2140), @class.cond_cases_tac), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t2132 = @tactics.subgoal_then(@term_syntax.parse_term("expectation((p : Prob_space[A]), stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num), SUC((n : Num)))) == expectation(p, (x : A) => stopped_process(X, tau, n, x) + (X(SUC(n), x) - X(n, x)) * indicator_fn((A : (A) -> Bool), x))"), (x2129 : @kernel.Thm) => @tactics.subst1_tac(x2129))
  let t2127 = @simp.asm_rewrite_tac(@list.List([]))
  let t2125 = @term_syntax.parse_term("(N : Num)")
  let t2126 = @tactics.map_every((x2122 : @kernel.Term) => @tactics.exists_tac(x2122), @list.List([@term_syntax.parse_term("(FF : (Num, (A) -> Bool) -> Bool)"), t2125]))
  let t2128 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("INTEGRABLE_STOPPED_PROCESS")), t2126), t2127), @tactics.all_tac])
  let t2121 = @tactics.subgoal_then(@term_syntax.parse_term("integrable((p : Prob_space[A]), stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num), (n : Num)))"), (x2118 : @kernel.Thm) => @tactics.assume_tac(x2118))
  let t2116 = @simp.asm_rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t2115 = @tactics.match_mp_tac(@expectation.thm("INTEGRABLE_SUB"))
  let t2114 = @simp.asm_rewrite_tac(@list.List([]))
  let t2117 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("INTEGRABLE_MUL_INDICATOR_FN")), t2114), t2115), t2116), @tactics.all_tac])
  let t2113 = @tactics.subgoal_then(@term_syntax.parse_term("integrable((p : Prob_space[A]), (x : A) => ((X : (Num, A) -> Real)(SUC((n : Num)), x) - X(n, x)) * indicator_fn((A : (A) -> Bool), x))"), (x2110 : @kernel.Thm) => @tactics.assume_tac(x2110))
  let t2109 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("filtration"), thm_store.get("sub_sigma_algebra"), @sets.thm("SUBSET")])), @tactics.all_tac])
  let t2108 = @tactics.subgoal_then(@term_syntax.parse_term("IN((A : (A) -> Bool), prob_events((p : Prob_space[A])))"), (x2105 : @kernel.Thm) => @tactics.assume_tac(x2105))
  let t2103 = @simp.asm_simp_tac(@list.List([thm_store.get("STOPPING_TIME_GT_IN_FF")]))
  let t2104 = @list.List([@tactics.then_tac(@simp.expand_tac("A"), t2103), @tactics.all_tac])
  let t2102 = @tactics.subgoal_then(@term_syntax.parse_term("IN((A : (A) -> Bool), (FF : (Num, (A) -> Bool) -> Bool)((n : Num)))"), (x2099 : @kernel.Thm) => @tactics.assume_tac(x2099))
  let t2098 = @simp.abbrev_tac(@term_syntax.parse_term("(A : (A) -> Bool) == {(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (tau : (A) -> Num)(x) > (n : Num)}"))
  let t2162 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2098), t2102), t2104), t2108), t2109), t2113), t2117), t2121), t2128), t2132), t2141), t2144), t2145), t2149), t2152), t2156), t2157), t2158), t2160), t2161), @calc_rat.real_arith_tac)
  let t2163 = @list.List([@tactics.then_tac(@tactics.ap_term_tac, @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), thm_store.get("STOPPED_PROCESS_ZERO")]))), t2162])
  let t2097 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("martingale")])), @tactics.all_tac])
  let t2096 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, ∀ a : (A) -> Bool, IN(a, (FF : (Num, (A) -> Bool) -> Bool)(n)) → expectation((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)(SUC(n), x) * indicator_fn(a, x)) == expectation(p, (x : A) => X(n, x) * indicator_fn(a, x))"), (x2093 : @kernel.Thm) => @tactics.assume_tac(x2093))
  let t2092 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("bounded_stopping_time")])), @tactics.all_tac])
  let t2091 = @tactics.subgoal_then(@term_syntax.parse_term("stopping_time((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool), (tau : (A) -> Num))"), (x2088 : @kernel.Thm) => @tactics.assume_tac(x2088))
  let t2087 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("martingale")])), @tactics.all_tac])
  let t2086 = @tactics.subgoal_then(@term_syntax.parse_term("∀ k : Num, integrable((p : Prob_space[A]), (X : (Num, A) -> Real)(k))"), (x2083 : @kernel.Thm) => @tactics.assume_tac(x2083))
  let t2082 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("martingale")])), @tactics.all_tac])
  let t2081 = @tactics.subgoal_then(@term_syntax.parse_term("adapted((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool), (X : (Num, A) -> Real))"), (x2078 : @kernel.Thm) => @tactics.assume_tac(x2078))
  let t2077 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("martingale")])), @tactics.all_tac])
  let t2076 = @tactics.subgoal_then(@term_syntax.parse_term("filtration((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool))"), (x2073 : @kernel.Thm) => @tactics.assume_tac(x2073))
  let t2164 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t2076), t2077), t2081), t2082), t2086), t2087), t2091), t2092), t2096), t2097), @nums.induct_tac), t2163)
  thm_store.set("DOOB_OPTIONAL_STOPPING", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, ∀ tau : (A) -> Num, ∀ N : Num, martingale(p, FF, X) && bounded_stopping_time(p, FF, tau, N) → (∀ n : Num, expectation(p, stopped_process(X, tau, n)) == expectation(p, X(0)))"), t2164))
}

///|
/// SUBMARTINGALE_OPTIONAL_STOPPING_GE
fn step_96() -> Unit raise {
  let t2268 = @simp.asm_simp_tac(@list.List([@expectation.thm("EXPECTATION_SUB")]))
  let t2267 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @tactics.gen_tac), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t2269 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("((x : A) => ((X : (Num, A) -> Real)(SUC((n : Num)), x) - X(n, x)) * indicator_fn((A : (A) -> Bool), x)) == ((x : A) => X(SUC(n), x) * indicator_fn(A, x) - X(n, x) * indicator_fn(A, x))"), (x2264 : @kernel.Thm) => @tactics.subst1_tac(x2264)), t2267), t2268), @calc_rat.asm_real_arith_tac])
  let t2263 = @tactics.subgoal_then(@term_syntax.parse_term("expectation((p : Prob_space[A]), (x : A) => ((X : (Num, A) -> Real)(SUC((n : Num)), x) - X(n, x)) * indicator_fn((A : (A) -> Bool), x)) == expectation(p, (x : A) => X(SUC(n), x) * indicator_fn(A, x)) - expectation(p, (x : A) => X(n, x) * indicator_fn(A, x))"), (x2260 : @kernel.Thm) => @tactics.subst1_tac(x2260))
  let t2258 = @simp.asm_rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t2259 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @tactics.match_mp_tac(@expectation.thm("INTEGRABLE_MUL_INDICATOR_FN"))), t2258), @tactics.all_tac])
  let t2257 = @tactics.subgoal_then(@term_syntax.parse_term("integrable((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)(SUC((n : Num)), x) * indicator_fn((A : (A) -> Bool), x)) && integrable(p, (x : A) => X(n, x) * indicator_fn(A, x))"), @tactics.strip_assume_tac)
  let t2256 = @simp.asm_rewrite_tac(@list.List([]))
  let t2251 = @term_syntax.parse_term("(A : (A) -> Bool)")
  let t2252 = @list.List([@term_syntax.parse_term("(n : Num)"), t2251])
  let t2255 = @tactics.first_x_assum(fn(x2254 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x2248 : @kernel.Thm) => @tactics.mp_tac(x2248))(((x2253 : @kernel.Thm) => @bool.specl(t2252, x2253))(x2254))
  })
  let t2247 = @tactics.disch_then((x2244 : @kernel.Thm) => @tactics.subst1_tac(x2244))
  let t2243 = @simp.asm_rewrite_tac(@list.List([]))
  let t2240 = @term_syntax.parse_term("(x : A) => ((X : (Num, A) -> Real)(SUC((n : Num)), x) - X(n, x)) * indicator_fn((A : (A) -> Bool), x)")
  let t2241 = @term_syntax.parse_term("stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num), (n : Num))")
  let t2242 = @tactics.mp_tac(@equal.beta_rule(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t2241, t2240]), @expectation.thm("EXPECTATION_ADD"))))
  let t2238 = @simp.asm_rewrite_tac(@list.List([]))
  let t2237 = @simp.rewrite_tac(@list.List([@random_variables.thm("indicator_fn"), @sets.thm("IN_ELIM_THM")]))
  let t2236 = @simp.expand_tac("A")
  let t2232 = @term_syntax.parse_term("(x : A)")
  let t2233 = @term_syntax.parse_term("(n : Num)")
  let t2234 = @term_syntax.parse_term("(tau : (A) -> Num)")
  let t2235 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(X : (Num, A) -> Real)"), t2234, t2233, t2232]), thm_store.get("STOPPED_PROCESS_INCREMENT")))
  let t2231 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t2239 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("EXPECTATION_EXT")), t2231), @tactics.disch_tac), @tactics.beta_tac), t2235), t2236), t2237), t2238), @class.cond_cases_tac), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t2230 = @tactics.subgoal_then(@term_syntax.parse_term("expectation((p : Prob_space[A]), stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num), SUC((n : Num)))) == expectation(p, (x : A) => stopped_process(X, tau, n, x) + (X(SUC(n), x) - X(n, x)) * indicator_fn((A : (A) -> Bool), x))"), (x2227 : @kernel.Thm) => @tactics.subst1_tac(x2227))
  let t2225 = @simp.asm_rewrite_tac(@list.List([]))
  let t2223 = @term_syntax.parse_term("(N : Num)")
  let t2224 = @tactics.map_every((x2220 : @kernel.Term) => @tactics.exists_tac(x2220), @list.List([@term_syntax.parse_term("(FF : (Num, (A) -> Bool) -> Bool)"), t2223]))
  let t2226 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("INTEGRABLE_STOPPED_PROCESS")), t2224), t2225), @tactics.all_tac])
  let t2219 = @tactics.subgoal_then(@term_syntax.parse_term("integrable((p : Prob_space[A]), stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num), (n : Num)))"), (x2216 : @kernel.Thm) => @tactics.assume_tac(x2216))
  let t2214 = @simp.asm_rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t2213 = @tactics.match_mp_tac(@expectation.thm("INTEGRABLE_SUB"))
  let t2212 = @simp.asm_rewrite_tac(@list.List([]))
  let t2215 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("INTEGRABLE_MUL_INDICATOR_FN")), t2212), t2213), t2214), @tactics.all_tac])
  let t2211 = @tactics.subgoal_then(@term_syntax.parse_term("integrable((p : Prob_space[A]), (x : A) => ((X : (Num, A) -> Real)(SUC((n : Num)), x) - X(n, x)) * indicator_fn((A : (A) -> Bool), x))"), (x2208 : @kernel.Thm) => @tactics.assume_tac(x2208))
  let t2207 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("filtration"), thm_store.get("sub_sigma_algebra"), @sets.thm("SUBSET")])), @tactics.all_tac])
  let t2206 = @tactics.subgoal_then(@term_syntax.parse_term("IN((A : (A) -> Bool), prob_events((p : Prob_space[A])))"), (x2203 : @kernel.Thm) => @tactics.assume_tac(x2203))
  let t2201 = @simp.asm_simp_tac(@list.List([thm_store.get("STOPPING_TIME_GT_IN_FF")]))
  let t2202 = @list.List([@tactics.then_tac(@simp.expand_tac("A"), t2201), @tactics.all_tac])
  let t2200 = @tactics.subgoal_then(@term_syntax.parse_term("IN((A : (A) -> Bool), (FF : (Num, (A) -> Bool) -> Bool)((n : Num)))"), (x2197 : @kernel.Thm) => @tactics.assume_tac(x2197))
  let t2196 = @simp.abbrev_tac(@term_syntax.parse_term("(A : (A) -> Bool) == {(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (tau : (A) -> Num)(x) > (n : Num)}"))
  let t2195 = @simp.asm_rewrite_tac(@list.List([]))
  let t2194 = @tactics.exists_tac(@term_syntax.parse_term("expectation((p : Prob_space[A]), stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num), (n : Num)))"))
  let t2270 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS")), t2194), t2195), t2196), t2200), t2202), t2206), t2207), t2211), t2215), t2219), t2226), t2230), t2239), t2242), t2243), t2247), t2255), t2256), @tactics.disch_tac), t2257), t2259), t2263), t2269)
  let t2193 = @list.List([@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), thm_store.get("STOPPED_PROCESS_ZERO")])), @calc_rat.real_arith_tac])
  let t2271 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num), 0) == X(0)"), (x2190 : @kernel.Thm) => @tactics.subst1_tac(x2190)), t2193), t2270])
  let t2189 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("submartingale")])), @tactics.all_tac])
  let t2188 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, ∀ a : (A) -> Bool, IN(a, (FF : (Num, (A) -> Bool) -> Bool)(n)) → expectation((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)(n, x) * indicator_fn(a, x)) <= expectation(p, (x : A) => X(SUC(n), x) * indicator_fn(a, x))"), (x2185 : @kernel.Thm) => @tactics.assume_tac(x2185))
  let t2184 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("bounded_stopping_time")])), @tactics.all_tac])
  let t2183 = @tactics.subgoal_then(@term_syntax.parse_term("stopping_time((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool), (tau : (A) -> Num))"), (x2180 : @kernel.Thm) => @tactics.assume_tac(x2180))
  let t2179 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("submartingale")])), @tactics.all_tac])
  let t2178 = @tactics.subgoal_then(@term_syntax.parse_term("∀ k : Num, integrable((p : Prob_space[A]), (X : (Num, A) -> Real)(k))"), (x2175 : @kernel.Thm) => @tactics.assume_tac(x2175))
  let t2174 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("submartingale")])), @tactics.all_tac])
  let t2173 = @tactics.subgoal_then(@term_syntax.parse_term("adapted((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool), (X : (Num, A) -> Real))"), (x2170 : @kernel.Thm) => @tactics.assume_tac(x2170))
  let t2169 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("submartingale")])), @tactics.all_tac])
  let t2168 = @tactics.subgoal_then(@term_syntax.parse_term("filtration((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool))"), (x2165 : @kernel.Thm) => @tactics.assume_tac(x2165))
  let t2272 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t2168), t2169), t2173), t2174), t2178), t2179), t2183), t2184), t2188), t2189), @nums.induct_tac), t2271)
  thm_store.set("SUBMARTINGALE_OPTIONAL_STOPPING_GE", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, ∀ tau : (A) -> Num, ∀ N : Num, submartingale(p, FF, X) && bounded_stopping_time(p, FF, tau, N) → (∀ n : Num, expectation(p, X(0)) <= expectation(p, stopped_process(X, tau, n)))"), t2272))
}

///|
/// SUPERMARTINGALE_OPTIONAL_STOPPING_LE
fn step_97() -> Unit raise {
  let t2376 = @simp.asm_simp_tac(@list.List([@expectation.thm("EXPECTATION_SUB")]))
  let t2375 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @tactics.gen_tac), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t2377 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("((x : A) => ((X : (Num, A) -> Real)(SUC((n : Num)), x) - X(n, x)) * indicator_fn((A : (A) -> Bool), x)) == ((x : A) => X(SUC(n), x) * indicator_fn(A, x) - X(n, x) * indicator_fn(A, x))"), (x2372 : @kernel.Thm) => @tactics.subst1_tac(x2372)), t2375), t2376), @calc_rat.asm_real_arith_tac])
  let t2371 = @tactics.subgoal_then(@term_syntax.parse_term("expectation((p : Prob_space[A]), (x : A) => ((X : (Num, A) -> Real)(SUC((n : Num)), x) - X(n, x)) * indicator_fn((A : (A) -> Bool), x)) == expectation(p, (x : A) => X(SUC(n), x) * indicator_fn(A, x)) - expectation(p, (x : A) => X(n, x) * indicator_fn(A, x))"), (x2368 : @kernel.Thm) => @tactics.subst1_tac(x2368))
  let t2366 = @simp.asm_rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t2367 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @tactics.match_mp_tac(@expectation.thm("INTEGRABLE_MUL_INDICATOR_FN"))), t2366), @tactics.all_tac])
  let t2365 = @tactics.subgoal_then(@term_syntax.parse_term("integrable((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)(SUC((n : Num)), x) * indicator_fn((A : (A) -> Bool), x)) && integrable(p, (x : A) => X(n, x) * indicator_fn(A, x))"), @tactics.strip_assume_tac)
  let t2364 = @simp.asm_rewrite_tac(@list.List([]))
  let t2359 = @term_syntax.parse_term("(A : (A) -> Bool)")
  let t2360 = @list.List([@term_syntax.parse_term("(n : Num)"), t2359])
  let t2363 = @tactics.first_x_assum(fn(x2362 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x2356 : @kernel.Thm) => @tactics.mp_tac(x2356))(((x2361 : @kernel.Thm) => @bool.specl(t2360, x2361))(x2362))
  })
  let t2355 = @tactics.disch_then((x2352 : @kernel.Thm) => @tactics.subst1_tac(x2352))
  let t2351 = @simp.asm_rewrite_tac(@list.List([]))
  let t2348 = @term_syntax.parse_term("(x : A) => ((X : (Num, A) -> Real)(SUC((n : Num)), x) - X(n, x)) * indicator_fn((A : (A) -> Bool), x)")
  let t2349 = @term_syntax.parse_term("stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num), (n : Num))")
  let t2350 = @tactics.mp_tac(@equal.beta_rule(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t2349, t2348]), @expectation.thm("EXPECTATION_ADD"))))
  let t2346 = @simp.asm_rewrite_tac(@list.List([]))
  let t2345 = @simp.rewrite_tac(@list.List([@random_variables.thm("indicator_fn"), @sets.thm("IN_ELIM_THM")]))
  let t2344 = @simp.expand_tac("A")
  let t2340 = @term_syntax.parse_term("(x : A)")
  let t2341 = @term_syntax.parse_term("(n : Num)")
  let t2342 = @term_syntax.parse_term("(tau : (A) -> Num)")
  let t2343 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(X : (Num, A) -> Real)"), t2342, t2341, t2340]), thm_store.get("STOPPED_PROCESS_INCREMENT")))
  let t2339 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t2347 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("EXPECTATION_EXT")), t2339), @tactics.disch_tac), @tactics.beta_tac), t2343), t2344), t2345), t2346), @class.cond_cases_tac), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t2338 = @tactics.subgoal_then(@term_syntax.parse_term("expectation((p : Prob_space[A]), stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num), SUC((n : Num)))) == expectation(p, (x : A) => stopped_process(X, tau, n, x) + (X(SUC(n), x) - X(n, x)) * indicator_fn((A : (A) -> Bool), x))"), (x2335 : @kernel.Thm) => @tactics.subst1_tac(x2335))
  let t2333 = @simp.asm_rewrite_tac(@list.List([]))
  let t2331 = @term_syntax.parse_term("(N : Num)")
  let t2332 = @tactics.map_every((x2328 : @kernel.Term) => @tactics.exists_tac(x2328), @list.List([@term_syntax.parse_term("(FF : (Num, (A) -> Bool) -> Bool)"), t2331]))
  let t2334 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("INTEGRABLE_STOPPED_PROCESS")), t2332), t2333), @tactics.all_tac])
  let t2327 = @tactics.subgoal_then(@term_syntax.parse_term("integrable((p : Prob_space[A]), stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num), (n : Num)))"), (x2324 : @kernel.Thm) => @tactics.assume_tac(x2324))
  let t2322 = @simp.asm_rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t2321 = @tactics.match_mp_tac(@expectation.thm("INTEGRABLE_SUB"))
  let t2320 = @simp.asm_rewrite_tac(@list.List([]))
  let t2323 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@expectation.thm("INTEGRABLE_MUL_INDICATOR_FN")), t2320), t2321), t2322), @tactics.all_tac])
  let t2319 = @tactics.subgoal_then(@term_syntax.parse_term("integrable((p : Prob_space[A]), (x : A) => ((X : (Num, A) -> Real)(SUC((n : Num)), x) - X(n, x)) * indicator_fn((A : (A) -> Bool), x))"), (x2316 : @kernel.Thm) => @tactics.assume_tac(x2316))
  let t2315 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("filtration"), thm_store.get("sub_sigma_algebra"), @sets.thm("SUBSET")])), @tactics.all_tac])
  let t2314 = @tactics.subgoal_then(@term_syntax.parse_term("IN((A : (A) -> Bool), prob_events((p : Prob_space[A])))"), (x2311 : @kernel.Thm) => @tactics.assume_tac(x2311))
  let t2309 = @simp.asm_simp_tac(@list.List([thm_store.get("STOPPING_TIME_GT_IN_FF")]))
  let t2310 = @list.List([@tactics.then_tac(@simp.expand_tac("A"), t2309), @tactics.all_tac])
  let t2308 = @tactics.subgoal_then(@term_syntax.parse_term("IN((A : (A) -> Bool), (FF : (Num, (A) -> Bool) -> Bool)((n : Num)))"), (x2305 : @kernel.Thm) => @tactics.assume_tac(x2305))
  let t2304 = @simp.abbrev_tac(@term_syntax.parse_term("(A : (A) -> Bool) == {(x : A) | IN(x, prob_carrier((p : Prob_space[A]))) && (tau : (A) -> Num)(x) > (n : Num)}"))
  let t2303 = @simp.asm_rewrite_tac(@list.List([]))
  let t2302 = @tactics.exists_tac(@term_syntax.parse_term("expectation((p : Prob_space[A]), stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num), (n : Num)))"))
  let t2378 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS")), t2302), t2303), t2304), t2308), t2310), t2314), t2315), t2319), t2323), t2327), t2334), t2338), t2347), t2350), t2351), t2355), t2363), t2364), @tactics.disch_tac), t2365), t2367), t2371), t2377)
  let t2301 = @list.List([@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), thm_store.get("STOPPED_PROCESS_ZERO")])), @calc_rat.real_arith_tac])
  let t2379 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("stopped_process((X : (Num, A) -> Real), (tau : (A) -> Num), 0) == X(0)"), (x2298 : @kernel.Thm) => @tactics.subst1_tac(x2298)), t2301), t2378])
  let t2297 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("supermartingale")])), @tactics.all_tac])
  let t2296 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, ∀ a : (A) -> Bool, IN(a, (FF : (Num, (A) -> Bool) -> Bool)(n)) → expectation((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)(SUC(n), x) * indicator_fn(a, x)) <= expectation(p, (x : A) => X(n, x) * indicator_fn(a, x))"), (x2293 : @kernel.Thm) => @tactics.assume_tac(x2293))
  let t2292 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("bounded_stopping_time")])), @tactics.all_tac])
  let t2291 = @tactics.subgoal_then(@term_syntax.parse_term("stopping_time((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool), (tau : (A) -> Num))"), (x2288 : @kernel.Thm) => @tactics.assume_tac(x2288))
  let t2287 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("supermartingale")])), @tactics.all_tac])
  let t2286 = @tactics.subgoal_then(@term_syntax.parse_term("∀ k : Num, integrable((p : Prob_space[A]), (X : (Num, A) -> Real)(k))"), (x2283 : @kernel.Thm) => @tactics.assume_tac(x2283))
  let t2282 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("supermartingale")])), @tactics.all_tac])
  let t2281 = @tactics.subgoal_then(@term_syntax.parse_term("adapted((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool), (X : (Num, A) -> Real))"), (x2278 : @kernel.Thm) => @tactics.assume_tac(x2278))
  let t2277 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("supermartingale")])), @tactics.all_tac])
  let t2276 = @tactics.subgoal_then(@term_syntax.parse_term("filtration((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool))"), (x2273 : @kernel.Thm) => @tactics.assume_tac(x2273))
  let t2380 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t2276), t2277), t2281), t2282), t2286), t2287), t2291), t2292), t2296), t2297), @nums.induct_tac), t2379)
  thm_store.set("SUPERMARTINGALE_OPTIONAL_STOPPING_LE", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, ∀ tau : (A) -> Num, ∀ N : Num, supermartingale(p, FF, X) && bounded_stopping_time(p, FF, tau, N) → (∀ n : Num, expectation(p, stopped_process(X, tau, n)) <= expectation(p, X(0)))"), t2380))
}

///|
/// SIMPLE_SUBMARTINGALE_OPTIONAL_STOPPING_GE_GENERAL
fn step_98() -> Unit raise {
  let t2389 = @simp.asm_rewrite_tac(@list.List([]))
  let t2388 = @tactics.match_mp_tac(thm_store.get("SIMPLE_IMP_SUBMARTINGALE"))
  let t2387 = @simp.asm_rewrite_tac(@list.List([]))
  let t2385 = @term_syntax.parse_term("(N : Num)")
  let t2386 = @tactics.map_every((x2382 : @kernel.Term) => @tactics.exists_tac(x2382), @list.List([@term_syntax.parse_term("(FF : (Num, (A) -> Bool) -> Bool)"), t2385]))
  let t2381 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("RIGHT_IMP_FORALL_THM"), @theorems.thm("IMP_IMP")]))(thm_store.get("SUBMARTINGALE_OPTIONAL_STOPPING_GE")))
  let t2390 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), @tactics.gen_tac), t2381), t2386), t2387), t2388), t2389)
  thm_store.set("SIMPLE_SUBMARTINGALE_OPTIONAL_STOPPING_GE_GENERAL", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, ∀ tau : (A) -> Num, ∀ N : Num, simple_submartingale(p, FF, X) && bounded_stopping_time(p, FF, tau, N) → (∀ n : Num, expectation(p, X(0)) <= expectation(p, stopped_process(X, tau, n)))"), t2390))
}

///|
/// SIMPLE_SUPERMARTINGALE_OPTIONAL_STOPPING_LE_GENERAL
fn step_99() -> Unit raise {
  let t2399 = @simp.asm_rewrite_tac(@list.List([]))
  let t2398 = @tactics.match_mp_tac(thm_store.get("SIMPLE_IMP_SUPERMARTINGALE"))
  let t2397 = @simp.asm_rewrite_tac(@list.List([]))
  let t2395 = @term_syntax.parse_term("(N : Num)")
  let t2396 = @tactics.map_every((x2392 : @kernel.Term) => @tactics.exists_tac(x2392), @list.List([@term_syntax.parse_term("(FF : (Num, (A) -> Bool) -> Bool)"), t2395]))
  let t2391 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("RIGHT_IMP_FORALL_THM"), @theorems.thm("IMP_IMP")]))(thm_store.get("SUPERMARTINGALE_OPTIONAL_STOPPING_LE")))
  let t2400 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), @tactics.gen_tac), t2391), t2396), t2397), t2398), t2399)
  thm_store.set("SIMPLE_SUPERMARTINGALE_OPTIONAL_STOPPING_LE_GENERAL", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, ∀ tau : (A) -> Num, ∀ N : Num, simple_supermartingale(p, FF, X) && bounded_stopping_time(p, FF, tau, N) → (∀ n : Num, expectation(p, stopped_process(X, tau, n)) <= expectation(p, X(0)))"), t2400))
}

///|
/// MARTINGALE_TOWER
fn step_100() -> Unit raise {
  let t2435 = @meson.asm_meson_tac(@list.List([]))
  let t2434 = @sets.set_tac(@list.List([]))
  let t2433 = @simp.rewrite_tac(@list.List([@arith.thm("LE_ADD")]))
  let t2428 = @term_syntax.parse_term("(m : Num) + (k : Num)")
  let t2429 = @list.List([@term_syntax.parse_term("(m : Num)"), t2428])
  let t2432 = @tactics.disch_then(fn(x2431 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x2425 : @kernel.Thm) => @tactics.mp_tac(x2425))(((x2430 : @kernel.Thm) => @bool.specl(t2429, x2430))(x2431))
  })
  let t2424 = @tactics.disch_then(fn(x2423 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x2420 : @kernel.Thm) => @tactics.mp_tac(x2420))(@bool.conjunct2(x2423))
  })
  let t2419 = @simp.rewrite_tac(@list.List([thm_store.get("filtration")]))
  let t2418 = @tactics.undisch_tac(@term_syntax.parse_term("filtration((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool))"))
  let t2436 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("IN((a : (A) -> Bool), (FF : (Num, (A) -> Bool) -> Bool)((m : Num)))")), t2418), t2419), t2424), t2432), t2433), t2434), t2435])
  let t2417 = @tactics.subgoal_then(@term_syntax.parse_term("IN((a : (A) -> Bool), (FF : (Num, (A) -> Bool) -> Bool)((m : Num) + (k : Num)))"), (x2414 : @kernel.Thm) => @tactics.assume_tac(x2414))
  let t2437 = @tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES")])), t2417), t2436)
  let t2438 = @list.List([@simp.rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES")])), t2437])
  let t2412 = @term_syntax.parse_term("(k : Num)")
  let t2413 = @tactics.spec_tac(@term_syntax.parse_term("(k : Num)"), t2412)
  let t2411 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (@tactics.Tactic) {
    @tactics.all_tac
  })
  let t2409 = @tactics.undisch_tac(@term_syntax.parse_term("(m : Num) <= m + (k : Num)"))
  let t2408 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(n : Num) - (m : Num)")), @int.asm_arith_tac), @tactics.all_tac])
  let t2406 = @tactics.choose_then((x2403 : @kernel.Thm) => @tactics.subst_all_tac(x2403))
  let t2407 = @tactics.subgoal_then(@term_syntax.parse_term("∃ k : Num, (n : Num) == (m : Num) + k"), t2406)
  let t2402 = @tactics.repeat_tac(@tactics.gen_tac)
  let t2401 = @simp.rewrite_tac(@list.List([thm_store.get("martingale")]))
  let t2439 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2401), @tactics.strip_tac), t2402), @tactics.strip_tac), t2407), t2408), t2409), t2411), t2413), @nums.induct_tac), t2438)
  thm_store.set("MARTINGALE_TOWER", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, martingale(p, FF, X) → (∀ m : Num, ∀ n : Num, ∀ a : (A) -> Bool, m <= n && IN(a, FF(m)) → expectation(p, (x : A) => X(n, x) * indicator_fn(a, x)) == expectation(p, (x : A) => X(m, x) * indicator_fn(a, x)))"), t2439))
}

///|
/// SUBMARTINGALE_TOWER
fn step_101() -> Unit raise {
  let t2477 = @meson.asm_meson_tac(@list.List([]))
  let t2476 = @sets.set_tac(@list.List([]))
  let t2475 = @simp.rewrite_tac(@list.List([@arith.thm("LE_ADD")]))
  let t2470 = @term_syntax.parse_term("(m : Num) + (k : Num)")
  let t2471 = @list.List([@term_syntax.parse_term("(m : Num)"), t2470])
  let t2474 = @tactics.disch_then(fn(x2473 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x2467 : @kernel.Thm) => @tactics.mp_tac(x2467))(((x2472 : @kernel.Thm) => @bool.specl(t2471, x2472))(x2473))
  })
  let t2466 = @tactics.disch_then(fn(x2465 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x2462 : @kernel.Thm) => @tactics.mp_tac(x2462))(@bool.conjunct2(x2465))
  })
  let t2461 = @simp.rewrite_tac(@list.List([thm_store.get("filtration")]))
  let t2460 = @tactics.undisch_tac(@term_syntax.parse_term("filtration((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool))"))
  let t2478 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("IN((a : (A) -> Bool), (FF : (Num, (A) -> Bool) -> Bool)((m : Num)))")), t2460), t2461), t2466), t2474), t2475), t2476), t2477])
  let t2459 = @tactics.subgoal_then(@term_syntax.parse_term("IN((a : (A) -> Bool), (FF : (Num, (A) -> Bool) -> Bool)((m : Num) + (k : Num)))"), (x2456 : @kernel.Thm) => @tactics.assume_tac(x2456))
  let t2455 = @simp.asm_rewrite_tac(@list.List([]))
  let t2454 = @tactics.exists_tac(@term_syntax.parse_term("expectation((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)((m : Num) + (k : Num), x) * indicator_fn((a : (A) -> Bool), x))"))
  let t2453 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t2479 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES")])), t2453), t2454), t2455), t2459), t2478)
  let t2480 = @list.List([@simp.rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES"), @realax.thm("REAL_LE_REFL")])), t2479])
  let t2451 = @term_syntax.parse_term("(k : Num)")
  let t2452 = @tactics.spec_tac(@term_syntax.parse_term("(k : Num)"), t2451)
  let t2450 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (@tactics.Tactic) {
    @tactics.all_tac
  })
  let t2448 = @tactics.undisch_tac(@term_syntax.parse_term("(m : Num) <= m + (k : Num)"))
  let t2447 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(n : Num) - (m : Num)")), @int.asm_arith_tac), @tactics.all_tac])
  let t2445 = @tactics.choose_then((x2442 : @kernel.Thm) => @tactics.subst_all_tac(x2442))
  let t2446 = @tactics.subgoal_then(@term_syntax.parse_term("∃ k : Num, (n : Num) == (m : Num) + k"), t2445)
  let t2441 = @tactics.repeat_tac(@tactics.gen_tac)
  let t2440 = @simp.rewrite_tac(@list.List([thm_store.get("submartingale")]))
  let t2481 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2440), @tactics.strip_tac), t2441), @tactics.strip_tac), t2446), t2447), t2448), t2450), t2452), @nums.induct_tac), t2480)
  thm_store.set("SUBMARTINGALE_TOWER", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, submartingale(p, FF, X) → (∀ m : Num, ∀ n : Num, ∀ a : (A) -> Bool, m <= n && IN(a, FF(m)) → expectation(p, (x : A) => X(m, x) * indicator_fn(a, x)) <= expectation(p, (x : A) => X(n, x) * indicator_fn(a, x)))"), t2481))
}

///|
/// SUPERMARTINGALE_TOWER
fn step_102() -> Unit raise {
  let t2519 = @meson.asm_meson_tac(@list.List([]))
  let t2518 = @sets.set_tac(@list.List([]))
  let t2517 = @simp.rewrite_tac(@list.List([@arith.thm("LE_ADD")]))
  let t2512 = @term_syntax.parse_term("(m : Num) + (k : Num)")
  let t2513 = @list.List([@term_syntax.parse_term("(m : Num)"), t2512])
  let t2516 = @tactics.disch_then(fn(x2515 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x2509 : @kernel.Thm) => @tactics.mp_tac(x2509))(((x2514 : @kernel.Thm) => @bool.specl(t2513, x2514))(x2515))
  })
  let t2508 = @tactics.disch_then(fn(x2507 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x2504 : @kernel.Thm) => @tactics.mp_tac(x2504))(@bool.conjunct2(x2507))
  })
  let t2503 = @simp.rewrite_tac(@list.List([thm_store.get("filtration")]))
  let t2502 = @tactics.undisch_tac(@term_syntax.parse_term("filtration((p : Prob_space[A]), (FF : (Num, (A) -> Bool) -> Bool))"))
  let t2520 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("IN((a : (A) -> Bool), (FF : (Num, (A) -> Bool) -> Bool)((m : Num)))")), t2502), t2503), t2508), t2516), t2517), t2518), t2519])
  let t2501 = @tactics.subgoal_then(@term_syntax.parse_term("IN((a : (A) -> Bool), (FF : (Num, (A) -> Bool) -> Bool)((m : Num) + (k : Num)))"), (x2498 : @kernel.Thm) => @tactics.assume_tac(x2498))
  let t2497 = @simp.asm_rewrite_tac(@list.List([]))
  let t2496 = @tactics.exists_tac(@term_syntax.parse_term("expectation((p : Prob_space[A]), (x : A) => (X : (Num, A) -> Real)((m : Num) + (k : Num), x) * indicator_fn((a : (A) -> Bool), x))"))
  let t2495 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t2521 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES")])), t2495), t2496), t2497), t2501), t2520)
  let t2522 = @list.List([@simp.rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES"), @realax.thm("REAL_LE_REFL")])), t2521])
  let t2493 = @term_syntax.parse_term("(k : Num)")
  let t2494 = @tactics.spec_tac(@term_syntax.parse_term("(k : Num)"), t2493)
  let t2492 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (@tactics.Tactic) {
    @tactics.all_tac
  })
  let t2490 = @tactics.undisch_tac(@term_syntax.parse_term("(m : Num) <= m + (k : Num)"))
  let t2489 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(n : Num) - (m : Num)")), @int.asm_arith_tac), @tactics.all_tac])
  let t2487 = @tactics.choose_then((x2484 : @kernel.Thm) => @tactics.subst_all_tac(x2484))
  let t2488 = @tactics.subgoal_then(@term_syntax.parse_term("∃ k : Num, (n : Num) == (m : Num) + k"), t2487)
  let t2483 = @tactics.repeat_tac(@tactics.gen_tac)
  let t2482 = @simp.rewrite_tac(@list.List([thm_store.get("supermartingale")]))
  let t2523 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2482), @tactics.strip_tac), t2483), @tactics.strip_tac), t2488), t2489), t2490), t2492), t2494), @nums.induct_tac), t2522)
  thm_store.set("SUPERMARTINGALE_TOWER", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, supermartingale(p, FF, X) → (∀ m : Num, ∀ n : Num, ∀ a : (A) -> Bool, m <= n && IN(a, FF(m)) → expectation(p, (x : A) => X(n, x) * indicator_fn(a, x)) <= expectation(p, (x : A) => X(m, x) * indicator_fn(a, x)))"), t2523))
}

///|
/// MARTINGALE_TOWER_EQ
fn step_103() -> Unit raise {
  let t2558 = @simp.asm_rewrite_tac(@list.List([]))
  let t2552 = @term_syntax.parse_term("(a : (A) -> Bool)")
  let t2553 = @term_syntax.parse_term("(m : Num)")
  let t2554 = @list.List([@term_syntax.parse_term("(n : Num)"), t2553, t2552])
  let t2557 = @tactics.first_x_assum(fn(x2556 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x2549 : @kernel.Thm) => @tactics.mp_tac(x2549))(((x2555 : @kernel.Thm) => @bool.specl(t2554, x2555))(x2556))
  })
  let t2548 = @tactics.conv_tac(@equal.sym_conv)
  let t2559 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("MIN((m : Num), (n : Num)) == n"), (x2545 : @kernel.Thm) => @tactics.subst_all_tac(x2545)), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t2548), t2557), t2558)
  let t2544 = @simp.asm_rewrite_tac(@list.List([]))
  let t2538 = @term_syntax.parse_term("(a : (A) -> Bool)")
  let t2539 = @term_syntax.parse_term("(n : Num)")
  let t2540 = @list.List([@term_syntax.parse_term("(m : Num)"), t2539, t2538])
  let t2543 = @tactics.first_x_assum(fn(x2542 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x2535 : @kernel.Thm) => @tactics.mp_tac(x2535))(((x2541 : @kernel.Thm) => @bool.specl(t2540, x2541))(x2542))
  })
  let t2560 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("MIN((m : Num), (n : Num)) == m"), (x2532 : @kernel.Thm) => @tactics.subst_all_tac(x2532)), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t2543), t2544), t2559])
  let t2530 = @term_syntax.parse_term("(n : Num)")
  let t2531 = @tactics.disj_cases_tac(@bool.specl(@list.List([@term_syntax.parse_term("(m : Num)"), t2530]), @arith.thm("LE_CASES")))
  let t2527 = @drule.match_mp(thm_store.get("MARTINGALE_TOWER"))
  let t2529 = @tactics.first_assum(fn(x2528 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x2524 : @kernel.Thm) => @tactics.mp_tac(x2524))(t2527(x2528))
  })
  let t2561 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2529), @tactics.disch_tac), t2531), t2560)
  thm_store.set("MARTINGALE_TOWER_EQ", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, martingale(p, FF, X) → (∀ m : Num, ∀ n : Num, ∀ a : (A) -> Bool, IN(a, FF(MIN(m, n))) → expectation(p, (x : A) => X(n, x) * indicator_fn(a, x)) == expectation(p, (x : A) => X(m, x) * indicator_fn(a, x)))"), t2561))
}

///|
/// MARTINGALE_CHARACTERIZATION
fn step_104() -> Unit raise {
  let t2578 = @simp.asm_rewrite_tac(@list.List([@arith.thm("LE"), @arith.thm("LE_REFL")]))
  let t2572 = @term_syntax.parse_term("(a : (A) -> Bool)")
  let t2573 = @term_syntax.parse_term("SUC((n : Num))")
  let t2574 = @list.List([@term_syntax.parse_term("(n : Num)"), t2573, t2572])
  let t2577 = @tactics.first_x_assum(fn(x2576 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x2569 : @kernel.Thm) => @tactics.mp_tac(x2569))(((x2575 : @kernel.Thm) => @bool.specl(t2574, x2575))(x2576))
  })
  let t2568 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2567 = @simp.asm_rewrite_tac(@list.List([]))
  let t2579 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("martingale")])), @tactics.strip_tac), t2567), t2568), t2577), t2578)
  let t2566 = @simp.asm_rewrite_tac(@list.List([]))
  let t2565 = @tactics.match_mp_tac(thm_store.get("MARTINGALE_TOWER"))
  let t2564 = @simp.asm_rewrite_tac(@list.List([]))
  let t2562 = @simp.rewrite_rule(@list.List([thm_store.get("martingale")]))
  let t2580 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.first_assum(fn(x2563 : @kernel.Thm) -> (@tactics.Tactic) raise {
    @tactics.strip_assume_tac(t2562(x2563))
  })), t2564), t2565), t2566), t2579])
  let t2581 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.eq_tac), t2580)
  thm_store.set("MARTINGALE_CHARACTERIZATION", @tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ FF : (Num, (A) -> Bool) -> Bool, ∀ X : (Num, A) -> Real, martingale(p, FF, X) == (filtration(p, FF) && adapted(p, FF, X) && (∀ n : Num, integrable(p, X(n))) && (∀ m : Num, ∀ n : Num, ∀ a : (A) -> Bool, m <= n && IN(a, FF(m)) → expectation(p, (x : A) => X(n, x) * indicator_fn(a, x)) == expectation(p, (x : A) => X(m, x) * indicator_fn(a, x))))"), t2581))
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
}
