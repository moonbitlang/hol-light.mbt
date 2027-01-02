// Translated from upstream Autoformalization/fourier_transform.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Autoformalization/fourier_transform")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// fourier
fn step_1() -> Unit raise {
  thm_store.set("fourier", @pair.new_definition(@term_syntax.parse_term("(fourier : ((Real) -> Cart[Real, 2], Real) -> Cart[Real, 2])((f : (Real) -> Cart[Real, 2]), (y : Real)) == Cx(real_of_num(1)) / Cx(sqrt(real_of_num(2) * pi)) * integral(UNIV, (x : Cart[Real, Unit]) => cexp(-(ii * (Cx(y) * Cx(drop(x))))) * f(drop(x)))")))
}

///|
/// fourier_kernel
fn step_2() -> Unit raise {
  thm_store.set("fourier_kernel", @pair.new_definition(@term_syntax.parse_term("(fourier_kernel : (Real, Real) -> Cart[Real, 2])((y : Real), (x : Real)) == cexp(-(ii * (Cx(y) * Cx(x))))")))
}

///|
/// FOURIER_LMUL
fn step_3() -> Unit raise {
  let t9 = @simp.asm_simp_tac(@list.List([@canal.thm("INTEGRAL_COMPLEX_LMUL")]))
  let t8 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @tactics.gen_tac), @complexes.simple_complex_arith_tac), @tactics.all_tac])
  let t10 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("((x : Cart[Real, Unit]) => cexp(-(ii * (Cx((y : Real)) * Cx(drop(x))))) * ((c : Cart[Real, 2]) * (f : (Real) -> Cart[Real, 2])(drop(x)))) == ((x : Cart[Real, Unit]) => c * (cexp(-(ii * (Cx(y) * Cx(drop(x))))) * f(drop(x))))"), (x5 : @kernel.Thm) => @tactics.subst1_tac(x5)), t8), t9), @tactics.all_tac])
  let t4 = @tactics.subgoal_then(@term_syntax.parse_term("integral(UNIV, (x : Cart[Real, Unit]) => cexp(-(ii * (Cx((y : Real)) * Cx(drop(x))))) * ((c : Cart[Real, 2]) * (f : (Real) -> Cart[Real, 2])(drop(x)))) == c * integral(UNIV, (x : Cart[Real, Unit]) => cexp(-(ii * (Cx(y) * Cx(drop(x))))) * f(drop(x)))"), fn(x2 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x2
    @simp.rewrite_tac(@list.List([th]))
  })
  let t1 = @simp.rewrite_tac(@list.List([thm_store.get("fourier")]))
  let t11 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1), t4), t10), @complexes.simple_complex_arith_tac)
  thm_store.set("FOURIER_LMUL", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ c : Cart[Real, 2], ∀ y : Real, integrable_on((x : Cart[Real, Unit]) => cexp(-(ii * (Cx(y) * Cx(drop(x))))) * f(drop(x)), UNIV) → fourier((x : Real) => c * f(x), y) == c * fourier(f, y)"), t11))
}

///|
/// FOURIER_ADD
fn step_4() -> Unit raise {
  let t20 = @simp.asm_simp_tac(@list.List([@integration.thm("INTEGRAL_ADD")]))
  let t19 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @tactics.gen_tac), @complexes.simple_complex_arith_tac), @tactics.all_tac])
  let t21 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("((x : Cart[Real, Unit]) => cexp(-(ii * (Cx((y : Real)) * Cx(drop(x))))) * ((f : (Real) -> Cart[Real, 2])(drop(x)) + (g : (Real) -> Cart[Real, 2])(drop(x)))) == ((x : Cart[Real, Unit]) => cexp(-(ii * (Cx(y) * Cx(drop(x))))) * f(drop(x)) + cexp(-(ii * (Cx(y) * Cx(drop(x))))) * g(drop(x)))"), (x16 : @kernel.Thm) => @tactics.subst1_tac(x16)), t19), t20), @tactics.all_tac])
  let t15 = @tactics.subgoal_then(@term_syntax.parse_term("integral(UNIV, (x : Cart[Real, Unit]) => cexp(-(ii * (Cx((y : Real)) * Cx(drop(x))))) * ((f : (Real) -> Cart[Real, 2])(drop(x)) + (g : (Real) -> Cart[Real, 2])(drop(x)))) == integral(UNIV, (x : Cart[Real, Unit]) => cexp(-(ii * (Cx(y) * Cx(drop(x))))) * f(drop(x))) + integral(UNIV, (x : Cart[Real, Unit]) => cexp(-(ii * (Cx(y) * Cx(drop(x))))) * g(drop(x)))"), fn(x13 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x13
    @simp.rewrite_tac(@list.List([th]))
  })
  let t12 = @simp.rewrite_tac(@list.List([thm_store.get("fourier")]))
  let t22 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t12), t15), t21), @complexes.simple_complex_arith_tac)
  thm_store.set("FOURIER_ADD", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ g : (Real) -> Cart[Real, 2], ∀ y : Real, integrable_on((x : Cart[Real, Unit]) => cexp(-(ii * (Cx(y) * Cx(drop(x))))) * f(drop(x)), UNIV) && integrable_on((x : Cart[Real, Unit]) => cexp(-(ii * (Cx(y) * Cx(drop(x))))) * g(drop(x)), UNIV) → fourier((x : Real) => f(x) + g(x), y) == fourier(f, y) + fourier(g, y)"), t22))
}

///|
/// FOURIER_0
fn step_5() -> Unit raise {
  let t24 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_VEC_0"), @complexes.thm("COMPLEX_MUL_RZERO")]))
  let t23 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_RZERO"), @equal.gsym(@complexes.thm("COMPLEX_VEC_0")), @integration.thm("INTEGRAL_0")]))
  let t25 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("fourier")]))), t23), t24)
  thm_store.set("FOURIER_0", @tactics.prove(@term_syntax.parse_term("∀ y : Real, fourier((x : Real) => Cx(real_of_num(0)), y) == Cx(real_of_num(0))"), t25))
}

///|
/// INTEGRAL_TRANSLATION_R
fn step_6() -> Unit raise {
  let t37 = @tactics.disch_then(fn(x35 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x35
    @simp.rewrite_tac(@list.List([th]))
  })
  let t34 = @list.List([@simp.rewrite_tac(@list.List([@vectors.thm("TRANSLATION_UNIV")])), @tactics.all_tac])
  let t33 = @tactics.subgoal_then(@term_syntax.parse_term("IMAGE((x : Cart[Real, Unit]) => lift((c : Real)) + x, UNIV) == UNIV"), (x30 : @kernel.Thm) => @tactics.subst1_tac(x30))
  let t29 = @simp.rewrite_tac(@list.List([@vectors.thm("DROP_ADD"), @vectors.thm("LIFT_DROP")]))
  let t26 = @term_syntax.parse_term("lift((c : Real))")
  let t27 = @term_syntax.parse_term("(UNIV : (Cart[Real, Unit]) -> Bool)")
  let t28 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Cart[Real, Unit]) => (G : (Real) -> Cart[Real, 2])(drop(x))"), t27, t26]), @integration.thm("INTEGRAL_TRANSLATION")))
  let t38 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t28), t29), t33), t34), t37)
  thm_store.set("INTEGRAL_TRANSLATION_R", @tactics.prove(@term_syntax.parse_term("∀ G : (Real) -> Cart[Real, 2], ∀ c : Real, integral(UNIV, (x : Cart[Real, Unit]) => G(c + drop(x))) == integral(UNIV, (x : Cart[Real, Unit]) => G(drop(x)))"), t38))
}

///|
/// FOURIER_SHIFT
fn step_7() -> Unit raise {
  let t61 = @simp.asm_rewrite_tac(@list.List([]))
  let t60 = @tactics.match_mp_tac(@canal.thm("INTEGRAL_COMPLEX_LMUL"))
  let t57 = @simp.rewrite_tac(@list.List([@complexes.thm("CX_SUB")]))
  let t58 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@transcendentals.thm("CEXP_ADD"))])), @tactics.ap_term_tac), t57), @complexes.simple_complex_arith_tac), @complexes.simple_complex_arith_tac])
  let t59 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @tactics.subgoal_then(@term_syntax.parse_term("cexp(-(ii * (Cx((y : Real)) * Cx(drop((x : Cart[Real, Unit])) - (c : Real))))) == cexp(ii * (Cx(c) * Cx(y))) * cexp(-(ii * (Cx(y) * Cx(drop(x)))))"), (x54 : @kernel.Thm) => @tactics.subst1_tac(x54))), t58), @tactics.all_tac])
  let t53 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Cart[Real, Unit], cexp(-(ii * (Cx((y : Real)) * Cx(drop(x) - (c : Real))))) * (f : (Real) -> Cart[Real, 2])(drop(x)) == cexp(ii * (Cx(c) * Cx(y))) * (cexp(-(ii * (Cx(y) * Cx(drop(x))))) * f(drop(x)))"), fn(x51 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x51
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t50 = @simp.rewrite_tac(@list.List([thm_store.get("INTEGRAL_TRANSLATION_R")]))
  let t48 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("∀ c : Real, ∀ x : Real, c + x - c == x")), @realax.thm("REAL_ADD_SYM")]))
  let t47 = @simp.rewrite_tac(@list.List([]))
  let t49 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.ap_term_tac, @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))), @tactics.gen_tac), t47), t48), @tactics.all_tac])
  let t46 = @tactics.subgoal_then(@term_syntax.parse_term("integral(UNIV, (x : Cart[Real, Unit]) => cexp(-(ii * (Cx((y : Real)) * Cx(drop(x))))) * (f : (Real) -> Cart[Real, 2])(drop(x) + (c : Real))) == integral(UNIV, (x : Cart[Real, Unit]) => ((u : Real) => cexp(-(ii * (Cx(y) * Cx(u - c)))) * f(u))(c + drop(x)))"), (x43 : @kernel.Thm) => @tactics.subst1_tac(x43))
  let t42 = @tactics.subgoal_then(@term_syntax.parse_term("integral(UNIV, (x : Cart[Real, Unit]) => cexp(-(ii * (Cx((y : Real)) * Cx(drop(x))))) * (f : (Real) -> Cart[Real, 2])(drop(x) + (c : Real))) == cexp(ii * (Cx(c) * Cx(y))) * integral(UNIV, (x : Cart[Real, Unit]) => cexp(-(ii * (Cx(y) * Cx(drop(x))))) * f(drop(x)))"), fn(x40 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x40
    @simp.rewrite_tac(@list.List([th]))
  })
  let t39 = @simp.rewrite_tac(@list.List([thm_store.get("fourier")]))
  let t62 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t39), t42), @list.List([@tactics.all_tac, @complexes.simple_complex_arith_tac])), t46), t49), t50), t53), t59), t60), t61)
  thm_store.set("FOURIER_SHIFT", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ c : Real, ∀ y : Real, integrable_on((x : Cart[Real, Unit]) => cexp(-(ii * (Cx(y) * Cx(drop(x))))) * f(drop(x)), UNIV) → fourier((x : Real) => f(x + c), y) == cexp(ii * (Cx(c) * Cx(y))) * fourier(f, y)"), t62))
}

///|
/// FOURIER_MODULATION
fn step_8() -> Unit raise {
  let t68 = @simp.rewrite_tac(@list.List([@complexes.thm("CX_SUB")]))
  let t67 = @simp.rewrite_tac(@list.List([@equal.gsym(@transcendentals.thm("CEXP_ADD"))]))
  let t66 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_ASSOC")]))
  let t65 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, Unit])"))
  let t64 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t63 = @simp.rewrite_tac(@list.List([thm_store.get("fourier")]))
  let t69 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t63), @tactics.ap_term_tac), @tactics.ap_term_tac), t64), t65), t66), @tactics.ap_thm_tac), @tactics.ap_term_tac), t67), @tactics.ap_term_tac), t68), @complexes.simple_complex_arith_tac)
  thm_store.set("FOURIER_MODULATION", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ c : Real, ∀ y : Real, fourier((x : Real) => cexp(ii * (Cx(c) * Cx(x))) * f(x), y) == fourier(f, y - c)"), t69))
}

///|
/// FOURIER_KERNEL_NORM
fn step_9() -> Unit raise {
  let t75 = @simp.rewrite_tac(@list.List([@transcendentals.thm("NORM_CEXP_II")]))
  let t74 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.thm("CX_NEG"), @complexes.thm("CX_MUL")])), @complexes.simple_complex_arith_tac), @tactics.all_tac])
  let t73 = @tactics.subgoal_then(@term_syntax.parse_term("-(ii * (Cx((y : Real)) * Cx((x : Real)))) == ii * Cx(-(y * x))"), (x70 : @kernel.Thm) => @tactics.subst1_tac(x70))
  let t76 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t73), t74), t75)
  thm_store.set("FOURIER_KERNEL_NORM", @tactics.prove(@term_syntax.parse_term("∀ y : Real, ∀ x : Real, norm(cexp(-(ii * (Cx(y) * Cx(x))))) == real_of_num(1)"), t76))
}

///|
/// FOURIER_BOUND
fn step_10() -> Unit raise {
  let t94 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_DROP"), @complexes.thm("COMPLEX_NORM_MUL"), thm_store.get("FOURIER_KERNEL_NORM"), @realax.thm("REAL_MUL_LID"), @realax.thm("REAL_LE_REFL")]))
  let t93 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, Unit])"))
  let t92 = @simp.asm_rewrite_tac(@list.List([]))
  let t91 = @tactics.match_mp_tac(@integration.thm("INTEGRAL_NORM_BOUND_INTEGRAL"))
  let t88 = @tactics.mp_tac(@transcendentals.thm("PI_POS"))
  let t89 = @list.List([@calc_rat.real_arith_tac, @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("SQRT_POS_LE")), t88), @calc_rat.real_arith_tac)])
  let t90 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_DIV")), @tactics.conj_tac), t89), @tactics.all_tac])
  let t87 = @tactics.match_mp_tac(@real.thm("REAL_LE_LMUL"))
  let t85 = @tactics.mp_tac(@transcendentals.thm("PI_POS"))
  let t84 = @tactics.match_mp_tac(@real.thm("SQRT_POS_LE"))
  let t83 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_REFL")]))
  let t86 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_DIV"), @complexes.thm("COMPLEX_NORM_CX"), @calc_int.thm("REAL_ABS_NUM")])), @tactics.ap_term_tac), t83), t84), t85), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t82 = @tactics.subgoal_then(@term_syntax.parse_term("norm(Cx(real_of_num(1)) / Cx(sqrt(real_of_num(2) * pi))) == real_of_num(1) / sqrt(real_of_num(2) * pi)"), (x79 : @kernel.Thm) => @tactics.subst1_tac(x79))
  let t78 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_MUL")]))
  let t77 = @simp.rewrite_tac(@list.List([thm_store.get("fourier")]))
  let t95 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t77), t78), t82), t86), t87), @tactics.conj_tac), t90), t91), t92), t93), @tactics.disch_tac), t94)
  thm_store.set("FOURIER_BOUND", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ y : Real, integrable_on((x : Cart[Real, Unit]) => cexp(-(ii * (Cx(y) * Cx(drop(x))))) * f(drop(x)), UNIV) && integrable_on((x : Cart[Real, Unit]) => lift(norm(f(drop(x)))), UNIV) → norm(fourier(f, y)) <= real_of_num(1) / sqrt(real_of_num(2) * pi) * drop(integral(UNIV, (x : Cart[Real, Unit]) => lift(norm(f(drop(x))))))"), t95))
}

///|
/// INTEGRAL_REFLECT_R
fn step_11() -> Unit raise {
  let t105 = @tactics.disch_then(fn(x103 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x103
    @simp.rewrite_tac(@list.List([th]))
  })
  let t102 = @list.List([@simp.rewrite_tac(@list.List([@vectors.thm("REFLECT_UNIV")])), @tactics.all_tac])
  let t101 = @tactics.subgoal_then(@term_syntax.parse_term("(IMAGE : ((Cart[Real, Unit]) -> Cart[Real, Unit], (Cart[Real, Unit]) -> Bool, Cart[Real, Unit]) -> Bool)((op_minus_minus : (Cart[Real, Unit]) -> Cart[Real, Unit]), (UNIV : (Cart[Real, Unit]) -> Bool)) == (UNIV : (Cart[Real, Unit]) -> Bool)"), (x98 : @kernel.Thm) => @tactics.subst1_tac(x98))
  let t97 = @simp.rewrite_tac(@list.List([@vectors.thm("DROP_NEG")]))
  let t96 = @term_syntax.parse_term("(UNIV : (Cart[Real, Unit]) -> Bool)")
  let t106 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Cart[Real, Unit]) => (G : (Real) -> Cart[Real, 2])(drop(x))"), t96]), @integration.thm("INTEGRAL_REFLECT_GEN")))), t97), t101), t102), t105)
  thm_store.set("INTEGRAL_REFLECT_R", @tactics.prove(@term_syntax.parse_term("∀ G : (Real) -> Cart[Real, 2], integral(UNIV, (x : Cart[Real, Unit]) => G(-drop(x))) == integral(UNIV, (x : Cart[Real, Unit]) => G(drop(x)))"), t106))
}

///|
/// FOURIER_REFLECT
fn step_12() -> Unit raise {
  let t118 = @simp.rewrite_tac(@list.List([@complexes.thm("CX_NEG")]))
  let t117 = @simp.rewrite_tac(@list.List([]))
  let t116 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t115 = @simp.rewrite_tac(@list.List([thm_store.get("INTEGRAL_REFLECT_R")]))
  let t113 = @simp.rewrite_tac(@list.List([@complexes.thm("CX_NEG")]))
  let t112 = @simp.rewrite_tac(@list.List([]))
  let t114 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.ap_term_tac, @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))), @tactics.gen_tac), t112), t113), @tactics.ap_thm_tac), @tactics.ap_term_tac), @tactics.ap_term_tac), @complexes.simple_complex_arith_tac), @tactics.all_tac])
  let t111 = @tactics.subgoal_then(@term_syntax.parse_term("integral(UNIV, (x : Cart[Real, Unit]) => cexp(-(ii * (Cx((y : Real)) * Cx(drop(x))))) * (f : (Real) -> Cart[Real, 2])(-drop(x))) == integral(UNIV, (x : Cart[Real, Unit]) => ((u : Real) => cexp(ii * (Cx(y) * Cx(u))) * f(u))(-drop(x)))"), (x108 : @kernel.Thm) => @tactics.subst1_tac(x108))
  let t107 = @simp.rewrite_tac(@list.List([thm_store.get("fourier")]))
  let t119 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t107), @tactics.ap_term_tac), t111), t114), t115), @tactics.ap_term_tac), t116), @tactics.gen_tac), t117), @tactics.ap_thm_tac), @tactics.ap_term_tac), @tactics.ap_term_tac), t118), @complexes.simple_complex_arith_tac)
  thm_store.set("FOURIER_REFLECT", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ y : Real, fourier((x : Real) => f(-x), y) == fourier(f, -y)"), t119))
}

///|
/// INTEGRAL_STRETCH_R
fn step_13() -> Unit raise {
  let t148 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @realax.thm("REAL_MUL_LID")]))
  let t147 = @tactics.disch_then(fn(x145 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x145
    @simp.rewrite_tac(@list.List([th]))
  })
  let t142 = @drule.match_mp(@integration.thm("INTEGRAL_UNIQUE"))
  let t144 = @tactics.disch_then(fn(x143 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t142(x143))
  })
  let t138 = @simp.rewrite_tac(@list.List([@vectors.thm("DROP_CMUL")]))
  let t137 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (c : Real) → abs(c) == c"))]))
  let t136 = @simp.rewrite_tac(@list.List([@cart.thm("DIMINDEX_1"), @real.thm("REAL_POW_1")]))
  let t134 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_MUL_ASSOC"), @realax.thm("REAL_MUL_LINV"), @real.thm("REAL_LT_IMP_NZ"), @vectors.thm("VECTOR_MUL_LID")]))
  let t133 = @tactics.exists_tac(@term_syntax.parse_term("op_pct((c : Real), (z : Cart[Real, Unit]))"))
  let t132 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, Unit])"))
  let t135 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_IMAGE"), @sets.thm("IN_UNIV")])), t132), t133), t134), @tactics.all_tac])
  let t131 = @tactics.subgoal_then(@term_syntax.parse_term("IMAGE((x : Cart[Real, Unit]) => op_pct(inv((c : Real)), x), UNIV) == UNIV"), (x128 : @kernel.Thm) => @tactics.subst1_tac(x128))
  let t126 = @simp.asm_rewrite_tac(@list.List([]))
  let t127 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@integration.thm("INTEGRABLE_INTEGRAL")), t126), @tactics.all_tac])
  let t125 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_IMP_NZ"), @vectors.thm("VECTOR_MUL_RZERO"), @vectors.thm("VECTOR_ADD_RID"), @vectors.thm("VECTOR_NEG_0")]))
  let t120 = @term_syntax.parse_term("(vec : (Num) -> Cart[Real, Unit])(0)")
  let t121 = @term_syntax.parse_term("(c : Real)")
  let t122 = @term_syntax.parse_term("(UNIV : (Cart[Real, Unit]) -> Bool)")
  let t123 = @term_syntax.parse_term("integral(UNIV, (x : Cart[Real, Unit]) => (G : (Real) -> Cart[Real, 2])(drop(x)))")
  let t124 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Cart[Real, Unit]) => (G : (Real) -> Cart[Real, 2])(drop(x))"), t123, t122, t121, t120]), @integration.thm("HAS_INTEGRAL_AFFINITY")))
  let t149 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t124), t125), @tactics.ants_tac), t127), t131), t135), t136), t137), t138), t144), t147), t148)
  thm_store.set("INTEGRAL_STRETCH_R", @tactics.prove(@term_syntax.parse_term("∀ G : (Real) -> Cart[Real, 2], ∀ c : Real, real_of_num(0) < c && integrable_on((x : Cart[Real, Unit]) => G(drop(x)), UNIV) → integral(UNIV, (x : Cart[Real, Unit]) => G(c * drop(x))) == op_pct(real_of_num(1) / c, integral(UNIV, (x : Cart[Real, Unit]) => G(drop(x))))"), t149))
}

///|
/// FOURIER_DILATION
fn step_14() -> Unit raise {
  let t167 = @tactics.conv_tac(@complexes.complex_field)
  let t165 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t166 = @tactics.spec_tac(@term_syntax.parse_term("integral(UNIV, (x : Cart[Real, Unit]) => cexp(-(ii * (Cx((y : Real) / (c : Real)) * Cx(drop(x))))) * (f : (Real) -> Cart[Real, 2])(drop(x)))"), t165)
  let t164 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_CMUL")]))
  let t163 = @simp.asm_simp_tac(@list.List([thm_store.get("INTEGRAL_STRETCH_R")]))
  let t160 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_DIV_RMUL"), @real.thm("REAL_LT_IMP_NZ")]))
  let t161 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_MUL"))])), @tactics.ap_term_tac), t160), @tactics.all_tac])
  let t159 = @tactics.subgoal_then(@term_syntax.parse_term("Cx((y : Real) / (c : Real)) * Cx(c) == Cx(y)"), fn(x157 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x157
    @simp.once_rewrite_tac(@list.List([@equal.gsym(th)]))
  })
  let t156 = @simp.rewrite_tac(@list.List([@complexes.thm("CX_MUL")]))
  let t155 = @simp.rewrite_tac(@list.List([]))
  let t162 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.ap_term_tac, @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))), @tactics.gen_tac), t155), @tactics.ap_thm_tac), @tactics.ap_term_tac), @tactics.ap_term_tac), @tactics.ap_term_tac), t156), t159), t161), @complexes.simple_complex_arith_tac), @tactics.all_tac])
  let t154 = @tactics.subgoal_then(@term_syntax.parse_term("integral(UNIV, (x : Cart[Real, Unit]) => cexp(-(ii * (Cx((y : Real)) * Cx(drop(x))))) * (f : (Real) -> Cart[Real, 2])((c : Real) * drop(x))) == integral(UNIV, (x : Cart[Real, Unit]) => ((u : Real) => cexp(-(ii * (Cx(y / c) * Cx(u)))) * f(u))(c * drop(x)))"), (x151 : @kernel.Thm) => @tactics.subst1_tac(x151))
  let t150 = @simp.rewrite_tac(@list.List([thm_store.get("fourier")]))
  let t168 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t150), t154), t162), t163), t164), t166), @tactics.gen_tac), t167)
  thm_store.set("FOURIER_DILATION", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ c : Real, ∀ y : Real, real_of_num(0) < c && integrable_on((x : Cart[Real, Unit]) => cexp(-(ii * (Cx(y / c) * Cx(drop(x))))) * f(drop(x)), UNIV) → fourier((x : Real) => f(c * x), y) == Cx(real_of_num(1) / c) * fourier(f, y / c)"), t168))
}

///|
/// FOURIER_KARG_LIM
fn step_15() -> Unit raise {
  let t178 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t175 = @simp.rewrite_rule(@list.List([@realanalysis.thm("REALLIM_COMPLEX")]))
  let t177 = @tactics.first_x_assum(fn(x176 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t175(x176))
  })
  let t171 = @tactics.match_mp_tac(@canal.thm("LIM_COMPLEX_LMUL"))
  let t170 = @simp.once_rewrite_tac(@list.List([@complexes.complex_ring(@term_syntax.parse_term("ii * (Cx((a : Real)) * Cx((x : Real))) == ii * Cx(x) * Cx(a)"))]))
  let t169 = @tactics.match_mp_tac(@topology.thm("LIM_NEG"))
  let t179 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t169), t170), t171), t177), t178)
  thm_store.set("FOURIER_KARG_LIM", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ yy : (Num) -> Real, ∀ y : Real, op_minus_minus_minus_gt(yy, y, sequentially) → op_minus_minus_gt((k : Num) => -(ii * (Cx(yy(k)) * Cx(x))), -(ii * (Cx(y) * Cx(x))), sequentially)"), t179))
}

///|
/// FOURIER_KVAL_LIM
fn step_16() -> Unit raise {
  let t190 = @simp.asm_simp_tac(@list.List([thm_store.get("FOURIER_KARG_LIM"), @trivia.thm("o_DEF")]))
  let t186 = @term_syntax.parse_term("(k : Num) => -(ii * (Cx((yy : (Num) -> Real)(k)) * Cx((x : Real))))")
  let t189 = @tactics.disch_then(fn(x188 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x187 : @kernel.Thm) => @bool.spec(t186, x187))(x188))
  })
  let t182 = @simp.rewrite_tac(@list.List([@transcendentals.thm("CONTINUOUS_AT_CEXP")]))
  let t180 = @term_syntax.parse_term("-(ii * (Cx((y : Real)) * Cx((x : Real))))")
  let t181 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("cexp"), t180]), @topology.thm("CONTINUOUS_AT_SEQUENTIALLY")))
  let t191 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t181), t182), t189), t190)
  thm_store.set("FOURIER_KVAL_LIM", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ yy : (Num) -> Real, ∀ y : Real, op_minus_minus_minus_gt(yy, y, sequentially) → op_minus_minus_gt((k : Num) => cexp(-(ii * (Cx(yy(k)) * Cx(x)))), cexp(-(ii * (Cx(y) * Cx(x)))), sequentially)"), t191))
}

///|
/// FOURIER_INTEGRAL_CONTINUOUS
fn step_17() -> Unit raise {
  let t219 = @simp.rewrite_tac(@list.List([]))
  let t220 = @tactics.then_tac(@tactics.disch_then(fn(x217 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x217
    @tactics.mp_tac(@bool.conjunct2(th))
  }), t219)
  let t212 = @simp.asm_simp_tac(@list.List([thm_store.get("FOURIER_KVAL_LIM")]))
  let t211 = @tactics.match_mp_tac(@canal.thm("LIM_COMPLEX_LMUL"))
  let t210 = @simp.once_rewrite_tac(@list.List([@complexes.complex_ring(@term_syntax.parse_term("(a : Cart[Real, 2]) * (b : Cart[Real, 2]) == b * a"))]))
  let t209 = @simp.rewrite_tac(@list.List([]))
  let t213 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t209), t210), t211), t212)
  let t208 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_MUL_LID"), @realax.thm("REAL_LE_REFL")]))
  let t206 = @simp.rewrite_tac(@list.List([@transcendentals.thm("NORM_CEXP_II")]))
  let t205 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.thm("CX_NEG"), @complexes.thm("CX_MUL")])), @complexes.simple_complex_arith_tac), @tactics.all_tac])
  let t207 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("-(ii * (Cx((yy : (Num) -> Real)((k : Num))) * Cx(drop((x : Cart[Real, Unit]))))) == ii * Cx(-(yy(k) * drop(x)))"), (x202 : @kernel.Thm) => @tactics.subst1_tac(x202)), t205), t206), @tactics.all_tac])
  let t201 = @tactics.subgoal_then(@term_syntax.parse_term("norm(cexp(-(ii * (Cx((yy : (Num) -> Real)((k : Num))) * Cx(drop((x : Cart[Real, Unit]))))))) == real_of_num(1)"), (x198 : @kernel.Thm) => @tactics.subst1_tac(x198))
  let t197 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_DROP"), @complexes.thm("COMPLEX_NORM_MUL")]))
  let t196 = @simp.rewrite_tac(@list.List([]))
  let t214 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t196), t197), t201), t207), t208)
  let t215 = @simp.asm_rewrite_tac(@list.List([]))
  let t216 = @list.List([@tactics.then_tac(@tactics.gen_tac, @simp.asm_rewrite_tac(@list.List([]))), t215, t214, t213])
  let t221 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t216), t220])
  let t192 = @term_syntax.parse_term("(UNIV : (Cart[Real, Unit]) -> Bool)")
  let t193 = @term_syntax.parse_term("(x : Cart[Real, Unit]) => lift(norm((f : (Real) -> Cart[Real, 2])(drop(x))))")
  let t194 = @term_syntax.parse_term("(x : Cart[Real, Unit]) => cexp(-(ii * (Cx((y : Real)) * Cx(drop(x))))) * (f : (Real) -> Cart[Real, 2])(drop(x))")
  let t195 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(k : Num) => (x : Cart[Real, Unit]) => cexp(-(ii * (Cx((yy : (Num) -> Real)(k)) * Cx(drop(x))))) * (f : (Real) -> Cart[Real, 2])(drop(x))"), t194, t193, t192]), @integration.thm("DOMINATED_CONVERGENCE")))
  let t222 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t195), @tactics.ants_tac), t221)
  thm_store.set("FOURIER_INTEGRAL_CONTINUOUS", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ y : Real, (∀ y' : Real, integrable_on((x : Cart[Real, Unit]) => cexp(-(ii * (Cx(y') * Cx(drop(x))))) * f(drop(x)), UNIV)) && integrable_on((x : Cart[Real, Unit]) => lift(norm(f(drop(x)))), UNIV) → (∀ yy : (Num) -> Real, op_minus_minus_minus_gt(yy, y, sequentially) → op_minus_minus_gt((k : Num) => integral(UNIV, (x : Cart[Real, Unit]) => cexp(-(ii * (Cx(yy(k)) * Cx(drop(x))))) * f(drop(x))), integral(UNIV, (x : Cart[Real, Unit]) => cexp(-(ii * (Cx(y) * Cx(drop(x))))) * f(drop(x))), sequentially))"), t222))
}

///|
/// FOURIER_CONTINUOUS_SEQ
fn step_18() -> Unit raise {
  let t228 = @simp.asm_simp_tac(@list.List([]))
  let t226 = @term_syntax.parse_term("(y : Real)")
  let t227 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Cart[Real, 2])"), t226]), thm_store.get("FOURIER_INTEGRAL_CONTINUOUS")))
  let t225 = @tactics.match_mp_tac(@canal.thm("LIM_COMPLEX_LMUL"))
  let t224 = @simp.rewrite_tac(@list.List([thm_store.get("fourier")]))
  let t223 = @tactics.x_gen_tac(@term_syntax.parse_term("(yy : (Num) -> Real)"))
  let t229 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t223), @tactics.disch_tac), t224), t225), t227), t228)
  thm_store.set("FOURIER_CONTINUOUS_SEQ", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ y : Real, (∀ y' : Real, integrable_on((x : Cart[Real, Unit]) => cexp(-(ii * (Cx(y') * Cx(drop(x))))) * f(drop(x)), UNIV)) && integrable_on((x : Cart[Real, Unit]) => lift(norm(f(drop(x)))), UNIV) → (∀ yy : (Num) -> Real, op_minus_minus_minus_gt(yy, y, sequentially) → op_minus_minus_gt((k : Num) => fourier(f, yy(k)), fourier(f, y), sequentially))"), t229))
}

///|
/// CEXP_IB_VECTOR_DERIV
fn step_19() -> Unit raise {
  let t241 = @tactics.conv_tac(@complexes.complex_field)
  let t240 = @tactics.pop_assum((x237 : @kernel.Thm) => @tactics.mp_tac(x237))
  let t235 = @simp.asm_rewrite_tac(@list.List([]))
  let t236 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_ENTIRE"), @complexes.thm("II_NZ"), @complexes.thm("CX_INJ")])), t235), @tactics.all_tac])
  let t234 = @tactics.subgoal_then(@term_syntax.parse_term("!(ii * Cx((b : Real)) == Cx(real_of_num(0)))"), (x231 : @kernel.Thm) => @tactics.assume_tac(x231))
  let t230 = @tactics.match_mp_tac(@canal.thm("HAS_VECTOR_DERIVATIVE_REAL_COMPLEX"))
  let t242 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t230), t234), t236), @canal.complex_diff_tac), t240), t241)
  thm_store.set("CEXP_IB_VECTOR_DERIV", @tactics.prove(@term_syntax.parse_term("∀ b : Real, ∀ y : Cart[Real, Unit], !(b == real_of_num(0)) → has_vector_derivative((y : Cart[Real, Unit]) => cexp(ii * (Cx(b) * Cx(drop(y)))) / (ii * Cx(b)), cexp(ii * (Cx(b) * Cx(drop(y)))), at(y))"), t242))
}

///|
/// COMPLEX_FRAC_COMBINE
fn step_20() -> Unit raise {
  let t256 = @tactics.conv_tac(@complexes.complex_field)
  let t255 = @tactics.mp_tac(@complexes.thm("II_NZ"))
  let t253 = @tactics.conv_tac(@complexes.complex_field)
  let t254 = @list.List([@tactics.then_tac(@tactics.mp_tac(@complexes.thm("II_NZ")), t253), @tactics.all_tac])
  let t252 = @tactics.subgoal_then(@term_syntax.parse_term("ii * (Cx(real_of_num(2)) * ((Q : Cart[Real, 2]) * inv(ii))) == Cx(real_of_num(2)) * Q"), (x249 : @kernel.Thm) => @tactics.subst1_tac(x249))
  let t248 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_INV_MUL"), @complexes.thm("COMPLEX_MUL_ASSOC")]))
  let t247 = @tactics.subgoal_then(@term_syntax.parse_term("(P : Cart[Real, 2]) + ii * (Q : Cart[Real, 2]) - (P + ii * -Q) == ii * (Cx(real_of_num(2)) * Q)"), (x244 : @kernel.Thm) => @tactics.subst1_tac(x244))
  let t243 = @simp.rewrite_tac(@list.List([@complexes.thm("complex_div"), @equal.gsym(@complexes.thm("COMPLEX_SUB_RDISTRIB"))]))
  let t257 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t243), t247), @list.List([@complexes.simple_complex_arith_tac, @tactics.all_tac])), t248), t252), t254), @tactics.ap_thm_tac), @tactics.ap_term_tac), t255), t256)
  thm_store.set("COMPLEX_FRAC_COMBINE", @tactics.prove(@term_syntax.parse_term("∀ P : Cart[Real, 2], ∀ Q : Cart[Real, 2], ∀ w : Cart[Real, 2], !(w == Cx(real_of_num(0))) → (P + ii * Q) / (ii * w) - (P + ii * -Q) / (ii * w) == Cx(real_of_num(2)) * (Q / w)"), t257))
}

///|
/// CEXP_ENDPOINT_ID
fn step_21() -> Unit raise {
  let t277 = @simp.rewrite_tac(@list.List([@realax.thm("real_div")]))
  let t275 = @equal.gsym(@complexes.thm("CX_MUL"))
  let t276 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_DIV")), t275]))
  let t274 = @tactics.disch_then((x271 : @kernel.Thm) => @tactics.subst1_tac(x271))
  let t270 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_NEG"))]))
  let t268 = @simp.asm_rewrite_tac(@list.List([]))
  let t269 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.thm("CX_INJ")])), t268), @tactics.all_tac])
  let t265 = @term_syntax.parse_term("Cx((b : Real))")
  let t266 = @term_syntax.parse_term("Cx(sin((a : Real) * (b : Real)))")
  let t267 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("Cx(cos((a : Real) * (b : Real)))"), t266, t265]), thm_store.get("COMPLEX_FRAC_COMBINE")))
  let t264 = @simp.rewrite_tac(@list.List([@transcendentals.thm("SIN_NEG"), @transcendentals.thm("COS_NEG")]))
  let t262 = @equal.gsym(@transcendentals.thm("CX_COS"))
  let t263 = @simp.rewrite_tac(@list.List([@transcendentals.thm("CEXP_EULER"), @equal.gsym(@transcendentals.thm("CX_SIN")), t262]))
  let t261 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.thm("CX_NEG"), @complexes.thm("CX_MUL")])), @tactics.conj_tac), @complexes.simple_complex_arith_tac), @tactics.all_tac])
  let t260 = @tactics.subgoal_then(@term_syntax.parse_term("ii * (Cx((b : Real)) * Cx((a : Real))) == ii * Cx(a * b) && ii * (Cx(b) * Cx(-a)) == ii * Cx(-(a * b))"), fn(x258 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x258
    @simp.rewrite_tac(@list.List([th]))
  })
  let t278 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t260), t261), t263), t264), t267), @tactics.ants_tac), t269), t270), t274), t276), @tactics.ap_term_tac), t277), @calc_rat.real_arith_tac)
  thm_store.set("CEXP_ENDPOINT_ID", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, !(b == real_of_num(0)) → cexp(ii * (Cx(b) * Cx(a))) / (ii * Cx(b)) - cexp(ii * (Cx(b) * Cx(-a))) / (ii * Cx(b)) == Cx(real_of_num(2) * (sin(a * b) / b))"), t278))
}

///|
/// CEXP_INTERVAL_INTEGRAL
fn step_22() -> Unit raise {
  let t289 = @simp.asm_simp_tac(@list.List([thm_store.get("CEXP_ENDPOINT_ID")]))
  let t288 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_DROP"), @vectors.thm("DROP_NEG")]))
  let t286 = @simp.asm_simp_tac(@list.List([thm_store.get("CEXP_IB_VECTOR_DERIV")]))
  let t285 = @tactics.match_mp_tac(@derivatives.thm("HAS_VECTOR_DERIVATIVE_AT_WITHIN"))
  let t287 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@calc_rat.asm_real_arith_tac, @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t285), t286)])), @tactics.all_tac])
  let t284 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_DROP"), @vectors.thm("DROP_NEG")]))
  let t280 = @term_syntax.parse_term("lift((a : Real))")
  let t281 = @term_syntax.parse_term("lift(-(a : Real))")
  let t282 = @term_syntax.parse_term("(y : Cart[Real, Unit]) => cexp(ii * (Cx((b : Real)) * Cx(drop(y))))")
  let t283 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(y : Cart[Real, Unit]) => cexp(ii * (Cx((b : Real)) * Cx(drop(y)))) / (ii * Cx(b))"), t282, t281, t280]), @integration.thm("FUNDAMENTAL_THEOREM_OF_CALCULUS")))
  let t279 = @tactics.match_mp_tac(@integration.thm("INTEGRAL_UNIQUE"))
  let t290 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t279), t283), t284), @tactics.ants_tac), t287), t288), t289)
  thm_store.set("CEXP_INTERVAL_INTEGRAL", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, real_of_num(0) <= a && !(b == real_of_num(0)) → integral(interval([(lift(-a), lift(a))]), (y : Cart[Real, Unit]) => cexp(ii * (Cx(b) * Cx(drop(y))))) == Cx(real_of_num(2) * (sin(a * b) / b))"), t290))
}

///|
/// sinc
fn step_23() -> Unit raise {
  thm_store.set("sinc", @pair.new_definition(@term_syntax.parse_term("(sinc : (Real) -> Real)((x : Real)) == (if x == real_of_num(0) { real_of_num(1) } else { sin(x) / x })")))
}

///|
/// SINC_CONTINUOUS
fn step_24() -> Unit raise {
  let t311 = @simp.asm_rewrite_tac(@list.List([]))
  let t310 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_AT_SIN"), @realanalysis.thm("REAL_CONTINUOUS_AT_ID")]))
  let t312 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_DIV_ATREAL")), t310), t311)
  let t309 = @simp.asm_rewrite_tac(@list.List([]))
  let t308 = @simp.rewrite_tac(@list.List([thm_store.get("sinc")]))
  let t313 = @list.List([@calc_rat.asm_real_arith_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x' : Real)")), @tactics.disch_tac), t308), @class.cond_cases_tac), t309), @calc_rat.asm_real_arith_tac), t312])
  let t307 = @tactics.repeat_tac(@tactics.conj_tac)
  let t306 = @tactics.exists_tac(@term_syntax.parse_term("abs((x : Real))"))
  let t305 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real) => sin(x) / x"))
  let t314 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_TRANSFORM_ATREAL")), t305), t306), t307), t313)
  let t303 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_SIN_OVER_X")]))
  let t302 = @simp.asm_rewrite_tac(@list.List([]))
  let t301 = @simp.rewrite_tac(@list.List([thm_store.get("sinc")]))
  let t300 = @tactics.repeat_tac(@tactics.strip_tac)
  let t299 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LT_01")]))
  let t298 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t304 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realanalysis.thm("EVENTUALLY_ATREAL")])), t298), t299), t300), t301), @class.cond_cases_tac), t302), @calc_rat.asm_real_arith_tac), t303])
  let t297 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real) => sin(x) / x"))
  let t296 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_TRANSFORM_EVENTUALLY"))
  let t295 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("sinc")])), @tactics.all_tac])
  let t294 = @tactics.subgoal_then(@term_syntax.parse_term("sinc(real_of_num(0)) == real_of_num(1)"), (x291 : @kernel.Thm) => @tactics.subst1_tac(x291))
  let t315 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ATREAL")])), t294), t295), t296), t297), @tactics.conj_tac), t304), t314])
  let t316 = @tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) == real_of_num(0)"))), t315)
  thm_store.set("SINC_CONTINUOUS", @tactics.prove(@term_syntax.parse_term("∀ x : Real, real_continuous(sinc, atreal(x))"), t316))
}

///|
/// SINC_CONTINUOUS_ON
fn step_25() -> Unit raise {
  let t319 = @simp.rewrite_tac(@list.List([thm_store.get("SINC_CONTINUOUS")]))
  let t318 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ATREAL_WITHINREAL"))
  let t317 = @tactics.repeat_tac(@tactics.strip_tac)
  let t320 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_EQ_CONTINUOUS_WITHIN")]))), t317), t318), t319)
  thm_store.set("SINC_CONTINUOUS_ON", @tactics.prove(@term_syntax.parse_term("∀ s : (Real) -> Bool, real_continuous_on(sinc, s)"), t320))
}

///|
/// SINC_INTEGRABLE
fn step_26() -> Unit raise {
  let t322 = @simp.rewrite_tac(@list.List([thm_store.get("SINC_CONTINUOUS_ON")]))
  let t321 = @tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRABLE_CONTINUOUS"))
  let t323 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t321), t322)
  thm_store.set("SINC_INTEGRABLE", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, real_integrable_on(sinc, real_interval([(a, b)]))"), t323))
}

///|
/// SINC_STRETCH_INTEGRABLE
fn step_27() -> Unit raise {
  let t336 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_AT_ID")]))
  let t335 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_LMUL"))
  let t334 = @simp.rewrite_tac(@list.List([thm_store.get("SINC_CONTINUOUS")]))
  let t333 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ATREAL_COMPOSE"))
  let t332 = @list.List([@simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")])), @tactics.all_tac])
  let t331 = @tactics.subgoal_then(@term_syntax.parse_term("((t : Real) => sinc((c : Real) * t)) == o(sinc, (t : Real) => c * t)"), (x328 : @kernel.Thm) => @tactics.subst1_tac(x328))
  let t327 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ATREAL_WITHINREAL"))
  let t326 = @tactics.repeat_tac(@tactics.strip_tac)
  let t325 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_EQ_CONTINUOUS_WITHIN")]))
  let t324 = @tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRABLE_CONTINUOUS"))
  let t337 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t324), t325), t326), t327), t331), t332), t333), t334), t335), t336)
  thm_store.set("SINC_STRETCH_INTEGRABLE", @tactics.prove(@term_syntax.parse_term("∀ c : Real, ∀ a : Real, ∀ b : Real, real_integrable_on((t : Real) => sinc(c * t), real_interval([(a, b)]))"), t337))
}

///|
/// SIN_STRETCH_OVER_X_INTEGRABLE
fn step_28() -> Unit raise {
  let t355 = @simp.rewrite_tac(@list.List([thm_store.get("SINC_STRETCH_INTEGRABLE")]))
  let t356 = @tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRABLE_LMUL")), t355)
  let t354 = @tactics.match_mp_tac(@calc_rat.real_field(@term_syntax.parse_term("!((c : Real) == real_of_num(0)) && !((x : Real) == real_of_num(0)) → sin(c * x) / x == c * (sin(c * x) / (c * x))")))
  let t353 = @tactics.repeat_tac(@tactics.strip_tac)
  let t352 = @tactics.try_tac(@calc_rat.asm_real_arith_tac)
  let t351 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_ENTIRE")]))
  let t350 = @tactics.repeat_tac(@tactics.pop_assum((x347 : @kernel.Thm) => @tactics.mp_tac(x347)))
  let t346 = @simp.rewrite_tac(@list.List([thm_store.get("sinc")]))
  let t345 = @tactics.repeat_tac(@tactics.strip_tac)
  let t357 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN_DIFF"), @sets.thm("IN_SING")])), t345), t346), @class.cond_cases_tac), t350), t351), t352), t353), t354), @calc_rat.asm_real_arith_tac), t356])
  let t344 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_NEGLIGIBLE_SING")]))
  let t342 = @term_syntax.parse_term("{real_of_num(0)}")
  let t343 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("(t : Real) => (c : Real) * sinc(c * t)"), t342]))
  let t338 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_IMP")]))(@realanalysis.thm("REAL_INTEGRABLE_SPIKE")))
  let t358 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t338), t343), t344), @tactics.conj_tac), t357)
  thm_store.set("SIN_STRETCH_OVER_X_INTEGRABLE", @tactics.prove(@term_syntax.parse_term("∀ c : Real, ∀ a : Real, ∀ b : Real, real_of_num(0) < c → real_integrable_on((t : Real) => sin(c * t) / t, real_interval([(a, b)]))"), t358))
}

///|
/// SIN_MVT
fn step_29() -> Unit raise {
  let t377 = @simp.asm_rewrite_tac(@list.List([]))
  let t376 = @tactics.exists_tac(@term_syntax.parse_term("(c : Real)"))
  let t378 = @tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(c : Real)"))(@tactics.strip_assume_tac)), t376), t377)
  let t371 = @simp.rewrite_rule(@list.List([@misc.thm("IN_REAL_INTERVAL")]))
  let t373 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x372 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t371(x372))
  }))
  let t367 = @tactics.match_mp_tac(@real.thm("REAL_LE_INV2"))
  let t366 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_LE_NEG2")]))
  let t374 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t366), t367), t373), @calc_rat.asm_real_arith_tac)
  let t365 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_SIN")]))
  let t375 = @list.List([@calc_rat.asm_real_arith_tac, @tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRABLE_CONTINUOUS")), t365), t374])
  let t364 = @tactics.repeat_tac(@tactics.conj_tac)
  let t379 = @list.List([@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.thm("REAL_INTERVAL_NE_EMPTY")])), t364), t375), t378])
  let t363 = @simp.rewrite_tac(@list.List([]))
  let t359 = @term_syntax.parse_term("(b : Real)")
  let t360 = @term_syntax.parse_term("(a : Real)")
  let t361 = @term_syntax.parse_term("(x : Real) => -inv(x)")
  let t362 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("sin"), t361, t360, t359]), @realanalysis.thm("REAL_SECOND_MEAN_VALUE_THEOREM")))
  let t380 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t362), t363), @tactics.ants_tac), t379)
  thm_store.set("SIN_MVT", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, real_of_num(0) < a && a <= b → (∃ c : Real, IN(c, real_interval([(a, b)])) && real_integral(real_interval([(a, b)]), (x : Real) => -inv(x) * sin(x)) == -inv(a) * real_integral(real_interval([(a, c)]), sin) + -inv(b) * real_integral(real_interval([(c, b)]), sin))"), t380))
}

///|
/// REAL_INTEGRAL_SIN
fn step_30() -> Unit raise {
  let t388 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("-cos((c : Real)) - -cos((a : Real)) == cos(a) - cos(c)"))]))
  let t387 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_DERIVATIVE_ATREAL_WITHIN"))
  let t386 = @tactics.repeat_tac(@tactics.strip_tac)
  let t389 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t386), t387), @realanalysis.real_diff_tac), @calc_rat.real_arith_tac), t388])
  let t382 = @term_syntax.parse_term("(c : Real)")
  let t383 = @term_syntax.parse_term("(a : Real)")
  let t384 = @term_syntax.parse_term("sin")
  let t385 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Real) => -cos(x)"), t384, t383, t382]), @realanalysis.thm("REAL_FUNDAMENTAL_THEOREM_OF_CALCULUS")))
  let t381 = @tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRAL_UNIQUE"))
  let t390 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t381), t385), @tactics.ants_tac), t389)
  thm_store.set("REAL_INTEGRAL_SIN", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ c : Real, a <= c → real_integral(real_interval([(a, c)]), sin) == cos(a) - cos(c)"), t390))
}

///|
/// SIN_OVER_X_INTEGRABLE
fn step_31() -> Unit raise {
  let t400 = @simp.rewrite_rule(@list.List([@misc.thm("IN_REAL_INTERVAL")]))
  let t402 = @tactics.first_x_assum(fn(x401 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t400(x401))
  })
  let t396 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_AT_SIN"), @realanalysis.thm("REAL_CONTINUOUS_AT_ID")]))
  let t395 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_DIV_ATREAL"))
  let t394 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ATREAL_WITHINREAL"))
  let t393 = @tactics.repeat_tac(@tactics.strip_tac)
  let t392 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_EQ_CONTINUOUS_WITHIN")]))
  let t391 = @tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRABLE_CONTINUOUS"))
  let t403 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t391), t392), t393), t394), t395), t396), t402), @calc_rat.asm_real_arith_tac)
  thm_store.set("SIN_OVER_X_INTEGRABLE", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, real_of_num(0) < a → real_integrable_on((x : Real) => sin(x) / x, real_interval([(a, b)]))"), t403))
}

///|
/// NEG_INV_SIN_INTEGRAL
fn step_32() -> Unit raise {
  let t412 = @simp.asm_rewrite_tac(@list.List([]))
  let t411 = @tactics.match_mp_tac(thm_store.get("SIN_OVER_X_INTEGRABLE"))
  let t410 = @tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRAL_NEG"))
  let t408 = @simp.rewrite_tac(@list.List([@realax.thm("real_div")]))
  let t409 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @tactics.gen_tac), t408), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t407 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Real) => -inv(x) * sin(x)) == ((x : Real) => -(sin(x) / x))"), (x404 : @kernel.Thm) => @tactics.subst1_tac(x404))
  let t413 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t407), t409), t410), t411), t412)
  thm_store.set("NEG_INV_SIN_INTEGRAL", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, real_of_num(0) < a → real_integral(real_interval([(a, b)]), (x : Real) => -inv(x) * sin(x)) == -real_integral(real_interval([(a, b)]), (x : Real) => sin(x) / x)"), t413))
}

///|
/// ABS_MUL_BOUND
fn step_33() -> Unit raise {
  let t421 = @tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("abs((i : Real)) == i"), (x418 : @kernel.Thm) => @tactics.subst1_tac(x418)), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), @calc_rat.real_arith_tac)
  let t417 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_ABS_POS")]))
  let t422 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_LMUL")), t417), t421])
  let t416 = @tactics.exists_tac(@term_syntax.parse_term("abs((i : Real)) * real_of_num(2)"))
  let t415 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t414 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_MUL")]))
  let t423 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t414), t415), t416), @tactics.conj_tac), t422)
  thm_store.set("ABS_MUL_BOUND", @tactics.prove(@term_syntax.parse_term("∀ i : Real, ∀ d : Real, real_of_num(0) < i && abs(d) <= real_of_num(2) → abs(i * d) <= real_of_num(2) * i"), t423))
}

///|
/// SIN_OVER_X_BOUND
fn step_34() -> Unit raise {
  let t458 = @tactics.match_mp_tac(thm_store.get("ABS_MUL_BOUND"))
  let t457 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("abs((u : Real)) <= real_of_num(2) * inv((a : Real)) && abs((v : Real)) <= real_of_num(2) * inv((b : Real)) → abs(u + v) <= real_of_num(2) * inv(a) + real_of_num(2) * inv(b)")))
  let t456 = @tactics.repeat_tac(@tactics.strip_tac)
  let t455 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(c : Real)"), @transcendentals.thm("COS_BOUNDS")))
  let t454 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(b : Real)"), @transcendentals.thm("COS_BOUNDS")))
  let t453 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(a : Real)"), @transcendentals.thm("COS_BOUNDS")))
  let t452 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @tactics.match_mp_tac(@real.thm("REAL_LT_INV"))), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t451 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < inv((a : Real)) && real_of_num(0) < inv((b : Real))"), @tactics.strip_assume_tac)
  let t450 = @list.List([@tactics.then_tac(@tactics.repeat_tac(@tactics.first_x_assum(fn(x448 : @kernel.Thm) -> @tactics.Tactic {
    let th = x448
    if @basics.is_eq(@kernel.concl(th)) {
      @tactics.mp_tac(th)
    } else {
      @tactics.all_tac
    }
  })), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t447 = @tactics.subgoal_then(@term_syntax.parse_term("real_integral(real_interval([((a : Real), (b : Real))]), (x : Real) => sin(x) / x) == inv(a) * (cos(a) - cos((c : Real))) + inv(b) * (cos(c) - cos(b))"), (x444 : @kernel.Thm) => @tactics.subst1_tac(x444))
  let t443 = @tactics.disch_then((x440 : @kernel.Thm) => @tactics.subst_all_tac(x440))
  let t438 = @term_syntax.parse_term("(b : Real)")
  let t439 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(c : Real)"), t438]), thm_store.get("REAL_INTEGRAL_SIN")))
  let t437 = @tactics.disch_then((x434 : @kernel.Thm) => @tactics.subst_all_tac(x434))
  let t432 = @term_syntax.parse_term("(c : Real)")
  let t433 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(a : Real)"), t432]), thm_store.get("REAL_INTEGRAL_SIN")))
  let t431 = @simp.asm_rewrite_tac(@list.List([]))
  let t429 = @term_syntax.parse_term("(b : Real)")
  let t430 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(a : Real)"), t429]), thm_store.get("NEG_INV_SIN_INTEGRAL")))
  let t428 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@misc.thm("IN_REAL_INTERVAL")])))
  let t427 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(c : Real)"))(@tactics.strip_assume_tac))
  let t426 = @simp.asm_rewrite_tac(@list.List([]))
  let t424 = @term_syntax.parse_term("(b : Real)")
  let t425 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(a : Real)"), t424]), thm_store.get("SIN_MVT")))
  let t459 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t425), t426), t427), t428), t430), t431), @tactics.disch_tac), t433), @tactics.ants_tac), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t437), t439), @tactics.ants_tac), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t443), t447), t450), t451), t452), t453), t454), t455), t456), t457), @tactics.conj_tac), t458), @calc_rat.asm_real_arith_tac)
  thm_store.set("SIN_OVER_X_BOUND", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, real_of_num(0) < a && a <= b → abs(real_integral(real_interval([(a, b)]), (x : Real) => sin(x) / x)) <= real_of_num(2) * inv(a) + real_of_num(2) * inv(b)"), t459))
}

///|
/// SIN_OVER_X_INTEGRABLE_UNIV
fn step_35() -> Unit raise {
  let t468 = @simp.asm_rewrite_tac(@list.List([]))
  let t467 = @tactics.repeat_tac(@tactics.strip_tac)
  let t466 = @simp.rewrite_tac(@list.List([@sets.thm("IN_DIFF"), @sets.thm("IN_SING"), thm_store.get("sinc")]))
  let t465 = @tactics.disch_then(@tactics.match_mp_tac)
  let t464 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_NEGLIGIBLE_SING"), thm_store.get("SINC_INTEGRABLE")]))
  let t460 = @term_syntax.parse_term("real_interval([((a : Real), (b : Real))])")
  let t461 = @term_syntax.parse_term("{real_of_num(0)}")
  let t462 = @term_syntax.parse_term("(x : Real) => sin(x) / x")
  let t463 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("sinc"), t462, t461, t460]), @realanalysis.thm("REAL_INTEGRABLE_SPIKE")))
  let t469 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t463), t464), t465), t466), t467), t468)
  thm_store.set("SIN_OVER_X_INTEGRABLE_UNIV", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, real_integrable_on((x : Real) => sin(x) / x, real_interval([(a, b)]))"), t469))
}

///|
/// SIN_OVER_X_STRETCH_IMAGE
fn step_36() -> Unit raise {
  let t483 = @calc_rat.real_field(@term_syntax.parse_term("!((c : Real) == real_of_num(0)) → inv(c) * -(c * (p : Real)) == -p"))
  let t484 = @simp.asm_simp_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("!((c : Real) == real_of_num(0)) → inv(c) * (c * (p : Real)) == p")), t483]))
  let t482 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_INV")), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t481 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= inv((c : Real))"), fn(x479 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x479
    @simp.rewrite_tac(@list.List([th]))
  })
  let t476 = @simp.rewrite_rule(@list.List([@misc.thm("REAL_INTERVAL_EQ_EMPTY")]))
  let t478 = @list.List([@tactics.then_tac(@tactics.first_x_assum(fn(x477 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t476(x477))
  }), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t472 = @simp.rewrite_tac(@list.List([@realanalysis.thm("IMAGE_STRETCH_REAL_INTERVAL")]))
  let t471 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@calc_rat.asm_real_arith_tac, @tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), @calc_rat.asm_real_arith_tac)])), @tactics.all_tac])
  let t470 = @tactics.subgoal_then(@term_syntax.parse_term("!((c : Real) == real_of_num(0)) && real_of_num(0) <= c * (p : Real)"), @tactics.strip_assume_tac)
  let t485 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t470), t471), t472), @class.cond_cases_tac), t478), t481), t482), t484)
  thm_store.set("SIN_OVER_X_STRETCH_IMAGE", @tactics.prove(@term_syntax.parse_term("∀ c : Real, ∀ p : Real, real_of_num(0) < c && real_of_num(0) <= p → IMAGE((x : Real) => inv(c) * x, real_interval([(-(c * p), c * p)])) == real_interval([(-p, p)])"), t485))
}

///|
/// SIN_OVER_X_SUBST
fn step_37() -> Unit raise {
  let t524 = @simp.asm_rewrite_tac(@list.List([]))
  let t523 = @tactics.match_mp_tac(@calc_rat.real_field(@term_syntax.parse_term("!((c : Real) == real_of_num(0)) && !((x : Real) == real_of_num(0)) → sin(c * x) / x == c * (sin(c * x) / (c * x))")))
  let t522 = @tactics.repeat_tac(@tactics.strip_tac)
  let t521 = @simp.rewrite_tac(@list.List([@sets.thm("IN_DIFF"), @sets.thm("IN_SING")]))
  let t520 = @simp.asm_rewrite_tac(@list.List([@realanalysis.thm("REAL_NEGLIGIBLE_SING")]))
  let t518 = @term_syntax.parse_term("{real_of_num(0)}")
  let t519 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("(x : Real) => (c : Real) * (sin(c * x) / (c * x))"), t518]))
  let t514 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_SPIKE"))
  let t512 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_MUL_ASSOC"), @real.thm("REAL_MUL_RINV"), @real.thm("REAL_LT_IMP_NZ"), @realax.thm("REAL_MUL_LID")]))
  let t511 = @list.List([@tactics.then_tac(@tactics.ap_term_tac, @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t513 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("inv(abs((c : Real))) == inv(c)"), (x508 : @kernel.Thm) => @tactics.subst1_tac(x508)), t511), t512), @tactics.all_tac])
  let t507 = @tactics.subgoal_then(@term_syntax.parse_term("(c : Real) * (inv(abs(c)) * real_integral(real_interval([(-(c * (p : Real)), c * p)]), (x : Real) => sin(x) / x)) == real_integral(real_interval([(-(c * p), c * p)]), (x : Real) => sin(x) / x)"), (x504 : @kernel.Thm) => @tactics.subst1_tac(x504))
  let t503 = @simp.rewrite_tac(@list.List([]))
  let t500 = @drule.match_mp(@realanalysis.thm("HAS_REAL_INTEGRAL_LMUL"))
  let t497 = @term_syntax.parse_term("(c : Real)")
  let t502 = @tactics.disch_then(fn(x501 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x499 : @kernel.Thm) -> @tactics.Tactic raise {
      (@tactics.mp_tac)(((x498 : @kernel.Thm) => @bool.spec(t497, x498))(x499))
    })(t500(x501))
  })
  let t493 = @simp.asm_simp_tac(@list.List([@realanalysis.thm("REAL_INTEGRABLE_INTEGRAL"), @real.thm("REAL_LT_IMP_NZ"), thm_store.get("SIN_OVER_X_INTEGRABLE_UNIV"), thm_store.get("SIN_OVER_X_STRETCH_IMAGE")]))
  let t488 = @term_syntax.parse_term("(c : Real)")
  let t489 = @term_syntax.parse_term("(c : Real) * (p : Real)")
  let t490 = @term_syntax.parse_term("-((c : Real) * (p : Real))")
  let t491 = @term_syntax.parse_term("real_integral(real_interval([(-((c : Real) * (p : Real)), c * p)]), (x : Real) => sin(x) / x)")
  let t492 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Real) => sin(x) / x"), t491, t490, t489, t488]), @realanalysis.thm("HAS_REAL_INTEGRAL_STRETCH")))
  let t487 = @tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRAL_UNIQUE"))
  let t486 = @tactics.conv_tac(@equal.sym_conv)
  let t525 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t486), t487), t492), t493), t502), t503), t507), t513), @tactics.disch_tac), t514), t519), t520), t521), t522), t523), t524), @calc_rat.asm_real_arith_tac)
  thm_store.set("SIN_OVER_X_SUBST", @tactics.prove(@term_syntax.parse_term("∀ c : Real, ∀ p : Real, real_of_num(0) < c && real_of_num(0) <= p → real_integral(real_interval([(-(c * p), c * p)]), (x : Real) => sin(x) / x) == real_integral(real_interval([(-p, p)]), (t : Real) => sin(c * t) / t)"), t525))
}

///|
/// ABS_SIN_EQ
fn step_38() -> Unit raise {
  let t532 = @tactics.match_mp_tac(@transcendentals.thm("SIN_POS_PI_LE"))
  let t531 = @simp.rewrite_tac(@list.List([@equal.gsym(@transcendentals.thm("SIN_NEG"))]))
  let t530 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= -sin((u : Real)) → sin(u) <= real_of_num(0)")))
  let t529 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(s : Real) <= real_of_num(0) → abs(s) == -s")))
  let t533 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("!(real_of_num(0) <= (u : Real)) → abs(u) == -u")), @transcendentals.thm("SIN_NEG")])), t529), t530), t531), t532), @calc_rat.asm_real_arith_tac)
  let t528 = @tactics.match_mp_tac(@transcendentals.thm("SIN_POS_PI_LE"))
  let t527 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_REFL")]))
  let t534 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (u : Real) → abs(u) == u"))])), t527), t528), @calc_rat.asm_real_arith_tac), t533])
  let t526 = @class.asm_cases_tac(@term_syntax.parse_term("real_of_num(0) <= (u : Real)"))
  let t535 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t526), t534)
  thm_store.set("ABS_SIN_EQ", @tactics.prove(@term_syntax.parse_term("∀ u : Real, abs(u) <= pi → abs(sin(u)) == sin(abs(u))"), t535))
}

///|
/// SIN_HALF_LOWER_BOUND
fn step_39() -> Unit raise {
  let t544 = @tactics.mp_tac(@transcendentals.thm("PI_APPROX_32"))
  let t543 = @tactics.match_mp_tac(@transcendentals.thm("SIN_MONO_LE"))
  let t542 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_DIV"), @calc_int.thm("REAL_ABS_NUM")]))
  let t540 = @tactics.mp_tac(@transcendentals.thm("PI_APPROX_32"))
  let t541 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("ABS_SIN_EQ")), t540), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t539 = @tactics.subgoal_then(@term_syntax.parse_term("abs(sin((t : Real) / real_of_num(2))) == sin(abs(t / real_of_num(2)))"), (x536 : @kernel.Thm) => @tactics.subst1_tac(x536))
  let t545 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.strip_tac), t539), t541), t542), t543), t544), @calc_rat.asm_real_arith_tac)
  thm_store.set("SIN_HALF_LOWER_BOUND", @tactics.prove(@term_syntax.parse_term("∀ t : Real, real_of_num(1) <= abs(t) && abs(t) <= pi → sin(real_of_num(1) / real_of_num(2)) <= abs(sin(t / real_of_num(2)))"), t545))
}

///|
/// DIRICHLET_PHI_MEASURABLE
fn step_40() -> Unit raise {
  let t571 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN")]))
  let t570 = @tactics.exists_tac(@term_syntax.parse_term("(n : Real)"))
  let t569 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(n : Real)"))(@tactics.strip_assume_tac))
  let t568 = @simp.asm_rewrite_tac(@list.List([]))
  let t567 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real) / real_of_num(2)"), @transcendentals.thm("SIN_EQ_0")))
  let t565 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t566 = @list.List([@tactics.all_tac, @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_ENTIRE")])), t565)])
  let t564 = @class.asm_cases_tac(@term_syntax.parse_term("sin((x : Real) / real_of_num(2)) == real_of_num(0)"))
  let t563 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t562 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_IMAGE")]))
  let t560 = @simp.rewrite_tac(@list.List([@misc.thm("COUNTABLE_INTEGER")]))
  let t561 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@card.thm("COUNTABLE_IMAGE")), t560), @tactics.all_tac])
  let t559 = @tactics.exists_tac(@term_syntax.parse_term("IMAGE((n : Real) => real_of_num(2) * (n * pi), integer)"))
  let t558 = @tactics.match_mp_tac(@card.thm("COUNTABLE_SUBSET"))
  let t572 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_NEGLIGIBLE_COUNTABLE")), t558), t559), @tactics.conj_tac), t561), t562), t563), t564), t566), @tactics.disch_tac), t567), t568), t569), t570), t571), @calc_rat.asm_real_arith_tac)
  let t557 = @tactics.match_mp_tac(@realanalysis.thm("REAL_DIFFERENTIABLE_IMP_CONTINUOUS_ATREAL"))
  let t556 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ATREAL_WITHINREAL"))
  let t555 = @tactics.repeat_tac(@tactics.strip_tac)
  let t554 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_EQ_CONTINUOUS_WITHIN")]))
  let t573 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("CONTINUOUS_IMP_REAL_MEASURABLE_ON")), t554), t555), t556), t557), @realanalysis.real_differentiable_tac), t572])
  let t553 = @simp.simp_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_IMP_REAL_MEASURABLE_ON_CLOSED_SUBSET"), @metric.thm("REAL_CLOSED_REAL_INTERVAL"), @realanalysis.thm("REAL_CONTINUOUS_ON_CONST"), @realanalysis.thm("REAL_CONTINUOUS_ON_ID"), @sets.thm("SING_GSPEC"), @realanalysis.thm("REAL_NEGLIGIBLE_SING"), @metric.thm("REAL_CLOSED_UNIV")]))
  let t552 = @tactics.match_mp_tac(@realanalysis.thm("REAL_MEASURABLE_ON_DIV"))
  let t551 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("inv((x : Real)) == real_of_num(1) / x"))]))
  let t550 = @simp.rewrite_tac(@list.List([]))
  let t549 = @simp.gen_rewrite_tac(fn(x546 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s547 = @equal.land_conv(x546)
    fn(x548 : @kernel.Term) -> @kernel.Thm raise {
      s547(x548)
    }
  }, @list.List([@equal.gsym(@class.thm("ETA_AX"))]))
  let t574 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_MEASURABLE_ON_SUB")), @tactics.conj_tac), t549), t550), t551), t552), t553), @tactics.conj_tac), t573)
  thm_store.set("DIRICHLET_PHI_MEASURABLE", @tactics.prove(@term_syntax.parse_term("real_measurable_on((t : Real) => inv(t) - inv(real_of_num(2) * sin(t / real_of_num(2))), real_interval([(-pi, pi)]))"), t574))
}

///|
/// DIRICHLET_PHI_BOUND
fn step_41() -> Unit raise {
  let t625 = @tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_INV2")), @calc_rat.asm_real_arith_tac)
  let t623 = @tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_LMUL")), @calc_rat.asm_real_arith_tac)
  let t624 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LT_MUL")), @calc_rat.asm_real_arith_tac), t623])
  let t626 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_INV2")), @tactics.conj_tac), t624), t625])
  let t622 = @tactics.exists_tac(@term_syntax.parse_term("inv(real_of_num(2) * sin(real_of_num(1) / real_of_num(2)))"))
  let t621 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t627 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_INV"), @real.thm("REAL_ABS_MUL"), @calc_int.thm("REAL_ABS_NUM")])), t621), t622), @tactics.conj_tac), t626), @tactics.all_tac])
  let t620 = @tactics.subgoal_then(@term_syntax.parse_term("abs(inv(real_of_num(2) * sin((t : Real) / real_of_num(2)))) <= inv(sin(real_of_num(1) / real_of_num(2)))"), (x617 : @kernel.Thm) => @tactics.assume_tac(x617))
  let t615 = @tactics.match_mp_tac(@real.thm("REAL_INV_LE_1"))
  let t616 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_INV")])), t615), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t614 = @tactics.subgoal_then(@term_syntax.parse_term("abs(inv((t : Real))) <= real_of_num(1)"), (x611 : @kernel.Thm) => @tactics.assume_tac(x611))
  let t609 = @tactics.mp_tac(@transcendentals.thm("PI_APPROX_32"))
  let t610 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@transcendentals.thm("SIN_POS_PI")), t609), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t608 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < sin(real_of_num(1) / real_of_num(2))"), (x605 : @kernel.Thm) => @tactics.assume_tac(x605))
  let t604 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SIN_HALF_LOWER_BOUND")), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t628 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("sin(real_of_num(1) / real_of_num(2)) <= abs(sin((t : Real) / real_of_num(2)))"), (x601 : @kernel.Thm) => @tactics.assume_tac(x601)), t604), t608), t610), t614), t616), t620), t627), @calc_rat.asm_real_arith_tac)
  let t600 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_MUL")]))
  let t599 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(t : Real) / real_of_num(2)"), @fourier.thm("INV_SIN_SUB_INV_BOUND")))
  let t598 = @simp.asm_simp_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("!((t : Real) == real_of_num(0)) && !(sin(t / real_of_num(2)) == real_of_num(0)) → inv(t) - inv(real_of_num(2) * sin(t / real_of_num(2))) == -(real_of_num(1) / real_of_num(2)) * (inv(sin(t / real_of_num(2))) - inv(t / real_of_num(2)))"))]))
  let t596 = @tactics.mp_tac(@transcendentals.thm("PI_APPROX_32"))
  let t597 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(t : Real) / real_of_num(2)"), @transcendentals.thm("SIN_EQ_0_PI"))), t596), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t629 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("!(sin((t : Real) / real_of_num(2)) == real_of_num(0))"), (x593 : @kernel.Thm) => @tactics.assume_tac(x593)), t597), t598), t599), @tactics.ants_tac), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), @tactics.disch_tac), t600), @calc_rat.asm_real_arith_tac), t628])
  let t592 = @class.asm_cases_tac(@term_syntax.parse_term("abs((t : Real)) <= real_of_num(1)"))
  let t590 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_ABS_NUM")]))
  let t589 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.thm("real_div"), @calc_int.thm("REAL_MUL_LZERO"), @transcendentals.thm("SIN_0"), @calc_int.thm("REAL_MUL_RZERO"), @realax.thm("REAL_INV_0")])), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t588 = @tactics.subgoal_then(@term_syntax.parse_term("inv(real_of_num(0)) - inv(real_of_num(2) * sin(real_of_num(0) / real_of_num(2))) == real_of_num(0)"), (x585 : @kernel.Thm) => @tactics.subst1_tac(x585))
  let t591 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t588), t589), t590), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t584 = @class.asm_cases_tac(@term_syntax.parse_term("(t : Real) == real_of_num(0)"))
  let t582 = @tactics.mp_tac(@transcendentals.thm("PI_APPROX_32"))
  let t581 = @tactics.match_mp_tac(@transcendentals.thm("SIN_POS_PI_LE"))
  let t580 = @tactics.match_mp_tac(@real.thm("REAL_LE_INV"))
  let t579 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POS")]))
  let t583 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), t579), t580), t581), t582), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t578 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= real_of_num(2) * inv(sin(real_of_num(1) / real_of_num(2)))"), (x575 : @kernel.Thm) => @tactics.assume_tac(x575))
  let t630 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.thm("IN_REAL_INTERVAL")])), @tactics.gen_tac), @tactics.strip_tac), t578), t583), t584), t591), t592), t629)
  thm_store.set("DIRICHLET_PHI_BOUND", @tactics.prove(@term_syntax.parse_term("∀ t : Real, IN(t, real_interval([(-pi, pi)])) → abs(inv(t) - inv(real_of_num(2) * sin(t / real_of_num(2)))) <= real_of_num(2) + real_of_num(2) * inv(sin(real_of_num(1) / real_of_num(2)))"), t630))
}

///|
/// DIRICHLET_PHI_ABSINT
fn step_42() -> Unit raise {
  let t643 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_MUL_RID")]))
  let t640 = @simp.asm_rewrite_tac(@list.List([]))
  let t639 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), thm_store.get("DIRICHLET_PHI_BOUND")))
  let t641 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t639), t640), @calc_rat.real_arith_tac)
  let t638 = @list.List([@tactics.then_tac(@tactics.mp_tac(@transcendentals.thm("PI_APPROX_32")), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t637 = @simp.rewrite_tac(@list.List([@misc.thm("IN_REAL_INTERVAL")]))
  let t642 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("real_of_num(0)"), thm_store.get("DIRICHLET_PHI_BOUND"))), t637), @tactics.ants_tac), t638), @calc_rat.real_arith_tac), t641])
  let t636 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(2) + (real_of_num(2) * inv(sin(real_of_num(1) / real_of_num(2))) + real_of_num(1))"))
  let t635 = @simp.rewrite_tac(@list.List([@metric.thm("REAL_BOUNDED_POS"), @sets.thm("FORALL_IN_IMAGE")]))
  let t634 = @simp.rewrite_tac(@list.List([thm_store.get("DIRICHLET_PHI_MEASURABLE"), @realanalysis.thm("ABSOLUTELY_REAL_INTEGRABLE_CONST")]))
  let t644 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("ABSOLUTELY_REAL_INTEGRABLE_BOUNDED_MEASURABLE_PRODUCT")), t634), t635), t636), @tactics.conj_tac), t642), t643])
  let t645 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("absolutely_real_integrable_on((t : Real) => (inv(t) - inv(real_of_num(2) * sin(t / real_of_num(2)))) * real_of_num(1), real_interval([(-pi, pi)]))"), (x631 : @kernel.Thm) => @tactics.mp_tac(x631)), t644)
  thm_store.set("DIRICHLET_PHI_ABSINT", @tactics.prove(@term_syntax.parse_term("absolutely_real_integrable_on((t : Real) => inv(t) - inv(real_of_num(2) * sin(t / real_of_num(2))), real_interval([(-pi, pi)]))"), t645))
}

///|
/// DIRICHLET_SINPHI_INTEGRABLE
fn step_43() -> Unit raise {
  let t656 = @simp.rewrite_tac(@list.List([@transcendentals.thm("SIN_BOUND")]))
  let t655 = @tactics.repeat_tac(@tactics.strip_tac)
  let t654 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LT_01")]))
  let t653 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t657 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.thm("REAL_BOUNDED_POS"), @sets.thm("FORALL_IN_IMAGE")])), t653), t654), t655), t656)
  let t652 = @tactics.match_mp_tac(@realanalysis.thm("REAL_DIFFERENTIABLE_IMP_CONTINUOUS_ATREAL"))
  let t651 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ATREAL_WITHINREAL"))
  let t650 = @tactics.repeat_tac(@tactics.strip_tac)
  let t649 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_EQ_CONTINUOUS_WITHIN")]))
  let t648 = @simp.rewrite_tac(@list.List([@metric.thm("REAL_CLOSED_REAL_INTERVAL")]))
  let t658 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_IMP_REAL_MEASURABLE_ON_CLOSED_SUBSET")), t648), t649), t650), t651), t652), @realanalysis.real_differentiable_tac), t657])
  let t647 = @simp.rewrite_tac(@list.List([thm_store.get("DIRICHLET_PHI_ABSINT")]))
  let t646 = @tactics.match_mp_tac(@realanalysis.thm("ABSOLUTELY_REAL_INTEGRABLE_BOUNDED_MEASURABLE_PRODUCT"))
  let t659 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@realanalysis.thm("ABSOLUTELY_REAL_INTEGRABLE_IMP_INTEGRABLE"))), t646), t647), @tactics.conj_tac), t658)
  thm_store.set("DIRICHLET_SINPHI_INTEGRABLE", @tactics.prove(@term_syntax.parse_term("∀ n : Num, real_integrable_on((t : Real) => sin((real_of_num(n) + real_of_num(1) / real_of_num(2)) * t) * (inv(t) - inv(real_of_num(2) * sin(t / real_of_num(2)))), real_interval([(-pi, pi)]))"), t659))
}

///|
/// DIRICHLET_SININV_INTEGRABLE
fn step_44() -> Unit raise {
  let t669 = @simp.asm_rewrite_tac(@list.List([]))
  let t668 = @simp.rewrite_tac(@list.List([@realanalysis.thm("HAS_REAL_INTEGRAL_INTEGRABLE_INTEGRAL")]))
  let t670 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(n : Num)"), @fourier.thm("HAS_REAL_INTEGRAL_DIRICHLET_KERNEL"))), t668), @tactics.strip_tac), t669)
  let t667 = @simp.asm_rewrite_tac(@list.List([@fourier.thm("dirichlet_kernel")]))
  let t666 = @tactics.repeat_tac(@tactics.strip_tac)
  let t671 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN_DIFF"), @sets.thm("IN_SING")])), t666), t667), t670])
  let t665 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_NEGLIGIBLE_SING")]))
  let t663 = @term_syntax.parse_term("{real_of_num(0)}")
  let t664 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("dirichlet_kernel((n : Num))"), t663]))
  let t672 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_IMP")]))(@realanalysis.thm("REAL_INTEGRABLE_SPIKE")))), t664), t665), @tactics.conj_tac), t671)
  thm_store.set("DIRICHLET_SININV_INTEGRABLE", @tactics.prove(@term_syntax.parse_term("∀ n : Num, real_integrable_on((t : Real) => sin((real_of_num(n) + real_of_num(1) / real_of_num(2)) * t) / (real_of_num(2) * sin(t / real_of_num(2))), real_interval([(-pi, pi)]))"), t672))
}

///|
/// DIRICHLET_SININV_VALUE
fn step_45() -> Unit raise {
  let t682 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX"), @fourier.thm("HAS_REAL_INTEGRAL_DIRICHLET_KERNEL")]))
  let t681 = @tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRAL_UNIQUE"))
  let t680 = @tactics.disch_then(fn(x679 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.subst1_tac)(@equal.sym(x679))
  })
  let t675 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_MUL_RID")]))
  let t673 = @term_syntax.parse_term("real_interval([(-pi, pi)])")
  let t674 = @term_syntax.parse_term("(n : Num)")
  let t683 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Real) => real_of_num(1)"), t674, t673]), @fourier.thm("REAL_INTEGRAL_DIRICHLET_KERNEL_MUL_EXPAND")))), t675), t680), t681), t682)
  thm_store.set("DIRICHLET_SININV_VALUE", @tactics.prove(@term_syntax.parse_term("∀ n : Num, real_integral(real_interval([(-pi, pi)]), (t : Real) => sin((real_of_num(n) + real_of_num(1) / real_of_num(2)) * t) / (real_of_num(2) * sin(t / real_of_num(2)))) == pi"), t683))
}

///|
/// DIRICHLET_SINE_LIMIT_SEQ
fn step_46() -> Unit raise {
  let t704 = @simp.rewrite_tac(@list.List([thm_store.get("DIRICHLET_PHI_ABSINT")]))
  let t703 = @tactics.match_mp_tac(@fourier.thm("RIEMANN_LEBESGUE_SIN_HALF"))
  let t702 = @tactics.disch_then(@tactics.match_mp_tac)
  let t701 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_CONST"), @realax.thm("REAL_ADD_LID")]))
  let t696 = @term_syntax.parse_term("pi")
  let t697 = @term_syntax.parse_term("real_of_num(0)")
  let t698 = @term_syntax.parse_term("(n : Num) => pi")
  let t699 = @term_syntax.parse_term("(n : Num) => real_integral(real_interval([(-pi, pi)]), (t : Real) => sin((real_of_num(n) + real_of_num(1) / real_of_num(2)) * t) * (inv(t) - inv(real_of_num(2) * sin(t / real_of_num(2)))))")
  let t700 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("sequentially"), t699, t698, t697, t696]), @realanalysis.thm("REALLIM_ADD")))
  let t694 = @simp.rewrite_tac(@list.List([thm_store.get("DIRICHLET_SININV_VALUE")]))
  let t693 = @simp.asm_simp_tac(@list.List([@realanalysis.thm("REAL_INTEGRAL_ADD"), thm_store.get("DIRICHLET_SINPHI_INTEGRABLE"), thm_store.get("DIRICHLET_SININV_INTEGRABLE")]))
  let t691 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @calc_rat.real_arith(@term_syntax.parse_term("∀ s : Real, ∀ a : Real, ∀ b : Real, s * (a - b) + s * b == s * a"))]))
  let t690 = @simp.rewrite_tac(@list.List([@misc.thm("IN_REAL_INTERVAL")]))
  let t689 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : Real)"))
  let t692 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRAL_EQ")), t689), t690), @tactics.strip_tac), t691), @tactics.all_tac])
  let t695 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @tactics.subgoal_then(@term_syntax.parse_term("real_integral(real_interval([(-pi, pi)]), (t : Real) => sin((real_of_num((n : Num)) + real_of_num(1) / real_of_num(2)) * t) / t) == real_integral(real_interval([(-pi, pi)]), (t : Real) => sin((real_of_num(n) + real_of_num(1) / real_of_num(2)) * t) * (inv(t) - inv(real_of_num(2) * sin(t / real_of_num(2)))) + sin((real_of_num(n) + real_of_num(1) / real_of_num(2)) * t) / (real_of_num(2) * sin(t / real_of_num(2))))"), (x686 : @kernel.Thm) => @tactics.subst1_tac(x686))), t692), t693), t694), @tactics.all_tac])
  let t705 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, real_integral(real_interval([(-pi, pi)]), (t : Real) => sin((real_of_num(n) + real_of_num(1) / real_of_num(2)) * t) / t) == real_integral(real_interval([(-pi, pi)]), (t : Real) => sin((real_of_num(n) + real_of_num(1) / real_of_num(2)) * t) * (inv(t) - inv(real_of_num(2) * sin(t / real_of_num(2))))) + pi"), fn(x684 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x684
    @simp.rewrite_tac(@list.List([th]))
  }), t695), t700), t701), t702), t703), t704)
  thm_store.set("DIRICHLET_SINE_LIMIT_SEQ", @tactics.prove(@term_syntax.parse_term("op_minus_minus_minus_gt((n : Num) => real_integral(real_interval([(-pi, pi)]), (t : Real) => sin((real_of_num(n) + real_of_num(1) / real_of_num(2)) * t) / t), pi, sequentially)"), t705))
}

///|
/// SIN_OVER_X_REFLECT_HALF
fn step_47() -> Unit raise {
  let t714 = @tactics.disch_then(fn(x713 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.subst1_tac)(@equal.sym(x713))
  })
  let t709 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("real_div"))]))
  let t708 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_NEG_0"), @transcendentals.thm("SIN_NEG"), @realax.thm("real_div"), @real.thm("REAL_INV_NEG"), @real.thm("REAL_NEG_MUL2")]))
  let t706 = @term_syntax.parse_term("(a : Real)")
  let t707 = @term_syntax.parse_term("real_of_num(0)")
  let t715 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Real) => sin(x) / x"), t707, t706]), @realanalysis.thm("REAL_INTEGRAL_REFLECT")))), t708), t709), t714), @tactics.refl_tac)
  thm_store.set("SIN_OVER_X_REFLECT_HALF", @tactics.prove(@term_syntax.parse_term("∀ a : Real, real_integral(real_interval([(-a, real_of_num(0))]), (x : Real) => sin(x) / x) == real_integral(real_interval([(real_of_num(0), a)]), (x : Real) => sin(x) / x)"), t715))
}

///|
/// SIN_OVER_X_TWO_SIDED
fn step_48() -> Unit raise {
  let t726 = @simp.rewrite_tac(@list.List([thm_store.get("SIN_OVER_X_REFLECT_HALF")]))
  let t725 = @tactics.disch_then(fn(x724 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.subst1_tac)(@equal.sym(x724))
  })
  let t720 = @simp.asm_simp_tac(@list.List([thm_store.get("SIN_OVER_X_INTEGRABLE_UNIV"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (a : Real) → -a <= real_of_num(0)"))]))
  let t716 = @term_syntax.parse_term("real_of_num(0)")
  let t717 = @term_syntax.parse_term("(a : Real)")
  let t718 = @term_syntax.parse_term("-(a : Real)")
  let t719 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Real) => sin(x) / x"), t718, t717, t716]), @realanalysis.thm("REAL_INTEGRAL_COMBINE")))
  let t727 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t719), t720), t725), t726), @calc_rat.real_arith_tac)
  thm_store.set("SIN_OVER_X_TWO_SIDED", @tactics.prove(@term_syntax.parse_term("∀ a : Real, real_of_num(0) <= a → real_integral(real_interval([(-a, a)]), (x : Real) => sin(x) / x) == real_of_num(2) * real_integral(real_interval([(real_of_num(0), a)]), (x : Real) => sin(x) / x)"), t727))
}

///|
/// SIN_OVER_X_SAMPLE
fn step_49() -> Unit raise {
  let t730 = @tactics.then_tac(@tactics.mp_tac(@transcendentals.thm("PI_POS")), @calc_rat.real_arith_tac)
  let t729 = @list.List([@calc_rat.real_arith_tac, @simp.simp_tac(@list.List([@real.thm("REAL_LE_ADDL"), @realarith.thm("REAL_POS")]))])
  let t728 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1) / real_of_num(2)"))
  let t731 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realarith.thm("REAL_LTE_TRANS")), t728), @tactics.conj_tac), t729), t730])
  let t732 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(thm_store.get("SIN_OVER_X_SUBST"))), @tactics.conj_tac), t731)
  thm_store.set("SIN_OVER_X_SAMPLE", @tactics.prove(@term_syntax.parse_term("∀ n : Num, real_integral(real_interval([(-((real_of_num(n) + real_of_num(1) / real_of_num(2)) * pi), (real_of_num(n) + real_of_num(1) / real_of_num(2)) * pi)]), (x : Real) => sin(x) / x) == real_integral(real_interval([(-pi, pi)]), (t : Real) => sin((real_of_num(n) + real_of_num(1) / real_of_num(2)) * t) / t)"), t732))
}

///|
/// SIN_OVER_X_SAMPLE_LIMIT
fn step_50() -> Unit raise {
  let t733 = @simp.rewrite_tac(@list.List([thm_store.get("SIN_OVER_X_SAMPLE"), thm_store.get("DIRICHLET_SINE_LIMIT_SEQ")]))
  thm_store.set("SIN_OVER_X_SAMPLE_LIMIT", @tactics.prove(@term_syntax.parse_term("op_minus_minus_minus_gt((n : Num) => real_integral(real_interval([(-((real_of_num(n) + real_of_num(1) / real_of_num(2)) * pi), (real_of_num(n) + real_of_num(1) / real_of_num(2)) * pi)]), (x : Real) => sin(x) / x), pi, sequentially)"), t733))
}

///|
/// SIN_OVER_X_TAIL_DIFF
fn step_51() -> Unit raise {
  let t759 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.thm("real_div")])), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t758 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(8) / (b : Real) == real_of_num(2) * (real_of_num(2) * inv(b) + real_of_num(2) * inv(b))"), (x755 : @kernel.Thm) => @tactics.subst1_tac(x755))
  let t753 = @simp.asm_rewrite_tac(@list.List([]))
  let t754 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_INV2")), t753), @tactics.all_tac])
  let t752 = @tactics.subgoal_then(@term_syntax.parse_term("inv((a : Real)) <= inv((b : Real))"), (x749 : @kernel.Thm) => @tactics.assume_tac(x749))
  let t748 = @simp.asm_rewrite_tac(@list.List([]))
  let t746 = @term_syntax.parse_term("(a : Real)")
  let t747 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(b : Real)"), t746]), thm_store.get("SIN_OVER_X_BOUND")))
  let t745 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_MUL"), @calc_int.thm("REAL_ABS_NUM")]))
  let t743 = @simp.asm_simp_tac(@list.List([thm_store.get("SIN_OVER_X_INTEGRABLE_UNIV")]))
  let t740 = @term_syntax.parse_term("(b : Real)")
  let t741 = @term_syntax.parse_term("(a : Real)")
  let t742 = @term_syntax.parse_term("real_of_num(0)")
  let t744 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Real) => sin(x) / x"), t742, t741, t740]), @realanalysis.thm("REAL_INTEGRAL_COMBINE"))), t743), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t739 = @tactics.subgoal_then(@term_syntax.parse_term("real_integral(real_interval([(real_of_num(0), (a : Real))]), (x : Real) => sin(x) / x) - real_integral(real_interval([(real_of_num(0), (b : Real))]), (x : Real) => sin(x) / x) == real_integral(real_interval([(b, a)]), (x : Real) => sin(x) / x)"), fn(x736 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x736
    let t738 = @simp.rewrite_tac(@list.List([th]))
    @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(2) * (x : Real) - real_of_num(2) * (y : Real) == real_of_num(2) * (x - y)"))])), t738)
  })
  let t735 = @simp.asm_simp_tac(@list.List([thm_store.get("SIN_OVER_X_TWO_SIDED")]))
  let t734 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (a : Real) && real_of_num(0) <= (b : Real)"), @tactics.strip_assume_tac)
  let t760 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t734), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t735), t739), t744), t745), t747), t748), t752), t754), @tactics.disch_tac), t758), t759), @calc_rat.asm_real_arith_tac)
  thm_store.set("SIN_OVER_X_TAIL_DIFF", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, real_of_num(0) < b && b <= a → abs(real_integral(real_interval([(-a, a)]), (x : Real) => sin(x) / x) - real_integral(real_interval([(-b, b)]), (x : Real) => sin(x) / x)) <= real_of_num(8) / b"), t760))
}

///|
/// SIN_OVER_X_LIMIT_POSINF
fn step_52() -> Unit raise {
  let t827 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_LDIV_EQ")]))
  let t826 = @list.List([@meson.asm_meson_tac(@list.List([@real.thm("REAL_LE_LDIV_EQ")])), @tactics.all_tac])
  let t828 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num(16) <= (b : Real) * (e : Real)"), (x823 : @kernel.Thm) => @tactics.assume_tac(x823)), t826), t827), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t822 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(8) / (b : Real) <= (e : Real) / real_of_num(2)"), (x819 : @kernel.Thm) => @tactics.assume_tac(x819))
  let t815 = @list.List([@calc_rat.real_arith_tac, @tactics.then_tac(@tactics.mp_tac(@transcendentals.thm("PI_APPROX_32")), @calc_rat.real_arith_tac)])
  let t814 = @tactics.match_mp_tac(@real.thm("REAL_LE_LMUL"))
  let t816 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x811 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s812 = @equal.land_conv(x811)
    fn(x813 : @kernel.Term) -> @kernel.Thm raise {
      s812(x813)
    }
  }, @list.List([@equal.gsym(@realarith.thm("REAL_MUL_RID"))])), t814), @tactics.conj_tac), t815)
  let t817 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_ADD"))])), @calc_rat.real_arith_tac), t816])
  let t810 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((N1 : Num) + (N2 : Num)) + real_of_num(1) / real_of_num(2)"))
  let t809 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t808 = @simp.expand_tac("b")
  let t807 = @simp.asm_rewrite_tac(@list.List([]))
  let t806 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((N2 : Num))"))
  let t818 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS")), t806), t807), t808), t809), t810), @tactics.conj_tac), t817), @tactics.all_tac])
  let t805 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(16) / (e : Real) <= (b : Real)"), (x802 : @kernel.Thm) => @tactics.assume_tac(x802))
  let t801 = @simp.asm_rewrite_tac(@list.List([]))
  let t797 = @term_syntax.parse_term("(N1 : Num) + (N2 : Num)")
  let t800 = @tactics.first_x_assum(fn(x799 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x798 : @kernel.Thm) => @bool.spec(t797, x798))(x799))
  })
  let t793 = @simp.asm_rewrite_tac(@list.List([]))
  let t791 = @term_syntax.parse_term("(b : Real)")
  let t792 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(x : Real)"), t791]), thm_store.get("SIN_OVER_X_TAIL_DIFF")))
  let t789 = @list.List([@calc_rat.real_arith_tac, @tactics.then_tac(@tactics.mp_tac(@transcendentals.thm("PI_POS")), @calc_rat.real_arith_tac)])
  let t788 = @tactics.match_mp_tac(@real.thm("REAL_LT_MUL"))
  let t790 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("b"), t788), @tactics.conj_tac), t789), @tactics.all_tac])
  let t787 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (b : Real)"), (x784 : @kernel.Thm) => @tactics.assume_tac(x784))
  let t783 = @simp.abbrev_tac(@term_syntax.parse_term("(b : Real) == (real_of_num((N1 : Num) + (N2 : Num)) + real_of_num(1) / real_of_num(2)) * pi"))
  let t782 = @simp.rewrite_tac(@list.List([@realax.thm("real_ge")]))
  let t781 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t780 = @tactics.exists_tac(@term_syntax.parse_term("(real_of_num((N1 : Num) + (N2 : Num)) + real_of_num(1) / real_of_num(2)) * pi"))
  let t779 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(N2 : Num)"))((x776 : @kernel.Thm) => @tactics.assume_tac(x776)))
  let t775 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("real_of_num(16) / (e : Real)"), @real.thm("REAL_ARCH_SIMPLE")))
  let t774 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(N1 : Num)"))((x771 : @kernel.Thm) => @tactics.assume_tac(x771)))
  let t767 = @term_syntax.parse_term("(e : Real) / real_of_num(2)")
  let t770 = @tactics.disch_then(fn(x769 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x768 : @kernel.Thm) => @bool.spec(t767, x768))(x769))
  })
  let t763 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_SEQUENTIALLY")]))
  let t762 = @tactics.mp_tac(thm_store.get("SIN_OVER_X_SAMPLE_LIMIT"))
  let t761 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t829 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_AT_POSINFINITY")])), t761), @tactics.disch_tac), t762), t763), t770), @tactics.ants_tac), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t774), t775), t779), t780), t781), t782), @tactics.disch_tac), t783), t787), t790), t792), t793), @tactics.disch_tac), t800), @tactics.ants_tac), @list.List([@int.arith_tac, @tactics.all_tac])), t801), @tactics.disch_tac), t805), t818), t822), t828), @calc_rat.asm_real_arith_tac)
  thm_store.set("SIN_OVER_X_LIMIT_POSINF", @tactics.prove(@term_syntax.parse_term("op_minus_minus_minus_gt((a : Real) => real_integral(real_interval([(-a, a)]), (x : Real) => sin(x) / x), pi, at_posinfinity)"), t829))
}

///|
/// SIN_OVER_X_LIMIT_POSINF_HALF
fn step_53() -> Unit raise {
  let t853 = @simp.asm_simp_tac(@list.List([thm_store.get("SIN_OVER_X_TWO_SIDED")]))
  let t849 = @term_syntax.parse_term("(a : Real)")
  let t852 = @tactics.first_x_assum(fn(x851 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x850 : @kernel.Thm) => @bool.spec(t849, x850))(x851))
  })
  let t845 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (a : Real)"), (x842 : @kernel.Thm) => @tactics.assume_tac(x842))
  let t841 = @simp.rewrite_tac(@list.List([@realax.thm("real_ge")]))
  let t840 = @tactics.x_gen_tac(@term_syntax.parse_term("(a : Real)"))
  let t839 = @tactics.exists_tac(@term_syntax.parse_term("abs((B : Real)) + real_of_num(1)"))
  let t838 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(B : Real)"))((x835 : @kernel.Thm) => @tactics.assume_tac(x835)))
  let t834 = @simp.rewrite_tac(@list.List([]))
  let t833 = @tactics.match_mp_tac(@theorems.thm("MONO_IMP"))
  let t832 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t831 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t830 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_AT_POSINFINITY")]))
  let t854 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(thm_store.get("SIN_OVER_X_LIMIT_POSINF")), t830), t831), t832), t833), t834), t838), t839), t840), t841), @tactics.disch_tac), t845), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t852), @tactics.ants_tac), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t853), @calc_rat.real_arith_tac)
  thm_store.set("SIN_OVER_X_LIMIT_POSINF_HALF", @tactics.prove(@term_syntax.parse_term("op_minus_minus_minus_gt((a : Real) => real_integral(real_interval([(real_of_num(0), a)]), (x : Real) => sin(x) / x), pi / real_of_num(2), at_posinfinity)"), t854))
}

///|
/// SIN_BX_OVER_X_LIMIT_POS
fn step_54() -> Unit raise {
  let t908 = @simp.asm_rewrite_tac(@list.List([]))
  let t904 = @term_syntax.parse_term("(b : Real) * (a : Real)")
  let t907 = @tactics.disch_then(fn(x906 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x905 : @kernel.Thm) => @bool.spec(t904, x905))(x906))
  })
  let t900 = @tactics.undisch_tac(@term_syntax.parse_term("∀ x : Real, x >= (B : Real) → abs(real_integral(real_interval([(-x, x)]), (x : Real) => sin(x) / x) - pi) < (e : Real)"))
  let t898 = @tactics.disch_then(fn(x897 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.subst1_tac)(@equal.sym(x897))
  })
  let t893 = @simp.asm_rewrite_tac(@list.List([]))
  let t892 = @term_syntax.parse_term("(a : Real)")
  let t899 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(b : Real)"), t892]), thm_store.get("SIN_OVER_X_SUBST"))), t893), t898), @tactics.refl_tac), @tactics.all_tac])
  let t891 = @tactics.subgoal_then(@term_syntax.parse_term("real_integral(real_interval([(-(a : Real), a)]), (t : Real) => sin((b : Real) * t) / t) == real_integral(real_interval([(-(b * a), b * a)]), (x : Real) => sin(x) / x)"), (x888 : @kernel.Thm) => @tactics.subst1_tac(x888))
  let t885 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")]))
  let t884 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_LT_IMP_LE"), @real.thm("REAL_DIV_RMUL"), @real.thm("REAL_LT_IMP_NZ")]))
  let t882 = @term_syntax.parse_term("(b : Real)")
  let t883 = @term_syntax.parse_term("(a : Real)")
  let t886 = @list.List([@calc_rat.real_arith_tac, @tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(abs((B : Real)) + real_of_num(1)) / (b : Real)"), t883, t882]), @real.thm("REAL_LE_RMUL"))), t884), t885)])
  let t881 = @tactics.exists_tac(@term_syntax.parse_term("abs((B : Real)) + real_of_num(1)"))
  let t880 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t887 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.thm("real_ge")])), t880), t881), @tactics.conj_tac), t886), @tactics.all_tac])
  let t879 = @tactics.subgoal_then(@term_syntax.parse_term("(b : Real) * (a : Real) >= (B : Real)"), (x876 : @kernel.Thm) => @tactics.assume_tac(x876))
  let t874 = @tactics.match_mp_tac(@real.thm("REAL_LE_DIV"))
  let t873 = @simp.asm_rewrite_tac(@list.List([]))
  let t872 = @tactics.exists_tac(@term_syntax.parse_term("(abs((B : Real)) + real_of_num(1)) / (b : Real)"))
  let t875 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS")), t872), t873), t874), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t871 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (a : Real)"), (x868 : @kernel.Thm) => @tactics.assume_tac(x868))
  let t867 = @simp.rewrite_tac(@list.List([@realax.thm("real_ge")]))
  let t866 = @tactics.x_gen_tac(@term_syntax.parse_term("(a : Real)"))
  let t865 = @tactics.exists_tac(@term_syntax.parse_term("(abs((B : Real)) + real_of_num(1)) / (b : Real)"))
  let t864 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(B : Real)"))((x861 : @kernel.Thm) => @tactics.assume_tac(x861)))
  let t860 = @simp.rewrite_tac(@list.List([]))
  let t859 = @tactics.match_mp_tac(@theorems.thm("MONO_IMP"))
  let t858 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t857 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t856 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_AT_POSINFINITY")]))
  let t855 = @tactics.mp_tac(thm_store.get("SIN_OVER_X_LIMIT_POSINF"))
  let t909 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t855), t856), t857), t858), t859), t860), t864), t865), t866), t867), @tactics.disch_tac), t871), t875), t879), t887), t891), t899), t900), t907), t908)
  thm_store.set("SIN_BX_OVER_X_LIMIT_POS", @tactics.prove(@term_syntax.parse_term("∀ b : Real, real_of_num(0) < b → op_minus_minus_minus_gt((a : Real) => real_integral(real_interval([(-a, a)]), (t : Real) => sin(b * t) / t), pi, at_posinfinity)"), t909))
}

///|
/// SIN_BX_OVER_X_REFLECT
fn step_55() -> Unit raise {
  let t920 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LNEG"), @transcendentals.thm("SIN_NEG"), @realax.thm("real_div")]))
  let t919 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : Real)"))
  let t918 = @tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRAL_EQ"))
  let t917 = @tactics.disch_then(fn(x916 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.subst1_tac)(@equal.sym(x916))
  })
  let t912 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SIN_STRETCH_OVER_X_INTEGRABLE")), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t910 = @term_syntax.parse_term("real_interval([(-(a : Real), a)])")
  let t911 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(t : Real) => sin(-(b : Real) * t) / t"), t910]), @realanalysis.thm("REAL_INTEGRAL_NEG")))
  let t921 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t911), @tactics.ants_tac), t912), t917), t918), t919), @tactics.disch_tac), t920), @calc_rat.real_arith_tac)
  thm_store.set("SIN_BX_OVER_X_REFLECT", @tactics.prove(@term_syntax.parse_term("∀ b : Real, ∀ a : Real, b < real_of_num(0) → real_integral(real_interval([(-a, a)]), (t : Real) => sin(b * t) / t) == -real_integral(real_interval([(-a, a)]), (t : Real) => sin(-b * t) / t)"), t921))
}

///|
/// SIN_BX_OVER_X_LIMIT
fn step_56() -> Unit raise {
  let t929 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_INTEGRAL_0"), @realanalysis.thm("REALLIM_CONST")]))
  let t928 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LZERO"), @transcendentals.thm("SIN_0"), @realax.thm("real_div"), @calc_int.thm("REAL_MUL_LZERO")]))
  let t930 = @tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_LT_REFL")])), t928), t929)
  let t927 = @tactics.match_mp_tac(thm_store.get("SIN_BX_OVER_X_LIMIT_POS"))
  let t926 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_NEG"))
  let t931 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(b : Real) < real_of_num(0) → !(real_of_num(0) < b)")), thm_store.get("SIN_BX_OVER_X_REFLECT")])), t926), t927), @calc_rat.asm_real_arith_tac)
  let t932 = @list.List([@simp.asm_simp_tac(@list.List([thm_store.get("SIN_BX_OVER_X_LIMIT_POS")])), t931, t930])
  let t925 = @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (b : Real) || b < real_of_num(0) || b == real_of_num(0)"))
  let t933 = @tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @tactics.repeat_tcl(@tactics.disj_cases_then)((x922 : @kernel.Thm) => @tactics.assume_tac(x922))(t925)), t932)
  thm_store.set("SIN_BX_OVER_X_LIMIT", @tactics.prove(@term_syntax.parse_term("∀ b : Real, op_minus_minus_minus_gt((a : Real) => real_integral(real_interval([(-a, a)]), (t : Real) => sin(b * t) / t), if real_of_num(0) < b { pi } else { if b < real_of_num(0) { -pi } else { real_of_num(0) } }, at_posinfinity)"), t933))
}

///|
/// HAS_REAL_INTEGRAL_TRANSLATION_UNIV
fn step_57() -> Unit raise {
  let t942 = @simp.rewrite_tac(@list.List([@vectors.thm("TRANSLATION_UNIV")]))
  let t941 = @simp.rewrite_tac(@list.List([@integration.thm("HAS_INTEGRAL_TRANSLATION")]))
  let t939 = @simp.rewrite_tac(@list.List([@vectors.thm("DROP_ADD"), @vectors.thm("LIFT_DROP")]))
  let t940 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("o_THM")])), @tactics.gen_tac), t939), @tactics.ap_term_tac), @tactics.ap_term_tac), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t938 = @tactics.subgoal_then(@term_syntax.parse_term("o(lift, o((u : Real) => (H : (Real) -> Real)(u + (c : Real)), drop)) == ((x : Cart[Real, Unit]) => o(lift, o(H, drop), lift(c) + x))"), (x935 : @kernel.Thm) => @tactics.subst1_tac(x935))
  let t934 = @simp.rewrite_tac(@list.List([@realanalysis.thm("has_real_integral"), @vectors.thm("IMAGE_LIFT_UNIV")]))
  let t943 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t934), t938), t940), t941), t942)
  thm_store.set("HAS_REAL_INTEGRAL_TRANSLATION_UNIV", @tactics.prove(@term_syntax.parse_term("∀ H : (Real) -> Real, ∀ c : Real, ∀ i : Real, has_real_integral((u : Real) => H(u + c), i, UNIV) == has_real_integral(H, i, UNIV)"), t943))
}

///|
/// REAL_INTEGRABLE_TRANSLATION_UNIV
fn step_58() -> Unit raise {
  let t944 = @simp.rewrite_tac(@list.List([@realanalysis.thm("real_integrable_on"), thm_store.get("HAS_REAL_INTEGRAL_TRANSLATION_UNIV")]))
  thm_store.set("REAL_INTEGRABLE_TRANSLATION_UNIV", @tactics.prove(@term_syntax.parse_term("∀ H : (Real) -> Real, ∀ c : Real, real_integrable_on((u : Real) => H(u + c), UNIV) == real_integrable_on(H, UNIV)"), t944))
}

///|
/// REAL_INTEGRAL_TRANSLATION_UNIV
fn step_59() -> Unit raise {
  let t946 = @simp.rewrite_tac(@list.List([thm_store.get("HAS_REAL_INTEGRAL_TRANSLATION_UNIV")]))
  let t945 = @simp.rewrite_tac(@list.List([@realanalysis.thm("real_integral")]))
  let t947 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t945), @tactics.ap_term_tac), @tactics.abs_tac), t946)
  thm_store.set("REAL_INTEGRAL_TRANSLATION_UNIV", @tactics.prove(@term_syntax.parse_term("∀ H : (Real) -> Real, ∀ c : Real, real_integral(UNIV, (u : Real) => H(u + c)) == real_integral(UNIV, H)"), t947))
}

///|
/// ABSOLUTELY_REAL_INTEGRABLE_TRANSLATION_UNIV
fn step_60() -> Unit raise {
  let t956 = @simp.rewrite_tac(@list.List([@vectors.thm("TRANSLATION_UNIV")]))
  let t955 = @simp.rewrite_tac(@list.List([@integration.thm("ABSOLUTELY_INTEGRABLE_TRANSLATION")]))
  let t953 = @simp.rewrite_tac(@list.List([@vectors.thm("DROP_ADD"), @vectors.thm("LIFT_DROP")]))
  let t954 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("o_THM")])), @tactics.gen_tac), t953), @tactics.ap_term_tac), @tactics.ap_term_tac), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t952 = @tactics.subgoal_then(@term_syntax.parse_term("o(lift, o((u : Real) => (H : (Real) -> Real)(u + (c : Real)), drop)) == ((x : Cart[Real, Unit]) => o(lift, o(H, drop), lift(c) + x))"), (x949 : @kernel.Thm) => @tactics.subst1_tac(x949))
  let t948 = @simp.rewrite_tac(@list.List([@realanalysis.thm("ABSOLUTELY_REAL_INTEGRABLE_ON"), @vectors.thm("IMAGE_LIFT_UNIV")]))
  let t957 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t948), t952), t954), t955), t956)
  thm_store.set("ABSOLUTELY_REAL_INTEGRABLE_TRANSLATION_UNIV", @tactics.prove(@term_syntax.parse_term("∀ H : (Real) -> Real, ∀ c : Real, absolutely_real_integrable_on((u : Real) => H(u + c), UNIV) == absolutely_real_integrable_on(H, UNIV)"), t957))
}

///|
/// ABS_DIFF_TRANSLATION_INTEGRABLE
fn step_61() -> Unit raise {
  let t961 = @simp.asm_rewrite_tac(@list.List([thm_store.get("ABSOLUTELY_REAL_INTEGRABLE_TRANSLATION_UNIV")]))
  let t960 = @tactics.match_mp_tac(@realanalysis.thm("ABSOLUTELY_REAL_INTEGRABLE_SUB"))
  let t959 = @tactics.match_mp_tac(@realanalysis.thm("ABSOLUTELY_REAL_INTEGRABLE_ABS"))
  let t958 = @tactics.match_mp_tac(@realanalysis.thm("ABSOLUTELY_REAL_INTEGRABLE_IMP_INTEGRABLE"))
  let t962 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t958), t959), t960), t961)
  thm_store.set("ABS_DIFF_TRANSLATION_INTEGRABLE", @tactics.prove(@term_syntax.parse_term("∀ H : (Real) -> Real, ∀ c : Real, absolutely_real_integrable_on(H, UNIV) → real_integrable_on((u : Real) => abs(H(u + c) - H(u)), UNIV)"), t962))
}

///|
/// REAL_TRANSLATION_CONTINUITY
fn step_62() -> Unit raise {
  let t992 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_ADD_SYM")]))
  let t991 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_DROP"), @vectors.thm("DROP_ADD")]))
  let t990 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, Unit])"))
  let t989 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("o_THM")]))
  let t988 = @simp.rewrite_tac(@list.List([@vectors.thm("IMAGE_LIFT_UNIV"), @vectors.thm("LIFT_DROP")]))
  let t987 = @tactics.disch_then(fn(x985 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x985
    @simp.rewrite_tac(@list.List([@drule.match_mp(@realanalysis.thm("REAL_INTEGRAL"))(th_1)]))
  })
  let t984 = @simp.asm_rewrite_tac(@list.List([]))
  let t982 = @term_syntax.parse_term("drop((a : Cart[Real, Unit]))")
  let t983 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(H : (Real) -> Real)"), t982]), thm_store.get("ABS_DIFF_TRANSLATION_INTEGRABLE")))
  let t981 = @tactics.x_gen_tac(@term_syntax.parse_term("(a : Cart[Real, Unit])"))
  let t980 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t979 = @tactics.subgoal_then(@term_syntax.parse_term("((a : Cart[Real, Unit]) => integral(UNIV, (x : Cart[Real, Unit]) => lift(abs((H : (Real) -> Real)(drop(a + x)) - H(drop(x)))))) == ((x : Cart[Real, Unit]) => lift(real_integral(UNIV, (u : Real) => abs(H(u + drop(x)) - H(u)))))"), fn(x977 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x977
    @simp.rewrite_tac(@list.List([th]))
  })
  let t976 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_ATREAL_AT"), @vectors.thm("LIFT_NUM"), @realanalysis.thm("TENDSTO_REAL"), @trivia.thm("o_DEF")]))
  let t975 = @simp.rewrite_tac(@list.List([@trivia.thm("o_THM"), @vectors.thm("LIFT_DROP"), @equal.gsym(@vectors.thm("LIFT_SUB")), @vectors.thm("NORM_LIFT")]))
  let t972 = @drule.match_mp(@measure.thm("CONTINUOUS_ON_ABSOLUTELY_INTEGRABLE_TRANSLATION_NORM"))
  let t974 = @tactics.disch_then(fn(x973 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t972(x973))
  })
  let t966 = @simp.rewrite_rule(@list.List([@realanalysis.thm("ABSOLUTELY_REAL_INTEGRABLE_ON"), @vectors.thm("IMAGE_LIFT_UNIV")]))
  let t968 = @tactics.first_assum(fn(x967 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t966(x967))
  })
  let t993 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t968), t974), t975), t976), t979), t980), t981), t983), t984), t987), t988), @tactics.ap_term_tac), t989), t990), t991), @tactics.ap_term_tac), @tactics.ap_term_tac), t992)
  thm_store.set("REAL_TRANSLATION_CONTINUITY", @tactics.prove(@term_syntax.parse_term("∀ H : (Real) -> Real, absolutely_real_integrable_on(H, UNIV) → op_minus_minus_minus_gt((c : Real) => real_integral(UNIV, (u : Real) => abs(H(u + c) - H(u))), real_of_num(0), atreal(real_of_num(0)))"), t993))
}

///|
/// FOURIER_SIN_ABSINT
fn step_63() -> Unit raise {
  let t1005 = @simp.rewrite_tac(@list.List([@transcendentals.thm("SIN_BOUND")]))
  let t1004 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1003 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LT_01")]))
  let t1002 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t1006 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.thm("REAL_BOUNDED_POS"), @sets.thm("FORALL_IN_IMAGE")])), t1002), t1003), t1004), t1005)
  let t1001 = @tactics.match_mp_tac(@realanalysis.thm("REAL_DIFFERENTIABLE_IMP_CONTINUOUS_ATREAL"))
  let t1000 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ATREAL_WITHINREAL"))
  let t999 = @tactics.repeat_tac(@tactics.strip_tac)
  let t998 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_EQ_CONTINUOUS_WITHIN")]))
  let t997 = @simp.rewrite_tac(@list.List([@metric.thm("REAL_CLOSED_UNIV")]))
  let t1007 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_IMP_REAL_MEASURABLE_ON_CLOSED_SUBSET")), t997), t998), t999), t1000), t1001), @realanalysis.real_differentiable_tac), t1006])
  let t996 = @simp.asm_rewrite_tac(@list.List([]))
  let t995 = @tactics.match_mp_tac(@realanalysis.thm("ABSOLUTELY_REAL_INTEGRABLE_BOUNDED_MEASURABLE_PRODUCT"))
  let t994 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")]))
  let t1008 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t994), t995), t996), @tactics.conj_tac), t1007)
  thm_store.set("FOURIER_SIN_ABSINT", @tactics.prove(@term_syntax.parse_term("∀ H : (Real) -> Real, ∀ a : Real, absolutely_real_integrable_on(H, UNIV) → absolutely_real_integrable_on((u : Real) => H(u) * sin(a * u), UNIV)"), t1008))
}

///|
/// SIN_SUB_PI
fn step_64() -> Unit raise {
  let t1009 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) - pi == -pi + x")), @transcendentals.thm("SIN_ADD"), @transcendentals.thm("SIN_NEG"), @transcendentals.thm("COS_NEG"), @transcendentals.thm("SIN_PI"), @transcendentals.thm("COS_PI")]))), @calc_rat.real_arith_tac)
  thm_store.set("SIN_SUB_PI", @tactics.prove(@term_syntax.parse_term("∀ x : Real, sin(x - pi) == -sin(x)"), t1009))
}

///|
/// FOURIER_SIN_HALF_PERIOD
fn step_65() -> Unit raise {
  let t1042 = @simp.asm_rewrite_tac(@list.List([]))
  let t1041 = @simp.rewrite_tac(@list.List([thm_store.get("ABSOLUTELY_REAL_INTEGRABLE_TRANSLATION_UNIV")]))
  let t1040 = @tactics.match_mp_tac(thm_store.get("FOURIER_SIN_ABSINT"))
  let t1039 = @tactics.match_mp_tac(@realanalysis.thm("ABSOLUTELY_REAL_INTEGRABLE_IMP_INTEGRABLE"))
  let t1038 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(u : Real) - pi / (a : Real) == u + -(pi / a)"))]))
  let t1037 = @tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRAL_NEG"))
  let t1035 = @simp.rewrite_tac(@list.List([thm_store.get("SIN_SUB_PI"), @calc_int.thm("REAL_MUL_RNEG")]))
  let t1032 = @simp.asm_rewrite_tac(@list.List([]))
  let t1033 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_DIV_LMUL")), t1032), @calc_rat.real_arith_tac])
  let t1031 = @tactics.subgoal_then(@term_syntax.parse_term("(a : Real) * (pi / a) == pi"), (x1028 : @kernel.Thm) => @tactics.subst1_tac(x1028))
  let t1034 = @list.List([@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_SUB_LDISTRIB")])), t1031), t1033), @tactics.all_tac])
  let t1027 = @tactics.subgoal_then(@term_syntax.parse_term("(a : Real) * ((u : Real) - pi / a) == a * u - pi"), (x1024 : @kernel.Thm) => @tactics.subst1_tac(x1024))
  let t1023 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(u : Real) + -(pi / (a : Real)) == u - pi / a"))]))
  let t1022 = @tactics.x_gen_tac(@term_syntax.parse_term("(u : Real)"))
  let t1036 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), t1022), t1023), t1027), t1034), t1035), @tactics.all_tac])
  let t1021 = @tactics.subgoal_then(@term_syntax.parse_term("((u : Real) => (H : (Real) -> Real)(u + -(pi / (a : Real))) * sin(a * (u + -(pi / a)))) == ((u : Real) => -(H(u - pi / a) * sin(a * u)))"), (x1018 : @kernel.Thm) => @tactics.subst1_tac(x1018))
  let t1017 = @tactics.disch_then(fn(x1016 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.subst1_tac)(@equal.sym(x1016))
  })
  let t1012 = @simp.rewrite_tac(@list.List([]))
  let t1010 = @term_syntax.parse_term("-(pi / (a : Real))")
  let t1011 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(u : Real) => (H : (Real) -> Real)(u) * sin((a : Real) * u)"), t1010]), thm_store.get("REAL_INTEGRAL_TRANSLATION_UNIV")))
  let t1043 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1011), t1012), t1017), t1021), t1036), t1037), t1038), t1039), t1040), t1041), t1042)
  thm_store.set("FOURIER_SIN_HALF_PERIOD", @tactics.prove(@term_syntax.parse_term("∀ H : (Real) -> Real, ∀ a : Real, !(a == real_of_num(0)) && absolutely_real_integrable_on(H, UNIV) → real_integral(UNIV, (u : Real) => H(u) * sin(a * u)) == -real_integral(UNIV, (u : Real) => H(u - pi / a) * sin(a * u))"), t1043))
}

///|
/// FOURIER_SIN_DOUBLE
fn step_66() -> Unit raise {
  let t1059 = @simp.asm_rewrite_tac(@list.List([]))
  let t1055 = @simp.asm_rewrite_tac(@list.List([thm_store.get("ABSOLUTELY_REAL_INTEGRABLE_TRANSLATION_UNIV")]))
  let t1054 = @tactics.match_mp_tac(thm_store.get("FOURIER_SIN_ABSINT"))
  let t1056 = @tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(u : Real) - pi / (a : Real) == u + -(pi / a)"))])), t1054), t1055)
  let t1053 = @simp.asm_rewrite_tac(@list.List([]))
  let t1057 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FOURIER_SIN_ABSINT")), t1053), t1056])
  let t1052 = @tactics.match_mp_tac(@realanalysis.thm("ABSOLUTELY_REAL_INTEGRABLE_IMP_INTEGRABLE"))
  let t1051 = @tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRAL_SUB"))
  let t1058 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_SUB_RDISTRIB")])), t1051), @tactics.conj_tac), t1052), t1057), @tactics.all_tac])
  let t1050 = @tactics.subgoal_then(@term_syntax.parse_term("real_integral(UNIV, (u : Real) => ((H : (Real) -> Real)(u) - H(u - pi / (a : Real))) * sin(a * u)) == real_integral(UNIV, (u : Real) => H(u) * sin(a * u)) - real_integral(UNIV, (u : Real) => H(u - pi / a) * sin(a * u))"), (x1047 : @kernel.Thm) => @tactics.subst1_tac(x1047))
  let t1046 = @simp.asm_rewrite_tac(@list.List([]))
  let t1044 = @term_syntax.parse_term("(a : Real)")
  let t1045 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(H : (Real) -> Real)"), t1044]), thm_store.get("FOURIER_SIN_HALF_PERIOD")))
  let t1060 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1045), t1046), @tactics.disch_tac), t1050), t1058), t1059), @calc_rat.real_arith_tac)
  thm_store.set("FOURIER_SIN_DOUBLE", @tactics.prove(@term_syntax.parse_term("∀ H : (Real) -> Real, ∀ a : Real, !(a == real_of_num(0)) && absolutely_real_integrable_on(H, UNIV) → real_of_num(2) * real_integral(UNIV, (u : Real) => H(u) * sin(a * u)) == real_integral(UNIV, (u : Real) => (H(u) - H(u - pi / a)) * sin(a * u))"), t1060))
}

///|
/// FOURIER_SIN_DIFF_BOUND
fn step_67() -> Unit raise {
  let t1081 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_POS"), @transcendentals.thm("SIN_BOUND")]))
  let t1080 = @tactics.match_mp_tac(@real.thm("REAL_LE_LMUL"))
  let t1079 = @simp.gen_rewrite_tac(fn(x1076 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s1077 = @equal.rand_conv(x1076)
    fn(x1078 : @kernel.Term) -> @kernel.Thm raise {
      s1077(x1078)
    }
  }, @list.List([@equal.gsym(@realarith.thm("REAL_MUL_RID"))]))
  let t1075 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_MUL")]))
  let t1082 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(u : Real)")), @tactics.disch_tac), t1075), t1079), t1080), t1081)
  let t1074 = @simp.asm_rewrite_tac(@list.List([]))
  let t1073 = @tactics.match_mp_tac(@realanalysis.thm("ABSOLUTELY_REAL_INTEGRABLE_ABS"))
  let t1083 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("ABSOLUTELY_REAL_INTEGRABLE_IMP_INTEGRABLE")), t1073), t1074)
  let t1072 = @simp.asm_rewrite_tac(@list.List([]))
  let t1071 = @tactics.match_mp_tac(thm_store.get("FOURIER_SIN_ABSINT"))
  let t1084 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("ABSOLUTELY_REAL_INTEGRABLE_IMP_INTEGRABLE")), t1071), t1072), t1083, t1082])
  let t1070 = @tactics.repeat_tac(@tactics.conj_tac)
  let t1068 = @simp.asm_rewrite_tac(@list.List([thm_store.get("ABSOLUTELY_REAL_INTEGRABLE_TRANSLATION_UNIV")]))
  let t1067 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(u : Real) - pi / (a : Real) == u + -(pi / a)"))]))
  let t1066 = @simp.asm_rewrite_tac(@list.List([]))
  let t1069 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("ABSOLUTELY_REAL_INTEGRABLE_SUB")), t1066), t1067), t1068), @tactics.all_tac])
  let t1065 = @tactics.subgoal_then(@term_syntax.parse_term("absolutely_real_integrable_on((u : Real) => (H : (Real) -> Real)(u) - H(u - pi / (a : Real)), UNIV)"), (x1062 : @kernel.Thm) => @tactics.assume_tac(x1062))
  let t1061 = @tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRAL_ABS_BOUND_INTEGRAL"))
  let t1085 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1061), t1065), t1069), t1070), t1084)
  thm_store.set("FOURIER_SIN_DIFF_BOUND", @tactics.prove(@term_syntax.parse_term("∀ H : (Real) -> Real, ∀ a : Real, absolutely_real_integrable_on(H, UNIV) → abs(real_integral(UNIV, (u : Real) => (H(u) - H(u - pi / a)) * sin(a * u))) <= real_integral(UNIV, (u : Real) => abs(H(u) - H(u - pi / a)))"), t1085))
}

///|
/// RIEMANN_LEBESGUE_RLINE
fn step_68() -> Unit raise {
  let t1154 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(u : Real) + -(pi / (a : Real)) == u - pi / a"))]))
  let t1153 = @tactics.x_gen_tac(@term_syntax.parse_term("(u : Real)"))
  let t1155 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRAL_EQ")), t1153), @tactics.disch_tac), t1154), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1152 = @tactics.subgoal_then(@term_syntax.parse_term("real_integral(UNIV, (u : Real) => abs((H : (Real) -> Real)(u) - H(u - pi / (a : Real)))) == real_integral(UNIV, (u : Real) => abs(H(u + -(pi / a)) - H(u)))"), (x1149 : @kernel.Thm) => @tactics.assume_tac(x1149))
  let t1148 = @simp.asm_rewrite_tac(@list.List([]))
  let t1146 = @term_syntax.parse_term("(a : Real)")
  let t1147 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(H : (Real) -> Real)"), t1146]), thm_store.get("FOURIER_SIN_DIFF_BOUND")))
  let t1145 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_IMP_NZ")]))
  let t1143 = @term_syntax.parse_term("(a : Real)")
  let t1144 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(H : (Real) -> Real)"), t1143]), thm_store.get("FOURIER_SIN_DOUBLE")))
  let t1142 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (p : Real) → abs(p) == p"))]))
  let t1140 = @simp.asm_rewrite_tac(@list.List([@transcendentals.thm("PI_POS")]))
  let t1141 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LT_DIV")), t1140), @tactics.all_tac])
  let t1139 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < pi / (a : Real)"), (x1136 : @kernel.Thm) => @tactics.assume_tac(x1136))
  let t1135 = @simp.rewrite_tac(@list.List([@real.thm("REAL_SUB_RZERO"), @calc_int.thm("REAL_ABS_NEG")]))
  let t1131 = @term_syntax.parse_term("-(pi / (a : Real))")
  let t1134 = @tactics.first_x_assum(fn(x1133 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x1132 : @kernel.Thm) => @bool.spec(t1131, x1132))(x1133))
  })
  let t1127 = @simp.rewrite_tac(@list.List([@real.thm("REAL_SUB_RZERO")]))
  let t1124 = @tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_LMUL")), @calc_rat.asm_real_arith_tac)
  let t1125 = @list.List([@tactics.then_tac(@simp.asm_simp_tac(@list.List([@realax.thm("REAL_ADD_LDISTRIB"), @real.thm("REAL_DIV_LMUL"), @real.thm("REAL_LT_IMP_NZ")])), @calc_rat.asm_real_arith_tac), t1124])
  let t1123 = @tactics.exists_tac(@term_syntax.parse_term("(d : Real) * (pi / d + real_of_num(1))"))
  let t1122 = @tactics.match_mp_tac(@realarith.thm("REAL_LTE_TRANS"))
  let t1126 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_LDIV_EQ")])), t1122), t1123), @tactics.conj_tac), t1125), @tactics.all_tac])
  let t1121 = @tactics.subgoal_then(@term_syntax.parse_term("pi / (a : Real) < (d : Real)"), (x1118 : @kernel.Thm) => @tactics.assume_tac(x1118))
  let t1115 = @simp.asm_rewrite_tac(@list.List([@transcendentals.thm("PI_POS")]))
  let t1116 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LT_DIV")), t1115), @calc_rat.asm_real_arith_tac])
  let t1114 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < pi / (d : Real)"), (x1111 : @kernel.Thm) => @tactics.mp_tac(x1111))
  let t1117 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@transcendentals.thm("PI_POS")), t1114), t1116), @tactics.all_tac])
  let t1110 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (a : Real)"), (x1107 : @kernel.Thm) => @tactics.assume_tac(x1107))
  let t1106 = @simp.rewrite_tac(@list.List([@realax.thm("real_ge")]))
  let t1105 = @tactics.x_gen_tac(@term_syntax.parse_term("(a : Real)"))
  let t1104 = @tactics.exists_tac(@term_syntax.parse_term("pi / (d : Real) + real_of_num(1)"))
  let t1103 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d : Real)"))(@tactics.strip_assume_tac))
  let t1102 = @simp.asm_rewrite_tac(@list.List([]))
  let t1098 = @term_syntax.parse_term("(e : Real)")
  let t1101 = @tactics.disch_then(fn(x1100 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x1099 : @kernel.Thm) => @bool.spec(t1098, x1099))(x1100))
  })
  let t1094 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_ATREAL")]))
  let t1091 = @drule.match_mp(thm_store.get("REAL_TRANSLATION_CONTINUITY"))
  let t1093 = @tactics.first_assum(fn(x1092 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t1091(x1092))
  })
  let t1087 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t1086 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_AT_POSINFINITY")]))
  let t1156 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1086), t1087), @tactics.disch_tac), t1093), t1094), t1101), t1102), t1103), t1104), t1105), t1106), @tactics.disch_tac), t1110), t1117), t1121), t1126), t1127), t1134), t1135), t1139), t1141), t1142), @tactics.disch_tac), t1144), t1145), @tactics.disch_tac), t1147), t1148), @tactics.disch_tac), t1152), t1155), @calc_rat.asm_real_arith_tac)
  thm_store.set("RIEMANN_LEBESGUE_RLINE", @tactics.prove(@term_syntax.parse_term("∀ H : (Real) -> Real, absolutely_real_integrable_on(H, UNIV) → op_minus_minus_minus_gt((a : Real) => real_integral(UNIV, (u : Real) => H(u) * sin(a * u)), real_of_num(0), at_posinfinity)"), t1156))
}

///|
/// STRIP_MEASURABLE
fn step_69() -> Unit raise {
  let t1160 = @simp.rewrite_tac(@list.List([@measure.thm("LEBESGUE_MEASURABLE_PCROSS"), @measure.thm("LEBESGUE_MEASURABLE_INTERVAL"), @measure.thm("LEBESGUE_MEASURABLE_UNIV")]))
  let t1161 = @list.List([@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @cart.thm("FORALL_PASTECART"), @sets.thm("IN_ELIM_THM"), @cart.thm("PASTECART_IN_PCROSS"), @cart.thm("FSTCART_PASTECART"), @sets.thm("IN_UNIV"), @topology.thm("IN_INTERVAL_1"), @misc.thm("IN_REAL_INTERVAL"), @vectors.thm("LIFT_DROP")])), t1160])
  let t1162 = @tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @tactics.subgoal_then(@term_syntax.parse_term("{(z : Cart[Real, Finite_sum[Unit, Unit]]) | IN(drop(fstcart(z)), real_interval([(-(a : Real), a)]))} == PCROSS(interval([(lift(-a), lift(a))]), UNIV)"), (x1157 : @kernel.Thm) => @tactics.subst1_tac(x1157))), t1161)
  thm_store.set("STRIP_MEASURABLE", @tactics.prove(@term_syntax.parse_term("∀ a : Real, lebesgue_measurable({(z : Cart[Real, Finite_sum[Unit, Unit]]) | IN(drop(fstcart(z)), real_interval([(-a, a)]))})"), t1162))
}

///|
/// CEXP_FST_CONTINUOUS
fn step_70() -> Unit raise {
  let t1173 = @simp.rewrite_tac(@list.List([@vectors.thm("LINEAR_FSTCART")]))
  let t1172 = @tactics.match_mp_tac(@topology.thm("LINEAR_CONTINUOUS_ON"))
  let t1171 = @tactics.match_mp_tac(@canal.thm("CONTINUOUS_ON_CX_DROP"))
  let t1170 = @simp.rewrite_tac(@list.List([@topology.thm("CONTINUOUS_ON_CONST")]))
  let t1169 = @tactics.match_mp_tac(@canal.thm("CONTINUOUS_ON_COMPLEX_MUL"))
  let t1168 = @simp.rewrite_tac(@list.List([@transcendentals.thm("CONTINUOUS_ON_CEXP")]))
  let t1167 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_COMPOSE"))
  let t1166 = @list.List([@simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @complexes.thm("COMPLEX_MUL_ASSOC")])), @tactics.all_tac])
  let t1174 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @tactics.subgoal_then(@term_syntax.parse_term("((z : Cart[Real, Finite_sum[Unit, Unit]]) => cexp(ii * (Cx((x : Real)) * Cx(drop(fstcart(z)))))) == o(cexp, (z : Cart[Real, Finite_sum[Unit, Unit]]) => ii * Cx(x) * Cx(drop(fstcart(z))))"), (x1163 : @kernel.Thm) => @tactics.subst1_tac(x1163))), t1166), t1167), t1168), t1169), t1170), t1171), t1172), t1173)
  thm_store.set("CEXP_FST_CONTINUOUS", @tactics.prove(@term_syntax.parse_term("∀ x : Real, continuous_on((z : Cart[Real, Finite_sum[Unit, Unit]]) => cexp(ii * (Cx(x) * Cx(drop(fstcart(z))))), UNIV)"), t1174))
}

///|
/// CEXP_FSTSND_CONTINUOUS
fn step_71() -> Unit raise {
  let t1187 = @simp.rewrite_tac(@list.List([@vectors.thm("LINEAR_FSTCART"), @vectors.thm("LINEAR_SNDCART")]))
  let t1186 = @tactics.match_mp_tac(@topology.thm("LINEAR_CONTINUOUS_ON"))
  let t1185 = @tactics.match_mp_tac(@canal.thm("CONTINUOUS_ON_CX_DROP"))
  let t1184 = @tactics.match_mp_tac(@canal.thm("CONTINUOUS_ON_COMPLEX_MUL"))
  let t1183 = @simp.rewrite_tac(@list.List([@topology.thm("CONTINUOUS_ON_CONST")]))
  let t1182 = @tactics.match_mp_tac(@canal.thm("CONTINUOUS_ON_COMPLEX_MUL"))
  let t1181 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_NEG"))
  let t1180 = @simp.rewrite_tac(@list.List([@transcendentals.thm("CONTINUOUS_ON_CEXP")]))
  let t1179 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_COMPOSE"))
  let t1178 = @list.List([@simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")])), @tactics.all_tac])
  let t1188 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("((z : Cart[Real, Finite_sum[Unit, Unit]]) => cexp(-(ii * (Cx(drop(fstcart(z))) * Cx(drop(sndcart(z))))))) == o(cexp, (z : Cart[Real, Finite_sum[Unit, Unit]]) => -(ii * (Cx(drop(fstcart(z))) * Cx(drop(sndcart(z))))))"), (x1175 : @kernel.Thm) => @tactics.subst1_tac(x1175)), t1178), t1179), t1180), t1181), t1182), t1183), t1184), @tactics.conj_tac), t1185), t1186), t1187)
  thm_store.set("CEXP_FSTSND_CONTINUOUS", @tactics.prove(@term_syntax.parse_term("continuous_on((z : Cart[Real, Finite_sum[Unit, Unit]]) => cexp(-(ii * (Cx(drop(fstcart(z))) * Cx(drop(sndcart(z)))))), UNIV)"), t1188))
}

///|
/// STRIP_INTEGRAND_MEASURABLE
fn step_72() -> Unit raise {
  let t1200 = @simp.asm_rewrite_tac(@list.List([@trivia.thm("o_DEF"), @class.thm("ETA_AX")]))
  let t1199 = @bool.ispec(@term_syntax.parse_term("(z : Cart[Real, Unit]) => (f : (Real) -> Cart[Real, 2])(drop(z))"), @measure.thm("MEASURABLE_ON_COMPOSE_SNDCART"))
  let t1197 = @term_syntax.parse_type("N")
  let t1198 = (@term_syntax.parse_type("1"), t1197)
  let t1196 = @term_syntax.parse_type("M")
  let t1201 = @tactics.then_tac(@tactics.mp_tac(@kernel.inst_type(@list.List([(@term_syntax.parse_type("1"), t1196), t1198]), t1199)), t1200)
  let t1195 = @simp.rewrite_tac(@list.List([thm_store.get("CEXP_FSTSND_CONTINUOUS")]))
  let t1202 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@measure.thm("CONTINUOUS_IMP_MEASURABLE_ON")), t1195), t1201])
  let t1194 = @tactics.match_mp_tac(@realanalysis.thm("MEASURABLE_ON_COMPLEX_MUL"))
  let t1192 = @simp.rewrite_tac(@list.List([thm_store.get("CEXP_FST_CONTINUOUS")]))
  let t1193 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@measure.thm("CONTINUOUS_IMP_MEASURABLE_ON")), t1192), @tactics.all_tac])
  let t1191 = @tactics.match_mp_tac(@realanalysis.thm("MEASURABLE_ON_COMPLEX_MUL"))
  let t1190 = @simp.rewrite_tac(@list.List([thm_store.get("STRIP_MEASURABLE"), @measure.thm("MEASURABLE_ON_0")]))
  let t1189 = @tactics.match_mp_tac(@measure.thm("MEASURABLE_ON_CASES"))
  let t1203 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1189), t1190), t1191), @tactics.conj_tac), t1193), t1194), @tactics.conj_tac), t1202)
  thm_store.set("STRIP_INTEGRAND_MEASURABLE", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ a : Real, ∀ x : Real, measurable_on((z : Cart[Real, Unit]) => f(drop(z)), UNIV) → measurable_on((z : Cart[Real, Finite_sum[Unit, Unit]]) => if IN(drop(fstcart(z)), real_interval([(-a, a)])) { cexp(ii * (Cx(x) * Cx(drop(fstcart(z))))) * (cexp(-(ii * (Cx(drop(fstcart(z))) * Cx(drop(sndcart(z)))))) * f(drop(sndcart(z)))) } else { vec(0) }, UNIV)"), t1203))
}

///|
/// STRIP_INTEGRAND_NORM
fn step_73() -> Unit raise {
  let t1213 = @simp.rewrite_tac(@list.List([thm_store.get("FOURIER_KERNEL_NORM")]))
  let t1211 = @simp.rewrite_tac(@list.List([@transcendentals.thm("NORM_CEXP_II")]))
  let t1212 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.thm("CX_MUL")])), @complexes.simple_complex_arith_tac), t1211])
  let t1214 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("ii * (Cx((x : Real)) * Cx((y : Real))) == ii * Cx(x * y)"), (x1208 : @kernel.Thm) => @tactics.subst1_tac(x1208)), t1212), t1213])
  let t1207 = @tactics.subgoal_then(@term_syntax.parse_term("norm(cexp(ii * (Cx((x : Real)) * Cx((y : Real))))) == real_of_num(1) && norm(cexp(-(ii * (Cx(y) * Cx((t : Real)))))) == real_of_num(1)"), fn(x1205 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x1205
    @simp.rewrite_tac(@list.List([th, @realax.thm("REAL_MUL_LID")]))
  })
  let t1204 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_MUL")]))
  let t1215 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1204), t1207), @tactics.conj_tac), t1214)
  thm_store.set("STRIP_INTEGRAND_NORM", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, ∀ t : Real, ∀ f : (Real) -> Cart[Real, 2], norm(cexp(ii * (Cx(x) * Cx(y))) * (cexp(-(ii * (Cx(y) * Cx(t)))) * f(t))) == norm(f(t))"), t1215))
}

///|
/// FOURIER_MODULATION_ABSINT
fn step_74() -> Unit raise {
  let t1241 = @simp.rewrite_tac(@list.List([@transcendentals.thm("NORM_CEXP_II")]))
  let t1240 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.thm("CX_NEG"), @complexes.thm("CX_MUL")])), @complexes.simple_complex_arith_tac), @tactics.all_tac])
  let t1239 = @tactics.subgoal_then(@term_syntax.parse_term("-(ii * (Cx((d : Real)) * Cx(drop((y : Cart[Real, Unit]))))) == ii * Cx(-(d * drop(y)))"), (x1236 : @kernel.Thm) => @tactics.subst1_tac(x1236))
  let t1235 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, Unit])"))
  let t1234 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t1242 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@topology.thm("bounded"), @sets.thm("FORALL_IN_IMAGE")])), t1234), t1235), t1239), t1240), t1241), @calc_rat.real_arith_tac)
  let t1233 = @simp.rewrite_tac(@list.List([@topology.thm("CONTINUOUS_ON_ID")]))
  let t1232 = @tactics.match_mp_tac(@canal.thm("CONTINUOUS_ON_CX_DROP"))
  let t1231 = @simp.rewrite_tac(@list.List([@topology.thm("CONTINUOUS_ON_CONST")]))
  let t1230 = @tactics.match_mp_tac(@canal.thm("CONTINUOUS_ON_COMPLEX_MUL"))
  let t1229 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_NEG"))
  let t1228 = @simp.rewrite_tac(@list.List([@transcendentals.thm("CONTINUOUS_ON_CEXP")]))
  let t1227 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_COMPOSE"))
  let t1226 = @list.List([@simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @complexes.thm("COMPLEX_MUL_ASSOC")])), @tactics.all_tac])
  let t1225 = @tactics.subgoal_then(@term_syntax.parse_term("((y : Cart[Real, Unit]) => cexp(-(ii * (Cx((d : Real)) * Cx(drop(y)))))) == o(cexp, (y : Cart[Real, Unit]) => -(ii * Cx(d) * Cx(drop(y))))"), (x1222 : @kernel.Thm) => @tactics.subst1_tac(x1222))
  let t1243 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@measure.thm("CONTINUOUS_IMP_MEASURABLE_ON")), t1225), t1226), t1227), t1228), t1229), t1230), t1231), t1232), t1233), t1242])
  let t1221 = @tactics.disch_then(@tactics.match_mp_tac)
  let t1220 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("BILINEAR_COMPLEX_MUL")]))
  let t1216 = @term_syntax.parse_term("(UNIV : (Cart[Real, Unit]) -> Bool)")
  let t1217 = @term_syntax.parse_term("(y : Cart[Real, Unit]) => (f : (Real) -> Cart[Real, 2])(drop(y))")
  let t1218 = @term_syntax.parse_term("(y : Cart[Real, Unit]) => cexp(-(ii * (Cx((d : Real)) * Cx(drop(y)))))")
  let t1219 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("complex_mul"), t1218, t1217, t1216]), @measure.thm("ABSOLUTELY_INTEGRABLE_BOUNDED_MEASURABLE_PRODUCT")))
  let t1244 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1219), t1220), t1221), @tactics.conj_tac), t1243)
  thm_store.set("FOURIER_MODULATION_ABSINT", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ d : Real, absolutely_integrable_on((z : Cart[Real, Unit]) => f(drop(z)), UNIV) → absolutely_integrable_on((y : Cart[Real, Unit]) => cexp(-(ii * (Cx(d) * Cx(drop(y))))) * f(drop(y)), UNIV)"), t1244))
}

///|
/// STRIP_SLICE_ABSINT
fn step_75() -> Unit raise {
  let t1249 = @simp.asm_simp_tac(@list.List([thm_store.get("FOURIER_MODULATION_ABSINT")]))
  let t1248 = @tactics.match_mp_tac(@canal.thm("ABSOLUTELY_INTEGRABLE_COMPLEX_LMUL"))
  let t1247 = @simp.asm_rewrite_tac(@list.List([@integration.thm("ABSOLUTELY_INTEGRABLE_0")]))
  let t1246 = @class.asm_cases_tac(@term_syntax.parse_term("IN(drop((x0 : Cart[Real, Unit])), real_interval([(-(a : Real), a)]))"))
  let t1245 = @simp.rewrite_tac(@list.List([@cart.thm("FSTCART_PASTECART"), @cart.thm("SNDCART_PASTECART")]))
  let t1250 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1245), t1246), t1247), t1248), t1249)
  thm_store.set("STRIP_SLICE_ABSINT", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ a : Real, ∀ x : Real, ∀ x0 : Cart[Real, Unit], absolutely_integrable_on((z : Cart[Real, Unit]) => f(drop(z)), UNIV) → absolutely_integrable_on((y : Cart[Real, Unit]) => if IN(drop(fstcart(pastecart(x0, y))), real_interval([(-a, a)])) { cexp(ii * (Cx(x) * Cx(drop(fstcart(pastecart(x0, y)))))) * (cexp(-(ii * (Cx(drop(fstcart(pastecart(x0, y)))) * Cx(drop(sndcart(pastecart(x0, y))))))) * f(drop(sndcart(pastecart(x0, y))))) } else { vec(0) }, UNIV)"), t1250))
}

///|
/// STRIP_INNER_NORM_INTEGRAL
fn step_76() -> Unit raise {
  let t1253 = @simp.rewrite_tac(@list.List([thm_store.get("STRIP_INTEGRAND_NORM")]))
  let t1252 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("NORM_0"), @vectors.thm("LIFT_NUM"), @integration.thm("INTEGRAL_0")]))
  let t1251 = @simp.rewrite_tac(@list.List([@cart.thm("FSTCART_PASTECART"), @cart.thm("SNDCART_PASTECART")]))
  let t1254 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1251), @class.cond_cases_tac), t1252), t1253)
  thm_store.set("STRIP_INNER_NORM_INTEGRAL", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ a : Real, ∀ x : Real, ∀ x0 : Cart[Real, Unit], integral(UNIV, (y : Cart[Real, Unit]) => lift(norm(if IN(drop(fstcart(pastecart(x0, y))), real_interval([(-a, a)])) { cexp(ii * (Cx(x) * Cx(drop(fstcart(pastecart(x0, y)))))) * (cexp(-(ii * (Cx(drop(fstcart(pastecart(x0, y)))) * Cx(drop(sndcart(pastecart(x0, y))))))) * f(drop(sndcart(pastecart(x0, y))))) } else { vec(0) }))) == (if IN(drop(x0), real_interval([(-a, a)])) { integral(UNIV, (y : Cart[Real, Unit]) => lift(norm(f(drop(y))))) } else { vec(0) })"), t1254))
}

///|
/// STRIP_STEP_INTEGRABLE
fn step_77() -> Unit raise {
  let t1256 = @simp.rewrite_tac(@list.List([@integration.thm("INTEGRABLE_RESTRICT_UNIV"), @integration.thm("INTEGRABLE_CONST")]))
  let t1255 = @simp.once_rewrite_tac(@list.List([@meson.meson(@list.List([@topology.thm("IN_INTERVAL_1"), @misc.thm("IN_REAL_INTERVAL"), @vectors.thm("LIFT_DROP")]), @term_syntax.parse_term("(if IN(drop((x0 : Cart[Real, Unit])), real_interval([(-(a : Real), a)])) { (C : Cart[Real, Unit]) } else { vec(0) }) == (if IN(x0, interval([(lift(-a), lift(a))])) { C } else { vec(0) })"))]))
  let t1257 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1255), t1256)
  thm_store.set("STRIP_STEP_INTEGRABLE", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ C : Cart[Real, Unit], integrable_on((x0 : Cart[Real, Unit]) => if IN(drop(x0), real_interval([(-a, a)])) { C } else { vec(0) }, UNIV)"), t1257))
}

///|
/// STRIP_INTEGRAND_ABSINT
fn step_78() -> Unit raise {
  let t1272 = @simp.asm_rewrite_tac(@list.List([thm_store.get("STRIP_INNER_NORM_INTEGRAL"), thm_store.get("STRIP_STEP_INTEGRABLE")]))
  let t1271 = @simp.asm_simp_tac(@list.List([thm_store.get("STRIP_SLICE_ABSINT")]))
  let t1270 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM"), @sets.thm("NOT_IN_EMPTY")]))
  let t1273 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("{(x : Cart[Real, Unit]) | !absolutely_integrable_on((y : Cart[Real, Unit]) => if IN(drop(fstcart(pastecart(x, y))), real_interval([(-(a : Real), a)])) { cexp(ii * (Cx((w : Real)) * Cx(drop(fstcart(pastecart(x, y)))))) * (cexp(-(ii * (Cx(drop(fstcart(pastecart(x, y)))) * Cx(drop(sndcart(pastecart(x, y))))))) * (f : (Real) -> Cart[Real, 2])(drop(sndcart(pastecart(x, y))))) } else { vec(0) }, UNIV)} == {}"), fn(x1268 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x1268
    @simp.rewrite_tac(@list.List([th_1, @integration.thm("NEGLIGIBLE_EMPTY")]))
  }), t1270), t1271), t1272])
  let t1267 = @tactics.disch_then(fn(x1265 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x1265
    @simp.rewrite_tac(@list.List([th]))
  })
  let t1263 = @simp.asm_simp_tac(@list.List([@integration.thm("ABSOLUTELY_INTEGRABLE_IMP_INTEGRABLE"), @measure.thm("INTEGRABLE_IMP_MEASURABLE")]))
  let t1264 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("STRIP_INTEGRAND_MEASURABLE")), t1263), @tactics.all_tac])
  let t1259 = @term_syntax.parse_type("N")
  let t1260 = (@term_syntax.parse_type("1"), t1259)
  let t1258 = @term_syntax.parse_type("M")
  let t1261 = @kernel.inst_type(@list.List([(@term_syntax.parse_type("1"), t1258), t1260]), @measure.thm("FUBINI_TONELLI"))
  let t1262 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(z : Cart[Real, Finite_sum[Unit, Unit]]) => if IN(drop(fstcart(z)), real_interval([(-(a : Real), a)])) { cexp(ii * (Cx((w : Real)) * Cx(drop(fstcart(z))))) * (cexp(-(ii * (Cx(drop(fstcart(z))) * Cx(drop(sndcart(z)))))) * (f : (Real) -> Cart[Real, 2])(drop(sndcart(z)))) } else { vec(0) }"), t1261))
  let t1274 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1262), @tactics.ants_tac), t1264), t1267), @tactics.conj_tac), t1273)
  thm_store.set("STRIP_INTEGRAND_ABSINT", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ a : Real, ∀ w : Real, absolutely_integrable_on((z : Cart[Real, Unit]) => f(drop(z)), UNIV) → absolutely_integrable_on((z : Cart[Real, Finite_sum[Unit, Unit]]) => if IN(drop(fstcart(z)), real_interval([(-a, a)])) { cexp(ii * (Cx(w) * Cx(drop(fstcart(z))))) * (cexp(-(ii * (Cx(drop(fstcart(z))) * Cx(drop(sndcart(z)))))) * f(drop(sndcart(z)))) } else { vec(0) }, UNIV)"), t1274))
}

///|
/// STRIP_FUBINI_SWAP
fn step_79() -> Unit raise {
  let t1280 = @simp.asm_simp_tac(@list.List([thm_store.get("STRIP_INTEGRAND_ABSINT")]))
  let t1276 = @term_syntax.parse_type("N")
  let t1277 = (@term_syntax.parse_type("1"), t1276)
  let t1275 = @term_syntax.parse_type("M")
  let t1278 = @kernel.inst_type(@list.List([(@term_syntax.parse_type("1"), t1275), t1277]), @measure.thm("FUBINI_INTEGRAL_SWAP"))
  let t1279 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(z : Cart[Real, Finite_sum[Unit, Unit]]) => if IN(drop(fstcart(z)), real_interval([(-(a : Real), a)])) { cexp(ii * (Cx((w : Real)) * Cx(drop(fstcart(z))))) * (cexp(-(ii * (Cx(drop(fstcart(z))) * Cx(drop(sndcart(z)))))) * (f : (Real) -> Cart[Real, 2])(drop(sndcart(z)))) } else { vec(0) }"), t1278))
  let t1281 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1279), t1280)
  thm_store.set("STRIP_FUBINI_SWAP", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ a : Real, ∀ w : Real, absolutely_integrable_on((z : Cart[Real, Unit]) => f(drop(z)), UNIV) → integral(UNIV, (x : Cart[Real, Unit]) => integral(UNIV, (y : Cart[Real, Unit]) => if IN(drop(fstcart(pastecart(x, y))), real_interval([(-a, a)])) { cexp(ii * (Cx(w) * Cx(drop(fstcart(pastecart(x, y)))))) * (cexp(-(ii * (Cx(drop(fstcart(pastecart(x, y)))) * Cx(drop(sndcart(pastecart(x, y))))))) * f(drop(sndcart(pastecart(x, y))))) } else { vec(0) })) == integral(UNIV, (y : Cart[Real, Unit]) => integral(UNIV, (x : Cart[Real, Unit]) => if IN(drop(fstcart(pastecart(x, y))), real_interval([(-a, a)])) { cexp(ii * (Cx(w) * Cx(drop(fstcart(pastecart(x, y)))))) * (cexp(-(ii * (Cx(drop(fstcart(pastecart(x, y)))) * Cx(drop(sndcart(pastecart(x, y))))))) * f(drop(sndcart(pastecart(x, y))))) } else { vec(0) }))"), t1281))
}

///|
/// LHS_INNER
fn step_80() -> Unit raise {
  let t1292 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_LID")]))
  let t1291 = @tactics.mp_tac(@transcendentals.thm("PI_POS"))
  let t1290 = @tactics.match_mp_tac(@real.thm("SQRT_POS_LT"))
  let t1289 = @tactics.match_mp_tac(@real.thm("REAL_LT_IMP_NZ"))
  let t1288 = @simp.rewrite_tac(@list.List([@complexes.thm("CX_INJ")]))
  let t1293 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@complexes.complex_field(@term_syntax.parse_term("!((z : Cart[Real, 2]) == Cx(real_of_num(0))) → z * (Cx(real_of_num(1)) / z) == Cx(real_of_num(1))"))), t1288), t1289), t1290), t1291), @calc_rat.real_arith_tac), t1292])
  let t1287 = @tactics.subgoal_then(@term_syntax.parse_term("Cx(sqrt(real_of_num(2) * pi)) * (Cx(real_of_num(1)) / Cx(sqrt(real_of_num(2) * pi))) == Cx(real_of_num(1))"), (x1284 : @kernel.Thm) => @tactics.subst1_tac(x1284))
  let t1283 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_ASSOC")]))
  let t1282 = @simp.rewrite_tac(@list.List([thm_store.get("fourier")]))
  let t1294 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1282), t1283), t1287), t1293)
  thm_store.set("LHS_INNER", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ x0 : Cart[Real, Unit], integral(UNIV, (y : Cart[Real, Unit]) => cexp(-(ii * (Cx(drop(x0)) * Cx(drop(y))))) * f(drop(y))) == Cx(sqrt(real_of_num(2) * pi)) * fourier(f, drop(x0))"), t1294))
}

///|
/// CEXP_COMBINE
fn step_81() -> Unit raise {
  let t1296 = @simp.rewrite_tac(@list.List([@complexes.thm("CX_SUB")]))
  let t1295 = @simp.rewrite_tac(@list.List([@equal.gsym(@transcendentals.thm("CEXP_ADD"))]))
  let t1297 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1295), @tactics.ap_term_tac), t1296), @complexes.simple_complex_arith_tac)
  thm_store.set("CEXP_COMBINE", @tactics.prove(@term_syntax.parse_term("∀ w : Real, ∀ t : Real, ∀ x : Real, cexp(ii * (Cx(w) * Cx(x))) * cexp(-(ii * (Cx(x) * Cx(t)))) == cexp(ii * (Cx(w - t) * Cx(x)))"), t1297))
}

///|
/// CEXP_RESTRICT_INTEGRABLE
fn step_82() -> Unit raise {
  let t1316 = @simp.rewrite_tac(@list.List([@topology.thm("CONTINUOUS_ON_ID")]))
  let t1315 = @tactics.match_mp_tac(@canal.thm("CONTINUOUS_ON_CX_DROP"))
  let t1314 = @simp.rewrite_tac(@list.List([@topology.thm("CONTINUOUS_ON_CONST")]))
  let t1313 = @tactics.match_mp_tac(@canal.thm("CONTINUOUS_ON_COMPLEX_MUL"))
  let t1312 = @simp.rewrite_tac(@list.List([@transcendentals.thm("CONTINUOUS_ON_CEXP")]))
  let t1311 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_COMPOSE"))
  let t1310 = @list.List([@simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @complexes.thm("COMPLEX_MUL_ASSOC")])), @tactics.all_tac])
  let t1309 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Cart[Real, Unit]) => cexp(ii * (Cx((b : Real)) * Cx(drop(x))))) == o(cexp, (x : Cart[Real, Unit]) => ii * Cx(b) * Cx(drop(x)))"), (x1306 : @kernel.Thm) => @tactics.subst1_tac(x1306))
  let t1305 = @tactics.match_mp_tac(@integration.thm("INTEGRABLE_CONTINUOUS"))
  let t1304 = @simp.rewrite_tac(@list.List([@integration.thm("INTEGRABLE_RESTRICT_UNIV")]))
  let t1302 = @simp.rewrite_tac(@list.List([@topology.thm("IN_INTERVAL_1"), @misc.thm("IN_REAL_INTERVAL"), @vectors.thm("LIFT_DROP")]))
  let t1303 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @tactics.gen_tac), t1302), @tactics.all_tac])
  let t1301 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Cart[Real, Unit]) => if IN(drop(x), real_interval([(-(a : Real), a)])) { cexp(ii * (Cx((b : Real)) * Cx(drop(x)))) } else { vec(0) }) == ((x : Cart[Real, Unit]) => if IN(x, interval([(lift(-a), lift(a))])) { cexp(ii * (Cx(b) * Cx(drop(x)))) } else { vec(0) })"), (x1298 : @kernel.Thm) => @tactics.subst1_tac(x1298))
  let t1317 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1301), t1303), t1304), t1305), t1309), t1310), t1311), t1312), t1313), t1314), t1315), t1316)
  thm_store.set("CEXP_RESTRICT_INTEGRABLE", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, integrable_on((x : Cart[Real, Unit]) => if IN(drop(x), real_interval([(-a, a)])) { cexp(ii * (Cx(b) * Cx(drop(x)))) } else { vec(0) }, UNIV)"), t1317))
}

///|
/// CEXP_RESTRICT_INTEGRAL
fn step_83() -> Unit raise {
  let t1325 = @simp.asm_simp_tac(@list.List([thm_store.get("CEXP_INTERVAL_INTEGRAL")]))
  let t1324 = @simp.rewrite_tac(@list.List([@integration.thm("INTEGRAL_RESTRICT_UNIV")]))
  let t1322 = @simp.rewrite_tac(@list.List([@topology.thm("IN_INTERVAL_1"), @misc.thm("IN_REAL_INTERVAL"), @vectors.thm("LIFT_DROP")]))
  let t1323 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @tactics.gen_tac), t1322), @tactics.all_tac])
  let t1321 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Cart[Real, Unit]) => if IN(drop(x), real_interval([(-(a : Real), a)])) { cexp(ii * (Cx((b : Real)) * Cx(drop(x)))) } else { vec(0) }) == ((x : Cart[Real, Unit]) => if IN(x, interval([(lift(-a), lift(a))])) { cexp(ii * (Cx(b) * Cx(drop(x)))) } else { vec(0) })"), (x1318 : @kernel.Thm) => @tactics.subst1_tac(x1318))
  let t1326 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1321), t1323), t1324), t1325)
  thm_store.set("CEXP_RESTRICT_INTEGRAL", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, real_of_num(0) <= a && !(b == real_of_num(0)) → integral(UNIV, (x : Cart[Real, Unit]) => if IN(drop(x), real_interval([(-a, a)])) { cexp(ii * (Cx(b) * Cx(drop(x)))) } else { vec(0) }) == Cx(real_of_num(2) * (sin(a * b) / b))"), t1326))
}

///|
/// RHS_INNER
fn step_84() -> Unit raise {
  let t1337 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")]))
  let t1336 = @simp.asm_simp_tac(@list.List([thm_store.get("CEXP_RESTRICT_INTEGRAL")]))
  let t1335 = @simp.asm_simp_tac(@list.List([@canal.thm("INTEGRAL_COMPLEX_RMUL"), thm_store.get("CEXP_RESTRICT_INTEGRABLE")]))
  let t1333 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_VEC_0"), @complexes.thm("COMPLEX_MUL_LZERO")]))
  let t1334 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @class.cond_cases_tac), t1333), @tactics.all_tac])
  let t1332 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Cart[Real, Unit], (if IN(drop(x), real_interval([(-(a : Real), a)])) { cexp(ii * (Cx((w : Real) - (t : Real)) * Cx(drop(x)))) * (f : (Real) -> Cart[Real, 2])(t) } else { vec(0) }) == (if IN(drop(x), real_interval([(-a, a)])) { cexp(ii * (Cx(w - t) * Cx(drop(x)))) } else { vec(0) }) * f(t)"), fn(x1330 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x1330
    @simp.rewrite_tac(@list.List([th]))
  })
  let t1329 = @simp.rewrite_tac(@list.List([thm_store.get("CEXP_COMBINE")]))
  let t1328 = @simp.once_rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_ASSOC")]))
  let t1327 = @simp.rewrite_tac(@list.List([@cart.thm("FSTCART_PASTECART")]))
  let t1338 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1327), t1328), t1329), t1332), t1334), t1335), t1336), @tactics.ap_thm_tac), @tactics.ap_term_tac), @tactics.ap_term_tac), t1337)
  thm_store.set("RHS_INNER", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ a : Real, ∀ w : Real, ∀ t : Real, ∀ y : Cart[Real, Unit], real_of_num(0) <= a && !(w - t == real_of_num(0)) → integral(UNIV, (x : Cart[Real, Unit]) => if IN(drop(fstcart(pastecart(x, y))), real_interval([(-a, a)])) { cexp(ii * (Cx(w) * Cx(drop(fstcart(pastecart(x, y)))))) * (cexp(-(ii * (Cx(drop(fstcart(pastecart(x, y)))) * Cx(t)))) * f(t)) } else { vec(0) }) == Cx(real_of_num(2) * (sin((w - t) * a) / (w - t))) * f(t)"), t1338))
}

///|
/// LHS_OUTER_INTEGRAND
fn step_85() -> Unit raise {
  let t1352 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_ASSOC")]))
  let t1351 = @tactics.disch_then(fn(x1348 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x1348
    let t1350 = @equal.gsym(th)
    @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("COMPLEX_MUL_ASSOC")), t1350]))
  })
  let t1347 = @simp.rewrite_tac(@list.List([thm_store.get("LHS_INNER")]))
  let t1345 = @simp.asm_rewrite_tac(@list.List([]))
  let t1344 = @tactics.match_mp_tac(thm_store.get("FOURIER_MODULATION_ABSINT"))
  let t1346 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@integration.thm("ABSOLUTELY_INTEGRABLE_IMP_INTEGRABLE")), t1344), t1345), @tactics.all_tac])
  let t1341 = @term_syntax.parse_term("cexp(ii * (Cx((w : Real)) * Cx(drop((x : Cart[Real, Unit])))))")
  let t1342 = @term_syntax.parse_term("(UNIV : (Cart[Real, Unit]) -> Bool)")
  let t1343 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(y : Cart[Real, Unit]) => cexp(-(ii * (Cx(drop((x : Cart[Real, Unit]))) * Cx(drop(y))))) * (f : (Real) -> Cart[Real, 2])(drop(y))"), t1342, t1341]), @canal.thm("INTEGRAL_COMPLEX_LMUL")))
  let t1340 = @simp.rewrite_tac(@list.List([@integration.thm("INTEGRAL_0")]))
  let t1339 = @simp.rewrite_tac(@list.List([@cart.thm("FSTCART_PASTECART"), @cart.thm("SNDCART_PASTECART")]))
  let t1353 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1339), @class.cond_cases_tac), t1340), t1343), @tactics.ants_tac), t1346), t1347), t1351), t1352)
  thm_store.set("LHS_OUTER_INTEGRAND", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ a : Real, ∀ w : Real, ∀ x : Cart[Real, Unit], absolutely_integrable_on((z : Cart[Real, Unit]) => f(drop(z)), UNIV) → integral(UNIV, (y : Cart[Real, Unit]) => if IN(drop(fstcart(pastecart(x, y))), real_interval([(-a, a)])) { cexp(ii * (Cx(w) * Cx(drop(fstcart(pastecart(x, y)))))) * (cexp(-(ii * (Cx(drop(fstcart(pastecart(x, y)))) * Cx(drop(sndcart(pastecart(x, y))))))) * f(drop(sndcart(pastecart(x, y))))) } else { vec(0) }) == (if IN(drop(x), real_interval([(-a, a)])) { cexp(ii * (Cx(w) * Cx(drop(x)))) * (Cx(sqrt(real_of_num(2) * pi)) * fourier(f, drop(x))) } else { vec(0) })"), t1353))
}

///|
/// LHS_SIDE
fn step_86() -> Unit raise {
  let t1361 = @simp.rewrite_tac(@list.List([@integration.thm("INTEGRAL_RESTRICT_UNIV")]))
  let t1359 = @simp.rewrite_tac(@list.List([@topology.thm("IN_INTERVAL_1"), @misc.thm("IN_REAL_INTERVAL"), @vectors.thm("LIFT_DROP")]))
  let t1360 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @tactics.gen_tac), t1359), @tactics.all_tac])
  let t1358 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Cart[Real, Unit]) => if IN(drop(x), real_interval([(-(a : Real), a)])) { cexp(ii * (Cx((w : Real)) * Cx(drop(x)))) * (Cx(sqrt(real_of_num(2) * pi)) * fourier((f : (Real) -> Cart[Real, 2]), drop(x))) } else { vec(0) }) == ((x : Cart[Real, Unit]) => if IN(x, interval([(lift(-a), lift(a))])) { cexp(ii * (Cx(w) * Cx(drop(x)))) * (Cx(sqrt(real_of_num(2) * pi)) * fourier(f, drop(x))) } else { vec(0) })"), (x1355 : @kernel.Thm) => @tactics.subst1_tac(x1355))
  let t1354 = @simp.asm_simp_tac(@list.List([thm_store.get("LHS_OUTER_INTEGRAND")]))
  let t1362 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1354), t1358), t1360), t1361)
  thm_store.set("LHS_SIDE", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ a : Real, ∀ w : Real, absolutely_integrable_on((z : Cart[Real, Unit]) => f(drop(z)), UNIV) → integral(UNIV, (x : Cart[Real, Unit]) => integral(UNIV, (y : Cart[Real, Unit]) => if IN(drop(fstcart(pastecart(x, y))), real_interval([(-a, a)])) { cexp(ii * (Cx(w) * Cx(drop(fstcart(pastecart(x, y)))))) * (cexp(-(ii * (Cx(drop(fstcart(pastecart(x, y)))) * Cx(drop(sndcart(pastecart(x, y))))))) * f(drop(sndcart(pastecart(x, y))))) } else { vec(0) })) == integral(interval([(lift(-a), lift(a))]), (y : Cart[Real, Unit]) => cexp(ii * (Cx(w) * Cx(drop(y)))) * (Cx(sqrt(real_of_num(2) * pi)) * fourier(f, drop(y))))"), t1362))
}

///|
/// RHS_SIDE
fn step_87() -> Unit raise {
  let t1386 = @tactics.disch_then((x1383 : @kernel.Thm) => @tactics.accept_tac(x1383))
  let t1382 = @simp.asm_rewrite_tac(@list.List([]))
  let t1381 = @simp.gen_rewrite_tac(fn(x1378 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s1379 = @equal.land_conv(x1378)
    fn(x1380 : @kernel.Term) -> @kernel.Thm raise {
      s1379(x1380)
    }
  }, @list.List([@equal.gsym(@vectors.thm("LIFT_DROP"))]))
  let t1377 = @simp.rewrite_tac(@list.List([]))
  let t1376 = @tactics.undisch_tac(@term_syntax.parse_term("!((y : Cart[Real, Unit]) == lift((w : Real)))"))
  let t1387 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_SUB_0")])), @tactics.disch_tac), t1376), t1377), t1381), t1382), t1386])
  let t1375 = @simp.rewrite_tac(@list.List([@cart.thm("SNDCART_PASTECART")]))
  let t1370 = @term_syntax.parse_term("(y : Cart[Real, Unit])")
  let t1371 = @term_syntax.parse_term("drop((y : Cart[Real, Unit]))")
  let t1372 = @term_syntax.parse_term("(w : Real)")
  let t1373 = @term_syntax.parse_term("(a : Real)")
  let t1374 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Cart[Real, 2])"), t1373, t1372, t1371, t1370]), thm_store.get("RHS_INNER")))
  let t1369 = @tactics.conv_tac(@equal.sym_conv)
  let t1368 = @simp.rewrite_tac(@list.List([@cart.thm("SNDCART_PASTECART")]))
  let t1367 = @simp.rewrite_tac(@list.List([@sets.thm("IN_DIFF"), @sets.thm("IN_UNIV"), @sets.thm("IN_SING")]))
  let t1366 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, Unit])"))
  let t1365 = @simp.rewrite_tac(@list.List([@integration.thm("NEGLIGIBLE_SING")]))
  let t1364 = @tactics.exists_tac(@term_syntax.parse_term("{lift((w : Real))}"))
  let t1363 = @tactics.match_mp_tac(@integration.thm("INTEGRAL_SPIKE"))
  let t1388 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1363), t1364), t1365), t1366), t1367), @tactics.disch_tac), t1368), t1369), t1374), t1375), @tactics.ants_tac), t1387)
  thm_store.set("RHS_SIDE", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ a : Real, ∀ w : Real, real_of_num(0) <= a → integral(UNIV, (y : Cart[Real, Unit]) => integral(UNIV, (x : Cart[Real, Unit]) => if IN(drop(fstcart(pastecart(x, y))), real_interval([(-a, a)])) { cexp(ii * (Cx(w) * Cx(drop(fstcart(pastecart(x, y)))))) * (cexp(-(ii * (Cx(drop(fstcart(pastecart(x, y)))) * Cx(drop(sndcart(pastecart(x, y))))))) * f(drop(sndcart(pastecart(x, y))))) } else { vec(0) })) == integral(UNIV, (y : Cart[Real, Unit]) => Cx(real_of_num(2) * (sin((w - drop(y)) * a) / (w - drop(y)))) * f(drop(y)))"), t1388))
}

///|
/// FOURIER_283H_RAW
fn step_88() -> Unit raise {
  let t1408 = @simp.asm_rewrite_tac(@list.List([]))
  let t1407 = @tactics.match_mp_tac(thm_store.get("STRIP_FUBINI_SWAP"))
  let t1406 = @tactics.disch_then(fn(x1405 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.subst1_tac)(@equal.sym(x1405))
  })
  let t1401 = @simp.asm_rewrite_tac(@list.List([]))
  let t1398 = @term_syntax.parse_term("(w : Real)")
  let t1399 = @term_syntax.parse_term("(a : Real)")
  let t1400 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(f : (Real) -> Cart[Real, 2])"), t1399, t1398]), thm_store.get("RHS_SIDE")))
  let t1397 = @tactics.disch_then(fn(x1396 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.subst1_tac)(@equal.sym(x1396))
  })
  let t1392 = @simp.asm_rewrite_tac(@list.List([]))
  let t1389 = @term_syntax.parse_term("(w : Real)")
  let t1390 = @term_syntax.parse_term("(a : Real)")
  let t1391 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(f : (Real) -> Cart[Real, 2])"), t1390, t1389]), thm_store.get("LHS_SIDE")))
  let t1409 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1391), t1392), t1397), t1400), t1401), t1406), t1407), t1408)
  thm_store.set("FOURIER_283H_RAW", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ a : Real, ∀ w : Real, real_of_num(0) <= a && absolutely_integrable_on((z : Cart[Real, Unit]) => f(drop(z)), UNIV) → integral(interval([(lift(-a), lift(a))]), (y : Cart[Real, Unit]) => cexp(ii * (Cx(w) * Cx(drop(y)))) * (Cx(sqrt(real_of_num(2) * pi)) * fourier(f, drop(y)))) == integral(UNIV, (y : Cart[Real, Unit]) => Cx(real_of_num(2) * (sin((w - drop(y)) * a) / (w - drop(y)))) * f(drop(y)))"), t1409))
}

///|
/// CX_SIN_STRETCH_CONTINUOUS
fn step_89() -> Unit raise {
  let t1423 = @tactics.match_mp_tac(@realanalysis.thm("REAL_DIFFERENTIABLE_IMP_CONTINUOUS_ATREAL"))
  let t1422 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ATREAL_WITHINREAL"))
  let t1421 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1420 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_EQ_CONTINUOUS_WITHIN")]))
  let t1419 = @simp.rewrite_tac(@list.List([@equal.gsym(@realanalysis.thm("REAL_CONTINUOUS_ON"))]))
  let t1418 = @simp.gen_rewrite_tac(fn(x1415 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s1416 = @equal.rand_conv(x1415)
    fn(x1417 : @kernel.Term) -> @kernel.Thm raise {
      s1416(x1417)
    }
  }, @list.List([@equal.gsym(@vectors.thm("IMAGE_LIFT_UNIV"))]))
  let t1414 = @list.List([@simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")])), @tactics.all_tac])
  let t1413 = @tactics.subgoal_then(@term_syntax.parse_term("((u : Cart[Real, Unit]) => lift(sin((a : Real) * drop(u)))) == o(lift, o((t : Real) => sin(a * t), drop))"), (x1410 : @kernel.Thm) => @tactics.subst1_tac(x1410))
  let t1424 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@canal.thm("CONTINUOUS_ON_CX_LIFT")]))), t1413), t1414), t1418), t1419), t1420), t1421), t1422), t1423), @realanalysis.real_differentiable_tac)
  thm_store.set("CX_SIN_STRETCH_CONTINUOUS", @tactics.prove(@term_syntax.parse_term("∀ a : Real, continuous_on((u : Cart[Real, Unit]) => Cx(sin(a * drop(u))), UNIV)"), t1424))
}

///|
/// CX_SIN_H_INTEGRABLE
fn step_90() -> Unit raise {
  let t1435 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(a : Real) * drop((x : Cart[Real, Unit]))"), @transcendentals.thm("SIN_BOUND")))
  let t1434 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_CX")]))
  let t1433 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t1436 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@topology.thm("bounded"), @sets.thm("FORALL_IN_IMAGE")])), t1433), t1434), @tactics.gen_tac), t1435), @calc_rat.real_arith_tac)
  let t1432 = @simp.rewrite_tac(@list.List([thm_store.get("CX_SIN_STRETCH_CONTINUOUS")]))
  let t1437 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@measure.thm("CONTINUOUS_IMP_MEASURABLE_ON")), t1432), t1436])
  let t1431 = @tactics.disch_then(@tactics.match_mp_tac)
  let t1430 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("BILINEAR_COMPLEX_MUL")]))
  let t1426 = @term_syntax.parse_term("(UNIV : (Cart[Real, Unit]) -> Bool)")
  let t1427 = @term_syntax.parse_term("(u : Cart[Real, Unit]) => (H : (Real) -> Cart[Real, 2])(drop(u))")
  let t1428 = @term_syntax.parse_term("(u : Cart[Real, Unit]) => Cx(sin((a : Real) * drop(u)))")
  let t1429 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("complex_mul"), t1428, t1427, t1426]), @measure.thm("ABSOLUTELY_INTEGRABLE_BOUNDED_MEASURABLE_PRODUCT")))
  let t1425 = @tactics.match_mp_tac(@integration.thm("ABSOLUTELY_INTEGRABLE_IMP_INTEGRABLE"))
  let t1438 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1425), t1429), t1430), t1431), @tactics.conj_tac), t1437)
  thm_store.set("CX_SIN_H_INTEGRABLE", @tactics.prove(@term_syntax.parse_term("∀ H : (Real) -> Cart[Real, 2], ∀ a : Real, absolutely_integrable_on((z : Cart[Real, Unit]) => H(drop(z)), UNIV) → integrable_on((u : Cart[Real, Unit]) => Cx(sin(a * drop(u))) * H(drop(u)), UNIV)"), t1438))
}

///|
/// RE_H_ABSINT
fn step_91() -> Unit raise {
  let t1448 = @simp.asm_rewrite_tac(@list.List([]))
  let t1447 = @simp.rewrite_tac(@list.List([@realanalysis.thm("ABSOLUTELY_REAL_INTEGRABLE_ON"), @vectors.thm("IMAGE_LIFT_UNIV"), @trivia.thm("o_DEF"), @complexes.thm("RE_DEF")]))
  let t1446 = @simp.rewrite_tac(@list.List([@cart.thm("DIMINDEX_2"), @vectors.thm("FORALL_2")]))
  let t1443 = @simp.gen_rewrite_rule(fn(x1442 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1442
  }, @list.List([@integration.thm("ABSOLUTELY_INTEGRABLE_COMPONENTWISE")]))
  let t1445 = @tactics.first_x_assum(fn(x1444 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t1443(x1444))
  })
  let t1449 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1445), t1446), @tactics.strip_tac), t1447), t1448)
  thm_store.set("RE_H_ABSINT", @tactics.prove(@term_syntax.parse_term("∀ H : (Real) -> Cart[Real, 2], absolutely_integrable_on((z : Cart[Real, Unit]) => H(drop(z)), UNIV) → absolutely_real_integrable_on((u : Real) => Re(H(u)), UNIV)"), t1449))
}

///|
/// IM_H_ABSINT
fn step_92() -> Unit raise {
  let t1459 = @simp.asm_rewrite_tac(@list.List([]))
  let t1458 = @simp.rewrite_tac(@list.List([@realanalysis.thm("ABSOLUTELY_REAL_INTEGRABLE_ON"), @vectors.thm("IMAGE_LIFT_UNIV"), @trivia.thm("o_DEF"), @complexes.thm("IM_DEF")]))
  let t1457 = @simp.rewrite_tac(@list.List([@cart.thm("DIMINDEX_2"), @vectors.thm("FORALL_2")]))
  let t1454 = @simp.gen_rewrite_rule(fn(x1453 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1453
  }, @list.List([@integration.thm("ABSOLUTELY_INTEGRABLE_COMPONENTWISE")]))
  let t1456 = @tactics.first_x_assum(fn(x1455 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t1454(x1455))
  })
  let t1460 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1456), t1457), @tactics.strip_tac), t1458), t1459)
  thm_store.set("IM_H_ABSINT", @tactics.prove(@term_syntax.parse_term("∀ H : (Real) -> Cart[Real, 2], absolutely_integrable_on((z : Cart[Real, Unit]) => H(drop(z)), UNIV) → absolutely_real_integrable_on((u : Real) => Im(H(u)), UNIV)"), t1460))
}

///|
/// RE_COMPONENT_BRIDGE
fn step_93() -> Unit raise {
  let t1482 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")]))
  let t1481 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t1480 = @simp.rewrite_tac(@list.List([@vectors.thm("IMAGE_LIFT_UNIV"), @trivia.thm("o_DEF"), @vectors.thm("LIFT_DROP")]))
  let t1479 = @simp.asm_simp_tac(@list.List([@realanalysis.thm("REAL_INTEGRAL")]))
  let t1478 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("RE_DEF")), @complexes.thm("RE_MUL_CX")]))
  let t1477 = @tactics.disch_then((x1474 : @kernel.Thm) => @tactics.subst1_tac(x1474))
  let t1473 = @simp.asm_simp_tac(@list.List([thm_store.get("CX_SIN_H_INTEGRABLE")]))
  let t1471 = @bool.ispec(@term_syntax.parse_term("(u : Cart[Real, Unit]) => Cx(sin((a : Real) * drop(u))) * (H : (Real) -> Cart[Real, 2])(drop(u))"), @integration.thm("INTEGRAL_COMPONENT"))
  let t1469 = @term_syntax.parse_term("(k : Num)")
  let t1470 = (@term_syntax.parse_term("1"), t1469)
  let t1468 = @term_syntax.parse_term("(s : (Cart[Real, Unit]) -> Bool)")
  let t1472 = @tactics.mp_tac(@kernel.inst_rule(@list.List([(@term_syntax.parse_term("(UNIV : (Cart[Real, Unit]) -> Bool)"), t1468), t1470]), t1471))
  let t1466 = @simp.asm_simp_tac(@list.List([thm_store.get("RE_H_ABSINT")]))
  let t1465 = @tactics.match_mp_tac(thm_store.get("FOURIER_SIN_ABSINT"))
  let t1467 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("ABSOLUTELY_REAL_INTEGRABLE_IMP_INTEGRABLE")), t1465), t1466), @tactics.all_tac])
  let t1464 = @tactics.subgoal_then(@term_syntax.parse_term("real_integrable_on((u : Real) => Re((H : (Real) -> Cart[Real, 2])(u)) * sin((a : Real) * u), UNIV)"), (x1461 : @kernel.Thm) => @tactics.assume_tac(x1461))
  let t1483 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1464), t1467), t1472), t1473), t1477), t1478), t1479), t1480), @tactics.ap_term_tac), @tactics.ap_term_tac), t1481), @tactics.gen_tac), @tactics.ap_term_tac), t1482)
  thm_store.set("RE_COMPONENT_BRIDGE", @tactics.prove(@term_syntax.parse_term("∀ H : (Real) -> Cart[Real, 2], ∀ a : Real, absolutely_integrable_on((z : Cart[Real, Unit]) => H(drop(z)), UNIV) → op_dollar(integral(UNIV, (u : Cart[Real, Unit]) => Cx(sin(a * drop(u))) * H(drop(u))), 1) == real_integral(UNIV, (u : Real) => Re(H(u)) * sin(a * u))"), t1483))
}

///|
/// IM_COMPONENT_BRIDGE
fn step_94() -> Unit raise {
  let t1505 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")]))
  let t1504 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t1503 = @simp.rewrite_tac(@list.List([@vectors.thm("IMAGE_LIFT_UNIV"), @trivia.thm("o_DEF"), @vectors.thm("LIFT_DROP")]))
  let t1502 = @simp.asm_simp_tac(@list.List([@realanalysis.thm("REAL_INTEGRAL")]))
  let t1501 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("IM_DEF")), @complexes.thm("IM_MUL_CX")]))
  let t1500 = @tactics.disch_then((x1497 : @kernel.Thm) => @tactics.subst1_tac(x1497))
  let t1496 = @simp.asm_simp_tac(@list.List([thm_store.get("CX_SIN_H_INTEGRABLE")]))
  let t1494 = @bool.ispec(@term_syntax.parse_term("(u : Cart[Real, Unit]) => Cx(sin((a : Real) * drop(u))) * (H : (Real) -> Cart[Real, 2])(drop(u))"), @integration.thm("INTEGRAL_COMPONENT"))
  let t1492 = @term_syntax.parse_term("(k : Num)")
  let t1493 = (@term_syntax.parse_term("2"), t1492)
  let t1491 = @term_syntax.parse_term("(s : (Cart[Real, Unit]) -> Bool)")
  let t1495 = @tactics.mp_tac(@kernel.inst_rule(@list.List([(@term_syntax.parse_term("(UNIV : (Cart[Real, Unit]) -> Bool)"), t1491), t1493]), t1494))
  let t1489 = @simp.asm_simp_tac(@list.List([thm_store.get("IM_H_ABSINT")]))
  let t1488 = @tactics.match_mp_tac(thm_store.get("FOURIER_SIN_ABSINT"))
  let t1490 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("ABSOLUTELY_REAL_INTEGRABLE_IMP_INTEGRABLE")), t1488), t1489), @tactics.all_tac])
  let t1487 = @tactics.subgoal_then(@term_syntax.parse_term("real_integrable_on((u : Real) => Im((H : (Real) -> Cart[Real, 2])(u)) * sin((a : Real) * u), UNIV)"), (x1484 : @kernel.Thm) => @tactics.assume_tac(x1484))
  let t1506 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1487), t1490), t1495), t1496), t1500), t1501), t1502), t1503), @tactics.ap_term_tac), @tactics.ap_term_tac), t1504), @tactics.gen_tac), @tactics.ap_term_tac), t1505)
  thm_store.set("IM_COMPONENT_BRIDGE", @tactics.prove(@term_syntax.parse_term("∀ H : (Real) -> Cart[Real, 2], ∀ a : Real, absolutely_integrable_on((z : Cart[Real, Unit]) => H(drop(z)), UNIV) → op_dollar(integral(UNIV, (u : Cart[Real, Unit]) => Cx(sin(a * drop(u))) * H(drop(u))), 2) == real_integral(UNIV, (u : Real) => Im(H(u)) * sin(a * u))"), t1506))
}

///|
/// RIEMANN_LEBESGUE_RLINE_COMPLEX
fn step_95() -> Unit raise {
  let t1512 = @simp.asm_simp_tac(@list.List([thm_store.get("IM_H_ABSINT")]))
  let t1511 = @tactics.match_mp_tac(thm_store.get("RIEMANN_LEBESGUE_RLINE"))
  let t1513 = @tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([thm_store.get("IM_COMPONENT_BRIDGE")])), t1511), t1512)
  let t1510 = @simp.asm_simp_tac(@list.List([thm_store.get("RE_H_ABSINT")]))
  let t1509 = @tactics.match_mp_tac(thm_store.get("RIEMANN_LEBESGUE_RLINE"))
  let t1514 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([thm_store.get("RE_COMPONENT_BRIDGE")])), t1509), t1510), t1513])
  let t1508 = @simp.rewrite_tac(@list.List([@cart.thm("DIMINDEX_2"), @vectors.thm("FORALL_2"), @equal.gsym(@metric.thm("tendsto_real_def")), @vectors.thm("VEC_COMPONENT")]))
  let t1507 = @simp.rewrite_tac(@list.List([@topology.thm("LIM_COMPONENTWISE_REAL")]))
  let t1515 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1507), t1508), @tactics.conj_tac), t1514)
  thm_store.set("RIEMANN_LEBESGUE_RLINE_COMPLEX", @tactics.prove(@term_syntax.parse_term("∀ H : (Real) -> Cart[Real, 2], absolutely_integrable_on((z : Cart[Real, Unit]) => H(drop(z)), UNIV) → op_minus_minus_gt((a : Real) => integral(UNIV, (u : Cart[Real, Unit]) => Cx(sin(a * drop(u))) * H(drop(u))), vec(0), at_posinfinity)"), t1515))
}

///|
/// GPART_LIMIT
fn step_96() -> Unit raise {
  let t1529 = @tactics.disch_then(fn(x1528 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.subst1_tac)(@equal.sym(x1528))
  })
  let t1524 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_MUL_RID")]))
  let t1522 = @term_syntax.parse_term("real_of_num(1)")
  let t1523 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(a : Real)"), t1522]), thm_store.get("SIN_OVER_X_SUBST")))
  let t1521 = @simp.rewrite_tac(@list.List([@realax.thm("real_ge")]))
  let t1520 = @tactics.x_gen_tac(@term_syntax.parse_term("(a : Real)"))
  let t1519 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t1518 = @simp.rewrite_tac(@list.List([@topology.thm("EVENTUALLY_AT_POSINFINITY")]))
  let t1517 = @simp.rewrite_tac(@list.List([thm_store.get("SIN_OVER_X_LIMIT_POSINF")]))
  let t1516 = @tactics.exists_tac(@term_syntax.parse_term("(a : Real) => real_integral(real_interval([(-a, a)]), (x : Real) => sin(x) / x)"))
  let t1530 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REALLIM_TRANSFORM_EVENTUALLY")), t1516), t1517), t1518), t1519), t1520), t1521), @tactics.disch_tac), t1523), @tactics.ants_tac), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t1524), t1529), @tactics.refl_tac)
  thm_store.set("GPART_LIMIT", @tactics.prove(@term_syntax.parse_term("op_minus_minus_minus_gt((a : Real) => real_integral(real_interval([(-real_of_num(1), real_of_num(1))]), (u : Real) => sin(a * u) / u), pi, at_posinfinity)"), t1530))
}

///|
/// F_REFLECT_TRANSLATE_ABSINT
fn step_97() -> Unit raise {
  let t1546 = @simp.rewrite_tac(@list.List([@vectors.thm("DROP_ADD"), @vectors.thm("DROP_CMUL"), @vectors.thm("LIFT_DROP")]))
  let t1545 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t1544 = @tactics.match_mp_tac(@theorems.thm("EQ_IMP"))
  let t1542 = @simp.rewrite_tac(@list.List([@real.thm("REAL_INV_NEG"), @real.thm("REAL_INV_1")]))
  let t1541 = @tactics.exists_tac(@term_syntax.parse_term("-(z : Cart[Real, Unit]) + lift((x : Real))"))
  let t1540 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, Unit])"))
  let t1543 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_IMAGE"), @sets.thm("IN_UNIV")])), t1540), t1541), t1542), @vectors.vector_arith_tac), @tactics.all_tac])
  let t1539 = @tactics.subgoal_then(@term_syntax.parse_term("IMAGE((z : Cart[Real, Unit]) => op_pct(inv(-real_of_num(1)), z) + -op_pct(inv(-real_of_num(1)), lift((x : Real))), UNIV) == UNIV"), (x1536 : @kernel.Thm) => @tactics.subst1_tac(x1536))
  let t1535 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("!(-real_of_num(1) == real_of_num(0))"))]))
  let t1531 = @term_syntax.parse_term("lift((x : Real))")
  let t1532 = @term_syntax.parse_term("-real_of_num(1)")
  let t1533 = @term_syntax.parse_term("(UNIV : (Cart[Real, Unit]) -> Bool)")
  let t1534 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(z : Cart[Real, Unit]) => (f : (Real) -> Cart[Real, 2])(drop(z))"), t1533, t1532, t1531]), @integration.thm("ABSOLUTELY_INTEGRABLE_AFFINITY")))
  let t1547 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1534), t1535), t1539), t1543), t1544), @tactics.ap_thm_tac), @tactics.ap_term_tac), t1545), @tactics.gen_tac), @tactics.ap_term_tac), t1546), @calc_rat.real_arith_tac)
  thm_store.set("F_REFLECT_TRANSLATE_ABSINT", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ x : Real, absolutely_integrable_on((z : Cart[Real, Unit]) => f(drop(z)), UNIV) → absolutely_integrable_on((z : Cart[Real, Unit]) => f(x - drop(z)), UNIV)"), t1547))
}

///|
/// SCALAR_QUOTIENT_BOUND
fn step_98() -> Unit raise {
  let t1560 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_LT_IMP_LE"), @real.thm("REAL_LE_INV_EQ")]))
  let t1559 = @tactics.match_mp_tac(@real.thm("REAL_LE_LMUL"))
  let t1558 = @tactics.match_mp_tac(@real.thm("REAL_LE_LMUL"))
  let t1557 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_MUL_ASSOC"))]))
  let t1555 = @list.List([@calc_rat.asm_real_arith_tac, @tactics.conv_tac(@calc_rat.real_field)])
  let t1556 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("!((v : Real) == real_of_num(0))"), (x1552 : @kernel.Thm) => @tactics.mp_tac(x1552)), t1555), @tactics.all_tac])
  let t1551 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(2) * (K : Real) == real_of_num(2) * (inv((v : Real)) * (K * v))"), (x1548 : @kernel.Thm) => @tactics.subst1_tac(x1548))
  let t1561 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1551), t1556), t1557), t1558), @tactics.conj_tac), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t1559), t1560)
  thm_store.set("SCALAR_QUOTIENT_BOUND", @tactics.prove(@term_syntax.parse_term("∀ v : Real, ∀ n : Real, ∀ K : Real, real_of_num(0) < v && n <= K * v → real_of_num(2) * (inv(v) * n) <= real_of_num(2) * K"), t1561))
}

///|
/// CX_2INV_MEASURABLE
fn step_99() -> Unit raise {
  let t1580 = @simp.rewrite_tac(@list.List([@topology.thm("CONTINUOUS_ON_ID")]))
  let t1581 = @tactics.then_tac(@tactics.match_mp_tac(@canal.thm("CONTINUOUS_ON_CX_DROP")), t1580)
  let t1579 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_ID")]))
  let t1578 = @tactics.match_mp_tac(@realanalysis.thm("CONTINUOUS_IMP_REAL_MEASURABLE_ON"))
  let t1577 = @simp.rewrite_tac(@list.List([@sets.thm("SING_GSPEC"), @realanalysis.thm("REAL_NEGLIGIBLE_SING")]))
  let t1576 = @tactics.disch_then(@tactics.match_mp_tac)
  let t1575 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t1574 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(x : Real) => x"), @realanalysis.thm("REAL_MEASURABLE_ON_INV")))
  let t1573 = @tactics.match_mp_tac(@realanalysis.thm("REAL_MEASURABLE_ON_LMUL"))
  let t1571 = @equal.gsym(@realanalysis.thm("real_measurable_on"))
  let t1572 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("IMAGE_LIFT_UNIV")), t1571]))
  let t1570 = @list.List([@simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")])), @tactics.all_tac])
  let t1582 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("((z : Cart[Real, Unit]) => lift(real_of_num(2) * inv(drop(z)))) == o(lift, o((u : Real) => real_of_num(2) * inv(u), drop))"), (x1567 : @kernel.Thm) => @tactics.subst1_tac(x1567)), t1570), t1572), t1573), t1574), t1575), t1576), t1577), t1578), t1579), t1581])
  let t1566 = @tactics.match_mp_tac(@measure.thm("MEASURABLE_ON_COMPOSE_CONTINUOUS"))
  let t1565 = @list.List([@simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @vectors.thm("LIFT_DROP")])), @tactics.all_tac])
  let t1583 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("((z : Cart[Real, Unit]) => Cx(real_of_num(2) * inv(drop(z)))) == o((w : Cart[Real, Unit]) => Cx(drop(w)), (z : Cart[Real, Unit]) => lift(real_of_num(2) * inv(drop(z))))"), (x1562 : @kernel.Thm) => @tactics.subst1_tac(x1562)), t1565), t1566), @tactics.conj_tac), t1582)
  thm_store.set("CX_2INV_MEASURABLE", @tactics.prove(@term_syntax.parse_term("measurable_on((z : Cart[Real, Unit]) => Cx(real_of_num(2) * inv(drop(z))), UNIV)"), t1583))
}

///|
/// TRUNC_WINDOW_MEASURABLE
fn step_100() -> Unit raise {
  let t1587 = @simp.rewrite_tac(@list.List([@measure.thm("LEBESGUE_MEASURABLE_INTERVAL")]))
  let t1588 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM"), @topology.thm("IN_INTERVAL_1"), @vectors.thm("LIFT_DROP")])), @tactics.gen_tac), @calc_rat.real_arith_tac), t1587])
  let t1589 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("{(z : Cart[Real, Unit]) | abs(drop(z)) <= real_of_num(1)} == interval([(lift(-real_of_num(1)), lift(real_of_num(1)))])"), (x1584 : @kernel.Thm) => @tactics.subst1_tac(x1584)), t1588)
  thm_store.set("TRUNC_WINDOW_MEASURABLE", @tactics.prove(@term_syntax.parse_term("lebesgue_measurable({(z : Cart[Real, Unit]) | abs(drop(z)) <= real_of_num(1)})"), t1589))
}

///|
/// H283I_MEASURABLE
fn step_101() -> Unit raise {
  let t1595 = @simp.rewrite_tac(@list.List([@measure.thm("MEASURABLE_ON_CONST"), @measure.thm("MEASURABLE_ON_0"), thm_store.get("TRUNC_WINDOW_MEASURABLE")]))
  let t1596 = @tactics.then_tac(@tactics.match_mp_tac(@measure.thm("MEASURABLE_ON_CASES")), t1595)
  let t1594 = @simp.asm_simp_tac(@list.List([thm_store.get("F_REFLECT_TRANSLATE_ABSINT")]))
  let t1593 = @tactics.match_mp_tac(@integration.thm("ABSOLUTELY_INTEGRABLE_IMP_INTEGRABLE"))
  let t1597 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@measure.thm("INTEGRABLE_IMP_MEASURABLE")), t1593), t1594), t1596])
  let t1592 = @tactics.match_mp_tac(@measure.thm("MEASURABLE_ON_SUB"))
  let t1591 = @simp.rewrite_tac(@list.List([thm_store.get("CX_2INV_MEASURABLE")]))
  let t1590 = @tactics.match_mp_tac(@realanalysis.thm("MEASURABLE_ON_COMPLEX_MUL"))
  let t1598 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1590), t1591), t1592), @tactics.conj_tac), t1597)
  thm_store.set("H283I_MEASURABLE", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ x : Real, absolutely_integrable_on((z : Cart[Real, Unit]) => f(drop(z)), UNIV) → measurable_on((z : Cart[Real, Unit]) => Cx(real_of_num(2) * inv(drop(z))) * (f(x - drop(z)) - (if abs(drop(z)) <= real_of_num(1) { f(x) } else { vec(0) })), UNIV)"), t1598))
}

///|
/// CONST_WINDOW_INTEGRABLE
fn step_102() -> Unit raise {
  let t1606 = @simp.rewrite_tac(@list.List([@integration.thm("INTEGRABLE_RESTRICT_UNIV"), @integration.thm("INTEGRABLE_CONST")]))
  let t1604 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_MUL_RID"), @calc_int.thm("REAL_MUL_RZERO"), @vectors.thm("LIFT_NUM")]))
  let t1603 = @simp.rewrite_tac(@list.List([@topology.thm("IN_INTERVAL_1"), @vectors.thm("LIFT_DROP")]))
  let t1605 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @tactics.gen_tac), t1603), @class.cond_cases_tac), t1604), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t1602 = @tactics.subgoal_then(@term_syntax.parse_term("((z : Cart[Real, Unit]) => lift((c : Real) * (if abs(drop(z)) <= (r : Real) { real_of_num(1) } else { real_of_num(0) }))) == ((z : Cart[Real, Unit]) => if IN(z, interval([(lift(-r), lift(r))])) { lift(c) } else { vec(0) })"), (x1599 : @kernel.Thm) => @tactics.subst1_tac(x1599))
  let t1607 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1602), t1605), t1606)
  thm_store.set("CONST_WINDOW_INTEGRABLE", @tactics.prove(@term_syntax.parse_term("∀ c : Real, ∀ r : Real, integrable_on((z : Cart[Real, Unit]) => lift(c * (if abs(drop(z)) <= r { real_of_num(1) } else { real_of_num(0) })), UNIV)"), t1607))
}

///|
/// DOMINATOR_INTEGRABLE
fn step_103() -> Unit raise {
  let t1616 = @simp.rewrite_tac(@list.List([thm_store.get("CONST_WINDOW_INTEGRABLE")]))
  let t1617 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_ASSOC")])), t1616)
  let t1615 = @simp.asm_simp_tac(@list.List([thm_store.get("F_REFLECT_TRANSLATE_ABSINT")]))
  let t1614 = @tactics.match_mp_tac(@integration.thm("ABSOLUTELY_INTEGRABLE_NORM"))
  let t1613 = @tactics.match_mp_tac(@integration.thm("ABSOLUTELY_INTEGRABLE_IMP_INTEGRABLE"))
  let t1612 = @tactics.match_mp_tac(@integration.thm("INTEGRABLE_CMUL"))
  let t1618 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.thm("LIFT_CMUL")])), t1612), t1613), t1614), t1615), t1617])
  let t1611 = @tactics.match_mp_tac(@integration.thm("INTEGRABLE_ADD"))
  let t1609 = @simp.rewrite_tac(@list.List([thm_store.get("CONST_WINDOW_INTEGRABLE")]))
  let t1610 = @list.List([@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_ASSOC")])), t1609), @tactics.all_tac])
  let t1608 = @tactics.match_mp_tac(@integration.thm("INTEGRABLE_ADD"))
  let t1619 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1608), @tactics.conj_tac), t1610), t1611), @tactics.conj_tac), t1618)
  thm_store.set("DOMINATOR_INTEGRABLE", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ x : Real, ∀ K : Real, ∀ d : Real, absolutely_integrable_on((z : Cart[Real, Unit]) => f(drop(z)), UNIV) → integrable_on((z : Cart[Real, Unit]) => lift(real_of_num(2) * (K * (if abs(drop(z)) <= d { real_of_num(1) } else { real_of_num(0) }))) + (lift(real_of_num(2) / d * norm(f(x - drop(z)))) + lift(real_of_num(2) / d * (norm(f(x)) * (if abs(drop(z)) <= real_of_num(1) { real_of_num(1) } else { real_of_num(0) })))), UNIV)"), t1619))
}

///|
/// NORM_CX_2INV_MUL
fn step_104() -> Unit raise {
  let t1622 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_MUL_ASSOC")]))
  let t1621 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_MUL"), @calc_int.thm("REAL_ABS_NUM"), @real.thm("REAL_ABS_INV")]))
  let t1620 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_MUL"), @complexes.thm("COMPLEX_NORM_CX")]))
  let t1623 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1620), t1621), t1622)
  thm_store.set("NORM_CX_2INV_MUL", @tactics.prove(@term_syntax.parse_term("∀ u : Real, ∀ w : Cart[Real, 2], norm(Cx(real_of_num(2) * inv(u)) * w) == real_of_num(2) * (inv(abs(u)) * norm(w))"), t1623))
}

///|
/// NEAR_REGION_BOUND
fn step_105() -> Unit raise {
  let t1637 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_DIV"), @realarith.thm("REAL_LT_IMP_LE"), @realarith.thm("REAL_POS"), @vectors.thm("NORM_POS_LE")]))
  let t1636 = @tactics.match_mp_tac(@realax.thm("REAL_LE_MUL"))
  let t1638 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (t2 : Real) && real_of_num(0) <= (t3 : Real) → real_of_num(2) * (K : Real) <= real_of_num(2) * K + (t2 + t3)"))), @tactics.conj_tac), t1636), t1637)
  let t1635 = @simp.asm_simp_tac(@list.List([]))
  let t1634 = @tactics.disch_then(@tactics.match_mp_tac)
  let t1633 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.thm("REAL_ABS_NZ"))]))
  let t1631 = @term_syntax.parse_term("(K : Real)")
  let t1632 = @term_syntax.parse_term("norm((f : (Real) -> Cart[Real, 2])((x : Real) - (u : Real)) - f(x))")
  let t1639 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("abs((u : Real))"), t1632, t1631]), thm_store.get("SCALAR_QUOTIENT_BOUND"))), t1633), t1634), t1635), t1638])
  let t1630 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(2) * (K : Real)"))
  let t1629 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t1628 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_MUL_RID")]))
  let t1627 = @tactics.subgoal_then(@term_syntax.parse_term("abs((u : Real)) <= real_of_num(1)"), (x1624 : @kernel.Thm) => @tactics.assume_tac(x1624))
  let t1640 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1627), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t1628), t1629), t1630), @tactics.conj_tac), t1639)
  thm_store.set("NEAR_REGION_BOUND", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ x : Real, ∀ K : Real, ∀ d : Real, ∀ u : Real, real_of_num(0) < d && d <= real_of_num(1) && real_of_num(0) <= K && !(u == real_of_num(0)) && abs(u) <= d && (∀ v : Real, abs(v) <= d → norm(f(x - v) - f(x)) <= K * abs(v)) → real_of_num(2) * (inv(abs(u)) * norm(f(x - u) - (if abs(u) <= real_of_num(1) { f(x) } else { vec(0) }))) <= real_of_num(2) * (K * (if abs(u) <= d { real_of_num(1) } else { real_of_num(0) })) + (real_of_num(2) / d * norm(f(x - u)) + real_of_num(2) / d * (norm(f(x)) * (if abs(u) <= real_of_num(1) { real_of_num(1) } else { real_of_num(0) })))"), t1640))
}

///|
/// FAR_REGION_BOUND
fn step_106() -> Unit raise {
  let t1663 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_MUL_RID"), @vectors.thm("NORM_0"), @calc_int.thm("REAL_MUL_RZERO"), @realax.thm("REAL_LE_REFL")]))
  let t1662 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_LE_REFL")]))
  let t1661 = @tactics.match_mp_tac(@real.thm("REAL_LE_ADD2"))
  let t1664 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.thm("REAL_ADD_LDISTRIB")])), t1661), t1662), @class.cond_cases_tac), t1663)
  let t1660 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_POS_LE")]))
  let t1659 = @tactics.match_mp_tac(@realarith.thm("REAL_LE_ADD"))
  let t1658 = @simp.asm_rewrite_tac(@list.List([]))
  let t1665 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_RMUL")), t1658), t1659), t1660), t1664])
  let t1657 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(2) / (d : Real) * (norm((f : (Real) -> Cart[Real, 2])((x : Real) - (u : Real))) + norm(if abs(u) <= real_of_num(1) { f(x) } else { vec(0) }))"))
  let t1656 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t1654 = @tactics.match_mp_tac(@real.thm("REAL_LE_INV2"))
  let t1653 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POS")]))
  let t1652 = @tactics.match_mp_tac(@real.thm("REAL_LE_LMUL"))
  let t1655 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.thm("real_div")])), t1652), t1653), t1654), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t1651 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(2) * inv(abs((u : Real))) <= real_of_num(2) / (d : Real)"), (x1648 : @kernel.Thm) => @tactics.assume_tac(x1648))
  let t1645 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POS"), @real.thm("REAL_LE_INV_EQ"), @real.thm("REAL_ABS_POS")]))
  let t1646 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), t1645), @vectors.norm_arith_tac])
  let t1647 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_LMUL")), @tactics.conj_tac), t1646), @tactics.all_tac])
  let t1644 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(2) * inv(abs((u : Real))) * (norm((f : (Real) -> Cart[Real, 2])((x : Real) - u)) + norm(if abs(u) <= real_of_num(1) { f(x) } else { vec(0) }))"))
  let t1643 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t1642 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_ASSOC")]))
  let t1641 = @simp.asm_rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_RZERO"), @realax.thm("REAL_ADD_LID")]))
  let t1666 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1641), t1642), t1643), t1644), @tactics.conj_tac), t1647), t1651), t1655), t1656), t1657), @tactics.conj_tac), t1665)
  thm_store.set("FAR_REGION_BOUND", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ x : Real, ∀ K : Real, ∀ d : Real, ∀ u : Real, real_of_num(0) < d && !(u == real_of_num(0)) && !(abs(u) <= d) → real_of_num(2) * (inv(abs(u)) * norm(f(x - u) - (if abs(u) <= real_of_num(1) { f(x) } else { vec(0) }))) <= real_of_num(2) * (K * (if abs(u) <= d { real_of_num(1) } else { real_of_num(0) })) + (real_of_num(2) / d * norm(f(x - u)) + real_of_num(2) / d * (norm(f(x)) * (if abs(u) <= real_of_num(1) { real_of_num(1) } else { real_of_num(0) })))"), t1666))
}

///|
/// H283I_POINTWISE_BOUND
fn step_107() -> Unit raise {
  let t1684 = @simp.asm_simp_tac(@list.List([]))
  let t1680 = @term_syntax.parse_term("(u : Real)")
  let t1681 = @term_syntax.parse_term("(d : Real)")
  let t1682 = @term_syntax.parse_term("(K : Real)")
  let t1683 = @term_syntax.parse_term("(x : Real)")
  let t1685 = @tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Cart[Real, 2])"), t1683, t1682, t1681, t1680]), thm_store.get("FAR_REGION_BOUND"))), t1684)
  let t1679 = @simp.asm_simp_tac(@list.List([]))
  let t1675 = @term_syntax.parse_term("(u : Real)")
  let t1676 = @term_syntax.parse_term("(d : Real)")
  let t1677 = @term_syntax.parse_term("(K : Real)")
  let t1678 = @term_syntax.parse_term("(x : Real)")
  let t1686 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Cart[Real, 2])"), t1678, t1677, t1676, t1675]), thm_store.get("NEAR_REGION_BOUND"))), t1679), t1685])
  let t1674 = @class.asm_cases_tac(@term_syntax.parse_term("abs((u : Real)) <= (d : Real)"))
  let t1672 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POS")]))
  let t1671 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_POS"), @vectors.thm("NORM_POS_LE"), @real.thm("REAL_LE_DIV"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t1670 = @tactics.repeat_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), @tactics.conj_tac))
  let t1669 = @tactics.repeat_tac(@tactics.then_tac(@tactics.match_mp_tac(@realarith.thm("REAL_LE_ADD")), @tactics.conj_tac))
  let t1673 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@calc_int.thm("REAL_ABS_NUM"), @realax.thm("REAL_INV_0"), @calc_int.thm("REAL_MUL_LZERO"), @calc_int.thm("REAL_MUL_RZERO")])), t1669), t1670), t1671), @class.cond_cases_tac), t1672), @tactics.all_tac])
  let t1668 = @class.asm_cases_tac(@term_syntax.parse_term("(u : Real) == real_of_num(0)"))
  let t1667 = @simp.rewrite_tac(@list.List([thm_store.get("NORM_CX_2INV_MUL")]))
  let t1687 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1667), t1668), t1673), t1674), t1686)
  thm_store.set("H283I_POINTWISE_BOUND", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ x : Real, ∀ K : Real, ∀ d : Real, ∀ u : Real, real_of_num(0) < d && d <= real_of_num(1) && real_of_num(0) <= K && (∀ v : Real, abs(v) <= d → norm(f(x - v) - f(x)) <= K * abs(v)) → norm(Cx(real_of_num(2) * inv(u)) * (f(x - u) - (if abs(u) <= real_of_num(1) { f(x) } else { vec(0) }))) <= real_of_num(2) * (K * (if abs(u) <= d { real_of_num(1) } else { real_of_num(0) })) + (real_of_num(2) / d * norm(f(x - u)) + real_of_num(2) / d * (norm(f(x)) * (if abs(u) <= real_of_num(1) { real_of_num(1) } else { real_of_num(0) })))"), t1687))
}

///|
/// H283I_ABSINT
fn step_108() -> Unit raise {
  let t1693 = @simp.asm_rewrite_tac(@list.List([]))
  let t1692 = @tactics.match_mp_tac(thm_store.get("H283I_POINTWISE_BOUND"))
  let t1691 = @simp.rewrite_tac(@list.List([@vectors.thm("DROP_ADD"), @vectors.thm("LIFT_DROP")]))
  let t1694 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@sets.thm("IN_UNIV")]))), t1691), @tactics.beta_tac), t1692), t1693)
  let t1695 = @simp.asm_simp_tac(@list.List([thm_store.get("DOMINATOR_INTEGRABLE")]))
  let t1696 = @list.List([@simp.asm_simp_tac(@list.List([thm_store.get("H283I_MEASURABLE")])), t1695, t1694])
  let t1690 = @tactics.repeat_tac(@tactics.conj_tac)
  let t1689 = @tactics.exists_tac(@term_syntax.parse_term("(z : Cart[Real, Unit]) => lift(real_of_num(2) * ((K : Real) * (if abs(drop(z)) <= (d : Real) { real_of_num(1) } else { real_of_num(0) }))) + (lift(real_of_num(2) / d * norm((f : (Real) -> Cart[Real, 2])((x : Real) - drop(z)))) + lift(real_of_num(2) / d * (norm(f(x)) * (if abs(drop(z)) <= real_of_num(1) { real_of_num(1) } else { real_of_num(0) }))))"))
  let t1688 = @tactics.match_mp_tac(@measure.thm("MEASURABLE_BOUNDED_BY_INTEGRABLE_IMP_ABSOLUTELY_INTEGRABLE"))
  let t1697 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1688), t1689), t1690), t1696)
  thm_store.set("H283I_ABSINT", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ x : Real, ∀ K : Real, ∀ d : Real, real_of_num(0) < d && d <= real_of_num(1) && real_of_num(0) <= K && (∀ v : Real, abs(v) <= d → norm(f(x - v) - f(x)) <= K * abs(v)) && absolutely_integrable_on((z : Cart[Real, Unit]) => f(drop(z)), UNIV) → absolutely_integrable_on((z : Cart[Real, Unit]) => Cx(real_of_num(2) * inv(drop(z))) * (f(x - drop(z)) - (if abs(drop(z)) <= real_of_num(1) { f(x) } else { vec(0) })), UNIV)"), t1697))
}

///|
/// RLPART_LIMIT
fn step_109() -> Unit raise {
  let t1705 = @simp.asm_rewrite_tac(@list.List([]))
  let t1701 = @term_syntax.parse_term("(d : Real)")
  let t1702 = @term_syntax.parse_term("(K : Real)")
  let t1703 = @term_syntax.parse_term("(x : Real)")
  let t1704 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Cart[Real, 2])"), t1703, t1702, t1701]), thm_store.get("H283I_ABSINT")))
  let t1700 = @tactics.disch_then(@tactics.match_mp_tac)
  let t1699 = @simp.rewrite_tac(@list.List([]))
  let t1698 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(u : Real) => Cx(real_of_num(2) * inv(u)) * ((f : (Real) -> Cart[Real, 2])((x : Real) - u) - (if abs(u) <= real_of_num(1) { f(x) } else { vec(0) }))"), thm_store.get("RIEMANN_LEBESGUE_RLINE_COMPLEX")))
  let t1706 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1698), t1699), t1700), t1704), t1705)
  thm_store.set("RLPART_LIMIT", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ x : Real, ∀ K : Real, ∀ d : Real, real_of_num(0) < d && d <= real_of_num(1) && real_of_num(0) <= K && (∀ v : Real, abs(v) <= d → norm(f(x - v) - f(x)) <= K * abs(v)) && absolutely_integrable_on((z : Cart[Real, Unit]) => f(drop(z)), UNIV) → op_minus_minus_gt((a : Real) => integral(UNIV, (u : Cart[Real, Unit]) => Cx(sin(a * drop(u))) * (Cx(real_of_num(2) * inv(drop(u))) * (f(x - drop(u)) - (if abs(drop(u)) <= real_of_num(1) { f(x) } else { vec(0) })))), vec(0), at_posinfinity)"), t1706))
}

///|
/// SUBST_REFLECT_INTEGRAL_UNIV
fn step_110() -> Unit raise {
  let t1721 = @tactics.disch_then(fn(x1719 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x1719
    @simp.rewrite_tac(@list.List([th]))
  })
  let t1718 = @simp.rewrite_tac(@list.List([@vectors.thm("TRANSLATION_UNIV")]))
  let t1715 = @term_syntax.parse_term("(c : Cart[Real, Unit])")
  let t1716 = @term_syntax.parse_term("(UNIV : (Cart[Real, Unit]) -> Bool)")
  let t1717 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(H : (Cart[Real, Unit]) -> Cart[Real, N])"), t1716, t1715]), @integration.thm("INTEGRAL_TRANSLATION")))
  let t1714 = @tactics.disch_then((x1711 : @kernel.Thm) => @tactics.subst1_tac(x1711))
  let t1710 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(c : Cart[Real, Unit]) + -(x : Cart[Real, Unit]) == c - x"))]))
  let t1709 = @simp.rewrite_tac(@list.List([@vectors.thm("REFLECT_UNIV")]))
  let t1707 = @term_syntax.parse_term("(UNIV : (Cart[Real, Unit]) -> Bool)")
  let t1708 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Cart[Real, Unit]) => (H : (Cart[Real, Unit]) -> Cart[Real, N])((c : Cart[Real, Unit]) + x)"), t1707]), @integration.thm("INTEGRAL_REFLECT_GEN")))
  let t1722 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1708), t1709), @tactics.beta_tac), t1710), t1714), t1717), t1718), t1721)
  thm_store.set("SUBST_REFLECT_INTEGRAL_UNIV", @tactics.prove(@term_syntax.parse_term("∀ H : (Cart[Real, Unit]) -> Cart[Real, N], ∀ c : Cart[Real, Unit], integral(UNIV, (u : Cart[Real, Unit]) => H(c - u)) == integral(UNIV, H)"), t1722))
}

///|
/// SUBSTITUTED_RHS
fn step_111() -> Unit raise {
  let t1732 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) - (x - (u : Real)) == u")), @realax.thm("REAL_MUL_SYM")]))
  let t1731 = @simp.rewrite_tac(@list.List([@vectors.thm("DROP_SUB"), @vectors.thm("LIFT_DROP")]))
  let t1730 = @tactics.disch_then(fn(x1725 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x1725
    @simp.gen_rewrite_tac(fn(x1727 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1728 = @equal.land_conv(x1727)
      fn(x1729 : @kernel.Term) -> @kernel.Thm raise {
        s1728(x1729)
      }
    }, @list.List([@equal.gsym(th)]))
  })
  let t1723 = @term_syntax.parse_term("lift((x : Real))")
  let t1724 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(y : Cart[Real, Unit]) => Cx(real_of_num(2) * (sin(((x : Real) - drop(y)) * (a : Real)) / (x - drop(y)))) * (f : (Real) -> Cart[Real, 2])(drop(y))"), t1723]), thm_store.get("SUBST_REFLECT_INTEGRAL_UNIV")))
  let t1733 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1724), t1730), @tactics.ap_term_tac), @tactics.abs_tac), @tactics.beta_tac), t1731), t1732)
  thm_store.set("SUBSTITUTED_RHS", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ x : Real, ∀ a : Real, integral(UNIV, (y : Cart[Real, Unit]) => Cx(real_of_num(2) * (sin((x - drop(y)) * a) / (x - drop(y)))) * f(drop(y))) == integral(UNIV, (u : Cart[Real, Unit]) => Cx(real_of_num(2) * (sin(a * drop(u)) / drop(u))) * f(x - drop(u)))"), t1733))
}

///|
/// INTEGRAND_SPLIT_283I
fn step_112() -> Unit raise {
  let t1738 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @complexes.thm("CX_MUL"), @complexes.thm("COMPLEX_MUL_AC")]))
  let t1737 = @simp.rewrite_tac(@list.List([@complexes.thm("CX_MUL"), @equal.gsym(@complexes.thm("COMPLEX_MUL_ASSOC"))]))
  let t1736 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_SUB_ADD")]))
  let t1735 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("COMPLEX_ADD_LDISTRIB"))]))
  let t1734 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_ADD_LDISTRIB"), @equal.gsym(@complexes.thm("COMPLEX_ADD_ASSOC"))]))
  let t1739 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1734), t1735), t1736), t1737), t1738)
  thm_store.set("INTEGRAND_SPLIT_283I", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ x : Real, ∀ a : Real, ∀ u : Cart[Real, Unit], Cx(real_of_num(2) * (sin(a * drop(u)) / drop(u))) * f(x - drop(u)) == Cx(sin(a * drop(u))) * (Cx(real_of_num(2) * inv(drop(u))) * (f(x - drop(u)) - (if abs(drop(u)) <= real_of_num(1) { f(x) } else { vec(0) }))) + Cx(sin(a * drop(u))) * (Cx(real_of_num(2) * inv(drop(u))) * (if abs(drop(u)) <= real_of_num(1) { f(x) } else { vec(0) }))"), t1739))
}

///|
/// CX_REAL_INTEGRAL_BRIDGE
fn step_113() -> Unit raise {
  let t1755 = @drule.match_mp(@integration.thm("INTEGRAL_UNIQUE"))
  let t1757 = @tactics.disch_then(fn(x1756 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.subst1_tac)(t1755(x1756))
  })
  let t1758 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @vectors.thm("LIFT_DROP")])), t1757), @tactics.refl_tac)
  let t1759 = @list.List([@simp.rewrite_tac(@list.List([@vectors.thm("linear"), @vectors.thm("DROP_ADD"), @vectors.thm("DROP_CMUL"), @complexes.thm("CX_ADD"), @complexes.thm("CX_MUL"), @complexes.thm("COMPLEX_CMUL"), @complexes.thm("CX_MUL")])), t1758])
  let t1751 = @simp.asm_rewrite_tac(@list.List([]))
  let t1747 = @term_syntax.parse_term("(z : Cart[Real, Unit]) => Cx(drop(z))")
  let t1748 = @term_syntax.parse_term("IMAGE(lift, (s : (Real) -> Bool))")
  let t1749 = @term_syntax.parse_term("lift(real_integral((s : (Real) -> Bool), (g : (Real) -> Real)))")
  let t1750 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("o(lift, o((g : (Real) -> Real), drop))"), t1749, t1748, t1747]), @integration.thm("HAS_INTEGRAL_LINEAR")))
  let t1746 = @simp.rewrite_tac(@list.List([@realanalysis.thm("has_real_integral")]))
  let t1743 = @drule.match_mp(@realanalysis.thm("REAL_INTEGRABLE_INTEGRAL"))
  let t1745 = @tactics.first_assum(fn(x1744 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t1743(x1744))
  })
  let t1760 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1745), t1746), @tactics.disch_tac), t1750), t1751), @tactics.ants_tac), t1759)
  thm_store.set("CX_REAL_INTEGRAL_BRIDGE", @tactics.prove(@term_syntax.parse_term("∀ g : (Real) -> Real, ∀ s : (Real) -> Bool, real_integrable_on(g, s) → integral(IMAGE(lift, s), (u : Cart[Real, Unit]) => Cx(g(drop(u)))) == Cx(real_integral(s, g))"), t1760))
}

///|
/// INTEGRABLE_CX_DROP_COMPOSE
fn step_114() -> Unit raise {
  let t1777 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @vectors.thm("LIFT_DROP")]))
  let t1776 = @simp.rewrite_tac(@list.List([@vectors.thm("linear"), @vectors.thm("DROP_ADD"), @vectors.thm("DROP_CMUL"), @complexes.thm("CX_ADD"), @complexes.thm("CX_MUL"), @complexes.thm("COMPLEX_CMUL"), @complexes.thm("CX_MUL")]))
  let t1775 = @simp.asm_rewrite_tac(@list.List([]))
  let t1774 = @tactics.exists_tac(@term_syntax.parse_term("lift((y : Real))"))
  let t1778 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@integration.thm("integrable_on")])), t1774), t1775), t1776])), t1777])
  let t1771 = @term_syntax.parse_term("IMAGE(lift, (s : (Real) -> Bool))")
  let t1772 = @term_syntax.parse_term("(z : Cart[Real, Unit]) => Cx(drop(z))")
  let t1773 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("o(lift, o((g : (Real) -> Real), drop))"), t1772, t1771]), @integration.thm("INTEGRABLE_LINEAR")))
  let t1768 = @term_syntax.parse_term("(y : Real)")
  let t1770 = @tactics.disch_then((x1769 : @kernel.Thm) => @tactics.x_choose_tac(t1768, x1769))
  let t1767 = @simp.rewrite_tac(@list.List([@realanalysis.thm("has_real_integral")]))
  let t1764 = @simp.rewrite_rule(@list.List([@realanalysis.thm("real_integrable_on")]))
  let t1766 = @tactics.first_assum(fn(x1765 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t1764(x1765))
  })
  let t1779 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1766), t1767), t1770), t1773), @tactics.ants_tac), t1778)
  thm_store.set("INTEGRABLE_CX_DROP_COMPOSE", @tactics.prove(@term_syntax.parse_term("∀ g : (Real) -> Real, ∀ s : (Real) -> Bool, real_integrable_on(g, s) → integrable_on((u : Cart[Real, Unit]) => Cx(g(drop(u))), IMAGE(lift, s))"), t1779))
}

///|
/// COMPLEX_MUL_COND_VEC0
fn step_115() -> Unit raise {
  let t1780 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_VEC_0"), @complexes.thm("COMPLEX_MUL_RZERO")]))
  let t1781 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @class.cond_cases_tac), t1780)
  thm_store.set("COMPLEX_MUL_COND_VEC0", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Real, 2], ∀ B : Cart[Real, 2], ∀ c : Cart[Real, 2], ∀ P : Bool, A * (B * (if P { c } else { vec(0) })) == (if P { A * (B * c) } else { vec(0) })"), t1781))
}

///|
/// GPART_INTEGRAND_REWRITE
fn step_116() -> Unit raise {
  let t1783 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_AC")]))
  let t1782 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @complexes.thm("CX_MUL"), @equal.gsym(@complexes.thm("COMPLEX_MUL_ASSOC"))]))
  let t1784 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1782), t1783)
  thm_store.set("GPART_INTEGRAND_REWRITE", @tactics.prove(@term_syntax.parse_term("∀ fx : Cart[Real, 2], ∀ a : Real, ∀ u : Cart[Real, Unit], Cx(sin(a * drop(u))) * (Cx(real_of_num(2) * inv(drop(u))) * fx) == fx * Cx(real_of_num(2) * (sin(a * drop(u)) / drop(u)))"), t1784))
}

///|
/// GPART_VALUE
fn step_117() -> Unit raise {
  let t1808 = @simp.asm_rewrite_tac(@list.List([]))
  let t1807 = @tactics.match_mp_tac(thm_store.get("INTEGRABLE_CX_DROP_COMPOSE"))
  let t1806 = @simp.rewrite_tac(@list.List([@equal.gsym(@topology.thm("IMAGE_LIFT_REAL_INTERVAL"))]))
  let t1805 = @tactics.match_mp_tac(@canal.thm("INTEGRAL_COMPLEX_LMUL"))
  let t1804 = @tactics.disch_then(fn(x1803 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.subst1_tac)(@equal.sym(x1803))
  })
  let t1799 = @simp.asm_rewrite_tac(@list.List([@topology.thm("IMAGE_LIFT_REAL_INTERVAL")]))
  let t1797 = @term_syntax.parse_term("real_interval([(-real_of_num(1), real_of_num(1))])")
  let t1798 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(u : Real) => real_of_num(2) * (sin((a : Real) * u) / u)"), t1797]), thm_store.get("CX_REAL_INTEGRAL_BRIDGE")))
  let t1795 = @simp.asm_simp_tac(@list.List([thm_store.get("SIN_STRETCH_OVER_X_INTEGRABLE")]))
  let t1796 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRABLE_LMUL")), t1795), @tactics.all_tac])
  let t1794 = @tactics.subgoal_then(@term_syntax.parse_term("real_integrable_on((u : Real) => real_of_num(2) * (sin((a : Real) * u) / u), real_interval([(-real_of_num(1), real_of_num(1))]))"), (x1791 : @kernel.Thm) => @tactics.assume_tac(x1791))
  let t1790 = @simp.rewrite_tac(@list.List([@integration.thm("INTEGRAL_RESTRICT_UNIV"), thm_store.get("GPART_INTEGRAND_REWRITE")]))
  let t1789 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@topology.thm("IN_INTERVAL_1"), @vectors.thm("LIFT_DROP")])), @tactics.gen_tac), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1788 = @tactics.subgoal_then(@term_syntax.parse_term("∀ u : Cart[Real, Unit], (abs(drop(u)) <= real_of_num(1)) == IN(u, interval([(lift(-real_of_num(1)), lift(real_of_num(1)))]))"), fn(x1786 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x1786
    @simp.rewrite_tac(@list.List([th]))
  })
  let t1785 = @simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_MUL_COND_VEC0")]))
  let t1809 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1785), t1788), t1789), t1790), t1794), t1796), t1798), t1799), @tactics.beta_tac), t1804), t1805), t1806), t1807), t1808)
  thm_store.set("GPART_VALUE", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ x : Real, ∀ a : Real, real_of_num(0) < a → integral(UNIV, (u : Cart[Real, Unit]) => Cx(sin(a * drop(u))) * (Cx(real_of_num(2) * inv(drop(u))) * (if abs(drop(u)) <= real_of_num(1) { f(x) } else { vec(0) }))) == f(x) * Cx(real_integral(real_interval([(-real_of_num(1), real_of_num(1))]), (u : Real) => real_of_num(2) * (sin(a * u) / u)))"), t1809))
}

///|
/// SIN_STRETCH_OVER_X_INTEGRABLE_ALL
fn step_118() -> Unit raise {
  let t1816 = @simp.asm_simp_tac(@list.List([thm_store.get("SIN_STRETCH_OVER_X_INTEGRABLE")]))
  let t1817 = @tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRABLE_NEG")), t1816)
  let t1815 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @calc_int.thm("REAL_MUL_LNEG"), @calc_int.thm("REAL_NEG_NEG")]))
  let t1814 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LNEG"), @transcendentals.thm("SIN_NEG")]))
  let t1818 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @tactics.gen_tac), t1814), t1815), t1817])
  let t1819 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("((u : Real) => sin((c : Real) * u) / u) == ((u : Real) => -(sin(-c * u) / u))"), fn(x1812 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x1812
    @simp.rewrite_tac(@list.List([th]))
  }), t1818)
  let t1820 = @list.List([@simp.asm_simp_tac(@list.List([thm_store.get("SIN_STRETCH_OVER_X_INTEGRABLE")])), t1819])
  let t1821 = @tactics.thenl(@tactics.pop_assum(@tactics.strip_assume_tac), t1820)
  let t1811 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_INTEGRABLE_0")]))
  let t1822 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LZERO"), @transcendentals.thm("SIN_0"), @realax.thm("real_div"), @calc_int.thm("REAL_MUL_LZERO")])), t1811), t1821])
  let t1810 = @tactics.disj_cases_tac(@calc_rat.real_arith(@term_syntax.parse_term("(c : Real) == real_of_num(0) || real_of_num(0) < c || real_of_num(0) < -c")))
  let t1823 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1810), t1822)
  thm_store.set("SIN_STRETCH_OVER_X_INTEGRABLE_ALL", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, ∀ c : Real, real_integrable_on((u : Real) => sin(c * u) / u, real_interval([(a, b)]))"), t1823))
}

///|
/// GPART_LIMIT_FULL
fn step_119() -> Unit raise {
  let t1837 = @simp.rewrite_tac(@list.List([]))
  let t1836 = @tactics.mp_tac(@simp.rewrite_rule(@list.List([@realanalysis.thm("REALLIM_COMPLEX"), @trivia.thm("o_DEF")]))(thm_store.get("GPART_LIMIT")))
  let t1835 = @tactics.match_mp_tac(@canal.thm("LIM_COMPLEX_LMUL"))
  let t1834 = @simp.rewrite_tac(@list.List([@complexes.thm("CX_MUL"), @complexes.thm("COMPLEX_MUL_ASSOC")]))
  let t1832 = @simp.rewrite_tac(@list.List([thm_store.get("SIN_STRETCH_OVER_X_INTEGRABLE_ALL")]))
  let t1833 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRAL_LMUL"))), t1832), @tactics.all_tac])
  let t1838 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∀ a : Real, real_integral(real_interval([(-real_of_num(1), real_of_num(1))]), (u : Real) => real_of_num(2) * (sin(a * u) / u)) == real_of_num(2) * real_integral(real_interval([(-real_of_num(1), real_of_num(1))]), (u : Real) => sin(a * u) / u)"), fn(x1830 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x1830
    @simp.rewrite_tac(@list.List([th]))
  }), t1833), t1834), t1835), t1836), t1837)
  let t1829 = @tactics.match_mp_tac(thm_store.get("GPART_VALUE"))
  let t1828 = @tactics.conv_tac(@equal.sym_conv)
  let t1827 = @tactics.x_gen_tac(@term_syntax.parse_term("(a : Real)"))
  let t1826 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t1839 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@topology.thm("EVENTUALLY_AT_POSINFINITY")])), t1826), t1827), @tactics.disch_tac), t1828), t1829), @calc_rat.asm_real_arith_tac), t1838])
  let t1825 = @tactics.exists_tac(@term_syntax.parse_term("(a : Real) => (f : (Real) -> Cart[Real, 2])((x : Real)) * Cx(real_integral(real_interval([(-real_of_num(1), real_of_num(1))]), (u : Real) => real_of_num(2) * (sin(a * u) / u)))"))
  let t1824 = @tactics.match_mp_tac(@topology.thm("LIM_TRANSFORM_EVENTUALLY"))
  let t1840 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1824), t1825), @tactics.conj_tac), t1839)
  thm_store.set("GPART_LIMIT_FULL", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ x : Real, op_minus_minus_gt((a : Real) => integral(UNIV, (u : Cart[Real, Unit]) => Cx(sin(a * drop(u))) * (Cx(real_of_num(2) * inv(drop(u))) * (if abs(drop(u)) <= real_of_num(1) { f(x) } else { vec(0) }))), f(x) * Cx(real_of_num(2) * pi), at_posinfinity)"), t1840))
}

///|
/// GPART_INTEGRABLE
fn step_120() -> Unit raise {
  let t1851 = @simp.rewrite_tac(@list.List([thm_store.get("SIN_STRETCH_OVER_X_INTEGRABLE_ALL")]))
  let t1850 = @tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRABLE_LMUL"))
  let t1849 = @tactics.match_mp_tac(thm_store.get("INTEGRABLE_CX_DROP_COMPOSE"))
  let t1848 = @simp.rewrite_tac(@list.List([@equal.gsym(@topology.thm("IMAGE_LIFT_REAL_INTERVAL"))]))
  let t1847 = @tactics.match_mp_tac(@canal.thm("INTEGRABLE_COMPLEX_LMUL"))
  let t1846 = @simp.rewrite_tac(@list.List([@integration.thm("INTEGRABLE_RESTRICT_UNIV"), thm_store.get("GPART_INTEGRAND_REWRITE")]))
  let t1845 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@topology.thm("IN_INTERVAL_1"), @vectors.thm("LIFT_DROP")])), @tactics.gen_tac), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1844 = @tactics.subgoal_then(@term_syntax.parse_term("∀ u : Cart[Real, Unit], (abs(drop(u)) <= real_of_num(1)) == IN(u, interval([(lift(-real_of_num(1)), lift(real_of_num(1)))]))"), fn(x1842 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x1842
    @simp.rewrite_tac(@list.List([th]))
  })
  let t1841 = @simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_MUL_COND_VEC0")]))
  let t1852 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1841), t1844), t1845), t1846), t1847), t1848), t1849), t1850), t1851)
  thm_store.set("GPART_INTEGRABLE", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ x : Real, ∀ a : Real, integrable_on((u : Cart[Real, Unit]) => Cx(sin(a * drop(u))) * (Cx(real_of_num(2) * inv(drop(u))) * (if abs(drop(u)) <= real_of_num(1) { f(x) } else { vec(0) })), UNIV)"), t1852))
}

///|
/// SUBST_INTEGRAL_LIMIT
fn step_121() -> Unit raise {
  let t1881 = @simp.rewrite_tac(@list.List([thm_store.get("GPART_LIMIT_FULL")]))
  let t1880 = @simp.asm_rewrite_tac(@list.List([]))
  let t1877 = @term_syntax.parse_term("(d : Real)")
  let t1878 = @term_syntax.parse_term("(K : Real)")
  let t1879 = @term_syntax.parse_term("(x : Real)")
  let t1882 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Cart[Real, 2])"), t1879, t1878, t1877]), thm_store.get("RLPART_LIMIT"))), t1880), t1881])
  let t1876 = @tactics.match_mp_tac(@topology.thm("LIM_ADD"))
  let t1875 = @simp.gen_rewrite_tac(fn(x1874 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x1868 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1869 = @equal.rator_conv(x1868)
      fn(x1870 : @kernel.Term) -> @kernel.Thm raise {
        s1869(x1870)
      }
    })((fn(x1871 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1872 = @equal.rand_conv(x1871)
      fn(x1873 : @kernel.Term) -> @kernel.Thm raise {
        s1872(x1873)
      }
    })(x1874))
  }, @list.List([@equal.gsym(@vectors.thm("VECTOR_ADD_LID"))]))
  let t1866 = @simp.asm_rewrite_tac(@list.List([]))
  let t1862 = @term_syntax.parse_term("(d : Real)")
  let t1863 = @term_syntax.parse_term("(K : Real)")
  let t1864 = @term_syntax.parse_term("(x : Real)")
  let t1865 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Cart[Real, 2])"), t1864, t1863, t1862]), thm_store.get("H283I_ABSINT")))
  let t1861 = @tactics.disch_then(@tactics.match_mp_tac)
  let t1860 = @simp.rewrite_tac(@list.List([]))
  let t1858 = @term_syntax.parse_term("(a : Real)")
  let t1859 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(u : Real) => Cx(real_of_num(2) * inv(u)) * ((f : (Real) -> Cart[Real, 2])((x : Real) - u) - (if abs(u) <= real_of_num(1) { f(x) } else { vec(0) }))"), t1858]), thm_store.get("CX_SIN_H_INTEGRABLE")))
  let t1857 = @simp.rewrite_tac(@list.List([thm_store.get("GPART_INTEGRABLE")]))
  let t1867 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@integration.thm("INTEGRAL_ADD"))), t1857), t1859), t1860), t1861), t1865), t1866), @tactics.all_tac])
  let t1856 = @tactics.subgoal_then(@term_syntax.parse_term("∀ a : Real, integral(UNIV, (u : Cart[Real, Unit]) => Cx(sin(a * drop(u))) * (Cx(real_of_num(2) * inv(drop(u))) * ((f : (Real) -> Cart[Real, 2])((x : Real) - drop(u)) - (if abs(drop(u)) <= real_of_num(1) { f(x) } else { vec(0) }))) + Cx(sin(a * drop(u))) * (Cx(real_of_num(2) * inv(drop(u))) * (if abs(drop(u)) <= real_of_num(1) { f(x) } else { vec(0) }))) == integral(UNIV, (u : Cart[Real, Unit]) => Cx(sin(a * drop(u))) * (Cx(real_of_num(2) * inv(drop(u))) * (f(x - drop(u)) - (if abs(drop(u)) <= real_of_num(1) { f(x) } else { vec(0) })))) + integral(UNIV, (u : Cart[Real, Unit]) => Cx(sin(a * drop(u))) * (Cx(real_of_num(2) * inv(drop(u))) * (if abs(drop(u)) <= real_of_num(1) { f(x) } else { vec(0) })))"), fn(x1854 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x1854
    @simp.rewrite_tac(@list.List([th]))
  })
  let t1853 = @simp.rewrite_tac(@list.List([thm_store.get("INTEGRAND_SPLIT_283I")]))
  let t1883 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1853), t1856), t1867), t1875), t1876), @tactics.conj_tac), t1882)
  thm_store.set("SUBST_INTEGRAL_LIMIT", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ x : Real, ∀ K : Real, ∀ d : Real, real_of_num(0) < d && d <= real_of_num(1) && real_of_num(0) <= K && (∀ v : Real, abs(v) <= d → norm(f(x - v) - f(x)) <= K * abs(v)) && absolutely_integrable_on((z : Cart[Real, Unit]) => f(drop(z)), UNIV) → op_minus_minus_gt((a : Real) => integral(UNIV, (u : Cart[Real, Unit]) => Cx(real_of_num(2) * (sin(a * drop(u)) / drop(u))) * f(x - drop(u))), f(x) * Cx(real_of_num(2) * pi), at_posinfinity)"), t1883))
}

///|
/// FOURIER_283I_RAW
fn step_122() -> Unit raise {
  let t1900 = @simp.asm_rewrite_tac(@list.List([]))
  let t1897 = @term_syntax.parse_term("(d : Real)")
  let t1898 = @term_syntax.parse_term("(K : Real)")
  let t1899 = @term_syntax.parse_term("(x : Real)")
  let t1901 = @tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Cart[Real, 2])"), t1899, t1898, t1897]), thm_store.get("SUBST_INTEGRAL_LIMIT"))), t1900)
  let t1894 = @simp.rewrite_tac(@list.List([thm_store.get("SUBSTITUTED_RHS")]))
  let t1895 = @tactics.then_tac(@tactics.disch_then((x1891 : @kernel.Thm) => @tactics.subst1_tac(x1891)), t1894)
  let t1896 = @list.List([@simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) >= real_of_num(0) → real_of_num(0) <= a"))])), t1895])
  let t1888 = @term_syntax.parse_term("(x : Real)")
  let t1889 = @term_syntax.parse_term("(a : Real)")
  let t1890 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Cart[Real, 2])"), t1889, t1888]), thm_store.get("FOURIER_283H_RAW")))
  let t1887 = @tactics.x_gen_tac(@term_syntax.parse_term("(a : Real)"))
  let t1886 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(0)"))
  let t1902 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@topology.thm("EVENTUALLY_AT_POSINFINITY")])), t1886), t1887), @tactics.disch_tac), t1890), @tactics.ants_tac), t1896), t1901])
  let t1885 = @tactics.exists_tac(@term_syntax.parse_term("(a : Real) => integral(UNIV, (u : Cart[Real, Unit]) => Cx(real_of_num(2) * (sin(a * drop(u)) / drop(u))) * (f : (Real) -> Cart[Real, 2])((x : Real) - drop(u)))"))
  let t1884 = @tactics.match_mp_tac(@topology.thm("LIM_TRANSFORM_EVENTUALLY"))
  let t1903 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1884), t1885), @tactics.conj_tac), t1902)
  thm_store.set("FOURIER_283I_RAW", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ x : Real, ∀ K : Real, ∀ d : Real, real_of_num(0) < d && d <= real_of_num(1) && real_of_num(0) <= K && (∀ v : Real, abs(v) <= d → norm(f(x - v) - f(x)) <= K * abs(v)) && absolutely_integrable_on((z : Cart[Real, Unit]) => f(drop(z)), UNIV) → op_minus_minus_gt((a : Real) => integral(interval([(lift(-a), lift(a))]), (y : Cart[Real, Unit]) => cexp(ii * (Cx(x) * Cx(drop(y)))) * (Cx(sqrt(real_of_num(2) * pi)) * fourier(f, drop(y)))), f(x) * Cx(real_of_num(2) * pi), at_posinfinity)"), t1903))
}

///|
/// FOURIER_CONTINUOUS_ON
fn step_123() -> Unit raise {
  let t1932 = @tactics.first_x_assum((x1929 : @kernel.Thm) => @tactics.accept_tac(x1929))
  let t1927 = @equal.gsym(@realanalysis.thm("REAL_TENDSTO"))
  let t1928 = @simp.rewrite_tac(@list.List([@equal.gsym(@trivia.thm("o_DEF")), t1927]))
  let t1926 = @tactics.disch_then(@tactics.match_mp_tac)
  let t1925 = @simp.rewrite_tac(@list.List([]))
  let t1922 = @term_syntax.parse_term("(k : Num) => drop((xx : (Num) -> Cart[Real, Unit])(k))")
  let t1933 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x1924 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x1923 : @kernel.Thm) => @bool.ispec(t1922, x1923))(x1924))
  }), t1925), t1926), t1928), t1932)
  let t1917 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t1914 = @drule.match_mp(@integration.thm("ABSOLUTELY_INTEGRABLE_NORM"))
  let t1916 = @tactics.first_assum(fn(x1915 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t1914(x1915))
  })
  let t1918 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@integration.thm("ABSOLUTELY_INTEGRABLE_IMP_INTEGRABLE")), t1916), t1917)
  let t1910 = @simp.asm_simp_tac(@list.List([thm_store.get("FOURIER_MODULATION_ABSINT")]))
  let t1934 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@integration.thm("ABSOLUTELY_INTEGRABLE_IMP_INTEGRABLE"))), t1910), t1918])), t1933])
  let t1908 = @term_syntax.parse_term("drop((aa : Cart[Real, Unit]))")
  let t1909 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Cart[Real, 2])"), t1908]), thm_store.get("FOURIER_CONTINUOUS_SEQ")))
  let t1907 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t1905 = @term_syntax.parse_term("(aa : Cart[Real, Unit])")
  let t1906 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(xx : (Num) -> Cart[Real, Unit])"), t1905]))
  let t1904 = @simp.rewrite_tac(@list.List([@topology.thm("CONTINUOUS_ON_SEQUENTIALLY")]))
  let t1935 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1904), t1906), @tactics.strip_tac), t1907), t1909), @tactics.ants_tac), t1934)
  thm_store.set("FOURIER_CONTINUOUS_ON", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], absolutely_integrable_on((z : Cart[Real, Unit]) => f(drop(z)), UNIV) → continuous_on((z : Cart[Real, Unit]) => fourier(f, drop(z)), UNIV)"), t1935))
}

///|
/// FOURIER_MODULATED_INTEGRABLE
fn step_124() -> Unit raise {
  let t1947 = @simp.asm_simp_tac(@list.List([thm_store.get("FOURIER_CONTINUOUS_ON"), @sets.thm("SUBSET_UNIV")]))
  let t1946 = @tactics.exists_tac(@term_syntax.parse_term("(UNIV : (Cart[Real, Unit]) -> Bool)"))
  let t1948 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_SUBSET")), t1946), t1947)
  let t1944 = @simp.rewrite_tac(@list.List([@transcendentals.thm("CONTINUOUS_ON_CEXP"), @topology.thm("CONTINUOUS_ON_ID")]))
  let t1943 = @simp.rewrite_tac(@list.List([@topology.thm("CONTINUOUS_ON_ID")]))
  let t1941 = @term_syntax.parse_term("interval([(lift(-(a : Real)), lift(a))])")
  let t1942 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(y : Cart[Real, Unit]) => y"), t1941]), @canal.thm("CONTINUOUS_ON_CX_DROP")))
  let t1940 = @tactics.match_mp_tac(@canal.thm("CONTINUOUS_ON_COMPLEX_LMUL"))
  let t1945 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_ASSOC")])), t1940), t1942), t1943), t1944])
  let t1939 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_COMPOSE"))
  let t1938 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@trivia.thm("o_DEF"))]))
  let t1949 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@canal.thm("CONTINUOUS_ON_CX_LIFT")])), t1938), t1939), @tactics.conj_tac), t1945), t1948])
  let t1937 = @tactics.match_mp_tac(@canal.thm("CONTINUOUS_ON_COMPLEX_MUL"))
  let t1936 = @tactics.match_mp_tac(@integration.thm("INTEGRABLE_CONTINUOUS"))
  let t1950 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1936), t1937), @tactics.conj_tac), t1949)
  thm_store.set("FOURIER_MODULATED_INTEGRABLE", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ x : Real, ∀ a : Real, absolutely_integrable_on((z : Cart[Real, Unit]) => f(drop(z)), UNIV) → integrable_on((y : Cart[Real, Unit]) => cexp(ii * (Cx(x) * Cx(drop(y)))) * fourier(f, drop(y)), interval([(lift(-a), lift(a))]))"), t1950))
}

///|
/// SQRT_2PI_POS
fn step_125() -> Unit raise {
  let t1951 = @tactics.mp_tac(@transcendentals.thm("PI_POS"))
  let t1952 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("SQRT_POS_LT")), t1951), @calc_rat.real_arith_tac)
  thm_store.set("SQRT_2PI_POS", @tactics.prove(@term_syntax.parse_term("real_of_num(0) < sqrt(real_of_num(2) * pi)"), t1952))
}

///|
/// CX_INV_2PI_SQRT
fn step_126() -> Unit raise {
  let t1956 = @tactics.conv_tac(@calc_rat.real_field)
  let t1955 = @tactics.mp_tac(@transcendentals.thm("PI_POS"))
  let t1954 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("real_of_num(2) * pi"), @real.thm("SQRT_POW_2")))
  let t1953 = @tactics.mp_tac(thm_store.get("SQRT_2PI_POS"))
  let t1957 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_MUL"))])), @tactics.ap_term_tac), t1953), t1954), t1955), t1956)
  thm_store.set("CX_INV_2PI_SQRT", @tactics.prove(@term_syntax.parse_term("Cx(inv(real_of_num(2) * pi)) * Cx(sqrt(real_of_num(2) * pi)) == Cx(inv(sqrt(real_of_num(2) * pi)))"), t1957))
}

///|
/// CX_INV_2PI_CANCEL
fn step_127() -> Unit raise {
  let t1964 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_LID")]))
  let t1963 = @tactics.conv_tac(@calc_rat.real_field)
  let t1965 = @list.List([@tactics.then_tac(@tactics.mp_tac(@transcendentals.thm("PI_POS")), t1963), t1964])
  let t1962 = @tactics.subgoal_then(@term_syntax.parse_term("inv(real_of_num(2) * pi) * (real_of_num(2) * pi) == real_of_num(1)"), (x1959 : @kernel.Thm) => @tactics.subst1_tac(x1959))
  let t1958 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_MUL"))]))
  let t1966 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@complexes.complex_ring(@term_syntax.parse_term("(ic : Cart[Real, 2]) * ((fx : Cart[Real, 2]) * (tp : Cart[Real, 2])) == ic * tp * fx"))]))), t1958), t1962), t1965)
  thm_store.set("CX_INV_2PI_CANCEL", @tactics.prove(@term_syntax.parse_term("∀ fx : Cart[Real, 2], Cx(inv(real_of_num(2) * pi)) * (fx * Cx(real_of_num(2) * pi)) == fx"), t1966))
}

///|
/// FOURIER_283I
fn step_128() -> Unit raise {
  let t1999 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("COMPLEX_MUL_ASSOC")), thm_store.get("CX_INV_2PI_CANCEL")]))
  let t1998 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_ASSOC"), thm_store.get("CX_INV_2PI_SQRT")]))
  let t1995 = @drule.match_mp(@canal.thm("LIM_COMPLEX_LMUL"))
  let t1992 = @term_syntax.parse_term("Cx(inv(real_of_num(2) * pi))")
  let t1997 = @tactics.disch_then(fn(x1996 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x1994 : @kernel.Thm) -> @tactics.Tactic raise {
      (@tactics.mp_tac)(((x1993 : @kernel.Thm) => @bool.ispec(t1992, x1993))(x1994))
    })(t1995(x1996))
  })
  let t1987 = @simp.asm_simp_tac(@list.List([thm_store.get("FOURIER_MODULATED_INTEGRABLE")]))
  let t1986 = @tactics.match_mp_tac(@canal.thm("INTEGRAL_COMPLEX_LMUL"))
  let t1988 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.gen_rewrite_tac(fn(x1985 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x1981 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x1975 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s1976 = @equal.land_conv(x1975)
        fn(x1977 : @kernel.Term) -> @kernel.Thm raise {
          s1976(x1977)
        }
      })((fn(x1978 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s1979 = @equal.rand_conv(x1978)
        fn(x1980 : @kernel.Term) -> @kernel.Thm raise {
          s1979(x1980)
        }
      })(x1981))
    })((fn(x1982 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1983 = @equal.abs_conv(x1982)
      fn(x1984 : @kernel.Term) -> @kernel.Thm raise {
        s1983(x1984)
      }
    })(x1985))
  }, @list.List([@complexes.simple_complex_arith(@term_syntax.parse_term("cexp((e : Cart[Real, 2])) * (Cx((s : Real)) * (ff : Cart[Real, 2])) == Cx(s) * (cexp(e) * ff)"))]))), t1986), t1987), @tactics.all_tac])
  let t1974 = @tactics.subgoal_then(@term_syntax.parse_term("∀ a : Real, integral(interval([(lift(-a), lift(a))]), (y : Cart[Real, Unit]) => cexp(ii * (Cx((x : Real)) * Cx(drop(y)))) * (Cx(sqrt(real_of_num(2) * pi)) * fourier((f : (Real) -> Cart[Real, 2]), drop(y)))) == Cx(sqrt(real_of_num(2) * pi)) * integral(interval([(lift(-a), lift(a))]), (y : Cart[Real, Unit]) => cexp(ii * (Cx(x) * Cx(drop(y)))) * fourier(f, drop(y)))"), fn(x1972 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x1972
    @simp.rewrite_tac(@list.List([th]))
  })
  let t1971 = @simp.asm_rewrite_tac(@list.List([]))
  let t1967 = @term_syntax.parse_term("(d : Real)")
  let t1968 = @term_syntax.parse_term("(K : Real)")
  let t1969 = @term_syntax.parse_term("(x : Real)")
  let t1970 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Cart[Real, 2])"), t1969, t1968, t1967]), thm_store.get("FOURIER_283I_RAW")))
  let t2000 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1970), t1971), t1974), t1988), t1997), t1998), t1999)
  thm_store.set("FOURIER_283I", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ x : Real, ∀ K : Real, ∀ d : Real, real_of_num(0) < d && d <= real_of_num(1) && real_of_num(0) <= K && (∀ v : Real, abs(v) <= d → norm(f(x - v) - f(x)) <= K * abs(v)) && absolutely_integrable_on((z : Cart[Real, Unit]) => f(drop(z)), UNIV) → op_minus_minus_gt((a : Real) => Cx(inv(sqrt(real_of_num(2) * pi))) * integral(interval([(lift(-a), lift(a))]), (y : Cart[Real, Unit]) => cexp(ii * (Cx(x) * Cx(drop(y)))) * fourier(f, drop(y))), f(x), at_posinfinity)"), t2000))
}

///|
/// SYMMETRIC_INTERVAL_LIMIT
fn step_129() -> Unit raise {
  let t2034 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t2033 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_DROP"), @vectors.thm("DROP_ADD"), @vectors.thm("DROP_SUB"), @vectors.thm("LIFT_NEG"), @vectors.thm("DROP_VEC"), @vectors.thm("LIFT_NUM")]))
  let t2035 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@topology.thm("BALL_1"), @topology.thm("SUBSET_INTERVAL_1")])), t2033), @calc_rat.asm_real_arith_tac), t2034])
  let t2028 = @term_syntax.parse_term("lift((a : Real))")
  let t2029 = @list.List([@term_syntax.parse_term("lift(-(a : Real))"), t2028])
  let t2032 = @tactics.first_x_assum(fn(x2031 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x2030 : @kernel.Thm) => @bool.specl(t2029, x2030))(x2031))
  })
  let t2024 = @tactics.x_gen_tac(@term_syntax.parse_term("(a : Real)"))
  let t2023 = @tactics.exists_tac(@term_syntax.parse_term("(B : Real)"))
  let t2022 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(B : Real)"))(@tactics.strip_assume_tac))
  let t2021 = @simp.asm_rewrite_tac(@list.List([]))
  let t2017 = @term_syntax.parse_term("(e : Real)")
  let t2020 = @tactics.first_x_assum(fn(x2019 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x2018 : @kernel.Thm) => @bool.spec(t2017, x2018))(x2019))
  })
  let t2013 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t2012 = @simp.rewrite_tac(@list.List([@topology.thm("LIM_AT_POSINFINITY"), @vectors.thm("dist"), @realax.thm("real_ge")]))
  let t2011 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNIV")]))
  let t2010 = @simp.gen_rewrite_tac(fn(x2007 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s2008 = @equal.land_conv(x2007)
    fn(x2009 : @kernel.Term) -> @kernel.Thm raise {
      s2008(x2009)
    }
  }, @list.List([@integration.thm("HAS_INTEGRAL_ALT")]))
  let t2004 = @drule.match_mp(@integration.thm("INTEGRABLE_INTEGRAL"))
  let t2006 = @tactics.first_assum(fn(x2005 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t2004(x2005))
  })
  let t2036 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2006), t2010), t2011), @tactics.strip_tac), t2012), t2013), @tactics.disch_tac), t2020), t2021), t2022), t2023), t2024), @tactics.disch_tac), t2032), @tactics.ants_tac), t2035)
  thm_store.set("SYMMETRIC_INTERVAL_LIMIT", @tactics.prove(@term_syntax.parse_term("∀ g : (Cart[Real, Unit]) -> Cart[Real, 2], integrable_on(g, UNIV) → op_minus_minus_gt((a : Real) => integral(interval([(lift(-a), lift(a))]), g), integral(UNIV, g), at_posinfinity)"), t2036))
}

///|
/// FOURIER_INV_MODULATED_INTEGRABLE
fn step_130() -> Unit raise {
  let t2042 = @simp.asm_rewrite_tac(@list.List([]))
  let t2040 = @term_syntax.parse_term("-(x : Real)")
  let t2041 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("fourier((f : (Real) -> Cart[Real, 2]))"), t2040]), thm_store.get("FOURIER_MODULATION_ABSINT")))
  let t2043 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@integration.thm("ABSOLUTELY_INTEGRABLE_IMP_INTEGRABLE")), t2041), t2042)
  let t2039 = @simp.rewrite_tac(@list.List([@complexes.thm("CX_NEG"), @complexes.thm("COMPLEX_MUL_LNEG"), @complexes.thm("COMPLEX_MUL_RNEG"), @complexes.thm("COMPLEX_NEG_NEG")]))
  let t2044 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, Unit])")), @tactics.disch_tac), t2039), t2043])
  let t2038 = @tactics.exists_tac(@term_syntax.parse_term("(y : Cart[Real, Unit]) => cexp(-(ii * (Cx(-(x : Real)) * Cx(drop(y))))) * fourier((f : (Real) -> Cart[Real, 2]), drop(y))"))
  let t2037 = @tactics.match_mp_tac(@integration.thm("INTEGRABLE_EQ"))
  let t2045 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2037), t2038), @tactics.conj_tac), t2044)
  thm_store.set("FOURIER_INV_MODULATED_INTEGRABLE", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ x : Real, absolutely_integrable_on((z : Cart[Real, Unit]) => fourier(f, drop(z)), UNIV) → integrable_on((y : Cart[Real, Unit]) => cexp(ii * (Cx(x) * Cx(drop(y)))) * fourier(f, drop(y)), UNIV)"), t2045))
}

///|
/// FOURIER_283J
fn step_131() -> Unit raise {
  let t2057 = @simp.asm_rewrite_tac(@list.List([]))
  let t2055 = @term_syntax.parse_term("(d : Real)")
  let t2056 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("(K : Real)"), t2055]))
  let t2058 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FOURIER_283I")), t2056), t2057)
  let t2051 = @simp.asm_rewrite_tac(@list.List([]))
  let t2050 = @tactics.match_mp_tac(thm_store.get("FOURIER_INV_MODULATED_INTEGRABLE"))
  let t2049 = @tactics.match_mp_tac(thm_store.get("SYMMETRIC_INTERVAL_LIMIT"))
  let t2059 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@canal.thm("LIM_COMPLEX_LMUL")), t2049), t2050), t2051), t2058])
  let t2048 = @simp.rewrite_tac(@list.List([@topology.thm("TRIVIAL_LIMIT_AT_POSINFINITY")]))
  let t2047 = @tactics.exists_tac(@term_syntax.parse_term("(a : Real) => Cx(inv(sqrt(real_of_num(2) * pi))) * integral(interval([(lift(-a), lift(a))]), (y : Cart[Real, Unit]) => cexp(ii * (Cx((x : Real)) * Cx(drop(y)))) * fourier((f : (Real) -> Cart[Real, 2]), drop(y)))"))
  let t2046 = @tactics.match_mp_tac(@bool.ispec(@term_syntax.parse_term("at_posinfinity"), @topology.thm("LIM_UNIQUE")))
  let t2060 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2046), t2047), t2048), @tactics.conj_tac), t2059)
  thm_store.set("FOURIER_283J", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ x : Real, ∀ K : Real, ∀ d : Real, real_of_num(0) < d && d <= real_of_num(1) && real_of_num(0) <= K && (∀ v : Real, abs(v) <= d → norm(f(x - v) - f(x)) <= K * abs(v)) && absolutely_integrable_on((z : Cart[Real, Unit]) => f(drop(z)), UNIV) && absolutely_integrable_on((z : Cart[Real, Unit]) => fourier(f, drop(z)), UNIV) → Cx(inv(sqrt(real_of_num(2) * pi))) * integral(UNIV, (y : Cart[Real, Unit]) => cexp(ii * (Cx(x) * Cx(drop(y)))) * fourier(f, drop(y))) == f(x)"), t2060))
}

///|
/// VDERIV_EQ
fn step_132() -> Unit raise {
  let t2061 = @meson.meson_tac(@list.List([]))
  thm_store.set("VDERIV_EQ", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Cart[Real, N], ∀ d : Cart[Real, N], ∀ e : Cart[Real, N], ∀ net : Net[Cart[Real, Unit]], d == e → has_vector_derivative(f, d, net) → has_vector_derivative(f, e, net)"), t2061))
}

///|
/// RDERIV_EQ
fn step_133() -> Unit raise {
  let t2062 = @meson.meson_tac(@list.List([]))
  thm_store.set("RDERIV_EQ", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ d : Real, ∀ e : Real, ∀ net : Net[Real], d == e → has_real_derivative(f, d, net) → has_real_derivative(f, e, net)"), t2062))
}

///|
/// TAIL_ARITH_HELPER
fn step_134() -> Unit raise {
  let t2067 = @list.List([@simp.asm_simp_tac(@list.List([@equal.gsym(@real.thm("REAL_LT_LDIV_EQ"))])), @calc_rat.asm_real_arith_tac])
  let t2066 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(2) * (M : Real) < ((N : Real) - (B : Real)) * (P : Real)"), (x2063 : @kernel.Thm) => @tactics.mp_tac(x2063))
  let t2068 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2066), t2067)
  thm_store.set("TAIL_ARITH_HELPER", @tactics.prove(@term_syntax.parse_term("∀ M : Real, ∀ N : Real, ∀ B : Real, ∀ P : Real, real_of_num(0) <= M && real_of_num(0) < P && real_of_num(2) * M / P < N - B → M < (N - B) * P"), t2068))
}

///|
/// INTEGRABLE_TENDSTO_POSINFINITY_ZERO
fn step_135() -> Unit raise {
  let t2169 = @simp.asm_rewrite_tac(@list.List([]))
  let t2170 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("TAIL_ARITH_HELPER")), t2169), @calc_rat.asm_real_arith_tac), @calc_rat.asm_real_arith_tac])
  let t2168 = @tactics.subgoal_then(@term_syntax.parse_term("(M : Real) < ((N : Real) - (B : Real)) * (norm((L : Cart[Real, 2])) / real_of_num(2))"), (x2165 : @kernel.Thm) => @tactics.assume_tac(x2165))
  let t2161 = @simp.asm_simp_tac(@list.List([@integration.thm("CONTENT_1"), @vectors.thm("LIFT_DROP"), @vectors.thm("DROP_CMUL")]))
  let t2162 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@integration.thm("INTEGRAL_CONST"), @vectors.thm("LIFT_DROP")])), t2161), @calc_rat.real_arith_tac)
  let t2157 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t2156 = @tactics.match_mp_tac(@vectors.norm_arith(@term_syntax.parse_term("norm((fz : Cart[Real, 2]) - (L : Cart[Real, 2])) < norm(L) / real_of_num(2) → norm(L) / real_of_num(2) <= norm(fz)")))
  let t2155 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_DROP")]))
  let t2154 = @simp.expand_tac("g")
  let t2153 = @simp.rewrite_tac(@list.List([@topology.thm("IN_INTERVAL_1"), @vectors.thm("LIFT_DROP")]))
  let t2158 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, Unit])")), t2153), @tactics.strip_tac), t2154), t2155), t2156), t2157), @calc_rat.asm_real_arith_tac)
  let t2152 = @simp.asm_rewrite_tac(@list.List([@sets.thm("SUBSET_UNIV")]))
  let t2151 = @tactics.exists_tac(@term_syntax.parse_term("(UNIV : (Cart[Real, Unit]) -> Bool)"))
  let t2159 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@integration.thm("INTEGRABLE_ON_SUBINTERVAL")), t2151), t2152)
  let t2160 = @list.List([@simp.rewrite_tac(@list.List([@integration.thm("INTEGRABLE_CONST")])), t2159, t2158])
  let t2163 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t2160), t2162])
  let t2149 = @term_syntax.parse_term("interval([(lift((B : Real)), lift((N : Real)))])")
  let t2150 = @term_syntax.parse_term("(g : (Cart[Real, Unit]) -> Cart[Real, Unit])")
  let t2164 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(z : Cart[Real, Unit]) => lift(norm((L : Cart[Real, 2])) / real_of_num(2))"), t2150, t2149]), @integration.thm("INTEGRAL_DROP_LE"))), @tactics.ants_tac), t2163), @tactics.all_tac])
  let t2148 = @tactics.subgoal_then(@term_syntax.parse_term("((N : Real) - (B : Real)) * (norm((L : Cart[Real, 2])) / real_of_num(2)) <= drop(integral(interval([(lift(B), lift(N))]), (g : (Cart[Real, Unit]) -> Cart[Real, Unit])))"), (x2145 : @kernel.Thm) => @tactics.assume_tac(x2145))
  let t2139 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_DROP"), @vectors.thm("NORM_POS_LE")]))
  let t2138 = @simp.expand_tac("g")
  let t2140 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, Unit])")), @tactics.disch_tac), t2138), t2139)
  let t2141 = @simp.asm_rewrite_tac(@list.List([]))
  let t2137 = @simp.asm_rewrite_tac(@list.List([@sets.thm("SUBSET_UNIV")]))
  let t2136 = @tactics.exists_tac(@term_syntax.parse_term("(UNIV : (Cart[Real, Unit]) -> Bool)"))
  let t2142 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@integration.thm("INTEGRABLE_ON_SUBINTERVAL")), t2136), t2137)
  let t2143 = @list.List([@simp.rewrite_tac(@list.List([@sets.thm("SUBSET_UNIV")])), t2142, t2141, t2140])
  let t2135 = @tactics.repeat_tac(@tactics.conj_tac)
  let t2134 = @tactics.match_mp_tac(@integration.thm("INTEGRAL_SUBSET_DROP_LE"))
  let t2144 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("M"), t2134), t2135), t2143), @tactics.all_tac])
  let t2133 = @tactics.subgoal_then(@term_syntax.parse_term("drop(integral(interval([(lift((B : Real)), lift((N : Real)))]), (g : (Cart[Real, Unit]) -> Cart[Real, Unit]))) <= (M : Real)"), (x2130 : @kernel.Thm) => @tactics.assume_tac(x2130))
  let t2129 = @tactics.subgoal_then(@term_syntax.parse_term("(B : Real) <= (N : Real)"), (x2126 : @kernel.Thm) => @tactics.assume_tac(x2126))
  let t2125 = @simp.abbrev_tac(@term_syntax.parse_term("(N : Real) == real_of_num((n : Num))"))
  let t2122 = @term_syntax.parse_term("(n : Num)")
  let t2124 = @tactics.disch_then((x2123 : @kernel.Thm) => @tactics.x_choose_tac(t2122, x2123))
  let t2121 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(B : Real) + (real_of_num(2) * (M : Real) / (norm((L : Cart[Real, 2])) / real_of_num(2)) + real_of_num(1))"), @real.thm("REAL_ARCH_SIMPLE")))
  let t2120 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_DIV")), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t2119 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= real_of_num(2) * (M : Real) / (norm((L : Cart[Real, 2])) / real_of_num(2))"), (x2116 : @kernel.Thm) => @tactics.assume_tac(x2116))
  let t2115 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < norm((L : Cart[Real, 2])) / real_of_num(2)"), (x2112 : @kernel.Thm) => @tactics.assume_tac(x2112))
  let t2110 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_DROP"), @vectors.thm("NORM_POS_LE")]))
  let t2109 = @simp.expand_tac("g")
  let t2108 = @simp.asm_rewrite_tac(@list.List([]))
  let t2107 = @tactics.match_mp_tac(@integration.thm("INTEGRAL_DROP_POS"))
  let t2111 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("M"), t2107), t2108), t2109), t2110), @tactics.all_tac])
  let t2106 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (M : Real)"), (x2103 : @kernel.Thm) => @tactics.assume_tac(x2103))
  let t2102 = @simp.abbrev_tac(@term_syntax.parse_term("(M : Real) == drop(integral(UNIV, (g : (Cart[Real, Unit]) -> Cart[Real, Unit])))"))
  let t2100 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t2097 = @drule.match_mp(@integration.thm("ABSOLUTELY_INTEGRABLE_NORM"))
  let t2099 = @tactics.first_assum(fn(x2098 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t2097(x2098))
  })
  let t2093 = @tactics.match_mp_tac(@integration.thm("ABSOLUTELY_INTEGRABLE_IMP_INTEGRABLE"))
  let t2101 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("g"), t2093), t2099), t2100), @tactics.all_tac])
  let t2092 = @tactics.subgoal_then(@term_syntax.parse_term("integrable_on((g : (Cart[Real, Unit]) -> Cart[Real, Unit]), UNIV)"), (x2089 : @kernel.Thm) => @tactics.assume_tac(x2089))
  let t2088 = @simp.abbrev_tac(@term_syntax.parse_term("(g : (Cart[Real, Unit]) -> Cart[Real, Unit]) == ((z : Cart[Real, Unit]) => lift(norm((f : (Real) -> Cart[Real, 2])(drop(z)))))"))
  let t2087 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(B : Real)"))(@tactics.strip_assume_tac))
  let t2086 = @simp.rewrite_tac(@list.List([@realax.thm("real_ge"), @vectors.thm("dist")]))
  let t2082 = @term_syntax.parse_term("norm((L : Cart[Real, 2])) / real_of_num(2)")
  let t2085 = @tactics.disch_then(fn(x2084 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x2083 : @kernel.Thm) => @bool.spec(t2082, x2083))(x2084))
  })
  let t2076 = @simp.gen_rewrite_rule(fn(x2075 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x2075
  }, @list.List([@topology.thm("LIM_AT_POSINFINITY")]))
  let t2078 = @tactics.first_x_assum(fn(x2077 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t2076(x2077))
  })
  let t2071 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_POS_LE")]))
  let t2070 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("!(real_of_num(0) < (n : Real)) && real_of_num(0) <= n → n == real_of_num(0)")))
  let t2069 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("NORM_EQ_0"))]))
  let t2171 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2069), t2070), t2071), @tactics.disch_tac), t2078), t2085), @tactics.ants_tac), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t2086), t2087), t2088), t2092), t2101), t2102), t2106), t2111), t2115), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t2119), t2120), t2121), t2124), t2125), t2129), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t2133), t2144), t2148), t2164), t2168), t2170)
  thm_store.set("INTEGRABLE_TENDSTO_POSINFINITY_ZERO", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ L : Cart[Real, 2], absolutely_integrable_on((z : Cart[Real, Unit]) => f(drop(z)), UNIV) && op_minus_minus_gt(f, L, at_posinfinity) → L == vec(0)"), t2171))
}

///|
/// CEXP_KERNEL_VECTOR_DERIV
fn step_136() -> Unit raise {
  let t2173 = @tactics.conv_tac(@complexes.complex_ring)
  let t2172 = @tactics.match_mp_tac(@canal.thm("HAS_VECTOR_DERIVATIVE_REAL_COMPLEX"))
  let t2174 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2172), @canal.complex_diff_tac), t2173)
  thm_store.set("CEXP_KERNEL_VECTOR_DERIV", @tactics.prove(@term_syntax.parse_term("∀ y : Real, ∀ a : Cart[Real, Unit], has_vector_derivative((z : Cart[Real, Unit]) => cexp(-(ii * (Cx(y) * Cx(drop(z))))), -(ii * Cx(y)) * cexp(-(ii * (Cx(y) * Cx(drop(a))))), at(a))"), t2174))
}

///|
/// FF_CONTINUOUS_ON
fn step_137() -> Unit raise {
  let t2187 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_DROP")]))
  let t2183 = @term_syntax.parse_term("drop((x : Cart[Real, Unit]))")
  let t2186 = @tactics.first_x_assum(fn(x2185 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x2184 : @kernel.Thm) => @bool.spec(t2183, x2184))(x2185))
  })
  let t2179 = @tactics.exists_tac(@term_syntax.parse_term("(ffp : (Real) -> Cart[Real, 2])(drop((x : Cart[Real, Unit])))"))
  let t2178 = @tactics.match_mp_tac(@derivatives.thm("HAS_VECTOR_DERIVATIVE_IMP_DIFFERENTIABLE"))
  let t2177 = @tactics.match_mp_tac(@derivatives.thm("DIFFERENTIABLE_IMP_CONTINUOUS_AT"))
  let t2176 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, Unit])"))
  let t2175 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_AT_IMP_CONTINUOUS_ON"))
  let t2188 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2175), t2176), @tactics.disch_tac), t2177), t2178), t2179), t2186), t2187)
  thm_store.set("FF_CONTINUOUS_ON", @tactics.prove(@term_syntax.parse_term("∀ ff : (Real) -> Cart[Real, 2], ∀ ffp : (Real) -> Cart[Real, 2], (∀ x : Real, has_vector_derivative((z : Cart[Real, Unit]) => ff(drop(z)), ffp(x), at(lift(x)))) → continuous_on((z : Cart[Real, Unit]) => ff(drop(z)), UNIV)"), t2188))
}

///|
/// KERNEL_TIMES_FF_INTEGRABLE
fn step_138() -> Unit raise {
  let t2204 = @simp.asm_rewrite_tac(@list.List([]))
  let t2203 = @tactics.exists_tac(@term_syntax.parse_term("(ffp : (Real) -> Cart[Real, 2])"))
  let t2202 = @tactics.match_mp_tac(thm_store.get("FF_CONTINUOUS_ON"))
  let t2201 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET_UNIV")]))
  let t2200 = @tactics.exists_tac(@term_syntax.parse_term("(UNIV : (Cart[Real, Unit]) -> Bool)"))
  let t2205 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_SUBSET")), t2200), t2201), t2202), t2203), t2204)
  let t2198 = @simp.rewrite_tac(@list.List([@transcendentals.thm("CONTINUOUS_ON_CEXP"), @topology.thm("CONTINUOUS_ON_ID")]))
  let t2197 = @simp.rewrite_tac(@list.List([@topology.thm("CONTINUOUS_ON_ID")]))
  let t2195 = @term_syntax.parse_term("interval([(lift(-(a : Real)), lift(a))])")
  let t2196 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(z : Cart[Real, Unit]) => z"), t2195]), @canal.thm("CONTINUOUS_ON_CX_DROP")))
  let t2194 = @tactics.match_mp_tac(@canal.thm("CONTINUOUS_ON_COMPLEX_LMUL"))
  let t2193 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_NEG"))
  let t2199 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_ASSOC")])), t2193), t2194), t2196), t2197), t2198])
  let t2192 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_ON_COMPOSE"))
  let t2191 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@trivia.thm("o_DEF"))]))
  let t2206 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@canal.thm("CONTINUOUS_ON_CX_LIFT")])), t2191), t2192), @tactics.conj_tac), t2199), t2205])
  let t2190 = @tactics.match_mp_tac(@canal.thm("CONTINUOUS_ON_COMPLEX_MUL"))
  let t2189 = @tactics.match_mp_tac(@integration.thm("INTEGRABLE_CONTINUOUS"))
  let t2207 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2189), t2190), @tactics.conj_tac), t2206)
  thm_store.set("KERNEL_TIMES_FF_INTEGRABLE", @tactics.prove(@term_syntax.parse_term("∀ ff : (Real) -> Cart[Real, 2], ∀ ffp : (Real) -> Cart[Real, 2], ∀ y : Real, ∀ a : Real, (∀ x : Real, has_vector_derivative((z : Cart[Real, Unit]) => ff(drop(z)), ffp(x), at(lift(x)))) → integrable_on((z : Cart[Real, Unit]) => cexp(-(ii * (Cx(y) * Cx(drop(z))))) * ff(drop(z)), interval([(lift(-a), lift(a))]))"), t2207))
}

///|
/// COMPLEX_COMBINE_SUB
fn step_139() -> Unit raise {
  let t2208 = @tactics.conv_tac(@complexes.complex_ring)
  thm_store.set("COMPLEX_COMBINE_SUB", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Real, 2], ∀ B : Cart[Real, 2], ∀ C : Cart[Real, 2], ∀ D : Cart[Real, 2], A == B - C && A == D → C == B + -D"), t2208))
}

///|
/// KERNEL_LMUL_INTEGRAL
fn step_140() -> Unit raise {
  let t2213 = @simp.asm_rewrite_tac(@list.List([]))
  let t2212 = @tactics.exists_tac(@term_syntax.parse_term("(ffp : (Real) -> Cart[Real, 2])"))
  let t2211 = @tactics.match_mp_tac(thm_store.get("KERNEL_TIMES_FF_INTEGRABLE"))
  let t2210 = @tactics.match_mp_tac(@canal.thm("INTEGRAL_COMPLEX_LMUL"))
  let t2209 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("COMPLEX_MUL_ASSOC"))]))
  let t2214 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2209), t2210), t2211), t2212), t2213)
  thm_store.set("KERNEL_LMUL_INTEGRAL", @tactics.prove(@term_syntax.parse_term("∀ ff : (Real) -> Cart[Real, 2], ∀ ffp : (Real) -> Cart[Real, 2], ∀ y : Real, ∀ a : Real, (∀ x : Real, has_vector_derivative((z : Cart[Real, Unit]) => ff(drop(z)), ffp(x), at(lift(x)))) → integral(interval([(lift(-a), lift(a))]), (z : Cart[Real, Unit]) => -(ii * Cx(y)) * cexp(-(ii * (Cx(y) * Cx(drop(z))))) * ff(drop(z))) == -(ii * Cx(y)) * integral(interval([(lift(-a), lift(a))]), (z : Cart[Real, Unit]) => cexp(-(ii * (Cx(y) * Cx(drop(z))))) * ff(drop(z)))"), t2214))
}

///|
/// FOURIER_IBP_FINITE
fn step_141() -> Unit raise {
  let t2260 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_LNEG"), @complexes.thm("COMPLEX_NEG_NEG")]))
  let t2259 = @tactics.first_x_assum(fn(x2254 : @kernel.Thm) -> @tactics.Tactic {
    let eq2 = x2254
    @tactics.first_x_assum(fn(x2256 : @kernel.Thm) -> @tactics.Tactic raise {
      let eq1 = x2256
      let t2258 = @bool.conj(eq1, eq2)
      @tactics.mp_tac(@drule.match_mp(thm_store.get("COMPLEX_COMBINE_SUB"))(t2258))
    })
  })
  let t2253 = @list.List([@simp.asm_rewrite_tac(@list.List([])), @tactics.all_tac])
  let t2249 = @term_syntax.parse_term("(a : Real)")
  let t2250 = @term_syntax.parse_term("(y : Real)")
  let t2251 = @term_syntax.parse_term("(ffp : (Real) -> Cart[Real, 2])")
  let t2252 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(ff : (Real) -> Cart[Real, 2])"), t2251, t2250, t2249]), thm_store.get("KERNEL_LMUL_INTEGRAL")))
  let t2246 = @simp.rewrite_rule(@list.List([]))
  let t2244 = @drule.match_mp(@integration.thm("INTEGRAL_UNIQUE"))
  let t2242 = @simp.rewrite_rule(@list.List([]))
  let t2248 = @tactics.disch_then(fn(x2247 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x2245 : @kernel.Thm) -> @tactics.Tactic raise {
      (fn(x2243 : @kernel.Thm) -> @tactics.Tactic raise {
        (@tactics.assume_tac)(t2242(x2243))
      })(t2244(x2245))
    })(t2246(x2247))
  })
  let t2235 = @simp.asm_simp_tac(@list.List([@integration.thm("INTEGRABLE_INTEGRAL")]))
  let t2236 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.complex_ring(@term_syntax.parse_term("(b : Cart[Real, 2]) - (b - (z : Cart[Real, 2])) == z"))])), t2235)
  let t2232 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_DROP")]))
  let t2228 = @term_syntax.parse_term("drop((x : Cart[Real, Unit]))")
  let t2231 = @tactics.first_x_assum(fn(x2230 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x2229 : @kernel.Thm) => @bool.spec(t2228, x2229))(x2230))
  })
  let t2233 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@derivatives.thm("HAS_VECTOR_DERIVATIVE_AT_WITHIN")), t2231), t2232)
  let t2224 = @simp.rewrite_tac(@list.List([thm_store.get("CEXP_KERNEL_VECTOR_DERIV")]))
  let t2234 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@derivatives.thm("HAS_VECTOR_DERIVATIVE_AT_WITHIN")), t2224), t2233])
  let t2237 = @list.List([@calc_rat.asm_real_arith_tac, @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), @tactics.conj_tac), t2234), t2236])
  let t2238 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t2237), @tactics.all_tac])
  let t2223 = @simp.rewrite_tac(@list.List([@complexes.thm("BILINEAR_COMPLEX_MUL"), @vectors.thm("LIFT_DROP")]))
  let t2215 = @term_syntax.parse_term("cexp(-(ii * (Cx((y : Real)) * Cx((a : Real))))) * (ff : (Real) -> Cart[Real, 2])(a) - cexp(-(ii * (Cx(y) * Cx(-a)))) * ff(-a) - integral(interval([(lift(-a), lift(a))]), (z : Cart[Real, Unit]) => cexp(-(ii * (Cx(y) * Cx(drop(z))))) * (ffp : (Real) -> Cart[Real, 2])(drop(z)))")
  let t2216 = @term_syntax.parse_term("lift((a : Real))")
  let t2217 = @term_syntax.parse_term("lift(-(a : Real))")
  let t2218 = @term_syntax.parse_term("(z : Cart[Real, Unit]) => (ffp : (Real) -> Cart[Real, 2])(drop(z))")
  let t2219 = @term_syntax.parse_term("(z : Cart[Real, Unit]) => -(ii * Cx((y : Real))) * cexp(-(ii * (Cx(y) * Cx(drop(z)))))")
  let t2220 = @term_syntax.parse_term("(z : Cart[Real, Unit]) => (ff : (Real) -> Cart[Real, 2])(drop(z))")
  let t2221 = @term_syntax.parse_term("(z : Cart[Real, Unit]) => cexp(-(ii * (Cx((y : Real)) * Cx(drop(z)))))")
  let t2222 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("complex_mul"), t2221, t2220, t2219, t2218, t2217, t2216, t2215]), @integration.thm("INTEGRATION_BY_PARTS_SIMPLE")))
  let t2261 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2222), t2223), @tactics.ants_tac), t2238), t2248), t2252), @tactics.ants_tac), t2253), @tactics.disch_tac), t2259), t2260)
  thm_store.set("FOURIER_IBP_FINITE", @tactics.prove(@term_syntax.parse_term("∀ ff : (Real) -> Cart[Real, 2], ∀ ffp : (Real) -> Cart[Real, 2], ∀ y : Real, ∀ a : Real, real_of_num(0) <= a && (∀ x : Real, has_vector_derivative((z : Cart[Real, Unit]) => ff(drop(z)), ffp(x), at(lift(x)))) && integrable_on((z : Cart[Real, Unit]) => cexp(-(ii * (Cx(y) * Cx(drop(z))))) * ffp(drop(z)), interval([(lift(-a), lift(a))])) → integral(interval([(lift(-a), lift(a))]), (z : Cart[Real, Unit]) => cexp(-(ii * (Cx(y) * Cx(drop(z))))) * ffp(drop(z))) == cexp(-(ii * (Cx(y) * Cx(a)))) * ff(a) - cexp(-(ii * (Cx(y) * Cx(-a)))) * ff(-a) + ii * Cx(y) * integral(interval([(lift(-a), lift(a))]), (z : Cart[Real, Unit]) => cexp(-(ii * (Cx(y) * Cx(drop(z))))) * ff(drop(z)))"), t2261))
}

///|
/// BOUNDARY_TERM_POS
fn step_142() -> Unit raise {
  let t2266 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@complexes.thm("COMPLEX_VEC_0"))]))
  let t2265 = @simp.rewrite_tac(@list.List([thm_store.get("FOURIER_KERNEL_NORM"), @realax.thm("REAL_LE_REFL")]))
  let t2267 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@metric.thm("ALWAYS_EVENTUALLY")), @tactics.gen_tac), @tactics.beta_tac), @tactics.disj1_tac), t2265), t2266])
  let t2264 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t2263 = @tactics.match_mp_tac(@canal.thm("LIM_NULL_COMPLEX_LMUL_BOUNDED"))
  let t2262 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_VEC_0")]))
  let t2268 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2262), t2263), t2264), @tactics.conj_tac), t2267)
  thm_store.set("BOUNDARY_TERM_POS", @tactics.prove(@term_syntax.parse_term("∀ ff : (Real) -> Cart[Real, 2], ∀ y : Real, op_minus_minus_gt(ff, vec(0), at_posinfinity) → op_minus_minus_gt((a : Real) => cexp(-(ii * (Cx(y) * Cx(a)))) * ff(a), vec(0), at_posinfinity)"), t2268))
}

///|
/// BOUNDARY_TERM_NEG
fn step_143() -> Unit raise {
  let t2273 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@complexes.thm("COMPLEX_VEC_0"))]))
  let t2272 = @simp.rewrite_tac(@list.List([thm_store.get("FOURIER_KERNEL_NORM"), @realax.thm("REAL_LE_REFL")]))
  let t2274 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@metric.thm("ALWAYS_EVENTUALLY")), @tactics.gen_tac), @tactics.beta_tac), @tactics.disj1_tac), t2272), t2273])
  let t2271 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t2270 = @tactics.match_mp_tac(@canal.thm("LIM_NULL_COMPLEX_LMUL_BOUNDED"))
  let t2269 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_VEC_0")]))
  let t2275 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2269), t2270), t2271), @tactics.conj_tac), t2274)
  thm_store.set("BOUNDARY_TERM_NEG", @tactics.prove(@term_syntax.parse_term("∀ ff : (Real) -> Cart[Real, 2], ∀ y : Real, op_minus_minus_gt((a : Real) => ff(-a), vec(0), at_posinfinity) → op_minus_minus_gt((a : Real) => cexp(-(ii * (Cx(y) * Cx(-a)))) * ff(-a), vec(0), at_posinfinity)"), t2275))
}

///|
/// FOURIER_283CI_RAW
fn step_144() -> Unit raise {
  let t2308 = @simp.asm_rewrite_tac(@list.List([]))
  let t2307 = @tactics.match_mp_tac(@integration.thm("ABSOLUTELY_INTEGRABLE_IMP_INTEGRABLE"))
  let t2306 = @tactics.match_mp_tac(thm_store.get("SYMMETRIC_INTERVAL_LIMIT"))
  let t2309 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@canal.thm("LIM_COMPLEX_LMUL")), t2306), t2307), t2308)
  let t2305 = @simp.asm_simp_tac(@list.List([thm_store.get("BOUNDARY_TERM_POS"), thm_store.get("BOUNDARY_TERM_NEG")]))
  let t2304 = @tactics.match_mp_tac(@topology.thm("LIM_SUB"))
  let t2310 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.subst1_tac(@vectors.vector_arith(@term_syntax.parse_term("vec(0) == vec(0) - vec(0)"))), t2304), t2305), t2309])
  let t2303 = @tactics.match_mp_tac(@topology.thm("LIM_ADD"))
  let t2311 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x2302 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x2296 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s2297 = @equal.rator_conv(x2296)
      fn(x2298 : @kernel.Term) -> @kernel.Thm raise {
        s2297(x2298)
      }
    })((fn(x2299 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s2300 = @equal.rand_conv(x2299)
      fn(x2301 : @kernel.Term) -> @kernel.Thm raise {
        s2300(x2301)
      }
    })(x2302))
  }, @list.List([@equal.gsym(@vectors.thm("VECTOR_ADD_LID"))])), t2303), @tactics.conj_tac), t2310)
  let t2294 = @simp.asm_rewrite_tac(@list.List([@sets.thm("SUBSET_UNIV")]))
  let t2293 = @tactics.exists_tac(@term_syntax.parse_term("(UNIV : (Cart[Real, Unit]) -> Bool)"))
  let t2292 = @tactics.match_mp_tac(@integration.thm("ABSOLUTELY_INTEGRABLE_ON_SUBINTERVAL"))
  let t2295 = @list.List([@calc_rat.asm_real_arith_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@integration.thm("ABSOLUTELY_INTEGRABLE_IMP_INTEGRABLE")), t2292), t2293), t2294)])
  let t2291 = @simp.asm_rewrite_tac(@list.List([]))
  let t2290 = @tactics.match_mp_tac(thm_store.get("FOURIER_IBP_FINITE"))
  let t2289 = @tactics.conv_tac(@equal.sym_conv)
  let t2288 = @tactics.x_gen_tac(@term_syntax.parse_term("(a : Real)"))
  let t2287 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(0)"))
  let t2312 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@topology.thm("EVENTUALLY_AT_POSINFINITY")])), t2287), t2288), @tactics.disch_tac), @tactics.beta_tac), t2289), t2290), t2291), @tactics.conj_tac), t2295), t2311])
  let t2286 = @list.List([@tactics.all_tac, @simp.rewrite_tac(@list.List([]))])
  let t2282 = @term_syntax.parse_term("ii * Cx((y : Real)) * integral(UNIV, (z : Cart[Real, Unit]) => cexp(-(ii * (Cx(y) * Cx(drop(z))))) * (ff : (Real) -> Cart[Real, 2])(drop(z)))")
  let t2283 = @term_syntax.parse_term("(a : Real) => integral(interval([(lift(-a), lift(a))]), (z : Cart[Real, Unit]) => cexp(-(ii * (Cx((y : Real)) * Cx(drop(z))))) * (ffp : (Real) -> Cart[Real, 2])(drop(z)))")
  let t2284 = @term_syntax.parse_term("(a : Real) => cexp(-(ii * (Cx((y : Real)) * Cx(a)))) * (ff : (Real) -> Cart[Real, 2])(a) - cexp(-(ii * (Cx(y) * Cx(-a)))) * ff(-a) + ii * Cx(y) * integral(interval([(lift(-a), lift(a))]), (z : Cart[Real, Unit]) => cexp(-(ii * (Cx(y) * Cx(drop(z))))) * ff(drop(z)))")
  let t2285 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("at_posinfinity"), t2284, t2283, t2282]), @topology.thm("LIM_TRANSFORM_EVENTUALLY")))
  let t2280 = @simp.asm_rewrite_tac(@list.List([]))
  let t2279 = @tactics.match_mp_tac(@integration.thm("ABSOLUTELY_INTEGRABLE_IMP_INTEGRABLE"))
  let t2281 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SYMMETRIC_INTERVAL_LIMIT")), t2279), t2280), @tactics.all_tac])
  let t2278 = @simp.rewrite_tac(@list.List([@topology.thm("TRIVIAL_LIMIT_AT_POSINFINITY")]))
  let t2277 = @tactics.exists_tac(@term_syntax.parse_term("(a : Real) => integral(interval([(lift(-a), lift(a))]), (z : Cart[Real, Unit]) => cexp(-(ii * (Cx((y : Real)) * Cx(drop(z))))) * (ffp : (Real) -> Cart[Real, 2])(drop(z)))"))
  let t2276 = @tactics.match_mp_tac(@bool.ispec(@term_syntax.parse_term("at_posinfinity"), @topology.thm("LIM_UNIQUE")))
  let t2313 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2276), t2277), t2278), @tactics.conj_tac), t2281), t2285), @tactics.ants_tac), t2286), @tactics.conj_tac), t2312)
  thm_store.set("FOURIER_283CI_RAW", @tactics.prove(@term_syntax.parse_term("∀ ff : (Real) -> Cart[Real, 2], ∀ ffp : (Real) -> Cart[Real, 2], ∀ y : Real, (∀ x : Real, has_vector_derivative((z : Cart[Real, Unit]) => ff(drop(z)), ffp(x), at(lift(x)))) && op_minus_minus_gt(ff, vec(0), at_posinfinity) && op_minus_minus_gt((a : Real) => ff(-a), vec(0), at_posinfinity) && absolutely_integrable_on((z : Cart[Real, Unit]) => cexp(-(ii * (Cx(y) * Cx(drop(z))))) * ffp(drop(z)), UNIV) && absolutely_integrable_on((z : Cart[Real, Unit]) => cexp(-(ii * (Cx(y) * Cx(drop(z))))) * ff(drop(z)), UNIV) → integral(UNIV, (z : Cart[Real, Unit]) => cexp(-(ii * (Cx(y) * Cx(drop(z))))) * ffp(drop(z))) == ii * Cx(y) * integral(UNIV, (z : Cart[Real, Unit]) => cexp(-(ii * (Cx(y) * Cx(drop(z))))) * ff(drop(z)))"), t2313))
}

///|
/// MUL_SWAP3
fn step_145() -> Unit raise {
  let t2314 = @tactics.conv_tac(@complexes.complex_ring)
  thm_store.set("MUL_SWAP3", @tactics.prove(@term_syntax.parse_term("∀ c : Cart[Real, 2], ∀ e : Cart[Real, 2], ∀ w : Cart[Real, 2], c * (e * w) == e * (c * w)"), t2314))
}

///|
/// FOURIER_283CI
fn step_146() -> Unit raise {
  let t2324 = @simp.rewrite_tac(@list.List([thm_store.get("MUL_SWAP3")]))
  let t2323 = @tactics.disch_then((x2320 : @kernel.Thm) => @tactics.subst1_tac(x2320))
  let t2319 = @simp.asm_rewrite_tac(@list.List([]))
  let t2316 = @term_syntax.parse_term("(y : Real)")
  let t2317 = @term_syntax.parse_term("(ffp : (Real) -> Cart[Real, 2])")
  let t2318 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(ff : (Real) -> Cart[Real, 2])"), t2317, t2316]), thm_store.get("FOURIER_283CI_RAW")))
  let t2315 = @simp.rewrite_tac(@list.List([thm_store.get("fourier")]))
  let t2325 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2315), t2318), t2319), t2323), t2324)
  thm_store.set("FOURIER_283CI", @tactics.prove(@term_syntax.parse_term("∀ ff : (Real) -> Cart[Real, 2], ∀ ffp : (Real) -> Cart[Real, 2], ∀ y : Real, (∀ x : Real, has_vector_derivative((z : Cart[Real, Unit]) => ff(drop(z)), ffp(x), at(lift(x)))) && op_minus_minus_gt(ff, vec(0), at_posinfinity) && op_minus_minus_gt((a : Real) => ff(-a), vec(0), at_posinfinity) && absolutely_integrable_on((z : Cart[Real, Unit]) => cexp(-(ii * (Cx(y) * Cx(drop(z))))) * ffp(drop(z)), UNIV) && absolutely_integrable_on((z : Cart[Real, Unit]) => cexp(-(ii * (Cx(y) * Cx(drop(z))))) * ff(drop(z)), UNIV) → fourier(ffp, y) == ii * Cx(y) * fourier(ff, y)"), t2325))
}

///|
/// INV_SQ_INTERVAL_INTEGRAL
fn step_147() -> Unit raise {
  let t2334 = @simp.rewrite_tac(@list.List([@realanalysis.thm("HAS_REAL_DERIVATIVE_ATN")]))
  let t2333 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_DERIVATIVE_ATREAL_WITHIN"))
  let t2335 = @list.List([@calc_rat.asm_real_arith_tac, @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2333), t2334)])
  let t2332 = @tactics.match_mp_tac(@realanalysis.thm("REAL_FUNDAMENTAL_THEOREM_OF_CALCULUS"))
  let t2331 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@transcendentals.thm("ATN_NEG")])), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t2330 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(2) * atn((a : Real)) == atn(a) - atn(-a)"), (x2327 : @kernel.Thm) => @tactics.subst1_tac(x2327))
  let t2326 = @tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRAL_UNIQUE"))
  let t2336 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2326), t2330), t2331), t2332), @tactics.conj_tac), t2335)
  thm_store.set("INV_SQ_INTERVAL_INTEGRAL", @tactics.prove(@term_syntax.parse_term("∀ a : Real, real_of_num(0) <= a → real_integral(real_interval([(-a, a)]), (y : Real) => inv(real_of_num(1) + pow(y, 2))) == real_of_num(2) * atn(a)"), t2336))
}

///|
/// INV_SQ_REAL_INTEGRABLE
fn step_148() -> Unit raise {
  let t2398 = @tactics.mp_tac(@transcendentals.thm("PI_POS"))
  let t2399 = @tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("real_of_num((k : Num))"), @transcendentals.thm("ATN_BOUND"))), t2398), @calc_rat.real_arith_tac)
  let t2397 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POS")]))
  let t2396 = @tactics.match_mp_tac(thm_store.get("INV_SQ_INTERVAL_INTEGRAL"))
  let t2395 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_INTEGRAL_RESTRICT_UNIV")]))
  let t2393 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(abs((y : Real)) <= (k : Real)) == (-k <= y && y <= k)"))]))
  let t2394 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @misc.thm("IN_REAL_INTERVAL")])), @tactics.gen_tac), t2393), @tactics.all_tac])
  let t2400 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("((y : Real) => if abs(y) <= real_of_num((k : Num)) { inv(real_of_num(1) + pow(y, 2)) } else { real_of_num(0) }) == ((y : Real) => if IN(y, real_interval([(-real_of_num(k), real_of_num(k))])) { inv(real_of_num(1) + pow(y, 2)) } else { real_of_num(0) })"), (x2390 : @kernel.Thm) => @tactics.subst1_tac(x2390)), t2394), t2395), t2396), t2397), t2399])
  let t2389 = @tactics.subgoal_then(@term_syntax.parse_term("real_integral(UNIV, (y : Real) => if abs(y) <= real_of_num((k : Num)) { inv(real_of_num(1) + pow(y, 2)) } else { real_of_num(0) }) == real_of_num(2) * atn(real_of_num(k))"), (x2386 : @kernel.Thm) => @tactics.subst1_tac(x2386))
  let t2385 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t2384 = @tactics.exists_tac(@term_syntax.parse_term("pi"))
  let t2401 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.thm("real_bounded"), @sets.thm("FORALL_IN_GSPEC")])), t2384), t2385), t2389), t2400)
  let t2383 = @simp.asm_rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")]))
  let t2382 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((N : Num))"))
  let t2381 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t2380 = @tactics.subgoal_then(@term_syntax.parse_term("abs((x : Real)) <= real_of_num((n : Num))"), fn(x2378 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x2378
    @meson.asm_meson_tac(@list.List([th]))
  })
  let t2377 = @simp.asm_rewrite_tac(@list.List([]))
  let t2376 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t2375 = @tactics.exists_tac(@term_syntax.parse_term("(N : Num)"))
  let t2372 = @term_syntax.parse_term("(N : Num)")
  let t2374 = @tactics.disch_then((x2373 : @kernel.Thm) => @tactics.x_choose_tac(t2372, x2373))
  let t2371 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("abs((x : Real))"), @real.thm("REAL_ARCH_SIMPLE")))
  let t2370 = @simp.rewrite_tac(@list.List([@metric.thm("EVENTUALLY_SEQUENTIALLY")]))
  let t2369 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_EVENTUALLY"))
  let t2402 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t2369), t2370), t2371), t2374), t2375), t2376), @tactics.disch_tac), @class.cond_cases_tac), t2377), t2380), t2381), t2382), t2383)
  let t2368 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_OF_NUM_SUC"))]))
  let t2367 = @tactics.repeat_tac(@tactics.pop_assum((x2364 : @kernel.Thm) => @tactics.mp_tac(x2364)))
  let t2363 = @simp.asm_rewrite_tac(@list.List([@realax.thm("REAL_LE_REFL")]))
  let t2362 = @tactics.repeat_tac(@class.cond_cases_tac)
  let t2360 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), @real.thm("REAL_LE_POW_2")))
  let t2361 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_INV")), t2360), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t2359 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= inv(real_of_num(1) + pow((x : Real), 2))"), (x2356 : @kernel.Thm) => @tactics.assume_tac(x2356))
  let t2403 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t2359), t2361), t2362), t2363), t2367), t2368), @calc_rat.real_arith_tac)
  let t2353 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(w : Real)"), @real.thm("REAL_LE_POW_2")))
  let t2354 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(w : Real)")), @tactics.disch_tac), t2353), @calc_rat.real_arith_tac)
  let t2352 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_ID")]))
  let t2351 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_POW"))
  let t2350 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_CONST")]))
  let t2355 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_ADD")), t2350), t2351), t2352), t2354])
  let t2349 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_INV"))
  let t2348 = @tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRABLE_CONTINUOUS"))
  let t2347 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_INTEGRABLE_RESTRICT_UNIV")]))
  let t2345 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(abs((y : Real)) <= (k : Real)) == (-k <= y && y <= k)"))]))
  let t2346 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @misc.thm("IN_REAL_INTERVAL")])), @tactics.gen_tac), t2345), @tactics.all_tac])
  let t2404 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @tactics.subgoal_then(@term_syntax.parse_term("((y : Real) => if abs(y) <= real_of_num((k : Num)) { inv(real_of_num(1) + pow(y, 2)) } else { real_of_num(0) }) == ((y : Real) => if IN(y, real_interval([(-real_of_num(k), real_of_num(k))])) { inv(real_of_num(1) + pow(y, 2)) } else { real_of_num(0) })"), (x2342 : @kernel.Thm) => @tactics.subst1_tac(x2342))), t2346), t2347), t2348), t2349), @tactics.conj_tac), t2355), t2403, t2402, t2401])
  let t2341 = @tactics.repeat_tac(@tactics.conj_tac)
  let t2340 = @simp.rewrite_tac(@list.List([]))
  let t2339 = @list.List([@tactics.all_tac, @simp.simp_tac(@list.List([]))])
  let t2337 = @term_syntax.parse_term("(UNIV : (Real) -> Bool)")
  let t2338 = @term_syntax.parse_term("(y : Real) => inv(real_of_num(1) + pow(y, 2))")
  let t2405 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(k : Num) => (y : Real) => if abs(y) <= real_of_num(k) { inv(real_of_num(1) + pow(y, 2)) } else { real_of_num(0) }"), t2338, t2337]), @realanalysis.thm("REAL_MONOTONE_CONVERGENCE_INCREASING"))), @tactics.ants_tac), t2339), t2340), t2341), t2404)
  thm_store.set("INV_SQ_REAL_INTEGRABLE", @tactics.prove(@term_syntax.parse_term("real_integrable_on((y : Real) => inv(real_of_num(1) + pow(y, 2)), UNIV)"), t2405))
}

///|
/// II_CX_SQ
fn step_149() -> Unit raise {
  let t2410 = @tactics.conv_tac(@complexes.complex_ring)
  let t2411 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("COMPLEX_POW_2")), @complexes.thm("COMPLEX_POW_II_2")])), t2410)
  let t2409 = @tactics.conv_tac(@complexes.complex_ring)
  let t2412 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.thm("CX_POW")])), t2409), t2411])
  let t2413 = @tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @tactics.subgoal_then(@term_syntax.parse_term("ii * Cx((y : Real)) * (ii * Cx(y)) == ii * ii * Cx(pow(y, 2))"), (x2406 : @kernel.Thm) => @tactics.subst1_tac(x2406))), t2412)
  thm_store.set("II_CX_SQ", @tactics.prove(@term_syntax.parse_term("∀ y : Real, ii * Cx(y) * (ii * Cx(y)) == -Cx(pow(y, 2))"), t2413))
}

///|
/// FHAT_DOMINATION_BOUND
fn step_150() -> Unit raise {
  let t2426 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ADD_RDISTRIB"), @realax.thm("REAL_MUL_LID")]))
  let t2425 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_RDIV_EQ"), @equal.gsym(@realax.thm("real_div"))]))
  let t2424 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(y : Real)"), @real.thm("REAL_LE_POW_2"))), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t2423 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < real_of_num(1) + pow((y : Real), 2)"), (x2420 : @kernel.Thm) => @tactics.assume_tac(x2420))
  let t2418 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(y : Real)"), @real.thm("REAL_LE_POW_2")))
  let t2419 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_MUL"), @vectors.thm("NORM_NEG"), @complexes.thm("COMPLEX_NORM_CX")])), t2418), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t2417 = @tactics.subgoal_then(@term_syntax.parse_term("norm(-Cx(pow((y : Real), 2)) * (w : Cart[Real, 2])) == pow(y, 2) * norm(w)"), (x2414 : @kernel.Thm) => @tactics.assume_tac(x2414))
  let t2427 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2417), t2419), t2423), t2424), t2425), t2426), @calc_rat.asm_real_arith_tac)
  thm_store.set("FHAT_DOMINATION_BOUND", @tactics.prove(@term_syntax.parse_term("∀ w : Cart[Real, 2], ∀ y : Real, ∀ K : Real, norm(w) <= K && norm(-Cx(pow(y, 2)) * w) <= K → norm(w) <= real_of_num(2) * K * inv(real_of_num(1) + pow(y, 2))"), t2427))
}

///|
/// FOURIER_BOUND_UNIFORM
fn step_151() -> Unit raise {
  let t2437 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t2434 = @drule.match_mp(@integration.thm("ABSOLUTELY_INTEGRABLE_NORM"))
  let t2436 = @tactics.first_assum(fn(x2435 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t2434(x2435))
  })
  let t2438 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@integration.thm("ABSOLUTELY_INTEGRABLE_IMP_INTEGRABLE")), t2436), t2437)
  let t2430 = @simp.asm_simp_tac(@list.List([thm_store.get("FOURIER_MODULATION_ABSINT")]))
  let t2439 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@integration.thm("ABSOLUTELY_INTEGRABLE_IMP_INTEGRABLE")), t2430), t2438])
  let t2429 = @tactics.match_mp_tac(thm_store.get("FOURIER_BOUND"))
  let t2428 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1) / sqrt(real_of_num(2) * pi) * drop(integral(UNIV, (x : Cart[Real, Unit]) => lift(norm((f : (Real) -> Cart[Real, 2])(drop(x))))))"))
  let t2440 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2428), @tactics.gen_tac), t2429), @tactics.conj_tac), t2439)
  thm_store.set("FOURIER_BOUND_UNIFORM", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], absolutely_integrable_on((z : Cart[Real, Unit]) => f(drop(z)), UNIV) → (∃ K : Real, ∀ y : Real, norm(fourier(f, y)) <= K)"), t2440))
}

///|
/// DOMINATOR_SQ_INTEGRABLE
fn step_152() -> Unit raise {
  let t2445 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_INTEGRABLE_ON"), @vectors.thm("IMAGE_LIFT_UNIV"), @trivia.thm("o_DEF"), @vectors.thm("LIFT_DROP")]))
  let t2444 = @simp.rewrite_tac(@list.List([thm_store.get("INV_SQ_REAL_INTEGRABLE")]))
  let t2446 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRABLE_LMUL")), t2444), t2445])
  let t2447 = @tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @tactics.subgoal_then(@term_syntax.parse_term("real_integrable_on((y : Real) => real_of_num(2) * (K : Real) * inv(real_of_num(1) + pow(y, 2)), UNIV)"), (x2441 : @kernel.Thm) => @tactics.mp_tac(x2441))), t2446)
  thm_store.set("DOMINATOR_SQ_INTEGRABLE", @tactics.prove(@term_syntax.parse_term("∀ K : Real, integrable_on((z : Cart[Real, Unit]) => lift(real_of_num(2) * K * inv(real_of_num(1) + pow(drop(z), 2))), UNIV)"), t2447))
}

///|
/// FOURIER_283K
fn step_153() -> Unit raise {
  let t2498 = @simp.asm_rewrite_tac(@list.List([]))
  let t2497 = @tactics.exists_tac(@term_syntax.parse_term("(K2 : Real)"))
  let t2496 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t2495 = @tactics.disch_then(fn(x2494 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.subst1_tac)(@equal.sym(x2494))
  })
  let t2488 = @term_syntax.parse_term("drop((z : Cart[Real, Unit]))")
  let t2499 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.use_then("REL", fn(x2490 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x2489 : @kernel.Thm) => @bool.spec(t2488, x2489))(x2490))
  }), t2495), t2496), t2497), t2498), @calc_rat.real_arith_tac)
  let t2484 = @simp.asm_rewrite_tac(@list.List([]))
  let t2483 = @tactics.exists_tac(@term_syntax.parse_term("(K1 : Real)"))
  let t2500 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS")), t2483), t2484), @calc_rat.real_arith_tac), t2499])
  let t2482 = @tactics.match_mp_tac(thm_store.get("FHAT_DOMINATION_BOUND"))
  let t2481 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNIV"), @vectors.thm("LIFT_DROP")]))
  let t2501 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, Unit])")), t2481), t2482), @tactics.conj_tac), t2500)
  let t2502 = @simp.rewrite_tac(@list.List([thm_store.get("DOMINATOR_SQ_INTEGRABLE")]))
  let t2480 = @simp.asm_simp_tac(@list.List([thm_store.get("FOURIER_CONTINUOUS_ON")]))
  let t2503 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@measure.thm("CONTINUOUS_IMP_MEASURABLE_ON")), t2480), t2502, t2501])
  let t2479 = @tactics.repeat_tac(@tactics.conj_tac)
  let t2478 = @tactics.exists_tac(@term_syntax.parse_term("(z : Cart[Real, Unit]) => lift(real_of_num(2) * (abs((K1 : Real)) + abs((K2 : Real))) * inv(real_of_num(1) + pow(drop(z), 2)))"))
  let t2477 = @tactics.match_mp_tac(@measure.thm("MEASURABLE_BOUNDED_BY_INTEGRABLE_IMP_ABSOLUTELY_INTEGRABLE"))
  let t2474 = @term_syntax.parse_term("(K2 : Real)")
  let t2476 = @tactics.disch_then((x2475 : @kernel.Thm) => @tactics.x_choose_tac(t2474, x2475))
  let t2473 = @simp.asm_rewrite_tac(@list.List([]))
  let t2472 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(f'' : (Real) -> Cart[Real, 2])"), thm_store.get("FOURIER_BOUND_UNIFORM")))
  let t2469 = @term_syntax.parse_term("(K1 : Real)")
  let t2471 = @tactics.disch_then((x2470 : @kernel.Thm) => @tactics.x_choose_tac(t2469, x2470))
  let t2468 = @simp.asm_rewrite_tac(@list.List([]))
  let t2467 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(f : (Real) -> Cart[Real, 2])"), thm_store.get("FOURIER_BOUND_UNIFORM")))
  let t2465 = @simp.asm_simp_tac(@list.List([]))
  let t2464 = @tactics.match_mp_tac(thm_store.get("FOURIER_283CI"))
  let t2466 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.subgoal_then(@term_syntax.parse_term("fourier((f' : (Real) -> Cart[Real, 2]), (y : Real)) == ii * Cx(y) * fourier((f : (Real) -> Cart[Real, 2]), y) && fourier((f'' : (Real) -> Cart[Real, 2]), y) == ii * Cx(y) * fourier(f', y)"), fn(x2460 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x2460
    let t2463 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_ASSOC"), thm_store.get("II_CX_SQ")]))
    let t2462 = @bool.conjunct1(th)
    @tactics.then_tac(@simp.rewrite_tac(@list.List([@bool.conjunct2(th), t2462])), t2463)
  })), @tactics.conj_tac), t2464), t2465), @tactics.all_tac])
  let t2459 = @tactics.subgoal_then(@term_syntax.parse_term("∀ y : Real, fourier((f'' : (Real) -> Cart[Real, 2]), y) == -Cx(pow(y, 2)) * fourier((f : (Real) -> Cart[Real, 2]), y)"), (x2456 : @kernel.Thm) => @tactics.label_tac("REL", x2456))
  let t2453 = @simp.asm_simp_tac(@list.List([thm_store.get("FOURIER_MODULATION_ABSINT")]))
  let t2454 = @list.List([@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2453), @tactics.all_tac])
  let t2452 = @tactics.subgoal_then(@term_syntax.parse_term("∀ g : (Real) -> Cart[Real, 2], ∀ y : Real, absolutely_integrable_on((z : Cart[Real, Unit]) => g(drop(z)), UNIV) → absolutely_integrable_on((z : Cart[Real, Unit]) => cexp(-(ii * (Cx(y) * Cx(drop(z))))) * g(drop(z)), UNIV)"), (x2449 : @kernel.Thm) => @tactics.label_tac("MOD", x2449))
  let t2504 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2452), t2454), t2459), t2466), t2467), t2468), t2471), t2472), t2473), t2476), t2477), t2478), t2479), t2503)
  thm_store.set("FOURIER_283K", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ f' : (Real) -> Cart[Real, 2], ∀ f'' : (Real) -> Cart[Real, 2], (∀ x : Real, has_vector_derivative((z : Cart[Real, Unit]) => f(drop(z)), f'(x), at(lift(x)))) && (∀ x : Real, has_vector_derivative((z : Cart[Real, Unit]) => f'(drop(z)), f''(x), at(lift(x)))) && op_minus_minus_gt(f, vec(0), at_posinfinity) && op_minus_minus_gt((a : Real) => f(-a), vec(0), at_posinfinity) && op_minus_minus_gt(f', vec(0), at_posinfinity) && op_minus_minus_gt((a : Real) => f'(-a), vec(0), at_posinfinity) && absolutely_integrable_on((z : Cart[Real, Unit]) => f(drop(z)), UNIV) && absolutely_integrable_on((z : Cart[Real, Unit]) => f'(drop(z)), UNIV) && absolutely_integrable_on((z : Cart[Real, Unit]) => f''(drop(z)), UNIV) → absolutely_integrable_on((z : Cart[Real, Unit]) => fourier(f, drop(z)), UNIV)"), t2504))
}

///|
/// schwartz
fn step_154() -> Unit raise {
  thm_store.set("schwartz", @pair.new_definition(@term_syntax.parse_term("(schwartz : ((Real) -> Cart[Real, 2]) -> Bool)((h : (Real) -> Cart[Real, 2])) == (∃ d : (Num, Real) -> Cart[Real, 2], d(0) == h && (∀ n : Num, ∀ x : Real, has_vector_derivative((z : Cart[Real, Unit]) => d(n, drop(z)), d(SUC(n), x), at(lift(x)))) && (∀ k : Num, ∀ m : Num, ∃ B : Real, ∀ x : Real, pow(abs(x), k) * norm(d(m, x)) <= B))")))
}

///|
/// SCHWARTZ_DECAY_DOMINATION
fn step_155() -> Unit raise {
  let t2520 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ADD_RDISTRIB"), @realax.thm("REAL_MUL_LID")]))
  let t2519 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_RDIV_EQ")]))
  let t2518 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("real_div"))]))
  let t2517 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), @real.thm("REAL_LE_POW_2"))), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t2516 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < real_of_num(1) + pow((x : Real), 2)"), (x2513 : @kernel.Thm) => @tactics.assume_tac(x2513))
  let t2512 = @simp.rewrite_tac(@list.List([@realax.thm("real_pow"), @realax.thm("REAL_MUL_LID"), @real.thm("REAL_POW2_ABS")]))
  let t2508 = @term_syntax.parse_term("(x : Real)")
  let t2511 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x2510 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x2509 : @kernel.Thm) => @bool.spec(t2508, x2509))(x2510))
  }))
  let t2521 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2511), t2512), t2516), t2517), t2518), t2519), t2520), @calc_rat.real_arith_tac)
  thm_store.set("SCHWARTZ_DECAY_DOMINATION", @tactics.prove(@term_syntax.parse_term("∀ g : (Real) -> Cart[Real, 2], ∀ B0 : Real, ∀ B2 : Real, ∀ x : Real, (∀ x : Real, pow(abs(x), 0) * norm(g(x)) <= B0) && (∀ x : Real, pow(abs(x), 2) * norm(g(x)) <= B2) → norm(g(x)) <= (B0 + B2) * inv(real_of_num(1) + pow(x, 2))"), t2521))
}

///|
/// SCHWARTZ_ABSINT
fn step_156() -> Unit raise {
  let t2557 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("drop((z : Cart[Real, Unit]))"), @real.thm("REAL_LE_POW_2")))
  let t2558 = @list.List([@calc_rat.real_arith_tac, @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_INV")), t2557), @calc_rat.real_arith_tac)])
  let t2559 = @tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_RMUL")), @tactics.conj_tac), t2558)
  let t2554 = @kernel.assume_rule(@term_syntax.parse_term("∀ x : Real, pow(abs(x), 2) * norm((d : (Num, Real) -> Cart[Real, 2])(0, x)) <= (B2 : Real)"))
  let t2555 = @tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), t2554)), @calc_rat.real_arith_tac)
  let t2553 = @kernel.assume_rule(@term_syntax.parse_term("∀ x : Real, pow(abs(x), 0) * norm((d : (Num, Real) -> Cart[Real, 2])(0, x)) <= (B0 : Real)"))
  let t2556 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real)"), t2553)), @calc_rat.real_arith_tac), t2555])
  let t2552 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t2560 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SCHWARTZ_DECAY_DOMINATION")), @tactics.conj_tac), t2552), t2556), t2559])
  let t2551 = @tactics.exists_tac(@term_syntax.parse_term("(abs((B0 : Real)) + abs((B2 : Real))) * inv(real_of_num(1) + pow(drop((z : Cart[Real, Unit])), 2))"))
  let t2550 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t2549 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNIV"), @vectors.thm("LIFT_DROP")]))
  let t2561 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, Unit])")), t2549), t2550), t2551), @tactics.conj_tac), t2560)
  let t2562 = @simp.rewrite_tac(@list.List([thm_store.get("DOMINATOR_SQ_INTEGRABLE")]))
  let t2548 = @simp.asm_rewrite_tac(@list.List([]))
  let t2547 = @tactics.exists_tac(@term_syntax.parse_term("(d : (Num, Real) -> Cart[Real, 2])(SUC(0))"))
  let t2546 = @tactics.match_mp_tac(thm_store.get("FF_CONTINUOUS_ON"))
  let t2563 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@measure.thm("CONTINUOUS_IMP_MEASURABLE_ON")), t2546), t2547), t2548), t2562, t2561])
  let t2545 = @tactics.repeat_tac(@tactics.conj_tac)
  let t2544 = @simp.rewrite_tac(@list.List([]))
  let t2543 = @tactics.exists_tac(@term_syntax.parse_term("(z : Cart[Real, Unit]) => lift(real_of_num(2) * (abs((B0 : Real)) + abs((B2 : Real))) * inv(real_of_num(1) + pow(drop(z), 2)))"))
  let t2538 = @term_syntax.parse_term("0")
  let t2539 = @list.List([@term_syntax.parse_term("2"), t2538])
  let t2536 = @term_syntax.parse_term("(B2 : Real)")
  let t2542 = @tactics.first_assum(fn(x2541 : @kernel.Thm) -> @tactics.Tactic raise {
    ((x2537 : @kernel.Thm) => @tactics.x_choose_tac(t2536, x2537))(((x2540 : @kernel.Thm) => @bool.specl(t2539, x2540))(x2541))
  })
  let t2531 = @term_syntax.parse_term("0")
  let t2532 = @list.List([@term_syntax.parse_term("0"), t2531])
  let t2529 = @term_syntax.parse_term("(B0 : Real)")
  let t2535 = @tactics.first_assum(fn(x2534 : @kernel.Thm) -> @tactics.Tactic raise {
    ((x2530 : @kernel.Thm) => @tactics.x_choose_tac(t2529, x2530))(((x2533 : @kernel.Thm) => @bool.specl(t2532, x2533))(x2534))
  })
  let t2528 = @tactics.match_mp_tac(@measure.thm("MEASURABLE_BOUNDED_BY_INTEGRABLE_IMP_ABSOLUTELY_INTEGRABLE"))
  let t2527 = @tactics.first_x_assum(fn(x2526 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.subst_all_tac)(@equal.sym(x2526))
  })
  let t2522 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2564 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("schwartz")])), t2522), t2527), t2528), t2535), t2542), t2543), t2544), t2545), t2563)
  thm_store.set("SCHWARTZ_ABSINT", @tactics.prove(@term_syntax.parse_term("∀ h : (Real) -> Cart[Real, 2], schwartz(h) → absolutely_integrable_on((z : Cart[Real, Unit]) => h(drop(z)), UNIV)"), t2564))
}

///|
/// SCHWARTZ_LIPSCHITZ
fn step_157() -> Unit raise {
  let t2605 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNIV"), @vectors.thm("LIFT_DROP"), @equal.gsym(@vectors.thm("LIFT_SUB")), @vectors.thm("NORM_LIFT")]))
  let t2601 = @term_syntax.parse_term("lift((w : Real))")
  let t2602 = @list.List([@term_syntax.parse_term("lift((u : Real))"), t2601])
  let t2606 = @tactics.then_tac(@tactics.disch_then(fn(x2604 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x2603 : @kernel.Thm) => @bool.specl(t2602, x2603))(x2604))
  }), t2605)
  let t2595 = @simp.rewrite_tac(@list.List([@realax.thm("real_pow"), @realax.thm("REAL_MUL_LID")]))
  let t2594 = @kernel.assume_rule(@term_syntax.parse_term("∀ x : Real, pow(abs(x), 0) * norm((d : (Num, Real) -> Cart[Real, 2])(SUC(0), x)) <= (B : Real)"))
  let t2596 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("drop((x : Cart[Real, Unit]))"), t2594))), t2595), @calc_rat.real_arith_tac)
  let t2593 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_DROP")]))
  let t2588 = @term_syntax.parse_term("drop((x : Cart[Real, Unit]))")
  let t2589 = @list.List([@term_syntax.parse_term("0"), t2588])
  let t2592 = @tactics.first_x_assum(fn(x2591 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x2590 : @kernel.Thm) => @bool.specl(t2589, x2590))(x2591))
  })
  let t2597 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@derivatives.thm("HAS_VECTOR_DERIVATIVE_AT_WITHIN"))), t2592), t2593), t2596])
  let t2607 = @list.List([@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@convex.thm("CONVEX_UNIV"), @sets.thm("IN_UNIV")])), @tactics.conj_tac), t2597), t2606])
  let t2581 = @term_syntax.parse_term("abs((B : Real))")
  let t2582 = @term_syntax.parse_term("(UNIV : (Cart[Real, Unit]) -> Bool)")
  let t2583 = @term_syntax.parse_term("(z : Cart[Real, Unit]) => (d : (Num, Real) -> Cart[Real, 2])(SUC(0), drop(z))")
  let t2584 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(z : Cart[Real, Unit]) => (d : (Num, Real) -> Cart[Real, 2])(0, drop(z))"), t2583, t2582, t2581]), @derivatives.thm("VECTOR_DIFFERENTIABLE_BOUND")))
  let t2579 = @term_syntax.parse_term("(w : Real)")
  let t2580 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(u : Real)"), t2579]))
  let t2578 = @tactics.exists_tac(@term_syntax.parse_term("abs((B : Real))"))
  let t2573 = @term_syntax.parse_term("SUC(0)")
  let t2574 = @list.List([@term_syntax.parse_term("0"), t2573])
  let t2571 = @term_syntax.parse_term("(B : Real)")
  let t2577 = @tactics.first_assum(fn(x2576 : @kernel.Thm) -> @tactics.Tactic raise {
    ((x2572 : @kernel.Thm) => @tactics.x_choose_tac(t2571, x2572))(((x2575 : @kernel.Thm) => @bool.specl(t2574, x2575))(x2576))
  })
  let t2570 = @tactics.first_x_assum(fn(x2569 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.subst_all_tac)(@equal.sym(x2569))
  })
  let t2565 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2608 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("schwartz")])), t2565), t2570), t2577), t2578), @tactics.conj_tac), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t2580), t2584), @tactics.ants_tac), t2607)
  thm_store.set("SCHWARTZ_LIPSCHITZ", @tactics.prove(@term_syntax.parse_term("∀ h : (Real) -> Cart[Real, 2], schwartz(h) → (∃ K : Real, real_of_num(0) <= K && (∀ u : Real, ∀ w : Real, norm(h(u) - h(w)) <= K * abs(u - w)))"), t2608))
}

///|
/// SCHWARTZ_TAIL_ARITH
fn step_158() -> Unit raise {
  let t2630 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_LMUL_EQ")]))
  let t2629 = @tactics.undisch_tac(@term_syntax.parse_term("abs((B : Real)) + real_of_num(1) <= (x : Real) * (e : Real)"))
  let t2628 = @tactics.undisch_tac(@term_syntax.parse_term("(x : Real) * (n : Real) <= (B : Real)"))
  let t2627 = @calc_rat.real_arith(@term_syntax.parse_term("∀ B : Real, B <= abs(B)"))
  let t2631 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(B : Real)"), t2627)), t2628), t2629), @calc_rat.real_arith_tac), t2630])
  let t2626 = @tactics.subgoal_then(@term_syntax.parse_term("(x : Real) * (n : Real) < x * (e : Real)"), (x2623 : @kernel.Thm) => @tactics.mp_tac(x2623))
  let t2621 = @simp.asm_rewrite_tac(@list.List([]))
  let t2620 = @tactics.disch_then(fn(x2619 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.subst_all_tac)(@equal.sym(x2619))
  })
  let t2615 = @simp.asm_rewrite_tac(@list.List([]))
  let t2613 = @term_syntax.parse_term("(e : Real)")
  let t2614 = @term_syntax.parse_term("(x : Real)")
  let t2622 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("abs((B : Real)) + real_of_num(1)"), t2614, t2613]), @real.thm("REAL_LE_LDIV_EQ"))), t2615), t2620), t2621), @tactics.all_tac])
  let t2612 = @tactics.subgoal_then(@term_syntax.parse_term("abs((B : Real)) + real_of_num(1) <= (x : Real) * (e : Real)"), (x2609 : @kernel.Thm) => @tactics.assume_tac(x2609))
  let t2632 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2612), t2622), t2626), t2631)
  thm_store.set("SCHWARTZ_TAIL_ARITH", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ e : Real, ∀ B : Real, ∀ n : Real, real_of_num(0) < e && real_of_num(0) < x && real_of_num(0) <= n && x * n <= B && (abs(B) + real_of_num(1)) / e <= x → n < e"), t2632))
}

///|
/// SCHWARTZ_TENDSTO_POS
fn step_159() -> Unit raise {
  let t2675 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) → abs(x) == x"))]))
  let t2674 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("SUC(0) == 1")), @real.thm("REAL_POW_1")]))
  let t2670 = @term_syntax.parse_term("(x : Real)")
  let t2673 = @tactics.first_x_assum(fn(x2672 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x2671 : @kernel.Thm) => @bool.spec(t2670, x2671))(x2672))
  })
  let t2666 = @simp.asm_rewrite_tac(@list.List([]))
  let t2664 = @tactics.match_mp_tac(@real.thm("REAL_LT_DIV"))
  let t2663 = @simp.asm_rewrite_tac(@list.List([]))
  let t2662 = @tactics.exists_tac(@term_syntax.parse_term("(abs((B : Real)) + real_of_num(1)) / (e : Real)"))
  let t2665 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realarith.thm("REAL_LTE_TRANS")), t2662), t2663), t2664), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t2661 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (x : Real)"), (x2658 : @kernel.Thm) => @tactics.assume_tac(x2658))
  let t2657 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("NORM_POS_LE")]))
  let t2655 = @term_syntax.parse_term("(B : Real)")
  let t2656 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("(x : Real)"), t2655]))
  let t2651 = @tactics.match_mp_tac(thm_store.get("SCHWARTZ_TAIL_ARITH"))
  let t2650 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_RZERO")]))
  let t2649 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t2648 = @tactics.exists_tac(@term_syntax.parse_term("(abs((B : Real)) + real_of_num(1)) / (e : Real)"))
  let t2647 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t2646 = @simp.rewrite_tac(@list.List([@topology.thm("LIM_AT_POSINFINITY"), @vectors.thm("dist"), @realax.thm("real_ge")]))
  let t2641 = @term_syntax.parse_term("0")
  let t2642 = @list.List([@term_syntax.parse_term("SUC(0)"), t2641])
  let t2639 = @term_syntax.parse_term("(B : Real)")
  let t2645 = @tactics.first_assum(fn(x2644 : @kernel.Thm) -> @tactics.Tactic raise {
    ((x2640 : @kernel.Thm) => @tactics.x_choose_tac(t2639, x2640))(((x2643 : @kernel.Thm) => @bool.specl(t2642, x2643))(x2644))
  })
  let t2638 = @tactics.first_x_assum(fn(x2637 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.subst_all_tac)(@equal.sym(x2637))
  })
  let t2633 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2676 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("schwartz")])), t2633), t2638), t2645), t2646), t2647), @tactics.disch_tac), t2648), t2649), @tactics.disch_tac), t2650), t2651), t2656), t2657), t2661), t2665), t2666), t2673), t2674), t2675)
  thm_store.set("SCHWARTZ_TENDSTO_POS", @tactics.prove(@term_syntax.parse_term("∀ h : (Real) -> Cart[Real, 2], schwartz(h) → op_minus_minus_gt(h, vec(0), at_posinfinity)"), t2676))
}

///|
/// SCHWARTZ_TENDSTO_NEG
fn step_160() -> Unit raise {
  let t2719 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) → abs(x) == x"))]))
  let t2718 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("SUC(0) == 1")), @real.thm("REAL_POW_1"), @calc_int.thm("REAL_ABS_NEG")]))
  let t2714 = @term_syntax.parse_term("-(x : Real)")
  let t2717 = @tactics.first_x_assum(fn(x2716 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x2715 : @kernel.Thm) => @bool.spec(t2714, x2715))(x2716))
  })
  let t2710 = @simp.asm_rewrite_tac(@list.List([]))
  let t2708 = @tactics.match_mp_tac(@real.thm("REAL_LT_DIV"))
  let t2707 = @simp.asm_rewrite_tac(@list.List([]))
  let t2706 = @tactics.exists_tac(@term_syntax.parse_term("(abs((B : Real)) + real_of_num(1)) / (e : Real)"))
  let t2709 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realarith.thm("REAL_LTE_TRANS")), t2706), t2707), t2708), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t2705 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (x : Real)"), (x2702 : @kernel.Thm) => @tactics.assume_tac(x2702))
  let t2701 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("NORM_POS_LE")]))
  let t2699 = @term_syntax.parse_term("(B : Real)")
  let t2700 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("(x : Real)"), t2699]))
  let t2695 = @tactics.match_mp_tac(thm_store.get("SCHWARTZ_TAIL_ARITH"))
  let t2694 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_RZERO")]))
  let t2693 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t2692 = @tactics.exists_tac(@term_syntax.parse_term("(abs((B : Real)) + real_of_num(1)) / (e : Real)"))
  let t2691 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t2690 = @simp.rewrite_tac(@list.List([@topology.thm("LIM_AT_POSINFINITY"), @vectors.thm("dist"), @realax.thm("real_ge")]))
  let t2685 = @term_syntax.parse_term("0")
  let t2686 = @list.List([@term_syntax.parse_term("SUC(0)"), t2685])
  let t2683 = @term_syntax.parse_term("(B : Real)")
  let t2689 = @tactics.first_assum(fn(x2688 : @kernel.Thm) -> @tactics.Tactic raise {
    ((x2684 : @kernel.Thm) => @tactics.x_choose_tac(t2683, x2684))(((x2687 : @kernel.Thm) => @bool.specl(t2686, x2687))(x2688))
  })
  let t2682 = @tactics.first_x_assum(fn(x2681 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.subst_all_tac)(@equal.sym(x2681))
  })
  let t2677 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2720 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("schwartz")])), t2677), t2682), t2689), t2690), t2691), @tactics.disch_tac), t2692), t2693), @tactics.disch_tac), t2694), t2695), t2700), t2701), t2705), t2709), t2710), t2717), t2718), t2719)
  thm_store.set("SCHWARTZ_TENDSTO_NEG", @tactics.prove(@term_syntax.parse_term("∀ h : (Real) -> Cart[Real, 2], schwartz(h) → op_minus_minus_gt((a : Real) => h(-a), vec(0), at_posinfinity)"), t2720))
}

///|
/// SCHWARTZ_SHIFT
fn step_161() -> Unit raise {
  let t2729 = @simp.rewrite_tac(@list.List([]))
  let t2728 = @tactics.first_x_assum(fn(x2725 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x2725
    let t2727 = @term_syntax.parse_term("SUC((m : Num))")
    @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(k : Num)"), t2727]), th))
  })
  let t2730 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2728), t2729)
  let t2731 = @simp.asm_rewrite_tac(@list.List([]))
  let t2732 = @list.List([@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("SUC(0) == 1"))])), t2731, t2730])
  let t2724 = @tactics.repeat_tac(@tactics.conj_tac)
  let t2723 = @simp.rewrite_tac(@list.List([]))
  let t2722 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => (d : (Num, Real) -> Cart[Real, 2])(SUC(n))"))
  let t2721 = @simp.rewrite_tac(@list.List([thm_store.get("schwartz")]))
  let t2733 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2721), t2722), t2723), t2724), t2732)
  thm_store.set("SCHWARTZ_SHIFT", @tactics.prove(@term_syntax.parse_term("∀ d : (Num, Real) -> Cart[Real, 2], (∀ n : Num, ∀ x : Real, has_vector_derivative((z : Cart[Real, Unit]) => d(n, drop(z)), d(SUC(n), x), at(lift(x)))) && (∀ k : Num, ∀ m : Num, ∃ B : Real, ∀ x : Real, pow(abs(x), k) * norm(d(m, x)) <= B) → schwartz(d(1))"), t2733))
}

///|
/// SCHWARTZ_FHAT_ABSINT
fn step_162() -> Unit raise {
  let t2786 = @simp.asm_rewrite_tac(@list.List([]))
  let t2785 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t2787 = @tactics.try_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SCHWARTZ_ABSINT")), t2785), t2786), @tactics.no_tac))
  let t2783 = @simp.asm_rewrite_tac(@list.List([]))
  let t2782 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t2784 = @tactics.try_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SCHWARTZ_TENDSTO_NEG")), t2782), t2783), @tactics.no_tac))
  let t2780 = @simp.asm_rewrite_tac(@list.List([]))
  let t2781 = @tactics.try_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SCHWARTZ_TENDSTO_POS")), t2780), @tactics.no_tac))
  let t2779 = @tactics.try_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @tactics.no_tac))
  let t2778 = @tactics.repeat_tac(@tactics.conj_tac)
  let t2772 = @simp.rewrite_tac(@list.List([]))
  let t2771 = @tactics.first_x_assum(fn(x2768 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_2 = x2768
    let t2770 = @term_syntax.parse_term("SUC((m : Num))")
    @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(k : Num)"), t2770]), th_2))
  })
  let t2773 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2771), t2772)
  let t2767 = @simp.rewrite_tac(@list.List([]))
  let t2766 = @tactics.first_x_assum(fn(x2763 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x2763
    let t2765 = @term_syntax.parse_term("(x : Real)")
    @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("SUC((n : Num))"), t2765]), th_1))
  })
  let t2774 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2766), t2767), t2773])
  let t2762 = @simp.rewrite_tac(@list.List([]))
  let t2775 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SCHWARTZ_SHIFT")), t2762), @tactics.conj_tac), t2774)
  let t2776 = @list.List([@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("SUC(1) == 2"))])), t2775])
  let t2761 = @tactics.subgoal_then(@term_syntax.parse_term("(d : (Num, Real) -> Cart[Real, 2])(2) == ((n : Num) => d(SUC(n)))(1)"), (x2758 : @kernel.Thm) => @tactics.subst1_tac(x2758))
  let t2777 = @list.List([@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("SUC(SUC(0)) == 2"))])), t2761), t2776), @tactics.all_tac])
  let t2757 = @tactics.subgoal_then(@term_syntax.parse_term("schwartz((d : (Num, Real) -> Cart[Real, 2])(SUC(SUC(0))))"), (x2754 : @kernel.Thm) => @tactics.assume_tac(x2754))
  let t2752 = @simp.asm_rewrite_tac(@list.List([]))
  let t2751 = @tactics.match_mp_tac(thm_store.get("SCHWARTZ_SHIFT"))
  let t2753 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("SUC(0) == 1"))])), t2751), t2752), @tactics.all_tac])
  let t2750 = @tactics.subgoal_then(@term_syntax.parse_term("schwartz((d : (Num, Real) -> Cart[Real, 2])(SUC(0)))"), (x2747 : @kernel.Thm) => @tactics.assume_tac(x2747))
  let t2745 = @term_syntax.parse_term("(d : (Num, Real) -> Cart[Real, 2])(SUC(SUC(0)))")
  let t2746 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("(d : (Num, Real) -> Cart[Real, 2])(SUC(0))"), t2745]))
  let t2741 = @tactics.match_mp_tac(thm_store.get("FOURIER_283K"))
  let t2740 = @tactics.first_x_assum(fn(x2738 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x2738
    @tactics.subst_all_tac(@equal.sym(th))
  })
  let t2734 = @simp.rewrite_rule(@list.List([thm_store.get("schwartz")]))
  let t2735 = @tactics.x_choose_then(@term_syntax.parse_term("(d : (Num, Real) -> Cart[Real, 2])"))(@tactics.strip_assume_tac)
  let t2737 = @tactics.first_assum(fn(x2736 : @kernel.Thm) -> @tactics.Tactic raise {
    t2735(t2734(x2736))
  })
  let t2788 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t2737), t2740), t2741), t2746), t2750), t2753), t2757), t2777), t2778), t2779), t2781), t2784), t2787)
  thm_store.set("SCHWARTZ_FHAT_ABSINT", @tactics.prove(@term_syntax.parse_term("∀ h : (Real) -> Cart[Real, 2], schwartz(h) → absolutely_integrable_on((z : Cart[Real, Unit]) => fourier(h, drop(z)), UNIV)"), t2788))
}

///|
/// FOURIER_284C_INVERSION
fn step_163() -> Unit raise {
  let t2809 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real) - (v : Real) - x) == abs(v)"))]))
  let t2804 = @term_syntax.parse_term("(x : Real)")
  let t2805 = @list.List([@term_syntax.parse_term("(x : Real) - (v : Real)"), t2804])
  let t2808 = @tactics.first_x_assum(fn(x2807 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x2806 : @kernel.Thm) => @bool.specl(t2805, x2806))(x2807))
  })
  let t2800 = @tactics.x_gen_tac(@term_syntax.parse_term("(v : Real)"))
  let t2799 = @simp.asm_simp_tac(@list.List([thm_store.get("SCHWARTZ_ABSINT"), thm_store.get("SCHWARTZ_FHAT_ABSINT"), @realax.thm("REAL_LE_REFL"), @real.thm("REAL_LT_01")]))
  let t2797 = @term_syntax.parse_term("real_of_num(1)")
  let t2798 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("(K : Real)"), t2797]))
  let t2793 = @tactics.match_mp_tac(thm_store.get("FOURIER_283J"))
  let t2789 = @drule.match_mp(thm_store.get("SCHWARTZ_LIPSCHITZ"))
  let t2790 = @tactics.x_choose_then(@term_syntax.parse_term("(K : Real)"))(@tactics.strip_assume_tac)
  let t2792 = @tactics.first_assum(fn(x2791 : @kernel.Thm) -> @tactics.Tactic raise {
    t2790(t2789(x2791))
  })
  let t2810 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2792), t2793), t2798), t2799), t2800), @tactics.disch_tac), t2808), t2809)
  thm_store.set("FOURIER_284C_INVERSION", @tactics.prove(@term_syntax.parse_term("∀ h : (Real) -> Cart[Real, 2], ∀ x : Real, schwartz(h) → Cx(inv(sqrt(real_of_num(2) * pi))) * integral(UNIV, (y : Cart[Real, Unit]) => cexp(ii * (Cx(x) * Cx(drop(y)))) * fourier(h, drop(y))) == h(x)"), t2810))
}

///|
/// CMUL_LIFT_SWAP
fn step_164() -> Unit raise {
  let t2816 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_COMPONENT"), @vectors.thm("drop")]))
  let t2815 = @tactics.subgoal_then(@term_syntax.parse_term("(i : Num) == 1"), (x2812 : @kernel.Thm) => @tactics.subst1_tac(x2812))
  let t2811 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2817 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@cart.thm("CART_EQ"), @vectors.thm("VECTOR_MUL_COMPONENT"), @vectors.thm("LIFT_COMPONENT"), @vectors.thm("drop"), @cart.thm("DIMINDEX_1")])), t2811), t2815), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t2816), @calc_rat.real_arith_tac)
  thm_store.set("CMUL_LIFT_SWAP", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ v : Cart[Real, Unit], op_pct(a, v) == op_pct(drop(v), lift(a))"), t2817))
}

///|
/// FOURIER_283O_2D_ABSINT
fn step_165() -> Unit raise {
  let t2889 = @simp.asm_rewrite_tac(@list.List([]))
  let t2888 = @tactics.match_mp_tac(@integration.thm("INTEGRABLE_CMUL"))
  let t2890 = @tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([thm_store.get("CMUL_LIFT_SWAP")])), t2888), t2889)
  let t2887 = @simp.asm_rewrite_tac(@list.List([]))
  let t2886 = @tactics.match_mp_tac(@integration.thm("INTEGRAL_CMUL"))
  let t2885 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_CMUL")]))
  let t2891 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_MUL"), thm_store.get("FOURIER_KERNEL_NORM"), @realax.thm("REAL_MUL_LID")]))), t2885), t2886), t2887), t2890])
  let t2892 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∀ x : Cart[Real, Unit], integral(UNIV, (y : Cart[Real, Unit]) => lift(norm((f : (Real) -> Cart[Real, 2])(drop(x)) * (cexp(-(ii * (Cx(drop(x)) * Cx(drop(y))))) * (g : (Real) -> Cart[Real, 2])(drop(y)))))) == op_pct(norm(f(drop(x))), integral(UNIV, (y : Cart[Real, Unit]) => lift(norm(g(drop(y))))))"), fn(x2883 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_2 = x2883
    @simp.rewrite_tac(@list.List([th_2]))
  }), t2891)
  let t2882 = @simp.asm_simp_tac(@list.List([thm_store.get("FOURIER_MODULATION_ABSINT")]))
  let t2881 = @tactics.match_mp_tac(@canal.thm("ABSOLUTELY_INTEGRABLE_COMPLEX_LMUL"))
  let t2880 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, Unit])"))
  let t2879 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM"), @sets.thm("NOT_IN_EMPTY")]))
  let t2893 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("{(x : Cart[Real, Unit]) | !absolutely_integrable_on((y : Cart[Real, Unit]) => (f : (Real) -> Cart[Real, 2])(drop(x)) * (cexp(-(ii * (Cx(drop(x)) * Cx(drop(y))))) * (g : (Real) -> Cart[Real, 2])(drop(y))), UNIV)} == {}"), fn(x2877 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x2877
    @simp.rewrite_tac(@list.List([th_1, @integration.thm("NEGLIGIBLE_EMPTY")]))
  }), t2879), t2880), t2881), t2882), t2892])
  let t2876 = @simp.rewrite_tac(@list.List([@cart.thm("FSTCART_PASTECART"), @cart.thm("SNDCART_PASTECART")]))
  let t2875 = @tactics.disch_then(fn(x2873 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x2873
    @simp.rewrite_tac(@list.List([th]))
  })
  let t2867 = @simp.asm_simp_tac(@list.List([@integration.thm("ABSOLUTELY_INTEGRABLE_IMP_INTEGRABLE"), @measure.thm("INTEGRABLE_IMP_MEASURABLE")]))
  let t2866 = @tactics.disch_then(@tactics.match_mp_tac)
  let t2865 = @simp.rewrite_tac(@list.List([]))
  let t2864 = @bool.ispec(@term_syntax.parse_term("(w : Cart[Real, Unit]) => (g : (Real) -> Cart[Real, 2])(drop(w))"), @measure.thm("MEASURABLE_ON_COMPOSE_SNDCART"))
  let t2861 = @term_syntax.parse_type("P")
  let t2862 = (@term_syntax.parse_type("2"), t2861)
  let t2860 = @term_syntax.parse_type("N")
  let t2863 = (@term_syntax.parse_type("1"), t2860)
  let t2859 = @term_syntax.parse_type("M")
  let t2868 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@kernel.inst_type(@list.List([(@term_syntax.parse_type("1"), t2859), t2863, t2862]), t2864)), t2865), t2866), t2867)
  let t2858 = @simp.rewrite_tac(@list.List([thm_store.get("CEXP_FSTSND_CONTINUOUS")]))
  let t2869 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@measure.thm("CONTINUOUS_IMP_MEASURABLE_ON")), t2858), t2868])
  let t2870 = @tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("MEASURABLE_ON_COMPLEX_MUL")), @tactics.conj_tac), t2869)
  let t2857 = @simp.asm_simp_tac(@list.List([@integration.thm("ABSOLUTELY_INTEGRABLE_IMP_INTEGRABLE"), @measure.thm("INTEGRABLE_IMP_MEASURABLE")]))
  let t2856 = @tactics.disch_then(@tactics.match_mp_tac)
  let t2855 = @simp.rewrite_tac(@list.List([]))
  let t2854 = @bool.ispec(@term_syntax.parse_term("(w : Cart[Real, Unit]) => (f : (Real) -> Cart[Real, 2])(drop(w))"), @measure.thm("MEASURABLE_ON_COMPOSE_FSTCART"))
  let t2851 = @term_syntax.parse_type("P")
  let t2852 = (@term_syntax.parse_type("2"), t2851)
  let t2850 = @term_syntax.parse_type("N")
  let t2853 = (@term_syntax.parse_type("1"), t2850)
  let t2849 = @term_syntax.parse_type("M")
  let t2871 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@kernel.inst_type(@list.List([(@term_syntax.parse_type("1"), t2849), t2853, t2852]), t2854)), t2855), t2856), t2857), t2870])
  let t2872 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("MEASURABLE_ON_COMPLEX_MUL")), @tactics.conj_tac), t2871), @tactics.all_tac])
  let t2845 = @term_syntax.parse_type("N")
  let t2846 = (@term_syntax.parse_type("1"), t2845)
  let t2844 = @term_syntax.parse_type("M")
  let t2847 = @kernel.inst_type(@list.List([(@term_syntax.parse_type("1"), t2844), t2846]), @measure.thm("FUBINI_TONELLI"))
  let t2848 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(z : Cart[Real, Finite_sum[Unit, Unit]]) => (f : (Real) -> Cart[Real, 2])(drop(fstcart(z))) * (cexp(-(ii * (Cx(drop(fstcart(z))) * Cx(drop(sndcart(z)))))) * (g : (Real) -> Cart[Real, 2])(drop(sndcart(z))))"), t2847))
  let t2842 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t2839 = @drule.match_mp(@integration.thm("ABSOLUTELY_INTEGRABLE_NORM"))
  let t2841 = @tactics.disch_then(fn(x2840 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t2839(x2840))
  })
  let t2835 = @tactics.undisch_tac(@term_syntax.parse_term("absolutely_integrable_on((z : Cart[Real, Unit]) => (f : (Real) -> Cart[Real, 2])(drop(z)), UNIV)"))
  let t2843 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@integration.thm("ABSOLUTELY_INTEGRABLE_IMP_INTEGRABLE")), t2835), t2841), t2842), @tactics.all_tac])
  let t2834 = @tactics.subgoal_then(@term_syntax.parse_term("integrable_on((x : Cart[Real, Unit]) => lift(norm((f : (Real) -> Cart[Real, 2])(drop(x)))), UNIV)"), (x2831 : @kernel.Thm) => @tactics.assume_tac(x2831))
  let t2829 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t2826 = @drule.match_mp(@integration.thm("ABSOLUTELY_INTEGRABLE_NORM"))
  let t2828 = @tactics.disch_then(fn(x2827 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t2826(x2827))
  })
  let t2822 = @tactics.undisch_tac(@term_syntax.parse_term("absolutely_integrable_on((z : Cart[Real, Unit]) => (g : (Real) -> Cart[Real, 2])(drop(z)), UNIV)"))
  let t2830 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@integration.thm("ABSOLUTELY_INTEGRABLE_IMP_INTEGRABLE")), t2822), t2828), t2829), @tactics.all_tac])
  let t2821 = @tactics.subgoal_then(@term_syntax.parse_term("integrable_on((x : Cart[Real, Unit]) => lift(norm((g : (Real) -> Cart[Real, 2])(drop(x)))), UNIV)"), (x2818 : @kernel.Thm) => @tactics.assume_tac(x2818))
  let t2894 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2821), t2830), t2834), t2843), t2848), @tactics.ants_tac), t2872), t2875), t2876), @tactics.conj_tac), t2893)
  thm_store.set("FOURIER_283O_2D_ABSINT", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ g : (Real) -> Cart[Real, 2], absolutely_integrable_on((z : Cart[Real, Unit]) => f(drop(z)), UNIV) && absolutely_integrable_on((z : Cart[Real, Unit]) => g(drop(z)), UNIV) → absolutely_integrable_on((z : Cart[Real, Finite_sum[Unit, Unit]]) => f(drop(fstcart(z))) * (cexp(-(ii * (Cx(drop(fstcart(z))) * Cx(drop(sndcart(z)))))) * g(drop(sndcart(z)))), UNIV)"), t2894))
}

///|
/// INNER_INT_FOURIER
fn step_166() -> Unit raise {
  let t2902 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_LID")]))
  let t2901 = @simp.simp_tac(@list.List([@complexes.thm("CX_INJ"), @real.thm("REAL_LT_IMP_NZ"), @complexes.complex_field(@term_syntax.parse_term("!((s : Cart[Real, 2]) == Cx(real_of_num(0))) → s * (Cx(real_of_num(1)) / s) == Cx(real_of_num(1))"))]))
  let t2903 = @list.List([@tactics.then_tac(@tactics.mp_tac(thm_store.get("SQRT_2PI_POS")), t2901), t2902])
  let t2900 = @tactics.subgoal_then(@term_syntax.parse_term("Cx(sqrt(real_of_num(2) * pi)) * (Cx(real_of_num(1)) / Cx(sqrt(real_of_num(2) * pi))) == Cx(real_of_num(1))"), (x2897 : @kernel.Thm) => @tactics.subst1_tac(x2897))
  let t2896 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_ASSOC")]))
  let t2895 = @simp.rewrite_tac(@list.List([thm_store.get("fourier")]))
  let t2904 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2895), t2896), t2900), t2903)
  thm_store.set("INNER_INT_FOURIER", @tactics.prove(@term_syntax.parse_term("∀ g : (Real) -> Cart[Real, 2], ∀ x : Real, integral(UNIV, (y : Cart[Real, Unit]) => cexp(-(ii * (Cx(x) * Cx(drop(y))))) * g(drop(y))) == Cx(sqrt(real_of_num(2) * pi)) * fourier(g, x)"), t2904))
}

///|
/// INNER_LMUL
fn step_167() -> Unit raise {
  let t2906 = @simp.rewrite_tac(@list.List([thm_store.get("INNER_INT_FOURIER"), @complexes.thm("COMPLEX_MUL_ASSOC")]))
  let t2905 = @simp.asm_simp_tac(@list.List([@canal.thm("INTEGRAL_COMPLEX_LMUL"), @integration.thm("ABSOLUTELY_INTEGRABLE_IMP_INTEGRABLE"), thm_store.get("FOURIER_MODULATION_ABSINT")]))
  let t2907 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2905), t2906)
  thm_store.set("INNER_LMUL", @tactics.prove(@term_syntax.parse_term("∀ g : (Real) -> Cart[Real, 2], ∀ c : Cart[Real, 2], ∀ x : Real, absolutely_integrable_on((z : Cart[Real, Unit]) => g(drop(z)), UNIV) → integral(UNIV, (y : Cart[Real, Unit]) => c * (cexp(-(ii * (Cx(x) * Cx(drop(y))))) * g(drop(y)))) == c * (Cx(sqrt(real_of_num(2) * pi)) * fourier(g, x))"), t2907))
}

///|
/// FHAT_TIMES_L1_ABSINT
fn step_168() -> Unit raise {
  let t2923 = @simp.asm_rewrite_tac(@list.List([]))
  let t2924 = @tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @simp.once_rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_SYM")]))), t2923)
  let t2921 = @simp.asm_rewrite_tac(@list.List([]))
  let t2920 = @tactics.exists_tac(@term_syntax.parse_term("(K : Real)"))
  let t2917 = @drule.match_mp(thm_store.get("FOURIER_BOUND_UNIFORM"))
  let t2915 = @term_syntax.parse_term("(K : Real)")
  let t2919 = @tactics.first_assum(fn(x2918 : @kernel.Thm) -> @tactics.Tactic raise {
    ((x2916 : @kernel.Thm) => @tactics.x_choose_tac(t2915, x2916))(t2917(x2918))
  })
  let t2922 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@topology.thm("bounded"), @sets.thm("FORALL_IN_IMAGE"), @sets.thm("IN_UNIV")])), t2919), t2920), t2921)
  let t2914 = @simp.asm_simp_tac(@list.List([thm_store.get("FOURIER_CONTINUOUS_ON")]))
  let t2925 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.match_mp_tac(@measure.thm("CONTINUOUS_IMP_MEASURABLE_ON")), t2914), t2922])), t2924])
  let t2913 = @simp.asm_rewrite_tac(@list.List([]))
  let t2912 = @simp.rewrite_tac(@list.List([@complexes.thm("BILINEAR_COMPLEX_MUL")]))
  let t2908 = @term_syntax.parse_term("(UNIV : (Cart[Real, Unit]) -> Bool)")
  let t2909 = @term_syntax.parse_term("(z : Cart[Real, Unit]) => (f : (Real) -> Cart[Real, 2])(drop(z))")
  let t2910 = @term_syntax.parse_term("(z : Cart[Real, Unit]) => fourier((g : (Real) -> Cart[Real, 2]), drop(z))")
  let t2911 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("complex_mul"), t2910, t2909, t2908]), @measure.thm("ABSOLUTELY_INTEGRABLE_BOUNDED_MEASURABLE_PRODUCT")))
  let t2926 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2911), t2912), t2913), @tactics.ants_tac), t2925)
  thm_store.set("FHAT_TIMES_L1_ABSINT", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ g : (Real) -> Cart[Real, 2], absolutely_integrable_on((z : Cart[Real, Unit]) => f(drop(z)), UNIV) && absolutely_integrable_on((z : Cart[Real, Unit]) => g(drop(z)), UNIV) → absolutely_integrable_on((z : Cart[Real, Unit]) => f(drop(z)) * fourier(g, drop(z)), UNIV)"), t2926))
}

///|
/// FOURIER_283O_DIR1
fn step_169() -> Unit raise {
  let t2943 = @simp.asm_simp_tac(@list.List([thm_store.get("FHAT_TIMES_L1_ABSINT")]))
  let t2942 = @tactics.match_mp_tac(@integration.thm("ABSOLUTELY_INTEGRABLE_IMP_INTEGRABLE"))
  let t2941 = @tactics.match_mp_tac(@canal.thm("INTEGRAL_COMPLEX_LMUL"))
  let t2940 = @simp.once_rewrite_tac(@list.List([@complexes.simple_complex_arith(@term_syntax.parse_term("(f : Cart[Real, 2]) * (s : Cart[Real, 2]) * (gh : Cart[Real, 2]) == s * (f * gh)"))]))
  let t2939 = @simp.once_rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_ASSOC")]))
  let t2938 = @simp.asm_simp_tac(@list.List([thm_store.get("INNER_LMUL")]))
  let t2937 = @simp.rewrite_tac(@list.List([@cart.thm("FSTCART_PASTECART"), @cart.thm("SNDCART_PASTECART")]))
  let t2936 = @tactics.disch_then((x2933 : @kernel.Thm) => @tactics.subst1_tac(x2933))
  let t2932 = @simp.asm_simp_tac(@list.List([thm_store.get("FOURIER_283O_2D_ABSINT")]))
  let t2928 = @term_syntax.parse_type("N")
  let t2929 = (@term_syntax.parse_type("1"), t2928)
  let t2927 = @term_syntax.parse_type("M")
  let t2930 = @kernel.inst_type(@list.List([(@term_syntax.parse_type("1"), t2927), t2929]), @measure.thm("FUBINI_INTEGRAL"))
  let t2931 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(z : Cart[Real, Finite_sum[Unit, Unit]]) => (f : (Real) -> Cart[Real, 2])(drop(fstcart(z))) * (cexp(-(ii * (Cx(drop(fstcart(z))) * Cx(drop(sndcart(z)))))) * (g : (Real) -> Cart[Real, 2])(drop(sndcart(z))))"), t2930))
  let t2944 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2931), t2932), t2936), t2937), t2938), t2939), t2940), t2941), t2942), t2943)
  thm_store.set("FOURIER_283O_DIR1", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ g : (Real) -> Cart[Real, 2], absolutely_integrable_on((z : Cart[Real, Unit]) => f(drop(z)), UNIV) && absolutely_integrable_on((z : Cart[Real, Unit]) => g(drop(z)), UNIV) → integral(UNIV, (z : Cart[Real, Finite_sum[Unit, Unit]]) => f(drop(fstcart(z))) * (cexp(-(ii * (Cx(drop(fstcart(z))) * Cx(drop(sndcart(z)))))) * g(drop(sndcart(z))))) == Cx(sqrt(real_of_num(2) * pi)) * integral(UNIV, (z : Cart[Real, Unit]) => f(drop(z)) * fourier(g, drop(z)))"), t2944))
}

///|
/// FOURIER_283O_DIR2
fn step_170() -> Unit raise {
  let t2971 = @simp.asm_simp_tac(@list.List([thm_store.get("FHAT_TIMES_L1_ABSINT")]))
  let t2970 = @tactics.match_mp_tac(@integration.thm("ABSOLUTELY_INTEGRABLE_IMP_INTEGRABLE"))
  let t2969 = @tactics.match_mp_tac(@canal.thm("INTEGRAL_COMPLEX_LMUL"))
  let t2968 = @simp.once_rewrite_tac(@list.List([@complexes.simple_complex_arith(@term_syntax.parse_term("(g : Cart[Real, 2]) * (s : Cart[Real, 2]) * (fh : Cart[Real, 2]) == s * (g * fh)"))]))
  let t2967 = @simp.once_rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_ASSOC")]))
  let t2966 = @simp.asm_simp_tac(@list.List([thm_store.get("INNER_LMUL")]))
  let t2963 = @tactics.conv_tac(@complexes.complex_ring)
  let t2964 = @list.List([@tactics.conv_tac(@complexes.complex_ring), t2963])
  let t2962 = @tactics.subgoal_then(@term_syntax.parse_term("ii * (Cx(drop((x : Cart[Real, Unit]))) * Cx(drop((y : Cart[Real, Unit])))) == ii * (Cx(drop(y)) * Cx(drop(x)))"), (x2959 : @kernel.Thm) => @tactics.subst1_tac(x2959))
  let t2965 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.ap_term_tac), @tactics.abs_tac), t2962), t2964), @tactics.all_tac])
  let t2958 = @tactics.subgoal_then(@term_syntax.parse_term("∀ y : Cart[Real, Unit], integral(UNIV, (x : Cart[Real, Unit]) => (f : (Real) -> Cart[Real, 2])(drop(x)) * (cexp(-(ii * (Cx(drop(x)) * Cx(drop(y))))) * (g : (Real) -> Cart[Real, 2])(drop(y)))) == integral(UNIV, (x : Cart[Real, Unit]) => g(drop(y)) * (cexp(-(ii * (Cx(drop(y)) * Cx(drop(x))))) * f(drop(x))))"), fn(x2956 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x2956
    @simp.rewrite_tac(@list.List([th]))
  })
  let t2955 = @simp.rewrite_tac(@list.List([@cart.thm("FSTCART_PASTECART"), @cart.thm("SNDCART_PASTECART")]))
  let t2954 = @tactics.disch_then((x2951 : @kernel.Thm) => @tactics.subst1_tac(x2951))
  let t2950 = @simp.asm_simp_tac(@list.List([thm_store.get("FOURIER_283O_2D_ABSINT")]))
  let t2946 = @term_syntax.parse_type("N")
  let t2947 = (@term_syntax.parse_type("1"), t2946)
  let t2945 = @term_syntax.parse_type("M")
  let t2948 = @kernel.inst_type(@list.List([(@term_syntax.parse_type("1"), t2945), t2947]), @measure.thm("FUBINI_INTEGRAL_ALT"))
  let t2949 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(z : Cart[Real, Finite_sum[Unit, Unit]]) => (f : (Real) -> Cart[Real, 2])(drop(fstcart(z))) * (cexp(-(ii * (Cx(drop(fstcart(z))) * Cx(drop(sndcart(z)))))) * (g : (Real) -> Cart[Real, 2])(drop(sndcart(z))))"), t2948))
  let t2972 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2949), t2950), t2954), t2955), t2958), t2965), t2966), t2967), t2968), t2969), t2970), t2971)
  thm_store.set("FOURIER_283O_DIR2", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ g : (Real) -> Cart[Real, 2], absolutely_integrable_on((z : Cart[Real, Unit]) => f(drop(z)), UNIV) && absolutely_integrable_on((z : Cart[Real, Unit]) => g(drop(z)), UNIV) → integral(UNIV, (z : Cart[Real, Finite_sum[Unit, Unit]]) => f(drop(fstcart(z))) * (cexp(-(ii * (Cx(drop(fstcart(z))) * Cx(drop(sndcart(z)))))) * g(drop(sndcart(z))))) == Cx(sqrt(real_of_num(2) * pi)) * integral(UNIV, (z : Cart[Real, Unit]) => g(drop(z)) * fourier(f, drop(z)))"), t2972))
}

///|
/// FOURIER_283O
fn step_171() -> Unit raise {
  let t2998 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_SYM")]))
  let t2997 = @tactics.disch_then((x2994 : @kernel.Thm) => @tactics.subst1_tac(x2994))
  let t2993 = @simp.asm_simp_tac(@list.List([@complexes.thm("COMPLEX_EQ_MUL_LCANCEL")]))
  let t2991 = @tactics.mp_tac(thm_store.get("SQRT_2PI_POS"))
  let t2992 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.thm("CX_INJ")])), t2991), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t2990 = @tactics.subgoal_then(@term_syntax.parse_term("!(Cx(sqrt(real_of_num(2) * pi)) == Cx(real_of_num(0)))"), (x2987 : @kernel.Thm) => @tactics.assume_tac(x2987))
  let t2986 = @tactics.disch_then(fn(x2985 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(@equal.sym(x2985))
  })
  let t2981 = @tactics.disch_then((x2978 : @kernel.Thm) => @tactics.subst1_tac(x2978))
  let t2977 = @simp.asm_rewrite_tac(@list.List([]))
  let t2975 = @term_syntax.parse_term("(g : (Real) -> Cart[Real, 2])")
  let t2976 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Cart[Real, 2])"), t2975]), thm_store.get("FOURIER_283O_DIR2")))
  let t2973 = @term_syntax.parse_term("(g : (Real) -> Cart[Real, 2])")
  let t2974 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Cart[Real, 2])"), t2973]), thm_store.get("FOURIER_283O_DIR1")))
  let t2999 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2974), t2976), t2977), t2981), t2986), t2990), t2992), t2993), t2997), @tactics.ap_term_tac), @tactics.abs_tac), t2998)
  thm_store.set("FOURIER_283O", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ g : (Real) -> Cart[Real, 2], absolutely_integrable_on((z : Cart[Real, Unit]) => f(drop(z)), UNIV) && absolutely_integrable_on((z : Cart[Real, Unit]) => g(drop(z)), UNIV) → integral(UNIV, (z : Cart[Real, Unit]) => f(drop(z)) * fourier(g, drop(z))) == integral(UNIV, (z : Cart[Real, Unit]) => fourier(f, drop(z)) * g(drop(z)))"), t2999))
}

///|
/// CEXP_II_DIFF_BOUND
fn step_172() -> Unit raise {
  let t3008 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("((a : Real) - (b : Real)) / real_of_num(2)"), @transcendentals.thm("REAL_ABS_SIN_BOUND_LE")))
  let t3007 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_MUL"), @transcendentals.thm("NORM_CEXP_II"), @realax.thm("REAL_MUL_LID"), @transcendentals.thm("DIST_CEXP_II_1")]))
  let t3005 = @tactics.conv_tac(@complexes.complex_ring)
  let t3004 = @simp.rewrite_tac(@list.List([@complexes.thm("CX_SUB")]))
  let t3006 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_SUB_LDISTRIB"), @equal.gsym(@transcendentals.thm("CEXP_ADD")), @complexes.thm("COMPLEX_MUL_RID")])), @tactics.ap_thm_tac), @tactics.ap_term_tac), @tactics.ap_term_tac), t3004), t3005), @tactics.all_tac])
  let t3003 = @tactics.subgoal_then(@term_syntax.parse_term("cexp(ii * Cx((a : Real))) - cexp(ii * Cx((b : Real))) == cexp(ii * Cx(b)) * (cexp(ii * Cx(a - b)) - Cx(real_of_num(1)))"), (x3000 : @kernel.Thm) => @tactics.subst1_tac(x3000))
  let t3009 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3003), t3006), t3007), t3008), @calc_rat.real_arith_tac)
  thm_store.set("CEXP_II_DIFF_BOUND", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, norm(cexp(ii * Cx(a)) - cexp(ii * Cx(b))) <= abs(a - b)"), t3009))
}

///|
/// REAL_EXP_SERIES
fn step_173() -> Unit raise {
  let t3012 = @simp.rewrite_tac(@list.List([@complexes.thm("CX_DIV"), @complexes.thm("CX_POW"), @transcendentals.thm("CX_EXP")]))
  let t3011 = @simp.rewrite_tac(@list.List([@equal.gsym(@transcendentals.thm("CX_EXP"))]))
  let t3010 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("Cx((x : Real))"), @transcendentals.thm("CEXP_CONVERGES")))
  let t3013 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_SUMS_COMPLEX"), @trivia.thm("o_DEF")]))), t3010), t3011), t3012)
  thm_store.set("REAL_EXP_SERIES", @tactics.prove(@term_syntax.parse_term("∀ x : Real, real_sums((n : Num) => pow(x, n) / real_of_num(FACT(n)), exp(x), from(0))"), t3013))
}

///|
/// REAL_EXP_MONOMIAL_LE
fn step_174() -> Unit raise {
  let t3025 = @simp.rewrite_tac(@list.List([thm_store.get("REAL_EXP_SERIES")]))
  let t3024 = @tactics.match_mp_tac(@realanalysis.thm("REAL_INFSUM_UNIQUE"))
  let t3026 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(s : Real) == (e : Real) → (t : Real) <= s → t <= e"))), t3024), t3025)
  let t3022 = @simp.rewrite_tac(@list.List([thm_store.get("REAL_EXP_SERIES")]))
  let t3021 = @tactics.exists_tac(@term_syntax.parse_term("exp((x : Real))"))
  let t3023 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realanalysis.thm("real_summable")])), t3021), t3022)
  let t3020 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_POW_LE"), @realarith.thm("REAL_POS")]))
  let t3019 = @tactics.match_mp_tac(@real.thm("REAL_LE_DIV"))
  let t3027 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3019), t3020), t3023])), t3026])
  let t3018 = @simp.rewrite_tac(@list.List([@arith.thm("LE_0")]))
  let t3017 = @simp.rewrite_tac(@list.List([@sets.thm("FINITE_INSERT"), @sets.thm("FINITE_EMPTY"), @sets.thm("SING_SUBSET"), @misc.thm("IN_FROM"), @iterate.thm("SUM_SING")]))
  let t3014 = @term_syntax.parse_term("{(k : Num)}")
  let t3015 = @term_syntax.parse_term("from(0)")
  let t3016 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(n : Num) => pow((x : Real), n) / real_of_num(FACT(n))"), t3015, t3014]), @realanalysis.thm("REAL_PARTIAL_SUMS_LE_INFSUM_GEN")))
  let t3028 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3016), t3017), t3018), @tactics.ants_tac), t3027)
  thm_store.set("REAL_EXP_MONOMIAL_LE", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ k : Num, real_of_num(0) <= x → pow(x, k) / real_of_num(FACT(k)) <= exp(x)"), t3028))
}

///|
/// REALLIM_INV_AT_POSINFINITY
fn step_175() -> Unit raise {
  let t3029 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_COMPLEX"), @trivia.thm("o_DEF"), @complexes.thm("CX_INV"), @transcendentals.thm("LIM_INV_X")]))
  thm_store.set("REALLIM_INV_AT_POSINFINITY", @tactics.prove(@term_syntax.parse_term("op_minus_minus_minus_gt((x : Real) => inv(x), real_of_num(0), at_posinfinity)"), t3029))
}

///|
/// DECAY_ARITH
fn step_176() -> Unit raise {
  let t3036 = @simp.asm_rewrite_tac(@list.List([]))
  let t3035 = @simp.asm_simp_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("!((e : Real) == real_of_num(0)) && !((x : Real) == real_of_num(0)) → (p : Real) * inv(e) * (e * x) == p * x && (f : Real) * inv(x) * (e * x) == e * f"))]))
  let t3033 = @simp.asm_rewrite_tac(@list.List([]))
  let t3034 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LT_MUL")), t3033), @tactics.all_tac])
  let t3032 = @tactics.exists_tac(@term_syntax.parse_term("(e : Real) * (x : Real)"))
  let t3031 = @tactics.match_mp_tac(@real.thm("REAL_LE_RCANCEL_IMP"))
  let t3030 = @tactics.subgoal_then(@term_syntax.parse_term("!((e : Real) == real_of_num(0)) && !((x : Real) == real_of_num(0))"), @tactics.strip_assume_tac)
  let t3037 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3030), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t3031), t3032), @tactics.conj_tac), t3034), t3035), t3036)
  thm_store.set("DECAY_ARITH", @tactics.prove(@term_syntax.parse_term("∀ p : Real, ∀ x : Real, ∀ e : Real, ∀ f : Real, real_of_num(0) < x && real_of_num(0) < e && p * x <= e * f → p * inv(e) <= f * inv(x)"), t3037))
}

///|
/// POW_OVER_EXP_LIMIT
fn step_177() -> Unit raise {
  let t3065 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t3064 = @tactics.mp_tac(thm_store.get("REALLIM_INV_AT_POSINFINITY"))
  let t3063 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_NULL_LMUL"))
  let t3066 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@calc_int.thm("REAL_MUL_LZERO"))])), t3063), t3064), t3065)
  let t3062 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_LDIV_EQ")]))
  let t3061 = @list.List([@simp.rewrite_tac(@list.List([@real.thm("REAL_OF_NUM_LT"), @arith.thm("FACT_LT")])), @tactics.all_tac])
  let t3060 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < real_of_num(FACT((n : Num) + 1))"), (x3057 : @kernel.Thm) => @tactics.assume_tac(x3057))
  let t3056 = @simp.rewrite_tac(@list.List([@real.thm("REAL_POW_ADD"), @real.thm("REAL_POW_1")]))
  let t3054 = @term_syntax.parse_term("(n : Num) + 1")
  let t3055 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Real)"), t3054]), thm_store.get("REAL_EXP_MONOMIAL_LE")))
  let t3053 = @simp.asm_rewrite_tac(@list.List([]))
  let t3052 = @tactics.match_mp_tac(thm_store.get("DECAY_ARITH"))
  let t3051 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_ABS_INV"), @realax.thm("real_abs"), @realarith.thm("REAL_LT_IMP_LE"), @transcendentals.thm("REAL_EXP_POS_LE"), @real.thm("REAL_POW_LE")]))
  let t3050 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @real.thm("REAL_ABS_MUL")]))
  let t3049 = @list.List([@simp.rewrite_tac(@list.List([@transcendentals.thm("REAL_EXP_POS_LT")])), @tactics.all_tac])
  let t3048 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < exp((x : Real))"), (x3045 : @kernel.Thm) => @tactics.assume_tac(x3045))
  let t3044 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (x : Real)"), (x3041 : @kernel.Thm) => @tactics.assume_tac(x3041))
  let t3040 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t3039 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t3067 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@topology.thm("EVENTUALLY_AT_POSINFINITY")])), t3039), t3040), @tactics.disch_tac), t3044), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t3048), t3049), t3050), t3051), t3052), t3053), t3055), @tactics.ants_tac), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t3056), t3060), t3061), t3062), t3066])
  let t3038 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real) => real_of_num(FACT((n : Num) + 1)) * inv(x)"))
  let t3068 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@realanalysis.thm("REALLIM_NULL_COMPARISON"))), t3038), @tactics.conj_tac), t3067)
  thm_store.set("POW_OVER_EXP_LIMIT", @tactics.prove(@term_syntax.parse_term("∀ n : Num, op_minus_minus_minus_gt((x : Real) => pow(x, n) / exp(x), real_of_num(0), at_posinfinity)"), t3068))
}

///|
/// POW_TIMES_EXP_NEG_LIMIT
fn step_178() -> Unit raise {
  let t3070 = @simp.rewrite_tac(@list.List([@transcendentals.thm("REAL_EXP_NEG"), @realax.thm("real_div")]))
  let t3069 = @tactics.match_mp_tac(@theorems.thm("EQ_IMP"))
  let t3071 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(n : Num)"), thm_store.get("POW_OVER_EXP_LIMIT")))), t3069), @tactics.ap_thm_tac), @tactics.ap_thm_tac), @tactics.ap_term_tac), @tactics.abs_tac), t3070)
  thm_store.set("POW_TIMES_EXP_NEG_LIMIT", @tactics.prove(@term_syntax.parse_term("∀ n : Num, op_minus_minus_minus_gt((t : Real) => pow(t, n) * exp(-t), real_of_num(0), at_posinfinity)"), t3071))
}

///|
/// PHI_MASTER_BOUND
fn step_179() -> Unit raise {
  let t3094 = @simp.rewrite_tac(@list.List([@real.thm("REAL_MUL_AC")]))
  let t3093 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) == (b : Real) → a <= b")))
  let t3095 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_INV_MUL"), @real.thm("REAL_INV_INV")])), t3093), t3094)
  let t3092 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_LT_INV_EQ")]))
  let t3091 = @tactics.match_mp_tac(@real.thm("REAL_LT_MUL"))
  let t3090 = @simp.asm_rewrite_tac(@list.List([]))
  let t3096 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_INV2")), t3090), t3091), t3092), t3095])
  let t3089 = @tactics.exists_tac(@term_syntax.parse_term("inv(inv(pow((t : Real), (N : Num))) * inv(real_of_num(FACT(N))))"))
  let t3088 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t3087 = @list.List([@tactics.all_tac, @simp.rewrite_tac(@list.List([]))])
  let t3086 = @tactics.subgoal_then(@term_syntax.parse_term("inv(exp(inv((t : Real)))) <= real_of_num(FACT((N : Num))) * pow(t, N)"), (x3083 : @kernel.Thm) => @tactics.mp_tac(x3083))
  let t3082 = @list.List([@simp.asm_simp_tac(@list.List([@real.thm("REAL_POW_LT"), @real.thm("REAL_OF_NUM_LT"), @arith.thm("FACT_LT")])), @tactics.all_tac])
  let t3081 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < pow((t : Real), (N : Num)) && real_of_num(0) < real_of_num(FACT(N))"), @tactics.strip_assume_tac)
  let t3080 = @list.List([@simp.rewrite_tac(@list.List([@transcendentals.thm("REAL_EXP_POS_LT")])), @tactics.all_tac])
  let t3079 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < exp(inv((t : Real)))"), (x3076 : @kernel.Thm) => @tactics.assume_tac(x3076))
  let t3075 = @simp.rewrite_tac(@list.List([@transcendentals.thm("REAL_EXP_NEG"), @real.thm("REAL_POW_INV"), @realax.thm("real_div")]))
  let t3074 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_INV_EQ"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t3072 = @term_syntax.parse_term("(N : Num)")
  let t3073 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("inv((t : Real))"), t3072]), thm_store.get("REAL_EXP_MONOMIAL_LE")))
  let t3097 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3073), t3074), t3075), t3079), t3080), t3081), t3082), @tactics.disch_tac), t3086), t3087), t3088), t3089), @tactics.conj_tac), t3096)
  thm_store.set("PHI_MASTER_BOUND", @tactics.prove(@term_syntax.parse_term("∀ N : Num, ∀ t : Real, real_of_num(0) < t → exp(-inv(t)) <= real_of_num(FACT(N)) * pow(t, N)"), t3097))
}

///|
/// POLY_GROWTH_SUMCASE
fn step_180() -> Unit raise {
  let t3114 = @simp.asm_rewrite_tac(@list.List([]))
  let t3113 = @tactics.match_mp_tac(@real.thm("REAL_POW_MONO"))
  let t3112 = @simp.asm_rewrite_tac(@list.List([]))
  let t3111 = @tactics.match_mp_tac(@real.thm("REAL_LE_LMUL"))
  let t3110 = @simp.asm_simp_tac(@list.List([]))
  let t3108 = @tactics.exists_tac(@term_syntax.parse_term("(C2 : Real) * pow((t : Real), (N2 : Num))"))
  let t3109 = @list.List([@tactics.exists_tac(@term_syntax.parse_term("(C1 : Real) * pow((t : Real), (N1 : Num))")), t3108])
  let t3107 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t3106 = @tactics.subgoal_then(@term_syntax.parse_term("abs((f : (Cart[Real, Unit]) -> Real)(lift((t : Real)))) <= (C1 : Real) * pow(t, MAX((N1 : Num), (N2 : Num))) && abs((g : (Cart[Real, Unit]) -> Real)(lift(t))) <= (C2 : Real) * pow(t, MAX(N1, N2))"), fn(x3104 : @kernel.Thm) -> @tactics.Tactic {
    let th = x3104
    @tactics.then_tac(@tactics.mp_tac(th), @calc_rat.real_arith_tac)
  })
  let t3103 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : Real)"))
  let t3101 = @term_syntax.parse_term("MAX((N1 : Num), (N2 : Num))")
  let t3102 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("(C1 : Real) + (C2 : Real)"), t3101]))
  let t3115 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3102), @tactics.conj_tac), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t3103), @tactics.disch_tac), t3106), @tactics.conj_tac), t3107), t3109), t3110), t3111), t3112), t3113), t3114), @int.arith_tac)
  thm_store.set("POLY_GROWTH_SUMCASE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Real, ∀ g : (Cart[Real, Unit]) -> Real, ∀ C1 : Real, ∀ N1 : Num, ∀ C2 : Real, ∀ N2 : Num, real_of_num(0) <= C1 && (∀ t : Real, real_of_num(1) <= t → abs(f(lift(t))) <= C1 * pow(t, N1)) && real_of_num(0) <= C2 && (∀ t : Real, real_of_num(1) <= t → abs(g(lift(t))) <= C2 * pow(t, N2)) → (∃ C : Real, ∃ N : Num, real_of_num(0) <= C && (∀ t : Real, real_of_num(1) <= t → abs(f(lift(t)) + g(lift(t))) <= C * pow(t, N)))"), t3115))
}

///|
/// POLY_GROWTH_MULCASE
fn step_181() -> Unit raise {
  let t3128 = @tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) == (b : Real) → a <= b"))), @calc_rat.real_arith_tac)
  let t3127 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_ABS_POS")]))
  let t3129 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_MUL2")), t3127), t3128])
  let t3126 = @tactics.exists_tac(@term_syntax.parse_term("(C1 : Real) * pow((t : Real), (N1 : Num)) * ((C2 : Real) * pow(t, (N2 : Num)))"))
  let t3125 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t3124 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_MUL"), @real.thm("REAL_POW_ADD")]))
  let t3123 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : Real)"))
  let t3121 = @simp.asm_rewrite_tac(@list.List([]))
  let t3122 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), t3121), @tactics.all_tac])
  let t3119 = @term_syntax.parse_term("(N1 : Num) + (N2 : Num)")
  let t3120 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("(C1 : Real) * (C2 : Real)"), t3119]))
  let t3130 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3120), @tactics.conj_tac), t3122), t3123), @tactics.disch_tac), t3124), t3125), t3126), @tactics.conj_tac), t3129)
  thm_store.set("POLY_GROWTH_MULCASE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Real, ∀ g : (Cart[Real, Unit]) -> Real, ∀ C1 : Real, ∀ N1 : Num, ∀ C2 : Real, ∀ N2 : Num, real_of_num(0) <= C1 && (∀ t : Real, real_of_num(1) <= t → abs(f(lift(t))) <= C1 * pow(t, N1)) && real_of_num(0) <= C2 && (∀ t : Real, real_of_num(1) <= t → abs(g(lift(t))) <= C2 * pow(t, N2)) → (∃ C : Real, ∃ N : Num, real_of_num(0) <= C && (∀ t : Real, real_of_num(1) <= t → abs(f(lift(t)) * g(lift(t))) <= C * pow(t, N)))"), t3130))
}

///|
/// POLY_GROWTH_BOUND
fn step_182() -> Unit raise {
  let t3174 = @simp.asm_rewrite_tac(@list.List([]))
  let t3170 = @term_syntax.parse_term("(N2 : Num)")
  let t3171 = @term_syntax.parse_term("(C2 : Real)")
  let t3172 = @term_syntax.parse_term("(N1 : Num)")
  let t3173 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("(C1 : Real)"), t3172, t3171, t3170]))
  let t3166 = @tactics.match_mp_tac(thm_store.get("POLY_GROWTH_MULCASE"))
  let t3163 = @tactics.x_choose_then(@term_syntax.parse_term("(N2 : Num)"))(@tactics.strip_assume_tac)
  let t3164 = @tactics.x_choose_then(@term_syntax.parse_term("(C2 : Real)"))(t3163)
  let t3162 = @tactics.x_choose_then(@term_syntax.parse_term("(N1 : Num)"))(@tactics.strip_assume_tac)
  let t3165 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.x_choose_then(@term_syntax.parse_term("(C1 : Real)"))(t3162), t3164))
  let t3161 = @simp.rewrite_tac(@list.List([]))
  let t3160 = @term_syntax.parse_term("(g : (Cart[Real, Unit]) -> Real)")
  let t3175 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(f : (Cart[Real, Unit]) -> Real)"), t3160])), t3161), t3165), t3166), t3173), t3174)
  let t3159 = @simp.asm_rewrite_tac(@list.List([]))
  let t3155 = @term_syntax.parse_term("(N2 : Num)")
  let t3156 = @term_syntax.parse_term("(C2 : Real)")
  let t3157 = @term_syntax.parse_term("(N1 : Num)")
  let t3158 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("(C1 : Real)"), t3157, t3156, t3155]))
  let t3151 = @tactics.match_mp_tac(thm_store.get("POLY_GROWTH_SUMCASE"))
  let t3148 = @tactics.x_choose_then(@term_syntax.parse_term("(N2 : Num)"))(@tactics.strip_assume_tac)
  let t3149 = @tactics.x_choose_then(@term_syntax.parse_term("(C2 : Real)"))(t3148)
  let t3147 = @tactics.x_choose_then(@term_syntax.parse_term("(N1 : Num)"))(@tactics.strip_assume_tac)
  let t3150 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.x_choose_then(@term_syntax.parse_term("(C1 : Real)"))(t3147), t3149))
  let t3146 = @simp.rewrite_tac(@list.List([]))
  let t3145 = @term_syntax.parse_term("(g : (Cart[Real, Unit]) -> Real)")
  let t3176 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(f : (Cart[Real, Unit]) -> Real)"), t3145])), t3146), t3150), t3151), t3158), t3159)
  let t3144 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_POS"), @realax.thm("real_pow"), @realarith.thm("REAL_MUL_RID"), @realax.thm("REAL_LE_REFL")]))
  let t3142 = @term_syntax.parse_term("0")
  let t3143 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("abs((c : Real))"), t3142]))
  let t3177 = @tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(c : Real)")), t3143), t3144)
  let t3138 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3137 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POS"), @real.thm("REAL_POW_1"), @realax.thm("REAL_MUL_LID")]))
  let t3135 = @term_syntax.parse_term("1")
  let t3136 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("real_of_num(1)"), t3135]))
  let t3178 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@cart.thm("DIMINDEX_1"), @vectors.thm("FORALL_1"), @equal.gsym(@vectors.thm("drop")), @vectors.thm("LIFT_DROP")])), t3136), t3137), t3138), @calc_rat.asm_real_arith_tac), t3177, t3176, t3175])
  let t3131 = @tactics.repeat_tac(@tactics.conj_tac)
  let t3179 = @tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("real_polynomial_function_INDUCT")), t3131), t3178)
  thm_store.set("POLY_GROWTH_BOUND", @tactics.prove(@term_syntax.parse_term("∀ p : (Cart[Real, Unit]) -> Real, real_polynomial_function(p) → (∃ C : Real, ∃ N : Num, real_of_num(0) <= C && (∀ t : Real, real_of_num(1) <= t → abs(p(lift(t))) <= C * pow(t, N)))"), t3179))
}

///|
/// POLY_TIMES_EXP_NEG_DECAY
fn step_183() -> Unit raise {
  let t3204 = @simp.rewrite_tac(@list.List([thm_store.get("POW_TIMES_EXP_NEG_LIMIT")]))
  let t3203 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_NULL_LMUL"))
  let t3205 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@calc_int.thm("REAL_MUL_LZERO"))])), t3203), t3204)
  let t3201 = @simp.rewrite_tac(@list.List([@transcendentals.thm("REAL_EXP_POS_LE")]))
  let t3202 = @list.List([@simp.asm_simp_tac(@list.List([])), t3201])
  let t3200 = @tactics.match_mp_tac(@real.thm("REAL_LE_RMUL"))
  let t3199 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_MUL_ASSOC")]))
  let t3198 = @list.List([@simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_REFL"), @transcendentals.thm("REAL_EXP_POS_LE")])), @tactics.all_tac])
  let t3197 = @tactics.subgoal_then(@term_syntax.parse_term("abs(exp(-(t : Real))) == exp(-t)"), (x3194 : @kernel.Thm) => @tactics.subst1_tac(x3194))
  let t3193 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_MUL")]))
  let t3192 = @simp.rewrite_tac(@list.List([@realax.thm("real_ge")]))
  let t3191 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : Real)"))
  let t3190 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t3206 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@topology.thm("EVENTUALLY_AT_POSINFINITY")])), t3190), t3191), t3192), @tactics.disch_tac), t3193), t3197), t3198), t3199), t3200), @tactics.conj_tac), t3202), t3205])
  let t3189 = @tactics.exists_tac(@term_syntax.parse_term("(t : Real) => (C : Real) * (pow(t, (N : Num)) * exp(-t))"))
  let t3188 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_NULL_COMPARISON"))
  let t3186 = @tactics.x_choose_then(@term_syntax.parse_term("(N : Num)"))(@tactics.strip_assume_tac)
  let t3187 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(C : Real)"))(t3186))
  let t3183 = @drule.match_mp(thm_store.get("POLY_GROWTH_BOUND"))
  let t3185 = @tactics.first_assum(fn(x3184 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t3183(x3184))
  })
  let t3207 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3185), t3187), t3188), t3189), @tactics.conj_tac), t3206)
  thm_store.set("POLY_TIMES_EXP_NEG_DECAY", @tactics.prove(@term_syntax.parse_term("∀ p : (Cart[Real, Unit]) -> Real, real_polynomial_function(p) → op_minus_minus_minus_gt((t : Real) => p(lift(t)) * exp(-t), real_of_num(0), at_posinfinity)"), t3207))
}

///|
/// BOUNDED_SUPPORT_CONT
fn step_184() -> Unit raise {
  let t3221 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.thm("IN_REAL_INTERVAL")])), @calc_rat.asm_real_arith_tac), @calc_rat.real_arith_tac])
  let t3218 = @term_syntax.parse_term("(x : Real)")
  let t3222 = @tactics.thenl(@tactics.then_tac(@tactics.first_x_assum(fn(x3220 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x3219 : @kernel.Thm) => @bool.spec(t3218, x3219))(x3220))
  }), @tactics.ants_tac), t3221)
  let t3223 = @list.List([@tactics.then_tac(@simp.asm_simp_tac(@list.List([])), @calc_rat.real_arith_tac), t3222])
  let t3214 = @class.asm_cases_tac(@term_syntax.parse_term("abs((x : Real)) > (R : Real)"))
  let t3213 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t3212 = @tactics.exists_tac(@term_syntax.parse_term("max((g : (Real) -> Real)((x0 : Real)), real_of_num(0))"))
  let t3211 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(x0 : Real)"))(@tactics.strip_assume_tac))
  let t3210 = @simp.asm_rewrite_tac(@list.List([@metric.thm("REAL_COMPACT_INTERVAL"), @misc.thm("REAL_INTERVAL_NE_EMPTY")]))
  let t3208 = @term_syntax.parse_term("real_interval([(-(R : Real), R)])")
  let t3209 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(g : (Real) -> Real)"), t3208]), @realanalysis.thm("REAL_CONTINUOUS_ATTAINS_SUP")))
  let t3224 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3209), t3210), @tactics.ants_tac), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t3211), t3212), t3213), t3214), t3223)
  thm_store.set("BOUNDED_SUPPORT_CONT", @tactics.prove(@term_syntax.parse_term("∀ g : (Real) -> Real, ∀ R : Real, real_of_num(0) <= R && real_continuous_on(g, real_interval([(-R, R)])) && (∀ x : Real, abs(x) > R → g(x) == real_of_num(0)) && (∀ x : Real, real_of_num(0) <= g(x)) → (∃ B : Real, ∀ x : Real, g(x) <= B)"), t3224))
}

///|
/// NORM_CONT_BRIDGE
fn step_185() -> Unit raise {
  let t3234 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_DROP")]))
  let t3233 = @meson.asm_meson_tac(@list.List([@derivatives.thm("HAS_VECTOR_DERIVATIVE_IMP_DIFFERENTIABLE")]))
  let t3235 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@derivatives.thm("DIFFERENTIABLE_IMP_CONTINUOUS_AT")), t3233), t3234])
  let t3232 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t3230 = @term_syntax.parse_term("(z : Cart[Real, Unit]) => (dm : (Real) -> Cart[Real, 2])(drop(z))")
  let t3231 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("at(lift((x : Real)))"), t3230]), @topology.thm("CONTINUOUS_LIFT_NORM_COMPOSE")))
  let t3229 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_DROP")]))
  let t3228 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t3227 = @simp.rewrite_tac(@list.List([@sets.thm("FORALL_IN_IMAGE")]))
  let t3226 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_AT_IMP_CONTINUOUS_ON"))
  let t3225 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON"), @trivia.thm("o_DEF")]))
  let t3236 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3225), t3226), t3227), t3228), @tactics.disch_tac), t3229), t3231), t3232), @tactics.ants_tac), t3235)
  thm_store.set("NORM_CONT_BRIDGE", @tactics.prove(@term_syntax.parse_term("∀ dm : (Real) -> Cart[Real, 2], ∀ dm1 : (Real) -> Cart[Real, 2], ∀ s : (Real) -> Bool, (∀ x : Real, has_vector_derivative((z : Cart[Real, Unit]) => dm(drop(z)), dm1(x), at(lift(x)))) → real_continuous_on((x : Real) => norm(dm(x)), s)"), t3236))
}

///|
/// COMPACT_SUPPORT_SMOOTH_IMP_SCHWARTZ
fn step_186() -> Unit raise {
  let t3264 = @simp.simp_tac(@list.List([@real.thm("REAL_POW_LE"), @real.thm("REAL_ABS_POS"), @vectors.thm("NORM_POS_LE")]))
  let t3263 = @tactics.match_mp_tac(@realax.thm("REAL_LE_MUL"))
  let t3265 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3263), t3264)
  let t3261 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_0"), @calc_int.thm("REAL_MUL_RZERO")]))
  let t3262 = @list.List([@simp.asm_simp_tac(@list.List([])), t3261])
  let t3260 = @tactics.subgoal_then(@term_syntax.parse_term("(d : (Num, Real) -> Cart[Real, 2])((m : Num), (x : Real)) == Cx(real_of_num(0))"), (x3257 : @kernel.Thm) => @tactics.subst1_tac(x3257))
  let t3266 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3260), t3262)
  let t3254 = @simp.asm_rewrite_tac(@list.List([]))
  let t3253 = @tactics.exists_tac(@term_syntax.parse_term("(d : (Num, Real) -> Cart[Real, 2])(SUC((m : Num)))"))
  let t3255 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("NORM_CONT_BRIDGE")), t3253), t3254)
  let t3252 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON_ID")]))
  let t3250 = @term_syntax.parse_term("real_interval([(-(R : Real), R)])")
  let t3251 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Real) => x"), t3250]), @realanalysis.thm("REAL_CONTINUOUS_ON_ABS")))
  let t3249 = @tactics.disch_then(@tactics.match_mp_tac)
  let t3248 = @simp.rewrite_tac(@list.List([]))
  let t3246 = @term_syntax.parse_term("real_interval([(-(R : Real), R)])")
  let t3247 = @term_syntax.parse_term("(k : Num)")
  let t3256 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Real) => abs(x)"), t3247, t3246]), @realanalysis.thm("REAL_CONTINUOUS_ON_POW"))), t3248), t3249), t3251), t3252), t3255])
  let t3267 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_MUL")), @tactics.conj_tac), t3256), t3266, t3265])
  let t3245 = @tactics.repeat_tac(@tactics.conj_tac)
  let t3244 = @simp.asm_rewrite_tac(@list.List([]))
  let t3243 = @tactics.exists_tac(@term_syntax.parse_term("(R : Real)"))
  let t3242 = @tactics.match_mp_tac(thm_store.get("BOUNDED_SUPPORT_CONT"))
  let t3240 = @term_syntax.parse_term("(m : Num)")
  let t3241 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(k : Num)"), t3240]))
  let t3239 = @simp.asm_rewrite_tac(@list.List([]))
  let t3238 = @tactics.exists_tac(@term_syntax.parse_term("(d : (Num, Real) -> Cart[Real, 2])"))
  let t3237 = @simp.rewrite_tac(@list.List([thm_store.get("schwartz")]))
  let t3268 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3237), t3238), t3239), t3241), t3242), t3243), t3244), t3245), t3267)
  thm_store.set("COMPACT_SUPPORT_SMOOTH_IMP_SCHWARTZ", @tactics.prove(@term_syntax.parse_term("∀ d : (Num, Real) -> Cart[Real, 2], ∀ R : Real, real_of_num(0) <= R && (∀ n : Num, ∀ x : Real, has_vector_derivative((z : Cart[Real, Unit]) => d(n, drop(z)), d(SUC(n), x), at(lift(x)))) && (∀ m : Num, ∀ x : Real, abs(x) > R → d(m, x) == Cx(real_of_num(0))) → schwartz(d(0))"), t3268))
}

///|
/// BUMP_FACTOR1
fn step_187() -> Unit raise {
  let t3286 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")]))
  let t3285 = @tactics.match_mp_tac(thm_store.get("RDERIV_EQ"))
  let t3287 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")])), t3285), t3286)
  let t3283 = @simp.asm_rewrite_tac(@list.List([]))
  let t3282 = @simp.rewrite_tac(@list.List([@real.thm("REAL_INV_POW")]))
  let t3281 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @realax.thm("REAL_MUL_LID"), @calc_int.thm("REAL_MUL_LNEG")]))
  let t3280 = @tactics.match_mp_tac(thm_store.get("RDERIV_EQ"))
  let t3279 = @simp.asm_rewrite_tac(@list.List([@realanalysis.thm("HAS_REAL_DERIVATIVE_ID"), @class.thm("ETA_AX")]))
  let t3277 = @term_syntax.parse_term("(x : Real)")
  let t3278 = @term_syntax.parse_term("real_of_num(1)")
  let t3284 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Real) => x"), t3278, t3277]), @realanalysis.thm("HAS_REAL_DERIVATIVE_INV_ATREAL"))), t3279), t3280), t3281), @tactics.ap_term_tac), t3282), t3283])
  let t3288 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_DIFF_CHAIN_ATREAL")), @tactics.conj_tac), t3284), t3287])
  let t3276 = @tactics.subgoal_then(@term_syntax.parse_term("has_real_derivative(o((P : (Real) -> Real), inv), (P1 : (Real) -> Real)(inv((x : Real))) * -inv(pow(x, 2)), atreal(x))"), (x3273 : @kernel.Thm) => @tactics.mp_tac(x3273))
  let t3272 = @tactics.subgoal_then(@term_syntax.parse_term("!((x : Real) == real_of_num(0))"), (x3269 : @kernel.Thm) => @tactics.assume_tac(x3269))
  let t3289 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3272), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t3276), t3288)
  thm_store.set("BUMP_FACTOR1", @tactics.prove(@term_syntax.parse_term("∀ P : (Real) -> Real, ∀ P1 : (Real) -> Real, ∀ x : Real, real_of_num(0) < x && (∀ y : Real, has_real_derivative(P, P1(y), atreal(y))) → has_real_derivative((x : Real) => P(inv(x)), -inv(pow(x, 2)) * P1(inv(x)), atreal(x))"), t3289))
}

///|
/// BUMP_FACTOR2
fn step_188() -> Unit raise {
  let t3294 = @tactics.conv_tac(@calc_rat.real_field)
  let t3293 = @tactics.pop_assum((x3290 : @kernel.Thm) => @tactics.mp_tac(x3290))
  let t3295 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), @realanalysis.real_diff_tac), t3293), t3294)
  thm_store.set("BUMP_FACTOR2", @tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) < x → has_real_derivative((x : Real) => exp(-inv(x)), exp(-inv(x)) * inv(pow(x, 2)), atreal(x))"), t3295))
}

///|
/// BUMP_DERIV_STEP
fn step_189() -> Unit raise {
  let t3316 = @tactics.conv_tac(@calc_rat.real_field)
  let t3315 = @tactics.pop_assum((x3312 : @kernel.Thm) => @tactics.mp_tac(x3312))
  let t3311 = @tactics.pop_assum(fn(_ : @kernel.Thm) -> @tactics.Tactic {
    @tactics.all_tac
  })
  let t3317 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("RDERIV_EQ")), t3311), t3315), t3316)
  let t3307 = @simp.asm_rewrite_tac(@list.List([]))
  let t3308 = @tactics.then_tac(@tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(x : Real)"), thm_store.get("BUMP_FACTOR2"))), t3307)
  let t3306 = @simp.asm_rewrite_tac(@list.List([]))
  let t3304 = @term_syntax.parse_term("(x : Real)")
  let t3305 = @term_syntax.parse_term("(P1 : (Real) -> Real)")
  let t3309 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(P : (Real) -> Real)"), t3305, t3304]), thm_store.get("BUMP_FACTOR1"))), t3306), t3308])
  let t3318 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_DERIVATIVE_MUL_ATREAL")), @tactics.conj_tac), t3309), t3317])
  let t3303 = @tactics.subgoal_then(@term_syntax.parse_term("has_real_derivative((x : Real) => (P : (Real) -> Real)(inv(x)) * exp(-inv(x)), P(inv((x : Real))) * (exp(-inv(x)) * inv(pow(x, 2))) + -inv(pow(x, 2)) * (P1 : (Real) -> Real)(inv(x)) * exp(-inv(x)), atreal(x))"), (x3300 : @kernel.Thm) => @tactics.mp_tac(x3300))
  let t3299 = @tactics.subgoal_then(@term_syntax.parse_term("!((x : Real) == real_of_num(0))"), (x3296 : @kernel.Thm) => @tactics.assume_tac(x3296))
  let t3319 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3299), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t3303), t3318)
  thm_store.set("BUMP_DERIV_STEP", @tactics.prove(@term_syntax.parse_term("∀ P : (Real) -> Real, ∀ P1 : (Real) -> Real, ∀ x : Real, real_of_num(0) < x && (∀ y : Real, has_real_derivative(P, P1(y), atreal(y))) → has_real_derivative((x : Real) => P(inv(x)) * exp(-inv(x)), inv(pow(x, 2)) * ((P(inv(x)) - P1(inv(x))) * exp(-inv(x))), atreal(x))"), t3319))
}

///|
/// CX_VECTOR_DERIV_BRIDGE
fn step_190() -> Unit raise {
  let t3341 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")]))
  let t3340 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_CMUL"), @complexes.thm("COMPLEX_MUL_RID"), @equal.gsym(@complexes.thm("CX_MUL"))]))
  let t3339 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t3338 = @tactics.match_mp_tac(@meson.meson(@list.List([]), @term_syntax.parse_term("(f : (Cart[Real, _]) -> Cart[Real, _]) == (g : (Cart[Real, _]) -> Cart[Real, _]) && (a : (Cart[Real, _]) -> Cart[Real, _]) == (b : (Cart[Real, _]) -> Cart[Real, _]) → has_derivative(f, a, (net : Net[Cart[Real, _]])) → has_derivative(g, b, net)")))
  let t3337 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("COMPLEX_CMUL"))]))
  let t3336 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @vectors.thm("LIFT_DROP"), @vectors.thm("DROP_CMUL"), @complexes.thm("COMPLEX_CMUL"), @complexes.thm("COMPLEX_MUL_RID")]))
  let t3333 = @drule.match_mp(@derivatives.thm("HAS_DERIVATIVE_VMUL_DROP"))
  let t3330 = @term_syntax.parse_term("Cx(real_of_num(1))")
  let t3335 = @tactics.disch_then(fn(x3334 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x3332 : @kernel.Thm) -> @tactics.Tactic raise {
      (@tactics.mp_tac)(((x3331 : @kernel.Thm) => @bool.ispec(t3330, x3331))(x3332))
    })(t3333(x3334))
  })
  let t3326 = @simp.rewrite_tac(@list.List([@derivatives.thm("has_vector_derivative")]))
  let t3323 = @simp.rewrite_rule(@list.List([@realanalysis.thm("HAS_REAL_VECTOR_DERIVATIVE_AT")]))
  let t3325 = @tactics.first_assum(fn(x3324 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t3323(x3324))
  })
  let t3342 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3325), t3326), t3335), t3336), t3337), t3338), @tactics.conj_tac), t3339), @tactics.gen_tac), t3340), t3341)
  thm_store.set("CX_VECTOR_DERIV_BRIDGE", @tactics.prove(@term_syntax.parse_term("∀ g : (Real) -> Real, ∀ g' : Real, ∀ x : Real, has_real_derivative(g, g', atreal(x)) → has_vector_derivative((z : Cart[Real, Unit]) => Cx(g(drop(z))), Cx(g'), at(lift(x)))"), t3342))
}

///|
/// REGROUP
fn step_191() -> Unit raise {
  let t3351 = @tactics.disch_then(fn(x3349 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x3349
    @simp.rewrite_tac(@list.List([th]))
  })
  let t3348 = @tactics.mp_tac(@calc_rat.real_ring(@term_syntax.parse_term("∀ c : Real, ∀ a : Real, ∀ ff : Real, ∀ b : Real, c * a * (ff * b) == c * ff * (a * b)")))
  let t3347 = @tactics.disch_then(fn(x3346 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.subst1_tac)(@equal.sym(x3346))
  })
  let t3352 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3347), t3348), t3351)
  thm_store.set("REGROUP", @tactics.prove(@term_syntax.parse_term("∀ c : Real, ∀ a : Real, ∀ ff : Real, ∀ b : Real, ∀ x : Real, a * b == x → c * a * (ff * b) == c * ff * x"), t3352))
}

///|
/// JUNCTION_ARITH
fn step_192() -> Unit raise {
  let t3385 = @tactics.match_mp_tac(@calc_rat.real_field(@term_syntax.parse_term("!((x : Real) == real_of_num(0)) → inv(pow(x, (K : Num))) * (pow(x, K) * x) == x")))
  let t3384 = @simp.rewrite_tac(@list.List([@real.thm("REAL_POW_ADD"), @real.thm("REAL_POW_1"), @real.thm("REAL_POW_INV")]))
  let t3383 = @tactics.match_mp_tac(thm_store.get("REGROUP"))
  let t3386 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) == (b : Real) → a <= b"))), t3383), t3384), t3385), @calc_rat.asm_real_arith_tac)
  let t3382 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_POW_LE"), @real.thm("REAL_LE_INV_EQ"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t3381 = @tactics.match_mp_tac(@realax.thm("REAL_LE_MUL"))
  let t3380 = @simp.asm_rewrite_tac(@list.List([]))
  let t3387 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_LMUL")), t3380), t3381), t3382), t3386])
  let t3378 = @term_syntax.parse_term("(C : Real) * pow(inv((x : Real)), (K : Num)) * (real_of_num(FACT(K + 1)) * pow(x, K + 1))")
  let t3379 = @tactics.trans_tac(@realax.thm("REAL_LE_TRANS"))(t3378)
  let t3377 = @simp.asm_rewrite_tac(@list.List([]))
  let t3375 = @term_syntax.parse_term("(x : Real)")
  let t3376 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(K : Num) + 1"), t3375]), thm_store.get("PHI_MASTER_BOUND")))
  let t3373 = @simp.asm_rewrite_tac(@list.List([@transcendentals.thm("REAL_EXP_POS_LE")]))
  let t3374 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_RMUL")), t3373), @tactics.all_tac])
  let t3372 = @tactics.exists_tac(@term_syntax.parse_term("(C : Real) * pow(inv((x : Real)), (K : Num)) * exp(-inv(x))"))
  let t3371 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t3370 = @simp.asm_rewrite_tac(@list.List([]))
  let t3369 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_MUL")]))
  let t3368 = @list.List([@simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_REFL"), @transcendentals.thm("REAL_EXP_POS_LE")])), @tactics.all_tac])
  let t3367 = @tactics.subgoal_then(@term_syntax.parse_term("abs(exp(-inv((x : Real)))) == exp(-inv(x))"), (x3364 : @kernel.Thm) => @tactics.assume_tac(x3364))
  let t3363 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("LIFT_DROP")]))
  let t3356 = @term_syntax.parse_term("inv((x : Real))")
  let t3362 = @tactics.first_x_assum(fn(x3361 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x3358 : @kernel.Thm) -> @tactics.Tactic raise {
      (@tactics.mp_tac)(((x3357 : @kernel.Thm) => @bool.spec(t3356, x3357))(x3358))
    })(((x3360 : @kernel.Thm) => @lib.check(fn(x3359 : @kernel.Thm) -> Bool {
      let th = x3359
      @basics.is_forall(@kernel.concl(th))
    }, x3360))(x3361))
  })
  let t3388 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3362), t3363), @tactics.disch_tac), t3367), t3368), t3369), t3370), t3371), t3372), @tactics.conj_tac), t3374), t3376), t3377), @tactics.disch_tac), t3379), @tactics.conj_tac), t3387)
  thm_store.set("JUNCTION_ARITH", @tactics.prove(@term_syntax.parse_term("∀ Q : (Real) -> Real, ∀ C : Real, ∀ K : Num, ∀ x : Real, real_of_num(0) <= C && (∀ t : Real, real_of_num(1) <= t → abs(((z : Cart[Real, Unit]) => Q(drop(z)))(lift(t))) <= C * pow(t, K)) && real_of_num(0) < x && x < real_of_num(1) && real_of_num(1) <= inv(x) → abs(Q(inv(x)) * exp(-inv(x))) <= C * real_of_num(FACT(K + 1)) * x"), t3388))
}

///|
/// LIN_LIMIT_0
fn step_193() -> Unit raise {
  let t3395 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_ATREAL_ID")]))
  let t3394 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_ATREAL_WITHINREAL"))
  let t3393 = @tactics.disch_then(@tactics.match_mp_tac)
  let t3389 = @term_syntax.parse_term("(c : Real)")
  let t3390 = @term_syntax.parse_term("(x : Real) => x")
  let t3391 = @bool.ispecl(@list.List([@term_syntax.parse_term("within(atreal(real_of_num(0)), (s : (Real) -> Bool))"), t3390, t3389]), @realanalysis.thm("REALLIM_NULL_LMUL"))
  let t3392 = @tactics.mp_tac(@simp.rewrite_rule(@list.List([]))(t3391))
  let t3396 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3392), t3393), t3394), t3395)
  thm_store.set("LIN_LIMIT_0", @tactics.prove(@term_syntax.parse_term("∀ c : Real, ∀ s : (Real) -> Bool, op_minus_minus_minus_gt((x : Real) => c * x, real_of_num(0), within(atreal(real_of_num(0)), s))"), t3396))
}

///|
/// JUNCTION_LIMIT
fn step_194() -> Unit raise {
  let t3420 = @simp.rewrite_tac(@list.List([thm_store.get("LIN_LIMIT_0")]))
  let t3418 = @tactics.disch_then((x3415 : @kernel.Thm) => @tactics.accept_tac(x3415))
  let t3414 = @tactics.match_mp_tac(@real.thm("REAL_INV_1_LE"))
  let t3419 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @tactics.conj_tac), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t3414), @calc_rat.asm_real_arith_tac), t3418])
  let t3410 = @term_syntax.parse_term("(x : Real)")
  let t3411 = @term_syntax.parse_term("(K : Num)")
  let t3412 = @term_syntax.parse_term("(C : Real)")
  let t3413 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(Q : (Real) -> Real)"), t3412, t3411, t3410]), thm_store.get("JUNCTION_ARITH")))
  let t3409 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t3408 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LT_01"), @sets.thm("IN_ELIM_THM")]))
  let t3407 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t3421 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realanalysis.thm("EVENTUALLY_WITHINREAL")])), t3407), t3408), t3409), @tactics.strip_tac), @tactics.beta_tac), t3413), @tactics.ants_tac), t3419), t3420])
  let t3406 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real) => (C : Real) * real_of_num(FACT((K : Num) + 1)) * x"))
  let t3405 = @tactics.match_mp_tac(@realanalysis.thm("REALLIM_NULL_COMPARISON"))
  let t3403 = @tactics.x_choose_then(@term_syntax.parse_term("(K : Num)"))(@tactics.strip_assume_tac)
  let t3404 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(C : Real)"))(t3403))
  let t3400 = @drule.match_mp(thm_store.get("POLY_GROWTH_BOUND"))
  let t3402 = @tactics.first_assum(fn(x3401 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t3400(x3401))
  })
  let t3422 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3402), t3404), t3405), t3406), @tactics.conj_tac), t3421)
  thm_store.set("JUNCTION_LIMIT", @tactics.prove(@term_syntax.parse_term("∀ Q : (Real) -> Real, real_polynomial_function((z : Cart[Real, Unit]) => Q(drop(z))) → op_minus_minus_minus_gt((x : Real) => Q(inv(x)) * exp(-inv(x)), real_of_num(0), within(atreal(real_of_num(0)), {(x : Real) | real_of_num(0) < x}))"), t3422))
}

///|
/// cphi
fn step_195() -> Unit raise {
  thm_store.set("cphi", @pair.new_definition(@term_syntax.parse_term("(cphi : (Real) -> Cart[Real, 2])((x : Real)) == (if real_of_num(0) < x { Cx(exp(-inv(x))) } else { Cx(real_of_num(0)) })")))
}

///|
/// bumpP
fn step_196() -> Unit raise {
  thm_store.set("bumpP", @pair.new_definition(@term_syntax.parse_term("(bumpP : ((Real) -> Cart[Real, 2]) -> Bool)((f : (Real) -> Cart[Real, 2])) == (∃ Q : (Real) -> Real, real_polynomial_function((z : Cart[Real, Unit]) => Q(drop(z))) && (∀ x : Real, real_of_num(0) < x → f(x) == Cx(Q(inv(x)) * exp(-inv(x)))) && (∀ x : Real, x <= real_of_num(0) → f(x) == Cx(real_of_num(0))))")))
}

///|
/// HAS_VDERIV_GLUE
fn step_197() -> Unit raise {
  let t3432 = @simp.asm_rewrite_tac(@list.List([]))
  let t3430 = @term_syntax.parse_term("(t : (Cart[Real, Unit]) -> Bool)")
  let t3431 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("(s : (Cart[Real, Unit]) -> Bool)"), t3430]))
  let t3426 = @tactics.match_mp_tac(@topology.thm("LIM_UNION_UNIV"))
  let t3425 = @simp.asm_rewrite_tac(@list.List([]))
  let t3424 = @simp.rewrite_tac(@list.List([@derivatives.thm("has_derivative_within"), @derivatives.thm("has_derivative_at")]))
  let t3423 = @simp.rewrite_tac(@list.List([@derivatives.thm("has_vector_derivative")]))
  let t3433 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3423), t3424), @tactics.strip_tac), t3425), t3426), t3431), t3432)
  thm_store.set("HAS_VDERIV_GLUE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Cart[Real, N], ∀ f' : Cart[Real, N], ∀ a : Cart[Real, Unit], ∀ s : (Cart[Real, Unit]) -> Bool, ∀ t : (Cart[Real, Unit]) -> Bool, has_vector_derivative(f, f', within(at(a), s)) && has_vector_derivative(f, f', within(at(a), t)) && UNION(s, t) == UNIV → has_vector_derivative(f, f', at(a))"), t3433))
}

///|
/// JUNCTION_LEFT
fn step_198() -> Unit raise {
  let t3447 = @simp.rewrite_tac(@list.List([@derivatives.thm("HAS_VECTOR_DERIVATIVE_CONST")]))
  let t3446 = @meson.asm_meson_tac(@list.List([]))
  let t3445 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_VEC_0")]))
  let t3444 = @tactics.conv_tac(@equal.sym_conv)
  let t3448 = @list.List([@calc_rat.real_arith_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, Unit])")), @tactics.strip_tac), t3444), t3445), t3446), t3447])
  let t3443 = @tactics.repeat_tac(@tactics.conj_tac)
  let t3442 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LT_01"), @sets.thm("IN_ELIM_THM"), @vectors.thm("LIFT_DROP"), @vectors.thm("DROP_VEC")]))
  let t3440 = @term_syntax.parse_term("real_of_num(1)")
  let t3441 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("(z : Cart[Real, Unit]) => (vec : (Num) -> Cart[Real, 2])(0)"), t3440]))
  let t3436 = @tactics.match_mp_tac(@derivatives.thm("HAS_VECTOR_DERIVATIVE_TRANSFORM_WITHIN"))
  let t3435 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@complexes.thm("COMPLEX_VEC_0"))]))
  let t3434 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3449 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("bumpP")])), t3434), t3435), t3436), t3441), t3442), t3443), t3448)
  thm_store.set("JUNCTION_LEFT", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], bumpP(f) → has_vector_derivative((z : Cart[Real, Unit]) => f(drop(z)), Cx(real_of_num(0)), within(at(lift(real_of_num(0))), {(z : Cart[Real, Unit]) | drop(z) <= real_of_num(0)}))"), t3449))
}

///|
/// RPF_DROP
fn step_199() -> Unit raise {
  let t3454 = @simp.simp_tac(@list.List([@realanalysis.thm("real_polynomial_function_RULES"), @cart.thm("DIMINDEX_1"), @arith.thm("LE_REFL")]))
  let t3453 = @list.List([@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @vectors.thm("drop")])), @tactics.all_tac])
  let t3455 = @tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("drop == ((z : Cart[Real, Unit]) => op_dollar(z, 1))"), (x3450 : @kernel.Thm) => @tactics.subst1_tac(x3450)), t3453), t3454)
  thm_store.set("RPF_DROP", @tactics.prove(@term_syntax.parse_term("real_polynomial_function(drop)"), t3455))
}

///|
/// HALFLINE_DELETE
fn step_200() -> Unit raise {
  let t3459 = @tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @simp.asm_rewrite_tac(@list.List([@vectors.thm("LIFT_DROP")]))), @calc_rat.asm_real_arith_tac)
  let t3458 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("LIFT_DROP")]))
  let t3460 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.exists_tac(@term_syntax.parse_term("drop((z : Cart[Real, Unit]))"))), t3458), @calc_rat.asm_real_arith_tac), t3459])
  let t3457 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("DROP_EQ")), @vectors.thm("LIFT_DROP")]))
  let t3456 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, Unit])"))
  let t3461 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_DELETE"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_IMAGE")])), t3456), t3457), @tactics.eq_tac), t3460)
  thm_store.set("HALFLINE_DELETE", @tactics.prove(@term_syntax.parse_term("DELETE({(z : Cart[Real, Unit]) | real_of_num(0) <= drop(z)}, lift(real_of_num(0))) == IMAGE(lift, {(x : Real) | real_of_num(0) < x})"), t3461))
}

///|
/// JUNCTION_RIGHT_AGREE
fn step_201() -> Unit raise {
  let t3469 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_CMUL"), @equal.gsym(@complexes.thm("CX_MUL")), @realax.thm("REAL_MUL_ASSOC")]))
  let t3468 = @simp.rewrite_tac(@list.List([@vectors.thm("DROP_SUB"), @vectors.thm("LIFT_DROP"), @vectors.thm("DROP_VEC"), @real.thm("REAL_SUB_RZERO")]))
  let t3467 = @simp.asm_simp_tac(@list.List([]))
  let t3466 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < drop((x' : Cart[Real, Unit]))"), (x3463 : @kernel.Thm) => @tactics.assume_tac(x3463))
  let t3462 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3470 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @vectors.thm("DIST_REAL"), @equal.gsym(@vectors.thm("drop")), @vectors.thm("LIFT_DROP"), @vectors.thm("DROP_VEC")])), t3462), t3466), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t3467), t3468), t3469)
  thm_store.set("JUNCTION_RIGHT_AGREE", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ Q : (Real) -> Real, ∀ x' : Cart[Real, Unit], (∀ x : Real, real_of_num(0) < x → f(x) == Cx(Q(inv(x)) * exp(-inv(x)))) && IN(x', {(z : Cart[Real, Unit]) | real_of_num(0) <= drop(z)}) && real_of_num(0) < distance((x', lift(real_of_num(0)))) && distance((x', lift(real_of_num(0)))) < real_of_num(1) → Cx(inv(drop(x')) * (Q(inv(drop(x'))) * exp(-inv(drop(x'))))) == op_pct(inv(drop(x' - lift(real_of_num(0)))), f(drop(x')))"), t3470))
}

///|
/// JUNCTION_RIGHT_LIMIT
fn step_202() -> Unit raise {
  let t3478 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @realax.thm("REAL_MUL_ASSOC")]))
  let t3477 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_COMPLEX"), @trivia.thm("o_DEF"), @realanalysis.thm("REALLIM_WITHINREAL_WITHIN"), @realanalysis.thm("LIM_WITHINREAL_WITHIN")]))
  let t3475 = @simp.asm_rewrite_tac(@list.List([thm_store.get("RPF_DROP")]))
  let t3474 = @tactics.match_mp_tac(@realanalysis.thm("REAL_POLYNOMIAL_FUNCTION_MUL"))
  let t3476 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([])), t3474), t3475), @tactics.all_tac])
  let t3473 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(u : Real) => u * (Q : (Real) -> Real)(u)"), thm_store.get("JUNCTION_LIMIT")))
  let t3472 = @simp.rewrite_tac(@list.List([thm_store.get("HALFLINE_DELETE")]))
  let t3471 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@topology.thm("LIM_WITHIN_DELETE"))]))
  let t3479 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3471), t3472), t3473), @tactics.ants_tac), t3476), t3477), t3478)
  thm_store.set("JUNCTION_RIGHT_LIMIT", @tactics.prove(@term_syntax.parse_term("∀ Q : (Real) -> Real, real_polynomial_function((z : Cart[Real, Unit]) => Q(drop(z))) → op_minus_minus_gt((y : Cart[Real, Unit]) => Cx(inv(drop(y)) * (Q(inv(drop(y))) * exp(-inv(drop(y))))), Cx(real_of_num(0)), within(at(lift(real_of_num(0))), {(z : Cart[Real, Unit]) | real_of_num(0) <= drop(z)}))"), t3479))
}

///|
/// JUNCTION_RIGHT
fn step_203() -> Unit raise {
  let t3496 = @simp.asm_rewrite_tac(@list.List([]))
  let t3495 = @tactics.match_mp_tac(thm_store.get("JUNCTION_RIGHT_LIMIT"))
  let t3497 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_MUL_ASSOC"))])), t3495), t3496)
  let t3494 = @simp.asm_rewrite_tac(@list.List([]))
  let t3493 = @tactics.match_mp_tac(thm_store.get("JUNCTION_RIGHT_AGREE"))
  let t3498 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3493), t3494), t3497])
  let t3492 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LT_01")]))
  let t3491 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t3490 = @tactics.exists_tac(@term_syntax.parse_term("(y : Cart[Real, Unit]) => Cx(inv(drop(y)) * ((Q : (Real) -> Real)(inv(drop(y))) * exp(-inv(drop(y)))))"))
  let t3489 = @tactics.match_mp_tac(@topology.thm("LIM_TRANSFORM_WITHIN"))
  let t3488 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_SUB_RZERO")]))
  let t3487 = @list.List([@tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t3486 = @tactics.subgoal_then(@term_syntax.parse_term("(f : (Real) -> Cart[Real, 2])(real_of_num(0)) == Cx(real_of_num(0))"), (x3483 : @kernel.Thm) => @tactics.subst1_tac(x3483))
  let t3482 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_DROP"), @vectors.thm("DROP_VEC"), @vectors.thm("VECTOR_SUB_RZERO")]))
  let t3481 = @simp.rewrite_tac(@list.List([@derivatives.thm("HAS_VECTOR_DERIVATIVE_WITHIN_1D")]))
  let t3480 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3499 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("bumpP")])), t3480), t3481), t3482), t3486), t3487), t3488), t3489), t3490), t3491), t3492), @tactics.conj_tac), t3498)
  thm_store.set("JUNCTION_RIGHT", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], bumpP(f) → has_vector_derivative((z : Cart[Real, Unit]) => f(drop(z)), Cx(real_of_num(0)), within(at(lift(real_of_num(0))), {(z : Cart[Real, Unit]) | real_of_num(0) <= drop(z)}))"), t3499))
}

///|
/// JUNCTION_DIFF
fn step_204() -> Unit raise {
  let t3507 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_UNION"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_UNIV")]))
  let t3506 = @simp.asm_simp_tac(@list.List([thm_store.get("JUNCTION_LEFT"), thm_store.get("JUNCTION_RIGHT")]))
  let t3504 = @term_syntax.parse_term("{(z : Cart[Real, Unit]) | real_of_num(0) <= drop(z)}")
  let t3505 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("{(z : Cart[Real, Unit]) | drop(z) <= real_of_num(0)}"), t3504]))
  let t3500 = @tactics.match_mp_tac(thm_store.get("HAS_VDERIV_GLUE"))
  let t3508 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3500), t3505), t3506), t3507), @calc_rat.real_arith_tac)
  thm_store.set("JUNCTION_DIFF", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], bumpP(f) → has_vector_derivative((z : Cart[Real, Unit]) => f(drop(z)), Cx(real_of_num(0)), at(lift(real_of_num(0))))"), t3508))
}

///|
/// BUMP_DERIV_POS_CORE
fn step_205() -> Unit raise {
  let t3517 = @simp.asm_rewrite_tac(@list.List([]))
  let t3514 = @term_syntax.parse_term("(x : Real)")
  let t3515 = @term_syntax.parse_term("(Q1 : (Real) -> Real)")
  let t3516 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(Q : (Real) -> Real)"), t3515, t3514]), thm_store.get("BUMP_DERIV_STEP")))
  let t3513 = @tactics.disch_then(@tactics.match_mp_tac)
  let t3512 = @simp.rewrite_tac(@list.List([]))
  let t3509 = @term_syntax.parse_term("(x : Real)")
  let t3510 = @term_syntax.parse_term("inv(pow((x : Real), 2)) * (((Q : (Real) -> Real)(inv(x)) - (Q1 : (Real) -> Real)(inv(x))) * exp(-inv(x)))")
  let t3511 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(w : Real) => (Q : (Real) -> Real)(inv(w)) * exp(-inv(w))"), t3510, t3509]), thm_store.get("CX_VECTOR_DERIV_BRIDGE")))
  let t3518 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3511), t3512), t3513), t3516), t3517)
  thm_store.set("BUMP_DERIV_POS_CORE", @tactics.prove(@term_syntax.parse_term("∀ Q : (Real) -> Real, ∀ Q1 : (Real) -> Real, ∀ x : Real, (∀ y : Real, has_real_derivative(Q, Q1(y), atreal(y))) && real_of_num(0) < x → has_vector_derivative((z : Cart[Real, Unit]) => Cx(Q(inv(drop(z))) * exp(-inv(drop(z)))), Cx(inv(pow(x, 2)) * ((Q(inv(x)) - Q1(inv(x))) * exp(-inv(x)))), at(lift(x)))"), t3518))
}

///|
/// BUMP_DERIV_POS
fn step_206() -> Unit raise {
  let t3526 = @simp.asm_rewrite_tac(@list.List([]))
  let t3527 = @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("BUMP_DERIV_POS_CORE")), t3526)
  let t3525 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t3524 = @tactics.conv_tac(@equal.sym_conv)
  let t3523 = @simp.rewrite_tac(@list.List([@vectors.thm("DIST_REAL"), @equal.gsym(@vectors.thm("drop")), @vectors.thm("LIFT_DROP")]))
  let t3528 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, Unit])")), t3523), @tactics.disch_tac), t3524), t3525), @calc_rat.asm_real_arith_tac), t3527])
  let t3522 = @simp.asm_rewrite_tac(@list.List([]))
  let t3521 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real)"))
  let t3520 = @tactics.exists_tac(@term_syntax.parse_term("(z : Cart[Real, Unit]) => Cx((Q : (Real) -> Real)(inv(drop(z))) * exp(-inv(drop(z))))"))
  let t3519 = @tactics.match_mp_tac(@derivatives.thm("HAS_VECTOR_DERIVATIVE_TRANSFORM_AT"))
  let t3529 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3519), t3520), t3521), t3522), @tactics.conj_tac), t3528)
  thm_store.set("BUMP_DERIV_POS", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ Q : (Real) -> Real, ∀ Q1 : (Real) -> Real, ∀ x : Real, (∀ x : Real, real_of_num(0) < x → f(x) == Cx(Q(inv(x)) * exp(-inv(x)))) && (∀ y : Real, has_real_derivative(Q, Q1(y), atreal(y))) && real_of_num(0) < x → has_vector_derivative((z : Cart[Real, Unit]) => f(drop(z)), Cx(inv(pow(x, 2)) * ((Q(inv(x)) - Q1(inv(x))) * exp(-inv(x)))), at(lift(x)))"), t3529))
}

///|
/// BUMP_DERIV_NEG
fn step_207() -> Unit raise {
  let t3538 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t3537 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_VEC_0")]))
  let t3536 = @tactics.conv_tac(@equal.sym_conv)
  let t3535 = @simp.rewrite_tac(@list.List([@vectors.thm("DIST_REAL"), @equal.gsym(@vectors.thm("drop")), @vectors.thm("LIFT_DROP")]))
  let t3539 = @list.List([@calc_rat.asm_real_arith_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, Unit])")), t3535), @tactics.disch_tac), t3536), t3537), t3538), @calc_rat.asm_real_arith_tac)])
  let t3534 = @simp.asm_rewrite_tac(@list.List([@derivatives.thm("HAS_VECTOR_DERIVATIVE_CONST")]))
  let t3533 = @tactics.exists_tac(@term_syntax.parse_term("-(x : Real)"))
  let t3532 = @tactics.exists_tac(@term_syntax.parse_term("(z : Cart[Real, Unit]) => (vec : (Num) -> Cart[Real, 2])(0)"))
  let t3531 = @tactics.match_mp_tac(@derivatives.thm("HAS_VECTOR_DERIVATIVE_TRANSFORM_AT"))
  let t3530 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@complexes.thm("COMPLEX_VEC_0"))]))
  let t3540 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3530), t3531), t3532), t3533), t3534), @tactics.conj_tac), t3539)
  thm_store.set("BUMP_DERIV_NEG", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ x : Real, (∀ y : Real, y <= real_of_num(0) → f(y) == Cx(real_of_num(0))) && x < real_of_num(0) → has_vector_derivative((z : Cart[Real, Unit]) => f(drop(z)), Cx(real_of_num(0)), at(lift(x)))"), t3540))
}

///|
/// BUMP_DERIV_ALL
fn step_208() -> Unit raise {
  let t3554 = @simp.asm_rewrite_tac(@list.List([]))
  let t3555 = @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("BUMP_DERIV_POS")), t3554)
  let t3556 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.ap_term_tac, @simp.rewrite_tac(@list.List([@real.thm("REAL_INV_POW")]))), @calc_rat.real_arith_tac), t3555])
  let t3553 = @tactics.subgoal_then(@term_syntax.parse_term("Cx(pow(inv((x : Real)), 2) * ((Q : (Real) -> Real)(inv(x)) - (Q1 : (Real) -> Real)(inv(x))) * exp(-inv(x))) == Cx(inv(pow(x, 2)) * ((Q(inv(x)) - Q1(inv(x))) * exp(-inv(x))))"), (x3550 : @kernel.Thm) => @tactics.subst1_tac(x3550))
  let t3557 = @tactics.thenl(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t3553), t3556)
  let t3549 = @simp.asm_rewrite_tac(@list.List([]))
  let t3548 = @tactics.exists_tac(@term_syntax.parse_term("(Q : (Real) -> Real)"))
  let t3547 = @simp.rewrite_tac(@list.List([thm_store.get("bumpP")]))
  let t3546 = @tactics.match_mp_tac(thm_store.get("JUNCTION_DIFF"))
  let t3558 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_LT_REFL")])), t3546), t3547), t3548), t3549), t3557])
  let t3559 = @tactics.thenl(@tactics.first_x_assum(@tactics.disj_cases_tac), t3558)
  let t3545 = @simp.asm_rewrite_tac(@list.List([]))
  let t3544 = @tactics.match_mp_tac(thm_store.get("BUMP_DERIV_NEG"))
  let t3560 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("!(real_of_num(0) < (x : Real))"), fn(x3542 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x3542
    @simp.rewrite_tac(@list.List([th]))
  }), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t3544), t3545), t3559])
  let t3541 = @tactics.disj_cases_tac(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) < real_of_num(0) || x == real_of_num(0) || real_of_num(0) < x")))
  let t3561 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3541), t3560)
  thm_store.set("BUMP_DERIV_ALL", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ Q : (Real) -> Real, ∀ Q1 : (Real) -> Real, ∀ x : Real, (∀ x : Real, real_of_num(0) < x → f(x) == Cx(Q(inv(x)) * exp(-inv(x)))) && (∀ x : Real, x <= real_of_num(0) → f(x) == Cx(real_of_num(0))) && (∀ y : Real, has_real_derivative(Q, Q1(y), atreal(y))) && real_polynomial_function((z : Cart[Real, Unit]) => Q(drop(z))) → has_vector_derivative((z : Cart[Real, Unit]) => f(drop(z)), if real_of_num(0) < x { Cx(pow(inv(x), 2) * (Q(inv(x)) - Q1(inv(x))) * exp(-inv(x))) } else { Cx(real_of_num(0)) }, at(lift(x)))"), t3561))
}

///|
/// BUMP_STEP
fn step_209() -> Unit raise {
  let t3611 = @simp.asm_rewrite_tac(@list.List([]))
  let t3610 = @tactics.match_mp_tac(thm_store.get("BUMP_DERIV_ALL"))
  let t3612 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([]))), t3610), t3611)
  let t3606 = @simp.asm_rewrite_tac(@list.List([]))
  let t3605 = @simp.rewrite_tac(@list.List([]))
  let t3607 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t3605), @class.cond_cases_tac), t3606), @calc_rat.asm_real_arith_tac)
  let t3604 = @simp.asm_rewrite_tac(@list.List([]))
  let t3603 = @simp.rewrite_tac(@list.List([]))
  let t3608 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t3603), @class.cond_cases_tac), t3604), @calc_rat.asm_real_arith_tac)
  let t3600 = @simp.asm_rewrite_tac(@list.List([]))
  let t3601 = @tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_POLYNOMIAL_FUNCTION_SUB")), t3600)
  let t3599 = @simp.rewrite_tac(@list.List([thm_store.get("RPF_DROP")]))
  let t3602 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_POLYNOMIAL_FUNCTION_POW")), t3599), t3601])
  let t3598 = @tactics.match_mp_tac(@realanalysis.thm("REAL_POLYNOMIAL_FUNCTION_MUL"))
  let t3609 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([])), t3598), @tactics.conj_tac), t3602), t3608, t3607])
  let t3597 = @tactics.repeat_tac(@tactics.conj_tac)
  let t3613 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(u : Real) => pow(u, 2) * ((Q : (Real) -> Real)(u) - (Q1 : (Real) -> Real)(u))")), t3597), t3609), t3612])
  let t3596 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real) => if real_of_num(0) < x { Cx(pow(inv(x), 2) * ((Q : (Real) -> Real)(inv(x)) - (Q1 : (Real) -> Real)(inv(x))) * exp(-inv(x))) } else { Cx(real_of_num(0)) }"))
  let t3594 = @simp.asm_rewrite_tac(@list.List([]))
  let t3593 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_DROP"), @class.thm("ETA_AX")]))
  let t3595 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("Q1"), t3593), t3594), @tactics.all_tac])
  let t3592 = @tactics.subgoal_then(@term_syntax.parse_term("real_polynomial_function((z : Cart[Real, Unit]) => (Q1 : (Real) -> Real)(drop(z)))"), (x3589 : @kernel.Thm) => @tactics.assume_tac(x3589))
  let t3587 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @vectors.thm("LIFT_DROP"), @class.thm("ETA_AX")]))
  let t3580 = @term_syntax.parse_term("(y : Real)")
  let t3586 = @tactics.first_x_assum(fn(x3585 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x3582 : @kernel.Thm) -> @tactics.Tactic raise {
      (@tactics.mp_tac)(((x3581 : @kernel.Thm) => @bool.spec(t3580, x3581))(x3582))
    })(((x3584 : @kernel.Thm) => @lib.check(fn(x3583 : @kernel.Thm) -> Bool {
      let th = x3583
      @basics.is_forall(@kernel.concl(th))
    }, x3584))(x3585))
  })
  let t3576 = @simp.rewrite_tac(@list.List([]))
  let t3575 = @simp.expand_tac("Q1")
  let t3588 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(y : Real)")), t3575), t3576), t3586), t3587), @tactics.all_tac])
  let t3574 = @tactics.subgoal_then(@term_syntax.parse_term("∀ y : Real, has_real_derivative((Q : (Real) -> Real), (Q1 : (Real) -> Real)(y), atreal(y))"), (x3571 : @kernel.Thm) => @tactics.assume_tac(x3571))
  let t3570 = @simp.abbrev_tac(@term_syntax.parse_term("(Q1 : (Real) -> Real) == ((u : Real) => (Q1c : (Cart[Real, Unit]) -> Real)(lift(u)))"))
  let t3569 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(Q1c : (Cart[Real, Unit]) -> Real)"))(@tactics.strip_assume_tac))
  let t3566 = @drule.match_mp(@realanalysis.thm("REAL_POLY_DERIVATIVE"))
  let t3568 = @tactics.first_assum(fn(x3567 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t3566(x3567))
  })
  let t3562 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3614 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("bumpP")])), t3562), t3568), t3569), t3570), t3574), t3588), t3592), t3595), t3596), @tactics.conj_tac), t3613)
  thm_store.set("BUMP_STEP", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], bumpP(f) → (∃ g : (Real) -> Cart[Real, 2], bumpP(g) && (∀ x : Real, has_vector_derivative((z : Cart[Real, Unit]) => f(drop(z)), g(x), at(lift(x)))))"), t3614))
}

///|
/// BUMPP_CPHI
fn step_210() -> Unit raise {
  let t3619 = @simp.asm_rewrite_tac(@list.List([]))
  let t3620 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), @class.cond_cases_tac), t3619), @calc_rat.asm_real_arith_tac)
  let t3618 = @simp.asm_rewrite_tac(@list.List([]))
  let t3621 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), @class.cond_cases_tac), t3618), @calc_rat.asm_real_arith_tac)
  let t3622 = @list.List([@simp.simp_tac(@list.List([@realanalysis.thm("real_polynomial_function_RULES")])), t3621, t3620])
  let t3617 = @tactics.repeat_tac(@tactics.conj_tac)
  let t3616 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_MUL_LID")]))
  let t3615 = @tactics.exists_tac(@term_syntax.parse_term("(u : Real) => real_of_num(1)"))
  let t3623 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("bumpP"), thm_store.get("cphi")])), t3615), t3616), t3617), t3622)
  thm_store.set("BUMPP_CPHI", @tactics.prove(@term_syntax.parse_term("bumpP(cphi)"), t3623))
}

///|
/// BUMP_CHAIN
fn step_211() -> Unit raise {
  let t3632 = @simp.rewrite_tac(@list.List([]))
  let t3631 = @tactics.disch_then(fn(x3628 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x3628
    let t3630 = @tactics.accept_tac(th)
    @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("BUMP_STEP")), t3630)
  })
  let t3627 = @simp.rewrite_tac(@list.List([]))
  let t3633 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3627), t3631), t3632])
  let t3626 = @simp.rewrite_tac(@list.List([thm_store.get("BUMPP_CPHI")]))
  let t3624 = @term_syntax.parse_term("cphi")
  let t3625 = @term_syntax.parse_term("(n : Num) => (f : (Real) -> Cart[Real, 2]) => (g : (Real) -> Cart[Real, 2]) => ∀ x : Real, has_vector_derivative((z : Cart[Real, Unit]) => f(drop(z)), g(x), at(lift(x)))")
  let t3634 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(n : Num) => (f : (Real) -> Cart[Real, 2]) => bumpP(f)"), t3625, t3624]), @arith.thm("DEPENDENT_CHOICE_FIXED"))), t3626), @tactics.ants_tac), t3633)
  thm_store.set("BUMP_CHAIN", @tactics.prove(@term_syntax.parse_term("∃ d : (Num, Real) -> Cart[Real, 2], d(0) == cphi && (∀ n : Num, bumpP(d(n))) && (∀ n : Num, ∀ x : Real, has_vector_derivative((z : Cart[Real, Unit]) => d(n, drop(z)), d(SUC(n), x), at(lift(x))))"), t3634))
}

///|
/// CMUL_DERIV
fn step_212() -> Unit raise {
  let t3642 = @simp.asm_rewrite_tac(@list.List([]))
  let t3641 = @simp.rewrite_tac(@list.List([@complexes.thm("BILINEAR_COMPLEX_MUL"), @vectors.thm("LIFT_DROP")]))
  let t3635 = @term_syntax.parse_term("lift((x : Real))")
  let t3636 = @term_syntax.parse_term("(b' : Cart[Real, 2])")
  let t3637 = @term_syntax.parse_term("(a' : Cart[Real, 2])")
  let t3638 = @term_syntax.parse_term("(z : Cart[Real, Unit]) => (b : (Real) -> Cart[Real, 2])(drop(z))")
  let t3639 = @term_syntax.parse_term("(z : Cart[Real, Unit]) => (a : (Real) -> Cart[Real, 2])(drop(z))")
  let t3640 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("complex_mul"), t3639, t3638, t3637, t3636, t3635]), @derivatives.thm("HAS_VECTOR_DERIVATIVE_BILINEAR_AT")))
  let t3643 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3640), t3641), t3642)
  thm_store.set("CMUL_DERIV", @tactics.prove(@term_syntax.parse_term("∀ a : (Real) -> Cart[Real, 2], ∀ b : (Real) -> Cart[Real, 2], ∀ a' : Cart[Real, 2], ∀ b' : Cart[Real, 2], ∀ x : Real, has_vector_derivative((z : Cart[Real, Unit]) => a(drop(z)), a', at(lift(x))) && has_vector_derivative((z : Cart[Real, Unit]) => b(drop(z)), b', at(lift(x))) → has_vector_derivative((z : Cart[Real, Unit]) => a(drop(z)) * b(drop(z)), a(x) * b' + a' * b(x), at(lift(x)))"), t3643))
}

///|
/// HAS_VDERIV_VSUM
fn step_213() -> Unit raise {
  let t3654 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_INSERT")]))
  let t3653 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t3655 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), @tactics.gen_tac), @tactics.disch_tac), t3653), t3654)
  let t3652 = @simp.rewrite_tac(@list.List([@sets.thm("IN_INSERT")]))
  let t3651 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t3656 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("ETA_AX")])), t3651), t3652), t3655])
  let t3650 = @tactics.match_mp_tac(@derivatives.thm("HAS_VECTOR_DERIVATIVE_ADD"))
  let t3647 = @term_syntax.parse_term("(x : Cart[Real, Unit])")
  let t3648 = @term_syntax.parse_term("(f' : (Num) -> Cart[Real, 2])")
  let t3649 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(f : (Num, Cart[Real, Unit]) -> Cart[Real, 2])"), t3648, t3647]))
  let t3646 = @term_syntax.parse_term("(t : (Num) -> Bool)")
  let t3657 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(a : Num)"), t3646])), @tactics.strip_tac), t3649), @tactics.disch_tac), t3650), @tactics.conj_tac), t3656)
  let t3645 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("COMPLEX_VEC_0")), @derivatives.thm("HAS_VECTOR_DERIVATIVE_CONST")]))
  let t3658 = @list.List([@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3645), t3657])
  let t3644 = @simp.simp_tac(@list.List([@vectors.thm("VSUM_CLAUSES")]))
  let t3659 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG")), t3644), @tactics.conj_tac), t3658)
  thm_store.set("HAS_VDERIV_VSUM", @tactics.prove(@term_syntax.parse_term("∀ s : (Num) -> Bool, FINITE(s) → (∀ f : (Num, Cart[Real, Unit]) -> Cart[Real, 2], ∀ f' : (Num) -> Cart[Real, 2], ∀ x : Cart[Real, Unit], (∀ i : Num, IN(i, s) → has_vector_derivative(f(i), f'(i), at(x))) → has_vector_derivative((z : Cart[Real, Unit]) => vsum(s, (i : Num) => f(i, z)), vsum(s, f'), at(x)))"), t3659))
}

///|
/// VSUM_SHIFT_SUC
fn step_214() -> Unit raise {
  let t3662 = @simp.rewrite_tac(@list.List([@calc_num.thm("ARITH")]))
  let t3660 = @int.arith_rule(@term_syntax.parse_term("1 <= SUC(SUC((n : Num)))"))
  let t3661 = @simp.asm_simp_tac(@list.List([@vectors.thm("VSUM_CLAUSES_NUMSEG"), @arith.thm("LE_0"), @int.arith_rule(@term_syntax.parse_term("1 <= SUC((n : Num))")), t3660]))
  let t3663 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @nums.induct_tac), t3661), t3662), @vectors.vector_arith_tac)
  thm_store.set("VSUM_SHIFT_SUC", @tactics.prove(@term_syntax.parse_term("∀ g : (Num) -> Cart[Real, 2], ∀ n : Num, vsum(op_dot_dot(0, n), (k : Num) => g(SUC(k))) == vsum(op_dot_dot(1, SUC(n)), g)"), t3663))
}

///|
/// PEEL_PASCAL
fn step_215() -> Unit raise {
  let t3675 = @equal.gsym(@realax.thm("REAL_OF_NUM_ADD"))
  let t3676 = @simp.rewrite_tac(@list.List([@binomial.thm("binom"), @equal.gsym(@complexes.thm("CX_ADD")), t3675]))
  let t3674 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t3673 = @tactics.match_mp_tac(@vectors.thm("VSUM_EQ_NUMSEG"))
  let t3672 = @tactics.disch_then(fn(x3671 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.subst1_tac)(@equal.sym(x3671))
  })
  let t3666 = @term_syntax.parse_term("(n : Num)")
  let t3667 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(k : Num) => Cx(real_of_num(binom((SUC((n : Num)), k)))) * (C : (Num) -> Cart[Real, 2])(k)"), t3666]), thm_store.get("VSUM_SHIFT_SUC")))
  let t3665 = @simp.rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES"), @binomial.thm("binom"), @complexes.thm("COMPLEX_MUL_LID")]))
  let t3664 = @simp.asm_simp_tac(@list.List([@vectors.thm("VSUM_CLAUSES_LEFT"), @int.arith_rule(@term_syntax.parse_term("0 <= SUC((n : Num))"))]))
  let t3677 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3664), t3665), @tactics.ap_term_tac), t3667), t3672), t3673), t3674), @tactics.strip_tac), t3676), @tactics.ap_thm_tac), @tactics.ap_term_tac), @tactics.ap_term_tac), @tactics.ap_term_tac), @int.arith_tac)
  thm_store.set("PEEL_PASCAL", @tactics.prove(@term_syntax.parse_term("∀ C : (Num) -> Cart[Real, 2], ∀ n : Num, vsum(op_dot_dot(0, SUC(n)), (k : Num) => Cx(real_of_num(binom((SUC(n), k)))) * C(k)) == C(0) + vsum(op_dot_dot(0, n), (k : Num) => Cx(real_of_num(binom((n, SUC(k)))) + real_of_num(binom((n, k)))) * C(SUC(k)))"), t3677))
}

///|
/// PEEL_N
fn step_216() -> Unit raise {
  let t3704 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("1 <= SUC((n : Num))"))]))
  let t3703 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("COMPLEX_VEC_0")), @complexes.thm("COMPLEX_ADD_RID")]))
  let t3702 = @simp.rewrite_tac(@list.List([@binomial.thm("binom"), @complexes.thm("COMPLEX_MUL_LID"), @complexes.thm("COMPLEX_MUL_LZERO")]))
  let t3701 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@binomial.thm("BINOM_LT")), @int.arith_tac), @tactics.all_tac])
  let t3700 = @tactics.subgoal_then(@term_syntax.parse_term("binom(((n : Num), SUC(n))) == 0"), (x3697 : @kernel.Thm) => @tactics.subst1_tac(x3697))
  let t3696 = @simp.rewrite_tac(@list.List([@vectors.thm("VSUM_CLAUSES_NUMSEG"), @arith.thm("LE_0"), @arith.thm("ADD_CLAUSES")]))
  let t3694 = @int.arith_rule(@term_syntax.parse_term("0 <= (n : Num)"))
  let t3695 = @simp.gen_rewrite_tac(fn(x3691 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s3692 = @equal.land_conv(x3691)
    fn(x3693 : @kernel.Term) -> @kernel.Thm raise {
      s3692(x3693)
    }
  }, @list.List([@drule.match_mp(@vectors.thm("VSUM_CLAUSES_LEFT"))(t3694)]))
  let t3690 = @tactics.disch_then(fn(x3681 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x3681
    @simp.gen_rewrite_tac(fn(x3689 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x3683 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s3684 = @equal.rand_conv(x3683)
        fn(x3685 : @kernel.Term) -> @kernel.Thm raise {
          s3684(x3685)
        }
      })((fn(x3686 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s3687 = @equal.rand_conv(x3686)
        fn(x3688 : @kernel.Term) -> @kernel.Thm raise {
          s3687(x3688)
        }
      })(x3689))
    }, @list.List([th]))
  })
  let t3678 = @term_syntax.parse_term("(n : Num)")
  let t3679 = @bool.ispecl(@list.List([@term_syntax.parse_term("(k : Num) => Cx(real_of_num(binom(((n : Num), k)))) * (B : (Num) -> Cart[Real, 2])(k)"), t3678]), thm_store.get("VSUM_SHIFT_SUC"))
  let t3680 = @tactics.mp_tac(@simp.rewrite_rule(@list.List([]))(t3679))
  let t3705 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3680), t3690), t3695), t3696), t3700), t3701), t3702), t3703), t3704)
  thm_store.set("PEEL_N", @tactics.prove(@term_syntax.parse_term("∀ B : (Num) -> Cart[Real, 2], ∀ n : Num, vsum(op_dot_dot(0, n), (k : Num) => Cx(real_of_num(binom((n, k)))) * B(k)) == B(0) + vsum(op_dot_dot(0, n), (k : Num) => Cx(real_of_num(binom((n, SUC(k))))) * B(SUC(k)))"), t3705))
}

///|
/// PASCAL_VSUM
fn step_217() -> Unit raise {
  let t3725 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_ADD_AC")]))
  let t3724 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_ADD")), @complexes.thm("CX_ADD"), @complexes.thm("COMPLEX_ADD_RDISTRIB")]))
  let t3723 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3722 = @tactics.match_mp_tac(@vectors.thm("VSUM_EQ_NUMSEG"))
  let t3726 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("VSUM_ADD_NUMSEG"))])), t3722), t3723), t3724), t3725])
  let t3721 = @tactics.subgoal_then(@term_syntax.parse_term("vsum(op_dot_dot(0, (n : Num)), (k : Num) => Cx(real_of_num(binom((n, SUC(k)))) + real_of_num(binom((n, k)))) * (B : (Num) -> Cart[Real, 2])(SUC(k))) == vsum(op_dot_dot(0, n), (k : Num) => Cx(real_of_num(binom((n, SUC(k))))) * B(SUC(k))) + vsum(op_dot_dot(0, n), (k : Num) => Cx(real_of_num(binom((n, k)))) * B(SUC(k)))"), (x3718 : @kernel.Thm) => @tactics.subst1_tac(x3718))
  let t3717 = @simp.gen_rewrite_tac(fn(x3716 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x3710 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s3711 = @equal.land_conv(x3710)
      fn(x3712 : @kernel.Term) -> @kernel.Thm raise {
        s3711(x3712)
      }
    })((fn(x3713 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s3714 = @equal.land_conv(x3713)
      fn(x3715 : @kernel.Term) -> @kernel.Thm raise {
        s3714(x3715)
      }
    })(x3716))
  }, @list.List([thm_store.get("PEEL_N")]))
  let t3709 = @simp.gen_rewrite_tac(fn(x3706 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s3707 = @equal.rand_conv(x3706)
    fn(x3708 : @kernel.Term) -> @kernel.Thm raise {
      s3707(x3708)
    }
  }, @list.List([thm_store.get("PEEL_PASCAL")]))
  let t3727 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3709), t3717), t3721), t3726)
  thm_store.set("PASCAL_VSUM", @tactics.prove(@term_syntax.parse_term("∀ B : (Num) -> Cart[Real, 2], ∀ n : Num, vsum(op_dot_dot(0, n), (k : Num) => Cx(real_of_num(binom((n, k)))) * B(k)) + vsum(op_dot_dot(0, n), (k : Num) => Cx(real_of_num(binom((n, k)))) * B(SUC(k))) == vsum(op_dot_dot(0, SUC(n)), (k : Num) => Cx(real_of_num(binom((SUC(n), k)))) * B(k))"), t3727))
}

///|
/// CONST_CHAIN_DERIV
fn step_218() -> Unit raise {
  let t3734 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_VEC_0"), @complexes.thm("COMPLEX_MUL_LZERO"), @complexes.thm("COMPLEX_ADD_RID")]))
  let t3733 = @simp.asm_rewrite_tac(@list.List([@derivatives.thm("HAS_VECTOR_DERIVATIVE_CONST"), @equal.gsym(@complexes.thm("COMPLEX_VEC_0"))]))
  let t3728 = @term_syntax.parse_term("(x : Real)")
  let t3729 = @term_syntax.parse_term("(a' : Cart[Real, 2])")
  let t3730 = @term_syntax.parse_term("Cx(real_of_num(0))")
  let t3731 = @term_syntax.parse_term("(a : (Real) -> Cart[Real, 2])")
  let t3732 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(u : Real) => (c : Cart[Real, 2])"), t3731, t3730, t3729, t3728]), thm_store.get("CMUL_DERIV")))
  let t3735 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3732), t3733), t3734)
  thm_store.set("CONST_CHAIN_DERIV", @tactics.prove(@term_syntax.parse_term("∀ c : Cart[Real, 2], ∀ a : (Real) -> Cart[Real, 2], ∀ a' : Cart[Real, 2], ∀ x : Real, has_vector_derivative((z : Cart[Real, Unit]) => a(drop(z)), a', at(lift(x))) → has_vector_derivative((z : Cart[Real, Unit]) => c * a(drop(z)), c * a', at(lift(x)))"), t3735))
}

///|
/// SUM1EQ
fn step_219() -> Unit raise {
  let t3739 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(i : Num) <= (n : Num) → SUC(n - i) == SUC(n) - i"))]))
  let t3738 = @simp.rewrite_tac(@list.List([]))
  let t3737 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t3736 = @tactics.match_mp_tac(@vectors.thm("VSUM_EQ_NUMSEG"))
  let t3740 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3736), t3737), @tactics.strip_tac), t3738), t3739)
  thm_store.set("SUM1EQ", @tactics.prove(@term_syntax.parse_term("∀ A : (Num, Num) -> Cart[Real, 2], ∀ n : Num, vsum(op_dot_dot(0, n), (k : Num) => Cx(real_of_num(binom((n, k)))) * A(k, SUC(n - k))) == vsum(op_dot_dot(0, n), (k : Num) => Cx(real_of_num(binom((n, k)))) * A(k, SUC(n) - k))"), t3740))
}

///|
/// LEIB_TERM
fn step_220() -> Unit raise {
  let t3749 = @tactics.conv_tac(@complexes.complex_ring)
  let t3748 = @tactics.match_mp_tac(thm_store.get("VDERIV_EQ"))
  let t3747 = @simp.asm_rewrite_tac(@list.List([]))
  let t3742 = @term_syntax.parse_term("(x : Real)")
  let t3743 = @term_syntax.parse_term("(e : (Num, Real) -> Cart[Real, 2])(SUC((n : Num) - (k : Num)), (x : Real))")
  let t3744 = @term_syntax.parse_term("(d : (Num, Real) -> Cart[Real, 2])(SUC((k : Num)), (x : Real))")
  let t3745 = @term_syntax.parse_term("(e : (Num, Real) -> Cart[Real, 2])((n : Num) - (k : Num))")
  let t3746 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(d : (Num, Real) -> Cart[Real, 2])((k : Num))"), t3745, t3744, t3743, t3742]), thm_store.get("CMUL_DERIV")))
  let t3741 = @tactics.match_mp_tac(thm_store.get("CONST_CHAIN_DERIV"))
  let t3750 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3741), t3746), t3747), t3748), t3749)
  thm_store.set("LEIB_TERM", @tactics.prove(@term_syntax.parse_term("∀ d : (Num, Real) -> Cart[Real, 2], ∀ e : (Num, Real) -> Cart[Real, 2], ∀ n : Num, ∀ k : Num, ∀ x : Real, (∀ m : Num, ∀ y : Real, has_vector_derivative((z : Cart[Real, Unit]) => d(m, drop(z)), d(SUC(m), y), at(lift(y)))) && (∀ m : Num, ∀ y : Real, has_vector_derivative((z : Cart[Real, Unit]) => e(m, drop(z)), e(SUC(m), y), at(lift(y)))) → has_vector_derivative((z : Cart[Real, Unit]) => Cx(real_of_num(binom((n, k)))) * (d(k, drop(z)) * e(n - k, drop(z))), Cx(real_of_num(binom((n, k)))) * (d(k, x) * e(SUC(n - k), x) + d(SUC(k), x) * e(n - k, x)), at(lift(x)))"), t3750))
}

///|
/// LEIB_VALEQ
fn step_221() -> Unit raise {
  let t3775 = @tactics.try_tac(@tactics.ap_term_tac)
  let t3774 = @tactics.try_tac(@tactics.ap_thm_tac)
  let t3773 = @tactics.repeat_tac(@tactics.ap_term_tac)
  let t3772 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("COMPLEX_MUL_ASSOC"))]))
  let t3771 = @tactics.try_tac(@tactics.then_tac(@tactics.ap_thm_tac, @tactics.ap_term_tac))
  let t3770 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_ASSOC")]))
  let t3769 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t3768 = @tactics.match_mp_tac(@vectors.thm("VSUM_EQ_NUMSEG"))
  let t3767 = @tactics.repeat_tac(@tactics.conj_tac)
  let t3766 = @tactics.match_mp_tac(@meson.meson(@list.List([]), @term_syntax.parse_term("(a : Cart[Real, 2]) == (a' : Cart[Real, 2]) && (b : Cart[Real, 2]) == (b' : Cart[Real, 2]) && (c : Cart[Real, 2]) == (c' : Cart[Real, 2]) → a' + b' == c' → a + b == c")))
  let t3765 = @simp.rewrite_tac(@list.List([]))
  let t3761 = @term_syntax.parse_term("(n : Num)")
  let t3764 = @tactics.disch_then(fn(x3763 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x3762 : @kernel.Thm) => @bool.spec(t3761, x3762))(x3763))
  })
  let t3757 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(k : Num) => (d : (Num, Real) -> Cart[Real, 2])(k, (x : Real)) * (e : (Num, Real) -> Cart[Real, 2])(SUC((n : Num)) - k, x)"), thm_store.get("PASCAL_VSUM")))
  let t3756 = @tactics.disch_then(fn(x3754 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x3754
    @simp.once_rewrite_tac(@list.List([@bool.spec(@term_syntax.parse_term("(n : Num)"), th)]))
  })
  let t3752 = @bool.ispec(@term_syntax.parse_term("(k : Num) => (j : Num) => (d : (Num, Real) -> Cart[Real, 2])(k, (x : Real)) * (e : (Num, Real) -> Cart[Real, 2])(j, x)"), thm_store.get("SUM1EQ"))
  let t3753 = @tactics.mp_tac(@simp.rewrite_rule(@list.List([]))(t3752))
  let t3751 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_ADD_LDISTRIB"), @vectors.thm("VSUM_ADD_NUMSEG")]))
  let t3776 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3751), t3753), t3756), t3757), t3764), t3765), t3766), t3767), t3768), t3769), @tactics.strip_tac), t3770), t3771), t3772), t3773), t3774), t3775), @int.asm_arith_tac)
  thm_store.set("LEIB_VALEQ", @tactics.prove(@term_syntax.parse_term("∀ d : (Num, Real) -> Cart[Real, 2], ∀ e : (Num, Real) -> Cart[Real, 2], ∀ n : Num, ∀ x : Real, vsum(op_dot_dot(0, n), (k : Num) => Cx(real_of_num(binom((n, k)))) * (d(k, x) * e(SUC(n - k), x) + d(SUC(k), x) * e(n - k, x))) == vsum(op_dot_dot(0, SUC(n)), (k : Num) => Cx(real_of_num(binom((SUC(n), k)))) * (d(k, x) * e(SUC(n) - k, x)))"), t3776))
}

///|
/// LEIBNIZ_DERIV
fn step_222() -> Unit raise {
  let t3793 = @simp.asm_rewrite_tac(@list.List([]))
  let t3792 = @tactics.match_mp_tac(thm_store.get("LEIB_TERM"))
  let t3791 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3790 = @simp.rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG")]))
  let t3789 = @tactics.disch_then(@tactics.match_mp_tac)
  let t3783 = @term_syntax.parse_term("lift((x : Real))")
  let t3784 = @term_syntax.parse_term("(k : Num) => Cx(real_of_num(binom(((n : Num), k)))) * ((d : (Num, Real) -> Cart[Real, 2])(k, (x : Real)) * (e : (Num, Real) -> Cart[Real, 2])(SUC(n - k), x) + d(SUC(k), x) * e(n - k, x))")
  let t3785 = @list.List([@term_syntax.parse_term("(k : Num) => (z : Cart[Real, Unit]) => Cx(real_of_num(binom(((n : Num), k)))) * ((d : (Num, Real) -> Cart[Real, 2])(k, drop(z)) * (e : (Num, Real) -> Cart[Real, 2])(n - k, drop(z)))"), t3784, t3783])
  let t3788 = @tactics.disch_then(fn(x3787 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x3786 : @kernel.Thm) => @bool.ispecl(t3785, x3786))(x3787))
  })
  let t3779 = @simp.rewrite_tac(@list.List([@iterate.thm("FINITE_NUMSEG")]))
  let t3778 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("op_dot_dot(0, (n : Num))"), thm_store.get("HAS_VDERIV_VSUM")))
  let t3777 = @simp.once_rewrite_tac(@list.List([@equal.gsym(thm_store.get("LEIB_VALEQ"))]))
  let t3794 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3777), t3778), t3779), t3788), @tactics.beta_tac), t3789), t3790), t3791), t3792), t3793)
  thm_store.set("LEIBNIZ_DERIV", @tactics.prove(@term_syntax.parse_term("∀ d : (Num, Real) -> Cart[Real, 2], ∀ e : (Num, Real) -> Cart[Real, 2], ∀ n : Num, ∀ x : Real, (∀ m : Num, ∀ y : Real, has_vector_derivative((z : Cart[Real, Unit]) => d(m, drop(z)), d(SUC(m), y), at(lift(y)))) && (∀ m : Num, ∀ y : Real, has_vector_derivative((z : Cart[Real, Unit]) => e(m, drop(z)), e(SUC(m), y), at(lift(y)))) → has_vector_derivative((z : Cart[Real, Unit]) => vsum(op_dot_dot(0, n), (k : Num) => Cx(real_of_num(binom((n, k)))) * (d(k, drop(z)) * e(n - k, drop(z)))), vsum(op_dot_dot(0, SUC(n)), (k : Num) => Cx(real_of_num(binom((SUC(n), k)))) * (d(k, x) * e(SUC(n) - k, x))), at(lift(x)))"), t3794))
}

///|
/// LEIBNIZ_CHAIN
fn step_223() -> Unit raise {
  let t3798 = @simp.asm_rewrite_tac(@list.List([]))
  let t3797 = @tactics.match_mp_tac(thm_store.get("LEIBNIZ_DERIV"))
  let t3799 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3797), t3798)
  let t3800 = @list.List([@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@vectors.thm("VSUM_CLAUSES_NUMSEG"), @arith.thm("SUB_0"), @binomial.thm("binom"), @complexes.thm("COMPLEX_MUL_LID")]))), t3799])
  let t3796 = @simp.rewrite_tac(@list.List([]))
  let t3795 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => (x : Real) => vsum(op_dot_dot(0, n), (k : Num) => Cx(real_of_num(binom((n, k)))) * ((d : (Num, Real) -> Cart[Real, 2])(k, x) * (e : (Num, Real) -> Cart[Real, 2])(n - k, x)))"))
  let t3801 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3795), t3796), @tactics.conj_tac), t3800)
  thm_store.set("LEIBNIZ_CHAIN", @tactics.prove(@term_syntax.parse_term("∀ d : (Num, Real) -> Cart[Real, 2], ∀ e : (Num, Real) -> Cart[Real, 2], (∀ m : Num, ∀ y : Real, has_vector_derivative((z : Cart[Real, Unit]) => d(m, drop(z)), d(SUC(m), y), at(lift(y)))) && (∀ m : Num, ∀ y : Real, has_vector_derivative((z : Cart[Real, Unit]) => e(m, drop(z)), e(SUC(m), y), at(lift(y)))) → (∃ p : (Num, Real) -> Cart[Real, 2], (∀ x : Real, p(0, x) == d(0, x) * e(0, x)) && (∀ n : Num, ∀ y : Real, has_vector_derivative((z : Cart[Real, Unit]) => p(n, drop(z)), p(SUC(n), y), at(lift(y)))))"), t3801))
}

///|
/// AFFINE_DERIV
fn step_224() -> Unit raise {
  let t3813 = @simp.rewrite_tac(@list.List([@derivatives.thm("HAS_VECTOR_DERIVATIVE_ID")]))
  let t3812 = @tactics.match_mp_tac(@derivatives.thm("HAS_VECTOR_DERIVATIVE_CMUL"))
  let t3811 = @simp.rewrite_tac(@list.List([@derivatives.thm("HAS_VECTOR_DERIVATIVE_CONST")]))
  let t3814 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@derivatives.thm("HAS_VECTOR_DERIVATIVE_ADD")), t3811), t3812), t3813)
  let t3815 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("DROP_EQ")), @vectors.thm("DROP_ADD"), @vectors.thm("DROP_VEC"), @vectors.thm("DROP_CMUL"), @vectors.thm("LIFT_DROP")])), @calc_rat.real_arith_tac), t3814])
  let t3810 = @tactics.subgoal_then(@term_syntax.parse_term("lift((s : Real)) == vec(0) + op_pct(s, vec(1))"), (x3807 : @kernel.Thm) => @tactics.subst1_tac(x3807))
  let t3806 = @list.List([@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @vectors.thm("LIFT_ADD"), @vectors.thm("LIFT_CMUL"), @vectors.thm("LIFT_DROP")])), @tactics.all_tac])
  let t3805 = @tactics.subgoal_then(@term_syntax.parse_term("((z : Cart[Real, Unit]) => lift((c : Real) + (s : Real) * drop(z))) == ((z : Cart[Real, Unit]) => lift(c) + op_pct(s, z))"), (x3802 : @kernel.Thm) => @tactics.subst1_tac(x3802))
  let t3816 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3805), t3806), t3810), t3815)
  thm_store.set("AFFINE_DERIV", @tactics.prove(@term_syntax.parse_term("∀ c : Real, ∀ s : Real, ∀ x : Real, has_vector_derivative((z : Cart[Real, Unit]) => lift(c + s * drop(z)), lift(s), at(lift(x)))"), t3816))
}

///|
/// AFFINE_CHAIN_STEP
fn step_225() -> Unit raise {
  let t3823 = @simp.asm_rewrite_tac(@list.List([thm_store.get("AFFINE_DERIV"), @vectors.thm("LIFT_DROP")]))
  let t3822 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @vectors.thm("LIFT_DROP"), @vectors.thm("DROP_CMUL")]))
  let t3817 = @term_syntax.parse_term("lift((x : Real))")
  let t3818 = @term_syntax.parse_term("(g' : Cart[Real, 2])")
  let t3819 = @term_syntax.parse_term("lift((s : Real))")
  let t3820 = @term_syntax.parse_term("(w : Cart[Real, Unit]) => (g : (Real) -> Cart[Real, 2])(drop(w))")
  let t3821 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(z : Cart[Real, Unit]) => lift((c : Real) + (s : Real) * drop(z))"), t3820, t3819, t3818, t3817]), @derivatives.thm("VECTOR_DIFF_CHAIN_AT")))
  let t3824 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3821), t3822), t3823)
  thm_store.set("AFFINE_CHAIN_STEP", @tactics.prove(@term_syntax.parse_term("∀ g : (Real) -> Cart[Real, 2], ∀ g' : Cart[Real, 2], ∀ c : Real, ∀ s : Real, ∀ x : Real, has_vector_derivative((z : Cart[Real, Unit]) => g(drop(z)), g', at(lift(c + s * x))) → has_vector_derivative((z : Cart[Real, Unit]) => g(c + s * drop(z)), op_pct(s, g'), at(lift(x)))"), t3824))
}

///|
/// AFFINE_CHAIN
fn step_226() -> Unit raise {
  let t3834 = @tactics.conv_tac(@complexes.complex_ring)
  let t3833 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_CMUL"), @complexes.thm("complex_pow")]))
  let t3835 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("VDERIV_EQ")), t3833), t3834)
  let t3832 = @simp.asm_rewrite_tac(@list.List([]))
  let t3836 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("CONST_CHAIN_DERIV")), t3832), t3835])
  let t3831 = @simp.rewrite_tac(@list.List([]))
  let t3826 = @term_syntax.parse_term("(y : Real)")
  let t3827 = @term_syntax.parse_term("(s : Real)")
  let t3828 = @term_syntax.parse_term("(c : Real)")
  let t3829 = @term_syntax.parse_term("pow(Cx((s : Real)), (m : Num)) * (d : (Num, Real) -> Cart[Real, 2])(SUC(m), (c : Real) + s * (y : Real))")
  let t3830 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(w : Real) => pow(Cx((s : Real)), (m : Num)) * (d : (Num, Real) -> Cart[Real, 2])(m, w)"), t3829, t3828, t3827, t3826]), thm_store.get("AFFINE_CHAIN_STEP")))
  let t3825 = @simp.rewrite_tac(@list.List([]))
  let t3837 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3825), t3830), t3831), @tactics.ants_tac), t3836)
  thm_store.set("AFFINE_CHAIN", @tactics.prove(@term_syntax.parse_term("∀ d : (Num, Real) -> Cart[Real, 2], ∀ c : Real, ∀ s : Real, (∀ m : Num, ∀ y : Real, has_vector_derivative((z : Cart[Real, Unit]) => d(m, drop(z)), d(SUC(m), y), at(lift(y)))) → (∀ m : Num, ∀ y : Real, has_vector_derivative((z : Cart[Real, Unit]) => ((n : Num) => (x : Real) => pow(Cx(s), n) * d(n, c + s * x))(m, drop(z)), ((n : Num) => (x : Real) => pow(Cx(s), n) * d(n, c + s * x))(SUC(m), y), at(lift(y))))"), t3837))
}

///|
/// PSI_CHAIN
fn step_227() -> Unit raise {
  let t3858 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_MUL_LID"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) + -real_of_num(1) * (x : Real) == real_of_num(1) - x"))]))
  let t3857 = @simp.asm_rewrite_tac(@list.List([]))
  let t3856 = @simp.rewrite_tac(@list.List([@complexes.thm("complex_pow"), @complexes.thm("COMPLEX_MUL_LID")]))
  let t3855 = @tactics.first_x_assum(fn(x3853 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x3853
    @simp.rewrite_tac(@list.List([th]))
  })
  let t3852 = @simp.asm_rewrite_tac(@list.List([]))
  let t3851 = @tactics.exists_tac(@term_syntax.parse_term("(p : (Num, Real) -> Cart[Real, 2])"))
  let t3850 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(p : (Num, Real) -> Cart[Real, 2])"))(@tactics.strip_assume_tac))
  let t3849 = @simp.asm_rewrite_tac(@list.List([]))
  let t3847 = @term_syntax.parse_term("(n : Num) => (x : Real) => pow(Cx(-real_of_num(1)), n) * (d : (Num, Real) -> Cart[Real, 2])(n, real_of_num(1) + -real_of_num(1) * x)")
  let t3848 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(n : Num) => (x : Real) => pow(Cx(real_of_num(1)), n) * (d : (Num, Real) -> Cart[Real, 2])(n, real_of_num(1) + real_of_num(1) * x)"), t3847]), thm_store.get("LEIBNIZ_CHAIN")))
  let t3846 = @simp.asm_rewrite_tac(@list.List([]))
  let t3843 = @term_syntax.parse_term("-real_of_num(1)")
  let t3844 = @term_syntax.parse_term("real_of_num(1)")
  let t3845 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(d : (Num, Real) -> Cart[Real, 2])"), t3844, t3843]), thm_store.get("AFFINE_CHAIN")))
  let t3842 = @simp.asm_rewrite_tac(@list.List([]))
  let t3839 = @term_syntax.parse_term("real_of_num(1)")
  let t3840 = @term_syntax.parse_term("real_of_num(1)")
  let t3841 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(d : (Num, Real) -> Cart[Real, 2])"), t3840, t3839]), thm_store.get("AFFINE_CHAIN")))
  let t3838 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d : (Num, Real) -> Cart[Real, 2])"))(@tactics.strip_assume_tac))
  let t3859 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(thm_store.get("BUMP_CHAIN")), t3838), t3841), t3842), @tactics.disch_tac), t3845), t3846), @tactics.disch_tac), t3848), t3849), t3850), t3851), t3852), @tactics.gen_tac), t3855), t3856), t3857), t3858)
  thm_store.set("PSI_CHAIN", @tactics.prove(@term_syntax.parse_term("∃ p : (Num, Real) -> Cart[Real, 2], (∀ x : Real, p(0, x) == cphi(real_of_num(1) + x) * cphi(real_of_num(1) - x)) && (∀ n : Num, ∀ y : Real, has_vector_derivative((z : Cart[Real, Unit]) => p(n, drop(z)), p(SUC(n), y), at(lift(y))))"), t3859))
}

///|
/// CHAIN_SUPPORT
fn step_228() -> Unit raise {
  let t3876 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t3875 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_VEC_0")]))
  let t3874 = @tactics.conv_tac(@equal.sym_conv)
  let t3873 = @simp.rewrite_tac(@list.List([@vectors.thm("DIST_REAL"), @equal.gsym(@vectors.thm("drop")), @vectors.thm("LIFT_DROP")]))
  let t3877 = @list.List([@calc_rat.asm_real_arith_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, Unit])")), t3873), @tactics.disch_tac), t3874), t3875), t3876), @calc_rat.asm_real_arith_tac)])
  let t3872 = @simp.asm_rewrite_tac(@list.List([@derivatives.thm("HAS_VECTOR_DERIVATIVE_CONST")]))
  let t3871 = @tactics.exists_tac(@term_syntax.parse_term("abs((x : Real)) - (R : Real)"))
  let t3870 = @tactics.exists_tac(@term_syntax.parse_term("(z : Cart[Real, Unit]) => (vec : (Num) -> Cart[Real, 2])(0)"))
  let t3869 = @tactics.match_mp_tac(@derivatives.thm("HAS_VECTOR_DERIVATIVE_TRANSFORM_AT"))
  let t3868 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@complexes.thm("COMPLEX_VEC_0"))]))
  let t3867 = @tactics.disch_then(@tactics.match_mp_tac)
  let t3866 = @simp.asm_rewrite_tac(@list.List([]))
  let t3862 = @term_syntax.parse_term("Cx(real_of_num(0))")
  let t3863 = @term_syntax.parse_term("(p : (Num, Real) -> Cart[Real, 2])(SUC((n : Num)), (x : Real))")
  let t3864 = @term_syntax.parse_term("lift((x : Real))")
  let t3865 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(z : Cart[Real, Unit]) => (p : (Num, Real) -> Cart[Real, 2])((n : Num), drop(z))"), t3864, t3863, t3862]), @derivatives.thm("VECTOR_DERIVATIVE_UNIQUE_AT")))
  let t3861 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t3860 = @simp.asm_rewrite_tac(@list.List([]))
  let t3878 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), @nums.induct_tac), t3860), t3861), @tactics.disch_tac), t3865), t3866), t3867), t3868), t3869), t3870), t3871), t3872), @tactics.conj_tac), t3877)
  thm_store.set("CHAIN_SUPPORT", @tactics.prove(@term_syntax.parse_term("∀ p : (Num, Real) -> Cart[Real, 2], ∀ R : Real, real_of_num(0) <= R && (∀ x : Real, R < abs(x) → p(0, x) == Cx(real_of_num(0))) && (∀ n : Num, ∀ y : Real, has_vector_derivative((z : Cart[Real, Unit]) => p(n, drop(z)), p(SUC(n), y), at(lift(y)))) → (∀ n : Num, ∀ x : Real, R < abs(x) → p(n, x) == Cx(real_of_num(0)))"), t3878))
}

///|
/// SCHWARTZ_PSI
fn step_229() -> Unit raise {
  let t3899 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_LZERO"), @complexes.thm("COMPLEX_MUL_RZERO")]))
  let t3898 = @tactics.repeat_tac(@class.cond_cases_tac)
  let t3897 = @simp.rewrite_tac(@list.List([thm_store.get("cphi")]))
  let t3896 = @simp.asm_rewrite_tac(@list.List([]))
  let t3895 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t3894 = @tactics.disch_then(@tactics.match_mp_tac)
  let t3893 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_POS")]))
  let t3891 = @term_syntax.parse_term("real_of_num(1)")
  let t3892 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num, Real) -> Cart[Real, 2])"), t3891]), thm_store.get("CHAIN_SUPPORT")))
  let t3890 = @simp.rewrite_tac(@list.List([@realax.thm("real_gt")]))
  let t3889 = @simp.asm_rewrite_tac(@list.List([]))
  let t3888 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POS")]))
  let t3887 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t3886 = @tactics.match_mp_tac(thm_store.get("COMPACT_SUPPORT_SMOOTH_IMP_SCHWARTZ"))
  let t3884 = @simp.asm_rewrite_tac(@list.List([]))
  let t3885 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), t3884), @tactics.all_tac])
  let t3883 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Real) => cphi(real_of_num(1) + x) * cphi(real_of_num(1) - x)) == (p : (Num, Real) -> Cart[Real, 2])(0)"), (x3880 : @kernel.Thm) => @tactics.subst1_tac(x3880))
  let t3879 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(p : (Num, Real) -> Cart[Real, 2])"))(@tactics.strip_assume_tac))
  let t3900 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(thm_store.get("PSI_CHAIN")), t3879), t3883), t3885), t3886), t3887), t3888), t3889), t3890), t3892), t3893), t3894), t3895), @tactics.disch_tac), t3896), t3897), t3898), t3899), @calc_rat.asm_real_arith_tac)
  thm_store.set("SCHWARTZ_PSI", @tactics.prove(@term_syntax.parse_term("schwartz((x : Real) => cphi(real_of_num(1) + x) * cphi(real_of_num(1) - x))"), t3900))
}

///|
/// DQ_PTWISE
fn step_230() -> Unit raise {
  let t3910 = @simp.asm_rewrite_tac(@list.List([@trivia.thm("o_DEF"), @vectors.thm("DROP_SUB"), @vectors.thm("LIFT_DROP")]))
  let t3907 = @simp.rewrite_rule(@list.List([@topology.thm("LIM_AT_SEQUENTIALLY"), @derivatives.thm("HAS_VECTOR_DERIVATIVE_AT_1D")]))
  let t3904 = @term_syntax.parse_term("(yy : (Num) -> Cart[Real, Unit])")
  let t3909 = @tactics.first_assum(fn(x3908 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x3906 : @kernel.Thm) -> @tactics.Tactic raise {
      (@tactics.mp_tac)(((x3905 : @kernel.Thm) => @bool.spec(t3904, x3905))(x3906))
    })(t3907(x3908))
  })
  let t3911 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3909), t3910)
  thm_store.set("DQ_PTWISE", @tactics.prove(@term_syntax.parse_term("∀ g : (Real) -> Cart[Real, 2], ∀ g' : Cart[Real, 2], ∀ y0 : Real, ∀ yy : (Num) -> Cart[Real, Unit], has_vector_derivative((z : Cart[Real, Unit]) => g(drop(z)), g', at(lift(y0))) && (∀ n : Num, !(yy(n) == lift(y0))) && op_minus_minus_gt(yy, lift(y0), sequentially) → op_minus_minus_gt((n : Num) => op_pct(inv(drop(yy(n)) - y0), g(drop(yy(n))) - g(y0)), g', sequentially)"), t3911))
}

///|
/// INCR_BOUND
fn step_231() -> Unit raise {
  let t3935 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_DROP"), @equal.gsym(@vectors.thm("LIFT_SUB")), @vectors.thm("NORM_LIFT")]))
  let t3931 = @term_syntax.parse_term("lift((b : Real))")
  let t3932 = @list.List([@term_syntax.parse_term("lift((a : Real))"), t3931])
  let t3936 = @tactics.then_tac(@tactics.disch_then(fn(x3934 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x3933 : @kernel.Thm) => @bool.ispecl(t3932, x3933))(x3934))
  }), t3935)
  let t3927 = @tactics.then_tac(@tactics.gen_tac, @simp.asm_rewrite_tac(@list.List([])))
  let t3926 = @simp.asm_rewrite_tac(@list.List([]))
  let t3925 = @simp.gen_rewrite_tac(fn(x3924 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x3918 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s3919 = @equal.rand_conv(x3918)
      fn(x3920 : @kernel.Term) -> @kernel.Thm raise {
        s3919(x3920)
      }
    })((fn(x3921 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s3922 = @equal.rand_conv(x3921)
      fn(x3923 : @kernel.Term) -> @kernel.Thm raise {
        s3922(x3923)
      }
    })(x3924))
  }, @list.List([@equal.gsym(@vectors.thm("LIFT_DROP"))]))
  let t3917 = @tactics.match_mp_tac(@derivatives.thm("HAS_VECTOR_DERIVATIVE_AT_WITHIN"))
  let t3937 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(w : Cart[Real, Unit])")), t3917), t3925), t3926), t3927])), t3936])
  let t3916 = @simp.rewrite_tac(@list.List([@convex.thm("CONVEX_UNIV"), @sets.thm("IN_UNIV")]))
  let t3912 = @term_syntax.parse_term("(B : Real)")
  let t3913 = @term_syntax.parse_term("(UNIV : (Cart[Real, Unit]) -> Bool)")
  let t3914 = @term_syntax.parse_term("(z : Cart[Real, Unit]) => (g' : (Real) -> Cart[Real, 2])(drop(z))")
  let t3915 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(z : Cart[Real, Unit]) => (g : (Real) -> Cart[Real, 2])(drop(z))"), t3914, t3913, t3912]), @derivatives.thm("VECTOR_DIFFERENTIABLE_BOUND")))
  let t3938 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3915), t3916), @tactics.ants_tac), t3937)
  thm_store.set("INCR_BOUND", @tactics.prove(@term_syntax.parse_term("∀ g : (Real) -> Cart[Real, 2], ∀ g' : (Real) -> Cart[Real, 2], ∀ B : Real, ∀ a : Real, ∀ b : Real, (∀ y : Real, has_vector_derivative((z : Cart[Real, Unit]) => g(drop(z)), g'(y), at(lift(y)))) && (∀ y : Real, norm(g'(y)) <= B) → norm(g(a) - g(b)) <= B * abs(a - b)"), t3938))
}

///|
/// DQ_DOMINATED
fn step_232() -> Unit raise {
  let t3955 = @simp.asm_simp_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("!((d : Real) == real_of_num(0)) → inv(abs(d)) * ((dmx : Real) * abs(d)) == dmx"))]))
  let t3956 = @tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_EQ_IMP_LE")), t3955)
  let t3954 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_LE_INV_EQ"), @real.thm("REAL_ABS_POS")]))
  let t3957 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_LMUL")), t3954), t3956])
  let t3953 = @tactics.exists_tac(@term_syntax.parse_term("inv(abs(drop((yy : (Num) -> Cart[Real, Unit])((n : Num))) - (y0 : Real))) * ((dm : (Real) -> Real)((x : Real)) * abs(drop(yy(n)) - y0))"))
  let t3952 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t3951 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_MUL"), @real.thm("REAL_ABS_INV")]))
  let t3950 = @list.List([@tactics.then_tac(@tactics.beta_tac, @simp.asm_rewrite_tac(@list.List([]))), @tactics.all_tac])
  let t3945 = @term_syntax.parse_term("(y0 : Real)")
  let t3946 = @term_syntax.parse_term("drop((yy : (Num) -> Cart[Real, Unit])((n : Num)))")
  let t3947 = @term_syntax.parse_term("(dm : (Real) -> Real)((x : Real))")
  let t3948 = @term_syntax.parse_term("(y : Real) => (gg : (Real, Real) -> Cart[Real, 2])(y, (x : Real))")
  let t3949 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(t : Real) => (ff : (Real, Real) -> Cart[Real, 2])(t, (x : Real))"), t3948, t3947, t3946, t3945]), thm_store.get("INCR_BOUND")))
  let t3943 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("DROP_EQ")), @vectors.thm("LIFT_DROP")]))
  let t3944 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.undisch_tac(@term_syntax.parse_term("!((yy : (Num) -> Cart[Real, Unit])((n : Num)) == lift((y0 : Real)))"))), t3943), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t3942 = @tactics.subgoal_then(@term_syntax.parse_term("!(drop((yy : (Num) -> Cart[Real, Unit])((n : Num))) - (y0 : Real) == real_of_num(0))"), (x3939 : @kernel.Thm) => @tactics.assume_tac(x3939))
  let t3958 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3942), t3944), t3949), @tactics.ants_tac), t3950), @tactics.beta_tac), @tactics.disch_tac), t3951), t3952), t3953), @tactics.conj_tac), t3957)
  thm_store.set("DQ_DOMINATED", @tactics.prove(@term_syntax.parse_term("∀ ff : (Real, Real) -> Cart[Real, 2], ∀ gg : (Real, Real) -> Cart[Real, 2], ∀ dm : (Real) -> Real, ∀ y0 : Real, ∀ yy : (Num) -> Cart[Real, Unit], ∀ n : Num, ∀ x : Real, (∀ y : Real, ∀ x : Real, has_vector_derivative((z : Cart[Real, Unit]) => ff(drop(z), x), gg(y, x), at(lift(y)))) && (∀ y : Real, ∀ x : Real, norm(gg(y, x)) <= dm(x)) && !(yy(n) == lift(y0)) → norm(op_pct(inv(drop(yy(n)) - y0), ff(drop(yy(n)), x) - ff(y0, x))) <= dm(x)"), t3958))
}

///|
/// DQ_INTEGRAL
fn step_233() -> Unit raise {
  let t3960 = @simp.asm_simp_tac(@list.List([@integration.thm("ABSOLUTELY_INTEGRABLE_IMP_INTEGRABLE"), @integration.thm("INTEGRAL_CMUL"), @integration.thm("INTEGRABLE_SUB"), @integration.thm("INTEGRAL_SUB")]))
  let t3959 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@equal.gsym(@integration.thm("ABSOLUTELY_INTEGRABLE_IMP_INTEGRABLE"))])))
  let t3961 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3959), t3960)
  thm_store.set("DQ_INTEGRAL", @tactics.prove(@term_syntax.parse_term("∀ ff : (Real, Real) -> Cart[Real, 2], ∀ a : Real, ∀ b : Real, ∀ c : Real, absolutely_integrable_on((x : Cart[Real, Unit]) => ff(a, drop(x)), UNIV) && absolutely_integrable_on((x : Cart[Real, Unit]) => ff(b, drop(x)), UNIV) → op_pct(c, integral(UNIV, (x : Cart[Real, Unit]) => ff(a, drop(x))) - integral(UNIV, (x : Cart[Real, Unit]) => ff(b, drop(x)))) == integral(UNIV, (x : Cart[Real, Unit]) => op_pct(c, ff(a, drop(x)) - ff(b, drop(x))))"), t3961))
}

///|
/// DCT_PART
fn step_234() -> Unit raise {
  let t3983 = @simp.simp_tac(@list.List([]))
  let t3978 = @simp.asm_rewrite_tac(@list.List([]))
  let t3977 = @tactics.disch_then(@tactics.match_mp_tac)
  let t3973 = @term_syntax.parse_term("(yy : (Num) -> Cart[Real, Unit])")
  let t3974 = @term_syntax.parse_term("(y0 : Real)")
  let t3975 = @term_syntax.parse_term("(gg : (Real, Real) -> Cart[Real, 2])((y0 : Real), drop((x : Cart[Real, Unit])))")
  let t3976 = @tactics.mp_tac(@equal.beta_rule(@bool.ispecl(@list.List([@term_syntax.parse_term("(t : Real) => (ff : (Real, Real) -> Cart[Real, 2])(t, drop((x : Cart[Real, Unit])))"), t3975, t3974, t3973]), thm_store.get("DQ_PTWISE"))))
  let t3979 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, Unit])")), @tactics.disch_tac), t3976), t3977), t3978)
  let t3972 = @simp.asm_rewrite_tac(@list.List([]))
  let t3971 = @tactics.exists_tac(@term_syntax.parse_term("(gg : (Real, Real) -> Cart[Real, 2])"))
  let t3970 = @tactics.match_mp_tac(thm_store.get("DQ_DOMINATED"))
  let t3969 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3980 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.thm("LIFT_DROP")])), t3969), t3970), t3971), t3972)
  let t3981 = @simp.asm_simp_tac(@list.List([@integration.thm("ABSOLUTELY_INTEGRABLE_IMP_INTEGRABLE")]))
  let t3968 = @simp.asm_simp_tac(@list.List([@integration.thm("ABSOLUTELY_INTEGRABLE_IMP_INTEGRABLE")]))
  let t3967 = @tactics.match_mp_tac(@integration.thm("INTEGRABLE_SUB"))
  let t3982 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@integration.thm("INTEGRABLE_CMUL"))), t3967), t3968), t3981, t3980, t3979])
  let t3984 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t3982), t3983])
  let t3966 = @simp.rewrite_tac(@list.List([]))
  let t3962 = @term_syntax.parse_term("(UNIV : (Cart[Real, Unit]) -> Bool)")
  let t3963 = @term_syntax.parse_term("(x : Cart[Real, Unit]) => lift((dm : (Real) -> Real)(drop(x)))")
  let t3964 = @term_syntax.parse_term("(x : Cart[Real, Unit]) => (gg : (Real, Real) -> Cart[Real, 2])((y0 : Real), drop(x))")
  let t3965 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(n : Num) => (x : Cart[Real, Unit]) => op_pct(inv(drop((yy : (Num) -> Cart[Real, Unit])(n)) - (y0 : Real)), (ff : (Real, Real) -> Cart[Real, 2])(drop(yy(n)), drop(x)) - ff(y0, drop(x)))"), t3964, t3963, t3962]), @integration.thm("DOMINATED_CONVERGENCE")))
  let t3985 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3965), t3966), @tactics.ants_tac), t3984)
  thm_store.set("DCT_PART", @tactics.prove(@term_syntax.parse_term("∀ ff : (Real, Real) -> Cart[Real, 2], ∀ gg : (Real, Real) -> Cart[Real, 2], ∀ dm : (Real) -> Real, ∀ y0 : Real, ∀ yy : (Num) -> Cart[Real, Unit], (∀ y : Real, ∀ x : Real, has_vector_derivative((z : Cart[Real, Unit]) => ff(drop(z), x), gg(y, x), at(lift(y)))) && (∀ y : Real, absolutely_integrable_on((x : Cart[Real, Unit]) => ff(y, drop(x)), UNIV)) && absolutely_integrable_on((x : Cart[Real, Unit]) => gg(y0, drop(x)), UNIV) && (∀ y : Real, ∀ x : Real, norm(gg(y, x)) <= dm(x)) && absolutely_integrable_on((x : Cart[Real, Unit]) => lift(dm(drop(x))), UNIV) && (∀ n : Num, !(yy(n) == lift(y0))) && op_minus_minus_gt(yy, lift(y0), sequentially) → op_minus_minus_gt((n : Num) => integral(UNIV, (x : Cart[Real, Unit]) => op_pct(inv(drop(yy(n)) - y0), ff(drop(yy(n)), drop(x)) - ff(y0, drop(x)))), integral(UNIV, (x : Cart[Real, Unit]) => gg(y0, drop(x))), sequentially)"), t3985))
}

///|
/// DIFF_UNDER_INTEGRAL
fn step_235() -> Unit raise {
  let t3996 = @simp.asm_rewrite_tac(@list.List([]))
  let t3995 = @tactics.exists_tac(@term_syntax.parse_term("(dm : (Real) -> Real)"))
  let t3997 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("DCT_PART")), t3995), t3996)
  let t3994 = @simp.asm_rewrite_tac(@list.List([]))
  let t3993 = @tactics.match_mp_tac(thm_store.get("DQ_INTEGRAL"))
  let t3998 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@vectors.thm("DROP_SUB"), @vectors.thm("LIFT_DROP")]))), t3993), t3994), t3997])
  let t3992 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, op_pct(inv(drop((yy : (Num) -> Cart[Real, Unit])(n) - lift((y0 : Real)))), integral(UNIV, (x : Cart[Real, Unit]) => (ff : (Real, Real) -> Cart[Real, 2])(drop(yy(n)), drop(x))) - integral(UNIV, (x : Cart[Real, Unit]) => ff(drop(lift(y0)), drop(x)))) == integral(UNIV, (x : Cart[Real, Unit]) => op_pct(inv(drop(yy(n)) - y0), ff(drop(yy(n)), drop(x)) - ff(y0, drop(x))))"), fn(x3990 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x3990
    @simp.rewrite_tac(@list.List([th]))
  })
  let t3989 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t3988 = @tactics.x_gen_tac(@term_syntax.parse_term("(yy : (Num) -> Cart[Real, Unit])"))
  let t3987 = @simp.rewrite_tac(@list.List([@topology.thm("LIM_AT_SEQUENTIALLY")]))
  let t3986 = @simp.once_rewrite_tac(@list.List([@derivatives.thm("HAS_VECTOR_DERIVATIVE_AT_1D")]))
  let t3999 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3986), t3987), t3988), @tactics.strip_tac), t3989), t3992), t3998)
  thm_store.set("DIFF_UNDER_INTEGRAL", @tactics.prove(@term_syntax.parse_term("∀ ff : (Real, Real) -> Cart[Real, 2], ∀ gg : (Real, Real) -> Cart[Real, 2], ∀ dm : (Real) -> Real, ∀ y0 : Real, (∀ y : Real, ∀ x : Real, has_vector_derivative((z : Cart[Real, Unit]) => ff(drop(z), x), gg(y, x), at(lift(y)))) && (∀ y : Real, absolutely_integrable_on((x : Cart[Real, Unit]) => ff(y, drop(x)), UNIV)) && absolutely_integrable_on((x : Cart[Real, Unit]) => gg(y0, drop(x)), UNIV) && (∀ y : Real, ∀ x : Real, norm(gg(y, x)) <= dm(x)) && absolutely_integrable_on((x : Cart[Real, Unit]) => lift(dm(drop(x))), UNIV) → has_vector_derivative((z : Cart[Real, Unit]) => integral(UNIV, (x : Cart[Real, Unit]) => ff(drop(z), drop(x))), integral(UNIV, (x : Cart[Real, Unit]) => gg(y0, drop(x))), at(lift(y0)))"), t3999))
}

///|
/// KERNEL_DERIV_Y
fn step_236() -> Unit raise {
  let t4001 = @tactics.conv_tac(@complexes.complex_ring)
  let t4000 = @tactics.match_mp_tac(@canal.thm("HAS_VECTOR_DERIVATIVE_REAL_COMPLEX"))
  let t4002 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t4000), @canal.complex_diff_tac), t4001)
  thm_store.set("KERNEL_DERIV_Y", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ a : Cart[Real, Unit], has_vector_derivative((z : Cart[Real, Unit]) => cexp(-(ii * (Cx(drop(z)) * Cx(x)))), -(ii * Cx(x)) * cexp(-(ii * (Cx(drop(a)) * Cx(x)))), at(a))"), t4002))
}

///|
/// FFY_DERIV
fn step_237() -> Unit raise {
  let t4013 = @tactics.conv_tac(@complexes.complex_ring)
  let t4014 = @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("VDERIV_EQ")), t4013)
  let t4012 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("COMPLEX_VEC_0")), @derivatives.thm("HAS_VECTOR_DERIVATIVE_CONST")]))
  let t4011 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_DROP")]))
  let t4010 = @term_syntax.parse_term("lift((y : Real))")
  let t4015 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Real)"), t4010]), thm_store.get("KERNEL_DERIV_Y"))), t4011), t4012])), t4014])
  let t4009 = @simp.rewrite_tac(@list.List([@complexes.thm("BILINEAR_COMPLEX_MUL"), @vectors.thm("LIFT_DROP")]))
  let t4003 = @term_syntax.parse_term("lift((y : Real))")
  let t4004 = @term_syntax.parse_term("Cx(real_of_num(0))")
  let t4005 = @term_syntax.parse_term("-(ii * Cx((x : Real))) * cexp(-(ii * (Cx((y : Real)) * Cx(x))))")
  let t4006 = @term_syntax.parse_term("(z : Cart[Real, Unit]) => (f : (Real) -> Cart[Real, 2])((x : Real))")
  let t4007 = @term_syntax.parse_term("(z : Cart[Real, Unit]) => cexp(-(ii * (Cx(drop(z)) * Cx((x : Real)))))")
  let t4008 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("complex_mul"), t4007, t4006, t4005, t4004, t4003]), @derivatives.thm("HAS_VECTOR_DERIVATIVE_BILINEAR_AT")))
  let t4016 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t4008), t4009), @tactics.ants_tac), t4015)
  thm_store.set("FFY_DERIV", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ x : Real, ∀ y : Real, has_vector_derivative((z : Cart[Real, Unit]) => cexp(-(ii * (Cx(drop(z)) * Cx(x)))) * f(x), -(ii * Cx(x)) * (cexp(-(ii * (Cx(y) * Cx(x)))) * f(x)), at(lift(y)))"), t4016))
}

///|
/// GG_DOM
fn step_238() -> Unit raise {
  let t4017 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_MUL"), @vectors.thm("NORM_NEG"), @complexes.thm("COMPLEX_NORM_II"), @complexes.thm("COMPLEX_NORM_CX"), thm_store.get("FOURIER_KERNEL_NORM")]))
  let t4018 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t4017), @calc_rat.real_arith_tac)
  thm_store.set("GG_DOM", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ x : Real, ∀ y : Real, norm(-(ii * Cx(x)) * (cexp(-(ii * (Cx(y) * Cx(x)))) * f(x))) <= norm(Cx(x) * f(x))"), t4018))
}

///|
/// GGY0_ABSINT
fn step_239() -> Unit raise {
  let t4033 = @tactics.conv_tac(@complexes.complex_ring)
  let t4032 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t4031 = @tactics.match_mp_tac(@meson.meson(@list.List([]), @term_syntax.parse_term("(f : (Cart[Real, _]) -> Cart[Real, _]) == (g : (Cart[Real, _]) -> Cart[Real, _]) → absolutely_integrable_on(f, (s : (Cart[Real, _]) -> Bool)) → absolutely_integrable_on(g, s)")))
  let t4028 = @drule.match_mp(@canal.thm("ABSOLUTELY_INTEGRABLE_COMPLEX_LMUL"))
  let t4025 = @term_syntax.parse_term("-ii")
  let t4030 = @tactics.disch_then(fn(x4029 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x4027 : @kernel.Thm) -> @tactics.Tactic raise {
      (@tactics.mp_tac)(((x4026 : @kernel.Thm) => @bool.spec(t4025, x4026))(x4027))
    })(t4028(x4029))
  })
  let t4021 = @simp.asm_rewrite_tac(@list.List([]))
  let t4019 = @term_syntax.parse_term("(y0 : Real)")
  let t4020 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(t : Real) => Cx(t) * (f : (Real) -> Cart[Real, 2])(t)"), t4019]), thm_store.get("FOURIER_MODULATION_ABSINT")))
  let t4034 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4020), t4021), t4030), t4031), t4032), @tactics.gen_tac), t4033)
  thm_store.set("GGY0_ABSINT", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ y0 : Real, absolutely_integrable_on((x : Cart[Real, Unit]) => Cx(drop(x)) * f(drop(x)), UNIV) → absolutely_integrable_on((x : Cart[Real, Unit]) => -(ii * Cx(drop(x))) * (cexp(-(ii * (Cx(y0) * Cx(drop(x))))) * f(drop(x))), UNIV)"), t4034))
}

///|
/// FOURIER_283CH_RAW
fn step_240() -> Unit raise {
  let t4048 = @simp.simp_tac(@list.List([]))
  let t4042 = @simp.asm_rewrite_tac(@list.List([]))
  let t4043 = @tactics.then_tac(@tactics.match_mp_tac(@integration.thm("ABSOLUTELY_INTEGRABLE_NORM")), t4042)
  let t4044 = @simp.rewrite_tac(@list.List([thm_store.get("GG_DOM")]))
  let t4041 = @simp.asm_rewrite_tac(@list.List([]))
  let t4045 = @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("GGY0_ABSINT")), t4041)
  let t4046 = @simp.asm_rewrite_tac(@list.List([]))
  let t4040 = @simp.rewrite_tac(@list.List([thm_store.get("FFY_DERIV")]))
  let t4047 = @list.List([@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t4040), t4046, t4045, t4044, t4043])
  let t4049 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t4047), t4048])
  let t4039 = @simp.rewrite_tac(@list.List([]))
  let t4035 = @term_syntax.parse_term("(y0 : Real)")
  let t4036 = @term_syntax.parse_term("(x : Real) => norm(Cx(x) * (f : (Real) -> Cart[Real, 2])(x))")
  let t4037 = @term_syntax.parse_term("(y : Real) => (x : Real) => -(ii * Cx(x)) * (cexp(-(ii * (Cx(y) * Cx(x)))) * (f : (Real) -> Cart[Real, 2])(x))")
  let t4038 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(y : Real) => (x : Real) => cexp(-(ii * (Cx(y) * Cx(x)))) * (f : (Real) -> Cart[Real, 2])(x)"), t4037, t4036, t4035]), thm_store.get("DIFF_UNDER_INTEGRAL")))
  let t4050 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4038), t4039), @tactics.ants_tac), t4049)
  thm_store.set("FOURIER_283CH_RAW", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ y0 : Real, (∀ y : Real, absolutely_integrable_on((x : Cart[Real, Unit]) => cexp(-(ii * (Cx(y) * Cx(drop(x))))) * f(drop(x)), UNIV)) && absolutely_integrable_on((x : Cart[Real, Unit]) => Cx(drop(x)) * f(drop(x)), UNIV) → has_vector_derivative((z : Cart[Real, Unit]) => integral(UNIV, (x : Cart[Real, Unit]) => cexp(-(ii * (Cx(drop(z)) * Cx(drop(x))))) * f(drop(x))), integral(UNIV, (x : Cart[Real, Unit]) => -(ii * Cx(drop(x))) * (cexp(-(ii * (Cx(y0) * Cx(drop(x))))) * f(drop(x)))), at(lift(y0)))"), t4050))
}

///|
/// CH_RESHAPE
fn step_241() -> Unit raise {
  let t4079 = @tactics.conv_tac(@complexes.complex_ring)
  let t4076 = @tactics.conv_tac(@complexes.complex_ring)
  let t4075 = @simp.rewrite_tac(@list.List([]))
  let t4074 = @tactics.repeat_tac(@tactics.strip_tac)
  let t4073 = @tactics.match_mp_tac(@integration.thm("INTEGRAL_EQ"))
  let t4077 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x4072 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.subst1_tac)(@equal.sym(x4072))
  }), t4073), t4074), t4075), t4076)
  let t4068 = @simp.rewrite_tac(@list.List([@integration.thm("ABSOLUTELY_INTEGRABLE_IMP_INTEGRABLE")]))
  let t4067 = @simp.asm_rewrite_tac(@list.List([]))
  let t4066 = @term_syntax.parse_term("(y0 : Real)")
  let t4078 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(t : Real) => Cx(t) * (f : (Real) -> Cart[Real, 2])(t)"), t4066]), thm_store.get("FOURIER_MODULATION_ABSINT"))), t4067), t4068), t4077])
  let t4060 = @drule.part_match(fn(x4059 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rand(x4059))
  }, @canal.thm("INTEGRAL_COMPLEX_LMUL"))
  let t4080 = @list.List([@tactics.thenl(@tactics.then_tac(fn(x4065 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x4064 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x4062 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x4061 : @kernel.Term) -> @tactics.Tactic raise {
          (@tactics.mp_tac)(t4060(x4061))
        })(@kernel.rand(x4062))
      })((fn(x4063 : @tactics.Goal) -> @kernel.Term {
        x4063.1
      })(x4064))
    })(x4065)(x4065)
  }, @tactics.ants_tac), t4078), t4079])
  let t4055 = @tactics.subgoal_then(@term_syntax.parse_term("integral(UNIV, (x : Cart[Real, Unit]) => -(ii * Cx(drop(x))) * (cexp(-(ii * (Cx((y0 : Real)) * Cx(drop(x))))) * (f : (Real) -> Cart[Real, 2])(drop(x)))) == -ii * integral(UNIV, (x : Cart[Real, Unit]) => cexp(-(ii * (Cx(y0) * Cx(drop(x))))) * (Cx(drop(x)) * f(drop(x))))"), (x4052 : @kernel.Thm) => @tactics.subst1_tac(x4052))
  let t4051 = @simp.rewrite_tac(@list.List([thm_store.get("fourier")]))
  let t4081 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4051), t4055), t4080)
  thm_store.set("CH_RESHAPE", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ y0 : Real, absolutely_integrable_on((x : Cart[Real, Unit]) => Cx(drop(x)) * f(drop(x)), UNIV) → Cx(real_of_num(1)) / Cx(sqrt(real_of_num(2) * pi)) * integral(UNIV, (x : Cart[Real, Unit]) => -(ii * Cx(drop(x))) * (cexp(-(ii * (Cx(y0) * Cx(drop(x))))) * f(drop(x)))) == -ii * fourier((x : Real) => Cx(x) * f(x), y0)"), t4081))
}

///|
/// FOURIER_283CH
fn step_242() -> Unit raise {
  let t4090 = @simp.asm_rewrite_tac(@list.List([]))
  let t4089 = @tactics.match_mp_tac(thm_store.get("FOURIER_283CH_RAW"))
  let t4088 = @tactics.match_mp_tac(thm_store.get("CONST_CHAIN_DERIV"))
  let t4091 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("fourier")])), t4088), t4089), t4090)
  let t4087 = @simp.asm_rewrite_tac(@list.List([]))
  let t4086 = @tactics.match_mp_tac(thm_store.get("CH_RESHAPE"))
  let t4092 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@equal.sym_conv), t4086), t4087), t4091])
  let t4085 = @tactics.subgoal_then(@term_syntax.parse_term("-ii * fourier((x : Real) => Cx(x) * (f : (Real) -> Cart[Real, 2])(x), (y0 : Real)) == Cx(real_of_num(1)) / Cx(sqrt(real_of_num(2) * pi)) * integral(UNIV, (x : Cart[Real, Unit]) => -(ii * Cx(drop(x))) * (cexp(-(ii * (Cx(y0) * Cx(drop(x))))) * f(drop(x))))"), (x4082 : @kernel.Thm) => @tactics.subst1_tac(x4082))
  let t4093 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4085), t4092)
  thm_store.set("FOURIER_283CH", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ y0 : Real, (∀ y : Real, absolutely_integrable_on((x : Cart[Real, Unit]) => cexp(-(ii * (Cx(y) * Cx(drop(x))))) * f(drop(x)), UNIV)) && absolutely_integrable_on((x : Cart[Real, Unit]) => Cx(drop(x)) * f(drop(x)), UNIV) → has_vector_derivative((z : Cart[Real, Unit]) => fourier(f, drop(z)), -ii * fourier((x : Real) => Cx(x) * f(x), y0), at(lift(y0)))"), t4093))
}

///|
/// CNJ_FOURIER
fn step_243() -> Unit raise {
  let t4106 = @simp.rewrite_tac(@list.List([@complexes.thm("CNJ_NEG"), @complexes.thm("CNJ_MUL"), @complexes.thm("CNJ_II"), @complexes.thm("CNJ_CX")]))
  let t4105 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t4104 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @complexes.thm("CNJ_MUL"), @transcendentals.thm("CNJ_CEXP")]))
  let t4103 = @tactics.disch_then(fn(x4102 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.subst1_tac)(@equal.sym(x4102))
  })
  let t4098 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("LINEAR_CNJ")]))
  let t4096 = @term_syntax.parse_term("cnj")
  let t4097 = @term_syntax.parse_term("(UNIV : (Cart[Real, Unit]) -> Bool)")
  let t4107 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Cart[Real, Unit]) => cexp(-(ii * (Cx((y : Real)) * Cx(drop(x))))) * (f : (Real) -> Cart[Real, 2])(drop(x))"), t4097, t4096]), @integration.thm("INTEGRAL_LINEAR"))), t4098), t4103), t4104), @tactics.ap_term_tac), t4105), @tactics.gen_tac), @tactics.ap_thm_tac), @tactics.ap_term_tac), @tactics.ap_term_tac), t4106), @complexes.simple_complex_arith_tac)
  let t4108 = @list.List([@simp.rewrite_tac(@list.List([])), t4107])
  let t4095 = @simp.rewrite_tac(@list.List([@complexes.thm("CNJ_MUL"), @complexes.thm("CNJ_DIV"), @complexes.thm("CNJ_CX")]))
  let t4094 = @simp.rewrite_tac(@list.List([thm_store.get("fourier")]))
  let t4109 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4094), t4095), @tactics.binop_tac), t4108)
  thm_store.set("CNJ_FOURIER", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ y : Real, integrable_on((x : Cart[Real, Unit]) => cexp(-(ii * (Cx(y) * Cx(drop(x))))) * f(drop(x)), UNIV) → cnj(fourier(f, y)) == Cx(real_of_num(1)) / Cx(sqrt(real_of_num(2) * pi)) * integral(UNIV, (x : Cart[Real, Unit]) => cexp(ii * (Cx(y) * Cx(drop(x)))) * cnj(f(drop(x))))"), t4109))
}

///|
/// FOURIER_INV_NEG
fn step_244() -> Unit raise {
  let t4112 = @simp.rewrite_tac(@list.List([@complexes.thm("CX_NEG")]))
  let t4111 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t4110 = @simp.rewrite_tac(@list.List([thm_store.get("fourier")]))
  let t4113 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t4110), @tactics.ap_term_tac), @tactics.ap_term_tac), t4111), @tactics.gen_tac), @tactics.ap_thm_tac), @tactics.ap_term_tac), @tactics.ap_term_tac), t4112), @complexes.simple_complex_arith_tac)
  thm_store.set("FOURIER_INV_NEG", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ y : Real, fourier(f, -y) == Cx(real_of_num(1)) / Cx(sqrt(real_of_num(2) * pi)) * integral(UNIV, (x : Cart[Real, Unit]) => cexp(ii * (Cx(y) * Cx(drop(x)))) * f(drop(x)))"), t4113))
}

///|
/// FOURIER_CNJ_REFLECT
fn step_245() -> Unit raise {
  let t4128 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("FOURIER_INV_NEG"))]))
  let t4127 = @tactics.disch_then((x4124 : @kernel.Thm) => @tactics.subst1_tac(x4124))
  let t4123 = @simp.asm_rewrite_tac(@list.List([]))
  let t4121 = @term_syntax.parse_term("(z : Real)")
  let t4122 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Cart[Real, 2])"), t4121]), thm_store.get("CNJ_FOURIER")))
  let t4120 = @tactics.disch_then((x4117 : @kernel.Thm) => @tactics.subst1_tac(x4117))
  let t4116 = @simp.rewrite_tac(@list.List([]))
  let t4114 = @term_syntax.parse_term("(z : Real)")
  let t4115 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Real) => cnj((f : (Real) -> Cart[Real, 2])(x))"), t4114]), thm_store.get("FOURIER_REFLECT")))
  let t4129 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4115), t4116), t4120), t4122), t4123), t4127), t4128)
  thm_store.set("FOURIER_CNJ_REFLECT", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ z : Real, integrable_on((x : Cart[Real, Unit]) => cexp(-(ii * (Cx(z) * Cx(drop(x))))) * f(drop(x)), UNIV) → fourier((x : Real) => cnj(f(-x)), z) == cnj(fourier(f, z))"), t4129))
}

///|
/// DOUBLE_TRANSFORM
fn step_246() -> Unit raise {
  let t4139 = @simp.asm_rewrite_tac(@list.List([]))
  let t4137 = @term_syntax.parse_term("(z : Real)")
  let t4138 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(h : (Real) -> Cart[Real, 2])"), t4137]), thm_store.get("FOURIER_284C_INVERSION")))
  let t4136 = @tactics.disch_then((x4133 : @kernel.Thm) => @tactics.subst1_tac(x4133))
  let t4132 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INV")), @complexes.thm("complex_div"), @complexes.thm("COMPLEX_MUL_LID")]))
  let t4130 = @term_syntax.parse_term("(z : Real)")
  let t4131 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("fourier((h : (Real) -> Cart[Real, 2]))"), t4130]), thm_store.get("FOURIER_INV_NEG")))
  let t4140 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4131), t4132), t4136), t4138), t4139)
  thm_store.set("DOUBLE_TRANSFORM", @tactics.prove(@term_syntax.parse_term("∀ h : (Real) -> Cart[Real, 2], ∀ z : Real, schwartz(h) → fourier(fourier(h), -z) == h(z)"), t4140))
}

///|
/// CNJ_REFLECT_ABSINT
fn step_247() -> Unit raise {
  let t4153 = @simp.asm_rewrite_tac(@list.List([]))
  let t4154 = @list.List([@simp.rewrite_tac(@list.List([@vectors.thm("REFLECT_UNIV")])), t4153])
  let t4152 = @tactics.subgoal_then(@term_syntax.parse_term("(IMAGE : ((Cart[Real, Unit]) -> Cart[Real, Unit], (Cart[Real, Unit]) -> Bool, Cart[Real, Unit]) -> Bool)((op_minus_minus : (Cart[Real, Unit]) -> Cart[Real, Unit]), (UNIV : (Cart[Real, Unit]) -> Bool)) == (UNIV : (Cart[Real, Unit]) -> Bool)"), (x4149 : @kernel.Thm) => @tactics.subst1_tac(x4149))
  let t4148 = @simp.rewrite_tac(@list.List([@integration.thm("ABSOLUTELY_INTEGRABLE_REFLECT_GEN")]))
  let t4147 = @simp.rewrite_tac(@list.List([@complexes.thm("LINEAR_CNJ")]))
  let t4146 = @tactics.match_mp_tac(@integration.thm("ABSOLUTELY_INTEGRABLE_LINEAR"))
  let t4145 = @list.List([@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("o_THM"), @vectors.thm("DROP_NEG")])), @tactics.all_tac])
  let t4144 = @tactics.subgoal_then(@term_syntax.parse_term("((z : Cart[Real, Unit]) => cnj((h : (Real) -> Cart[Real, 2])(-drop(z)))) == o(cnj, (z : Cart[Real, Unit]) => h(drop(-z)))"), (x4141 : @kernel.Thm) => @tactics.subst1_tac(x4141))
  let t4155 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4144), t4145), t4146), t4147), t4148), t4152), t4154)
  thm_store.set("CNJ_REFLECT_ABSINT", @tactics.prove(@term_syntax.parse_term("∀ h : (Real) -> Cart[Real, 2], absolutely_integrable_on((z : Cart[Real, Unit]) => h(drop(z)), UNIV) → absolutely_integrable_on((z : Cart[Real, Unit]) => cnj(h(-drop(z))), UNIV)"), t4155))
}

///|
/// MODINT
fn step_248() -> Unit raise {
  let t4158 = @simp.asm_rewrite_tac(@list.List([]))
  let t4157 = @tactics.match_mp_tac(thm_store.get("FOURIER_MODULATION_ABSINT"))
  let t4156 = @tactics.match_mp_tac(@integration.thm("ABSOLUTELY_INTEGRABLE_IMP_INTEGRABLE"))
  let t4159 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4156), t4157), t4158)
  thm_store.set("MODINT", @tactics.prove(@term_syntax.parse_term("∀ h : (Real) -> Cart[Real, 2], ∀ z : Real, absolutely_integrable_on((x : Cart[Real, Unit]) => h(drop(x)), UNIV) → integrable_on((x : Cart[Real, Unit]) => cexp(-(ii * (Cx(z) * Cx(drop(x))))) * h(drop(x)), UNIV)"), t4159))
}

///|
/// PARSEVAL_SCHWARTZ
fn step_249() -> Unit raise {
  let t4200 = @simp.rewrite_tac(@list.List([]))
  let t4201 = @tactics.then_tac(@tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(t : Real) => (h : (Real) -> Cart[Real, 2])(t) * cnj(h(t))"), thm_store.get("INTEGRAL_REFLECT_R"))), t4200)
  let t4199 = @simp.asm_simp_tac(@list.List([thm_store.get("DOUBLE_TRANSFORM"), @calc_int.thm("REAL_NEG_NEG")]))
  let t4198 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@calc_int.thm("REAL_NEG_NEG"))]))
  let t4197 = @simp.rewrite_tac(@list.List([]))
  let t4196 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, Unit])"))
  let t4202 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@integration.thm("INTEGRAL_EQ")), t4196), @tactics.disch_tac), t4197), @tactics.ap_thm_tac), @tactics.ap_term_tac), t4198), t4199), t4201])
  let t4195 = @tactics.subgoal_then(@term_syntax.parse_term("integral(UNIV, (z : Cart[Real, Unit]) => fourier(fourier((h : (Real) -> Cart[Real, 2])), drop(z)) * cnj(h(-drop(z)))) == integral(UNIV, (z : Cart[Real, Unit]) => h(-drop(z)) * cnj(h(-drop(z))))"), (x4192 : @kernel.Thm) => @tactics.subst1_tac(x4192))
  let t4191 = @simp.rewrite_tac(@list.List([]))
  let t4190 = @tactics.disch_then((x4187 : @kernel.Thm) => @tactics.subst1_tac(x4187))
  let t4185 = @simp.asm_rewrite_tac(@list.List([]))
  let t4184 = @tactics.match_mp_tac(thm_store.get("MODINT"))
  let t4183 = @tactics.match_mp_tac(thm_store.get("FOURIER_CNJ_REFLECT"))
  let t4182 = @simp.rewrite_tac(@list.List([]))
  let t4181 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, Unit])"))
  let t4186 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@integration.thm("INTEGRAL_EQ")), t4181), @tactics.disch_tac), t4182), @tactics.ap_term_tac), t4183), t4184), t4185), @tactics.all_tac])
  let t4180 = @tactics.subgoal_then(@term_syntax.parse_term("integral(UNIV, (z : Cart[Real, Unit]) => fourier((h : (Real) -> Cart[Real, 2]), drop(z)) * fourier((x : Real) => cnj(h(-x)), drop(z))) == integral(UNIV, (z : Cart[Real, Unit]) => fourier(h, drop(z)) * cnj(fourier(h, drop(z))))"), (x4177 : @kernel.Thm) => @tactics.subst1_tac(x4177))
  let t4175 = @simp.asm_rewrite_tac(@list.List([]))
  let t4174 = @tactics.match_mp_tac(thm_store.get("CNJ_REFLECT_ABSINT"))
  let t4176 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t4174), t4175), @tactics.all_tac])
  let t4172 = @term_syntax.parse_term("(x : Real) => cnj((h : (Real) -> Cart[Real, 2])(-x))")
  let t4173 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("fourier((h : (Real) -> Cart[Real, 2]))"), t4172]), thm_store.get("FOURIER_283O")))
  let t4169 = @drule.match_mp(thm_store.get("SCHWARTZ_FHAT_ABSINT"))
  let t4171 = @tactics.first_assum(fn(x4170 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.assume_tac)(t4169(x4170))
  })
  let t4163 = @drule.match_mp(thm_store.get("SCHWARTZ_ABSINT"))
  let t4165 = @tactics.first_assum(fn(x4164 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.assume_tac)(t4163(x4164))
  })
  let t4203 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4165), t4171), t4173), @tactics.ants_tac), t4176), t4180), t4186), t4190), t4191), t4195), t4202)
  thm_store.set("PARSEVAL_SCHWARTZ", @tactics.prove(@term_syntax.parse_term("∀ h : (Real) -> Cart[Real, 2], schwartz(h) → integral(UNIV, (z : Cart[Real, Unit]) => fourier(h, drop(z)) * cnj(fourier(h, drop(z)))) == integral(UNIV, (z : Cart[Real, Unit]) => h(drop(z)) * cnj(h(drop(z))))"), t4203))
}

///|
/// LNORM_SUB_SYM
fn step_250() -> Unit raise {
  let t4208 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t4207 = @simp.gen_rewrite_tac(fn(x4204 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s4205 = @equal.land_conv(x4204)
    fn(x4206 : @kernel.Term) -> @kernel.Thm raise {
      s4205(x4206)
    }
  }, @list.List([@equal.gsym(@lpspaces.thm("LNORM_NEG"))]))
  let t4209 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t4207), @tactics.ap_term_tac), t4208), @vectors.vector_arith_tac)
  thm_store.set("LNORM_SUB_SYM", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, M]) -> Bool, ∀ p : Real, ∀ a : (Cart[Real, M]) -> Cart[Real, N], ∀ b : (Cart[Real, M]) -> Cart[Real, N], lnorm(s, p, (x : Cart[Real, M]) => a(x) - b(x)) == lnorm(s, p, (x : Cart[Real, M]) => b(x) - a(x))"), t4209))
}

///|
/// TRUNC_IN_LSPACE
fn step_251() -> Unit raise {
  let t4229 = @simp.asm_simp_tac(@list.List([@equal.gsym(@vectors.thm("drop")), @vectors.thm("LIFT_DROP"), @transcendentals.thm("RPOW_POS_LE"), @vectors.thm("NORM_POS_LE")]))
  let t4228 = @list.List([@meson.asm_meson_tac(@list.List([@cart.thm("DIMINDEX_1"), @arith.thm("LE_ANTISYM")])), @tactics.all_tac])
  let t4227 = @tactics.subgoal_then(@term_syntax.parse_term("(i : Num) == 1"), (x4224 : @kernel.Thm) => @tactics.subst_all_tac(x4224))
  let t4223 = @tactics.repeat_tac(@tactics.strip_tac)
  let t4222 = @simp.asm_rewrite_tac(@list.List([]))
  let t4221 = @tactics.match_mp_tac(@integration.thm("NONNEGATIVE_ABSOLUTELY_INTEGRABLE"))
  let t4220 = @simp.asm_rewrite_tac(@list.List([@sets.thm("SUBSET_UNIV")]))
  let t4219 = @tactics.exists_tac(@term_syntax.parse_term("(UNIV : (Cart[Real, M]) -> Bool)"))
  let t4218 = @tactics.match_mp_tac(@measure.thm("ABSOLUTELY_INTEGRABLE_ON_LEBESGUE_MEASURABLE_SUBSET"))
  let t4217 = @tactics.match_mp_tac(@integration.thm("ABSOLUTELY_INTEGRABLE_IMP_INTEGRABLE"))
  let t4230 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@integration.thm("INTEGRABLE_RESTRICT_UNIV")])), t4217), t4218), t4219), t4220), t4221), t4222), t4223), t4227), t4228), t4229)
  let t4216 = @simp.asm_simp_tac(@list.List([@transcendentals.thm("RPOW_ZERO"), @real.thm("REAL_LT_IMP_NZ"), @vectors.thm("LIFT_NUM")]))
  let t4215 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("NORM_0")]))
  let t4231 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @tactics.gen_tac), @class.cond_cases_tac), t4215), t4216), t4230])
  let t4232 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("((x : Cart[Real, M]) => lift(rpow(norm(if IN(x, (t : (Cart[Real, M]) -> Bool)) { (f : (Cart[Real, M]) -> Cart[Real, N])(x) } else { vec(0) }), (p : Real)))) == ((x : Cart[Real, M]) => if IN(x, t) { lift(rpow(norm(f(x)), p)) } else { vec(0) })"), (x4212 : @kernel.Thm) => @tactics.subst1_tac(x4212)), t4231)
  let t4211 = @simp.asm_rewrite_tac(@list.List([]))
  let t4233 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@measure.thm("MEASURABLE_ON_RESTRICT")), t4211), t4232])
  let t4210 = @simp.rewrite_tac(@list.List([@lpspaces.thm("lspace"), @sets.thm("IN_ELIM_THM")]))
  let t4234 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t4210), @tactics.strip_tac), @tactics.conj_tac), t4233)
  thm_store.set("TRUNC_IN_LSPACE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ t : (Cart[Real, M]) -> Bool, ∀ p : Real, real_of_num(0) < p && IN(f, lspace(UNIV, p)) && lebesgue_measurable(t) → IN((x : Cart[Real, M]) => if IN(x, t) { f(x) } else { vec(0) }, lspace(UNIV, p))"), t4234))
}

///|
/// TRUNC_LNORM_LIM
fn step_252() -> Unit raise {
  let t4269 = @simp.simp_tac(@list.List([]))
  let t4265 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_OF_NUM_LT")]))
  let t4264 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((N : Num))"))
  let t4263 = @tactics.match_mp_tac(@realarith.thm("REAL_LET_TRANS"))
  let t4262 = @tactics.subgoal_then(@term_syntax.parse_term("norm((x : Cart[Real, M])) < real_of_num((n : Num))"), fn(x4260 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x4260
    @meson.asm_meson_tac(@list.List([th]))
  })
  let t4259 = @simp.rewrite_tac(@list.List([]))
  let t4258 = @simp.rewrite_tac(@list.List([@topology.thm("IN_BALL_0")]))
  let t4257 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t4256 = @tactics.exists_tac(@term_syntax.parse_term("(N : Num) + 1"))
  let t4253 = @term_syntax.parse_term("(N : Num)")
  let t4255 = @tactics.disch_then((x4254 : @kernel.Thm) => @tactics.x_choose_tac(t4253, x4254))
  let t4252 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("norm((x : Cart[Real, M]))"), @real.thm("REAL_ARCH_SIMPLE")))
  let t4251 = @simp.rewrite_tac(@list.List([@metric.thm("EVENTUALLY_SEQUENTIALLY")]))
  let t4250 = @tactics.match_mp_tac(@topology.thm("LIM_EVENTUALLY"))
  let t4266 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, M])")), @tactics.disch_tac), t4250), t4251), t4252), t4255), t4256), t4257), @tactics.disch_tac), t4258), @class.cond_cases_tac), t4259), t4262), t4263), t4264), t4265), @int.asm_arith_tac)
  let t4249 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_0"), @realax.thm("REAL_LE_REFL"), @vectors.thm("NORM_POS_LE")]))
  let t4267 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @class.cond_cases_tac), t4249)
  let t4248 = @simp.asm_simp_tac(@list.List([@measure.thm("LEBESGUE_MEASURABLE_BALL")]))
  let t4268 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(thm_store.get("TRUNC_IN_LSPACE"))), t4248), t4267, t4266])
  let t4270 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t4268), t4269])
  let t4247 = @simp.asm_rewrite_tac(@list.List([@integration.thm("NEGLIGIBLE_EMPTY"), @sets.thm("DIFF_EMPTY")]))
  let t4241 = @term_syntax.parse_term("({} : (Cart[Real, M]) -> Bool)")
  let t4242 = @term_syntax.parse_term("(p : Real)")
  let t4243 = @term_syntax.parse_term("(UNIV : (Cart[Real, M]) -> Bool)")
  let t4244 = @term_syntax.parse_term("(f : (Cart[Real, M]) -> Cart[Real, N])")
  let t4245 = @term_syntax.parse_term("(f : (Cart[Real, M]) -> Cart[Real, N])")
  let t4246 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(n : Num) => (x : Cart[Real, M]) => if IN(x, ball((vec(0), real_of_num(n)))) { (f : (Cart[Real, M]) -> Cart[Real, N])(x) } else { vec(0) }"), t4245, t4244, t4243, t4242, t4241]), @lpspaces.thm("LSPACE_DOMINATED_CONVERGENCE")))
  let t4239 = @simp.rewrite_tac(@list.List([thm_store.get("LNORM_SUB_SYM")]))
  let t4240 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @tactics.gen_tac), t4239), @tactics.all_tac])
  let t4238 = @tactics.subgoal_then(@term_syntax.parse_term("((n : Num) => lnorm(UNIV, (p : Real), (x : Cart[Real, M]) => (f : (Cart[Real, M]) -> Cart[Real, N])(x) - (if IN(x, ball((vec(0), real_of_num(n)))) { f(x) } else { vec(0) }))) == ((n : Num) => lnorm(UNIV, p, (x : Cart[Real, M]) => (if IN(x, ball((vec(0), real_of_num(n)))) { f(x) } else { vec(0) }) - f(x)))"), (x4235 : @kernel.Thm) => @tactics.subst1_tac(x4235))
  let t4271 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4238), t4240), t4246), t4247), @tactics.ants_tac), t4270)
  thm_store.set("TRUNC_LNORM_LIM", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ p : Real, real_of_num(0) < p && IN(f, lspace(UNIV, p)) → op_minus_minus_minus_gt((n : Num) => lnorm(UNIV, p, (x : Cart[Real, M]) => f(x) - (if IN(x, ball((vec(0), real_of_num(n)))) { f(x) } else { vec(0) })), real_of_num(0), sequentially)"), t4271))
}

///|
/// LSPACE_APPROXIMATE_COMPACT_SUPPORT
fn step_253() -> Unit raise {
  let t4302 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_LT_IMP_LE"), thm_store.get("TRUNC_IN_LSPACE"), @measure.thm("LEBESGUE_MEASURABLE_BALL")]))
  let t4301 = @tactics.match_mp_tac(@lpspaces.thm("LSPACE_SUB"))
  let t4303 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@lpspaces.thm("LNORM_POS_LE")), t4301), t4302), @calc_rat.asm_real_arith_tac])
  let t4304 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= lnorm(UNIV, (p : Real), (x : Cart[Real, M]) => (f : (Cart[Real, M]) -> Cart[Real, N])(x) - (if IN(x, ball((vec(0), real_of_num((N : Num))))) { f(x) } else { vec(0) }))"), (x4298 : @kernel.Thm) => @tactics.mp_tac(x4298)), t4303)
  let t4297 = @simp.rewrite_tac(@list.List([]))
  let t4296 = @simp.rewrite_tac(@list.List([@topology.thm("IN_BALL_0")]))
  let t4305 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, M])")), @tactics.disch_tac), t4296), @class.cond_cases_tac), t4297), @calc_rat.asm_real_arith_tac)
  let t4295 = @simp.asm_simp_tac(@list.List([@measure.thm("LEBESGUE_MEASURABLE_BALL")]))
  let t4306 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("TRUNC_IN_LSPACE")), t4295), t4305, t4304])
  let t4294 = @tactics.repeat_tac(@tactics.conj_tac)
  let t4293 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((N : Num))"))
  let t4292 = @tactics.exists_tac(@term_syntax.parse_term("(x : Cart[Real, M]) => if IN(x, ball((vec(0), real_of_num((N : Num))))) { (f : (Cart[Real, M]) -> Cart[Real, N])(x) } else { vec(0) }"))
  let t4291 = @simp.rewrite_tac(@list.List([@arith.thm("LE_REFL")]))
  let t4287 = @term_syntax.parse_term("(N : Num)")
  let t4290 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(N : Num)"))(fn(x4289 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x4288 : @kernel.Thm) => @bool.spec(t4287, x4288))(x4289))
  }))
  let t4283 = @simp.asm_rewrite_tac(@list.List([]))
  let t4279 = @term_syntax.parse_term("(e : Real)")
  let t4282 = @tactics.disch_then(fn(x4281 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x4280 : @kernel.Thm) => @bool.spec(t4279, x4280))(x4281))
  })
  let t4275 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_SEQUENTIALLY")]))
  let t4274 = @simp.asm_rewrite_tac(@list.List([]))
  let t4272 = @term_syntax.parse_term("(p : Real)")
  let t4273 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Cart[Real, M]) -> Cart[Real, N])"), t4272]), thm_store.get("TRUNC_LNORM_LIM")))
  let t4307 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4273), t4274), t4275), t4282), t4283), t4290), t4291), @tactics.disch_tac), t4292), t4293), t4294), t4306)
  thm_store.set("LSPACE_APPROXIMATE_COMPACT_SUPPORT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ p : Real, ∀ e : Real, real_of_num(0) < p && IN(f, lspace(UNIV, p)) && real_of_num(0) < e → (∃ g : (Cart[Real, M]) -> Cart[Real, N], ∃ R : Real, IN(g, lspace(UNIV, p)) && (∀ x : Cart[Real, M], R < norm(x) → g(x) == vec(0)) && lnorm(UNIV, p, (x : Cart[Real, M]) => f(x) - g(x)) < e)"), t4307))
}

///|
/// rphi
fn step_254() -> Unit raise {
  thm_store.set("rphi", @pair.new_definition(@term_syntax.parse_term("(rphi : (Real) -> Real)((x : Real)) == (if real_of_num(0) < x { exp(-inv(x)) } else { real_of_num(0) })")))
}

///|
/// rpsi
fn step_255() -> Unit raise {
  thm_store.set("rpsi", @pair.new_definition(@term_syntax.parse_term("(rpsi : (Real) -> Real)((x : Real)) == rphi(real_of_num(1) + x) * rphi(real_of_num(1) - x)")))
}

///|
/// CPHI_RPHI
fn step_256() -> Unit raise {
  let t4308 = @simp.rewrite_tac(@list.List([]))
  let t4309 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("cphi"), thm_store.get("rphi")]))), @class.cond_cases_tac), t4308)
  thm_store.set("CPHI_RPHI", @tactics.prove(@term_syntax.parse_term("∀ x : Real, cphi(x) == Cx(rphi(x))"), t4309))
}

///|
/// CPSI_RPSI
fn step_257() -> Unit raise {
  let t4310 = @tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("CPHI_RPHI"), thm_store.get("rpsi"), @equal.gsym(@complexes.thm("CX_MUL"))])))
  thm_store.set("CPSI_RPSI", @tactics.prove(@term_syntax.parse_term("∀ x : Real, cphi(real_of_num(1) + x) * cphi(real_of_num(1) - x) == Cx(rpsi(x))"), t4310))
}

///|
/// RPSI_POS
fn step_258() -> Unit raise {
  let t4314 = @simp.rewrite_tac(@list.List([@transcendentals.thm("REAL_EXP_POS_LE")]))
  let t4313 = @tactics.match_mp_tac(@realax.thm("REAL_LE_MUL"))
  let t4312 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LZERO"), @calc_int.thm("REAL_MUL_RZERO"), @realax.thm("REAL_LE_REFL")]))
  let t4311 = @tactics.repeat_tac(@class.cond_cases_tac)
  let t4315 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("rpsi"), thm_store.get("rphi")]))), t4311), t4312), t4313), t4314)
  thm_store.set("RPSI_POS", @tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) <= rpsi(x)"), t4315))
}

///|
/// RPSI_SUPPORT
fn step_259() -> Unit raise {
  let t4317 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LZERO"), @calc_int.thm("REAL_MUL_RZERO")]))
  let t4316 = @tactics.repeat_tac(@class.cond_cases_tac)
  let t4318 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("rpsi"), thm_store.get("rphi")]))), t4316), t4317), @calc_rat.asm_real_arith_tac)
  thm_store.set("RPSI_SUPPORT", @tactics.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(1) < abs(x) → rpsi(x) == real_of_num(0)"), t4318))
}

///|
/// CX_RPSI_CONT
fn step_260() -> Unit raise {
  let t4338 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_DROP"), @derivatives.thm("has_vector_derivative"), @int.arith_rule(@term_syntax.parse_term("SUC(0) == 1"))]))
  let t4333 = @term_syntax.parse_term("drop((x : Cart[Real, Unit]))")
  let t4334 = @list.List([@term_syntax.parse_term("0"), t4333])
  let t4337 = @tactics.first_x_assum(fn(x4336 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x4335 : @kernel.Thm) => @bool.specl(t4334, x4335))(x4336))
  })
  let t4329 = @tactics.exists_tac(@term_syntax.parse_term("(h : Cart[Real, Unit]) => op_pct(drop(h), (p : (Num, Real) -> Cart[Real, 2])(1, drop((x : Cart[Real, Unit]))))"))
  let t4328 = @simp.rewrite_tac(@list.List([@derivatives.thm("differentiable")]))
  let t4327 = @tactics.match_mp_tac(@derivatives.thm("DIFFERENTIABLE_IMP_CONTINUOUS_AT"))
  let t4326 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, Unit])"))
  let t4325 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_AT_IMP_CONTINUOUS_ON"))
  let t4323 = @simp.asm_rewrite_tac(@list.List([thm_store.get("CPSI_RPSI")]))
  let t4324 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @tactics.gen_tac), t4323), @tactics.all_tac])
  let t4322 = @tactics.subgoal_then(@term_syntax.parse_term("((z : Cart[Real, Unit]) => Cx(rpsi(drop(z)))) == ((z : Cart[Real, Unit]) => (p : (Num, Real) -> Cart[Real, 2])(0, drop(z)))"), (x4319 : @kernel.Thm) => @tactics.subst1_tac(x4319))
  let t4339 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.x_choose_then(@term_syntax.parse_term("(p : (Num, Real) -> Cart[Real, 2])"))(@tactics.strip_assume_tac)(thm_store.get("PSI_CHAIN")), t4322), t4324), t4325), t4326), @tactics.disch_tac), t4327), t4328), t4329), t4337), t4338)
  thm_store.set("CX_RPSI_CONT", @tactics.prove(@term_syntax.parse_term("continuous_on((z : Cart[Real, Unit]) => Cx(rpsi(drop(z))), UNIV)"), t4339))
}

///|
/// RPSI_REAL_CONT
fn step_261() -> Unit raise {
  let t4342 = @simp.rewrite_tac(@list.List([@canal.thm("LIM_CX_LIFT")]))
  let t4341 = @simp.rewrite_tac(@list.List([@topology.thm("CONTINUOUS_ON"), @trivia.thm("o_DEF")]))
  let t4340 = @tactics.mp_tac(thm_store.get("CX_RPSI_CONT"))
  let t4343 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_CONTINUOUS_ON"), @vectors.thm("IMAGE_LIFT_UNIV")])), t4340), t4341), t4342)
  thm_store.set("RPSI_REAL_CONT", @tactics.prove(@term_syntax.parse_term("real_continuous_on(rpsi, UNIV)"), t4343))
}

///|
/// RPSI_REAL_INT
fn step_262() -> Unit raise {
  let t4350 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET_UNIV"), thm_store.get("RPSI_REAL_CONT")]))
  let t4349 = @tactics.exists_tac(@term_syntax.parse_term("(UNIV : (Real) -> Bool)"))
  let t4348 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_SUBSET"))
  let t4351 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRABLE_CONTINUOUS")), t4348), t4349), t4350)
  let t4347 = @tactics.match_mp_tac(thm_store.get("RPSI_SUPPORT"))
  let t4346 = @simp.rewrite_tac(@list.List([@misc.thm("IN_REAL_INTERVAL")]))
  let t4352 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)")), t4346), @tactics.disch_tac), t4347), @calc_rat.asm_real_arith_tac), t4351])
  let t4345 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET_UNIV")]))
  let t4344 = @tactics.exists_tac(@term_syntax.parse_term("real_interval([(-real_of_num(1), real_of_num(1))])"))
  let t4353 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRABLE_ON_SUPERSET")), t4344), t4345), @tactics.conj_tac), t4352)
  thm_store.set("RPSI_REAL_INT", @tactics.prove(@term_syntax.parse_term("real_integrable_on(rpsi, UNIV)"), t4353))
}

///|
/// RPSI_INT_HALF
fn step_263() -> Unit raise {
  let t4356 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET_UNIV"), thm_store.get("RPSI_REAL_CONT")]))
  let t4355 = @tactics.exists_tac(@term_syntax.parse_term("(UNIV : (Real) -> Bool)"))
  let t4354 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_SUBSET"))
  let t4357 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRABLE_CONTINUOUS")), t4354), t4355), t4356)
  thm_store.set("RPSI_INT_HALF", @tactics.prove(@term_syntax.parse_term("real_integrable_on(rpsi, real_interval([(-real_of_num(1) / real_of_num(2), real_of_num(1) / real_of_num(2))]))"), t4357))
}

///|
/// RPSI_LOWER
fn step_264() -> Unit raise {
  let t4373 = @tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_INV2")), @calc_rat.asm_real_arith_tac)
  let t4374 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t4375 = @tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_INV2")), @calc_rat.asm_real_arith_tac)
  let t4376 = @list.List([@tactics.conv_tac(@calc_rat.real_rat_reduce_conv), t4375, t4374, t4373])
  let t4372 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(2) == inv(real_of_num(1) / real_of_num(2))"), (x4369 : @kernel.Thm) => @tactics.subst1_tac(x4369))
  let t4368 = @simp.rewrite_tac(@list.List([@transcendentals.thm("REAL_EXP_POS_LE"), @transcendentals.thm("REAL_EXP_MONO_LE"), @calc_int.thm("REAL_LE_NEG2")]))
  let t4367 = @tactics.match_mp_tac(@real.thm("REAL_LE_MUL2"))
  let t4366 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@transcendentals.thm("REAL_EXP_ADD"))])), @tactics.ap_term_tac), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t4365 = @tactics.subgoal_then(@term_syntax.parse_term("exp(-real_of_num(4)) == exp(-real_of_num(2)) * exp(-real_of_num(2))"), (x4362 : @kernel.Thm) => @tactics.subst1_tac(x4362))
  let t4361 = @simp.asm_rewrite_tac(@list.List([]))
  let t4360 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < real_of_num(1) + (x : Real) && real_of_num(0) < real_of_num(1) - x"), @tactics.strip_assume_tac)
  let t4359 = @simp.rewrite_tac(@list.List([thm_store.get("rpsi"), thm_store.get("rphi")]))
  let t4358 = @simp.rewrite_tac(@list.List([@misc.thm("IN_REAL_INTERVAL")]))
  let t4377 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)")), t4358), @tactics.strip_tac), t4359), t4360), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t4361), t4365), t4366), t4367), t4368), @tactics.conj_tac), t4372), t4376)
  thm_store.set("RPSI_LOWER", @tactics.prove(@term_syntax.parse_term("∀ x : Real, IN(x, real_interval([(-real_of_num(1) / real_of_num(2), real_of_num(1) / real_of_num(2))])) → exp(-real_of_num(4)) <= rpsi(x)"), t4377))
}

///|
/// IPSI_POS
fn step_265() -> Unit raise {
  let t4387 = @tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("-real_of_num(4)"), @transcendentals.thm("REAL_EXP_POS_LT"))), @calc_rat.real_arith_tac)
  let t4385 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET_UNIV"), thm_store.get("RPSI_POS"), thm_store.get("RPSI_REAL_INT"), thm_store.get("RPSI_INT_HALF")]))
  let t4386 = @tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRAL_SUBSET_LE")), t4385)
  let t4382 = @simp.asm_simp_tac(@list.List([@realanalysis.thm("REAL_INTEGRABLE_CONST"), thm_store.get("RPSI_INT_HALF"), thm_store.get("RPSI_LOWER")]))
  let t4383 = @tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRAL_LE")), t4382)
  let t4384 = @list.List([@tactics.then_tac(@simp.simp_tac(@list.List([@realanalysis.thm("REAL_INTEGRAL_CONST"), @calc_rat.real_arith(@term_syntax.parse_term("-real_of_num(1) / real_of_num(2) <= real_of_num(1) / real_of_num(2)"))])), @calc_rat.real_arith_tac), t4383])
  let t4381 = @tactics.exists_tac(@term_syntax.parse_term("real_integral(real_interval([(-real_of_num(1) / real_of_num(2), real_of_num(1) / real_of_num(2))]), (x : Real) => exp(-real_of_num(4)))"))
  let t4388 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS")), t4381), @tactics.conj_tac), t4384), t4386])), t4387])
  let t4389 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("exp(-real_of_num(4)) <= real_integral(real_interval([(-real_of_num(1) / real_of_num(2), real_of_num(1) / real_of_num(2))]), rpsi) && real_integral(real_interval([(-real_of_num(1) / real_of_num(2), real_of_num(1) / real_of_num(2))]), rpsi) <= real_integral(UNIV, rpsi)"), (x4378 : @kernel.Thm) => @tactics.mp_tac(x4378)), t4388)
  thm_store.set("IPSI_POS", @tactics.prove(@term_syntax.parse_term("real_of_num(0) < real_integral(UNIV, rpsi)"), t4389))
}

///|
/// RPSI_ZERO_LEFT
fn step_266() -> Unit raise {
  let t4391 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LZERO"), @calc_int.thm("REAL_MUL_RZERO")]))
  let t4390 = @simp.rewrite_tac(@list.List([thm_store.get("rpsi"), thm_store.get("rphi")]))
  let t4392 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4390), @class.cond_cases_tac), t4391), @calc_rat.asm_real_arith_tac)
  thm_store.set("RPSI_ZERO_LEFT", @tactics.prove(@term_syntax.parse_term("∀ x : Real, x <= -real_of_num(1) → rpsi(x) == real_of_num(0)"), t4392))
}

///|
/// rtheta
fn step_267() -> Unit raise {
  thm_store.set("rtheta", @pair.new_definition(@term_syntax.parse_term("(rtheta : (Real) -> Real)((t : Real)) == inv(real_integral(UNIV, rpsi)) * real_integral(real_interval([(-real_of_num(2), t)]), rpsi)")))
}

///|
/// RTHETA_LAM
fn step_268() -> Unit raise {
  let t4393 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), thm_store.get("rtheta")]))
  thm_store.set("RTHETA_LAM", @tactics.prove(@term_syntax.parse_term("rtheta == ((t : Real) => inv(real_integral(UNIV, rpsi)) * real_integral(real_interval([(-real_of_num(2), t)]), rpsi))"), t4393))
}

///|
/// RTHETA_INT_HALF
fn step_269() -> Unit raise {
  let t4396 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET_UNIV"), thm_store.get("RPSI_REAL_CONT")]))
  let t4395 = @tactics.exists_tac(@term_syntax.parse_term("(UNIV : (Real) -> Bool)"))
  let t4394 = @tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_SUBSET"))
  let t4397 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRABLE_CONTINUOUS"))), t4394), t4395), t4396)
  thm_store.set("RTHETA_INT_HALF", @tactics.prove(@term_syntax.parse_term("∀ t : Real, real_integrable_on(rpsi, real_interval([(-real_of_num(2), t)]))"), t4397))
}

///|
/// RTHETA_ZERO
fn step_270() -> Unit raise {
  let t4406 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_RZERO")]))
  let t4405 = @tactics.match_mp_tac(thm_store.get("RPSI_ZERO_LEFT"))
  let t4404 = @simp.rewrite_tac(@list.List([@misc.thm("IN_REAL_INTERVAL")]))
  let t4403 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t4407 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRAL_EQ_0")), t4403), t4404), @tactics.strip_tac), t4405), @calc_rat.asm_real_arith_tac), t4406])
  let t4402 = @tactics.subgoal_then(@term_syntax.parse_term("real_integral(real_interval([(-real_of_num(2), (t : Real))]), rpsi) == real_of_num(0)"), (x4399 : @kernel.Thm) => @tactics.subst1_tac(x4399))
  let t4398 = @simp.rewrite_tac(@list.List([thm_store.get("rtheta")]))
  let t4408 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4398), t4402), t4407)
  thm_store.set("RTHETA_ZERO", @tactics.prove(@term_syntax.parse_term("∀ t : Real, t <= -real_of_num(1) → rtheta(t) == real_of_num(0)"), t4408))
}

///|
/// RTHETA_DERIV_POS
fn step_271() -> Unit raise {
  let t4435 = @tactics.disch_then(@tactics.match_mp_tac)
  let t4434 = @simp.rewrite_tac(@list.List([@misc.thm("IN_REAL_INTERVAL")]))
  let t4431 = @term_syntax.parse_term("(t : Real)")
  let t4436 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x4433 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x4432 : @kernel.Thm) => @bool.spec(t4431, x4432))(x4433))
  }), t4434), t4435), @calc_rat.asm_real_arith_tac)
  let t4427 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET_UNIV"), thm_store.get("RPSI_REAL_CONT")]))
  let t4426 = @tactics.exists_tac(@term_syntax.parse_term("(UNIV : (Real) -> Bool)"))
  let t4437 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_CONTINUOUS_ON_SUBSET")), t4426), t4427), t4436])
  let t4424 = @term_syntax.parse_term("(t : Real) + real_of_num(1)")
  let t4425 = @term_syntax.parse_term("-real_of_num(2)")
  let t4438 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("rpsi"), t4425, t4424]), @realanalysis.thm("REAL_INTEGRAL_HAS_REAL_DERIVATIVE"))), @tactics.ants_tac), t4437), @calc_rat.asm_real_arith_tac])
  let t4423 = @simp.rewrite_tac(@list.List([@misc.thm("SUBSET_REAL_INTERVAL")]))
  let t4422 = @tactics.exists_tac(@term_syntax.parse_term("real_interval([(-real_of_num(2), (t : Real) + real_of_num(1))])"))
  let t4421 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_DERIVATIVE_WITHIN_SUBSET"))
  let t4420 = @list.List([@calc_rat.asm_real_arith_tac, @tactics.disch_then(fn(x4419 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.subst1_tac)(@equal.sym(x4419))
  })])
  let t4415 = @simp.rewrite_tac(@list.List([@metric.thm("REAL_OPEN_REAL_INTERVAL"), @misc.thm("IN_REAL_INTERVAL")]))
  let t4411 = @term_syntax.parse_term("real_interval((-real_of_num(2), (t : Real) + real_of_num(1)))")
  let t4412 = @term_syntax.parse_term("(t : Real)")
  let t4413 = @term_syntax.parse_term("rpsi((t : Real))")
  let t4414 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(u : Real) => real_integral(real_interval([(-real_of_num(2), u)]), rpsi)"), t4413, t4412, t4411]), @realanalysis.thm("HAS_REAL_DERIVATIVE_WITHIN_REAL_OPEN")))
  let t4410 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_DERIVATIVE_LMUL_ATREAL"))
  let t4409 = @simp.rewrite_tac(@list.List([thm_store.get("RTHETA_LAM")]))
  let t4439 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4409), t4410), t4414), t4415), @tactics.ants_tac), t4420), t4421), t4422), t4423), @tactics.conj_tac), t4438)
  thm_store.set("RTHETA_DERIV_POS", @tactics.prove(@term_syntax.parse_term("∀ t : Real, -real_of_num(2) < t → has_real_derivative(rtheta, inv(real_integral(UNIV, rpsi)) * rpsi(t), atreal(t))"), t4439))
}

///|
/// RTHETA_DERIV_NEG
fn step_272() -> Unit raise {
  let t4460 = @simp.rewrite_tac(@list.List([@realanalysis.thm("HAS_REAL_DERIVATIVE_CONST")]))
  let t4459 = @tactics.match_mp_tac(thm_store.get("RTHETA_ZERO"))
  let t4458 = @tactics.conv_tac(@equal.sym_conv)
  let t4457 = @simp.rewrite_tac(@list.List([]))
  let t4461 = @list.List([@calc_rat.asm_real_arith_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)")), t4457), @tactics.strip_tac), t4458), t4459), @calc_rat.asm_real_arith_tac), t4460])
  let t4456 = @tactics.repeat_tac(@tactics.conj_tac)
  let t4454 = @term_syntax.parse_term("-real_of_num(1) - (t : Real)")
  let t4455 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("(t : Real) => real_of_num(0)"), t4454]))
  let t4450 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_DERIVATIVE_TRANSFORM_ATREAL"))
  let t4447 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_RZERO")]))
  let t4448 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("RPSI_ZERO_LEFT")), @calc_rat.asm_real_arith_tac), t4447])
  let t4449 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("rpsi((t : Real)) == real_of_num(0)"), (x4444 : @kernel.Thm) => @tactics.subst1_tac(x4444)), t4448), @tactics.all_tac])
  let t4443 = @tactics.subgoal_then(@term_syntax.parse_term("inv(real_integral(UNIV, rpsi)) * rpsi((t : Real)) == real_of_num(0)"), (x4440 : @kernel.Thm) => @tactics.subst1_tac(x4440))
  let t4462 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4443), t4449), t4450), t4455), t4456), t4461)
  thm_store.set("RTHETA_DERIV_NEG", @tactics.prove(@term_syntax.parse_term("∀ t : Real, t < -real_of_num(1) → has_real_derivative(rtheta, inv(real_integral(UNIV, rpsi)) * rpsi(t), atreal(t))"), t4462))
}

///|
/// RTHETA_DERIV
fn step_273() -> Unit raise {
  let t4464 = @simp.asm_rewrite_tac(@list.List([]))
  let t4465 = @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("RTHETA_DERIV_POS")), t4464)
  let t4463 = @simp.asm_rewrite_tac(@list.List([]))
  let t4466 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("RTHETA_DERIV_NEG")), t4463), t4465])
  let t4467 = @tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @tactics.disj_cases_tac(@calc_rat.real_arith(@term_syntax.parse_term("(t : Real) < -real_of_num(1) || -real_of_num(2) < t")))), t4466)
  thm_store.set("RTHETA_DERIV", @tactics.prove(@term_syntax.parse_term("∀ t : Real, has_real_derivative(rtheta, inv(real_integral(UNIV, rpsi)) * rpsi(t), atreal(t))"), t4467))
}

///|
/// RTHETA_ONE
fn step_274() -> Unit raise {
  let t4482 = @tactics.mp_tac(thm_store.get("IPSI_POS"))
  let t4483 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_MUL_LINV")), t4482), @calc_rat.real_arith_tac)
  let t4479 = @simp.rewrite_tac(@list.List([thm_store.get("RTHETA_INT_HALF")]))
  let t4480 = @tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRABLE_INTEGRAL")), t4479)
  let t4478 = @tactics.match_mp_tac(thm_store.get("RPSI_SUPPORT"))
  let t4477 = @simp.rewrite_tac(@list.List([@misc.thm("IN_REAL_INTERVAL")]))
  let t4481 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)")), t4477), @tactics.disch_tac), t4478), @calc_rat.asm_real_arith_tac), t4480])
  let t4476 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET_UNIV")]))
  let t4475 = @tactics.exists_tac(@term_syntax.parse_term("real_interval([(-real_of_num(2), (t : Real))])"))
  let t4474 = @tactics.match_mp_tac(@realanalysis.thm("HAS_REAL_INTEGRAL_ON_SUPERSET"))
  let t4473 = @tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRAL_UNIQUE"))
  let t4484 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@equal.sym_conv), t4473), t4474), t4475), t4476), @tactics.conj_tac), t4481), t4483])
  let t4472 = @tactics.subgoal_then(@term_syntax.parse_term("real_integral(real_interval([(-real_of_num(2), (t : Real))]), rpsi) == real_integral(UNIV, rpsi)"), (x4469 : @kernel.Thm) => @tactics.subst1_tac(x4469))
  let t4468 = @simp.rewrite_tac(@list.List([thm_store.get("rtheta")]))
  let t4485 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4468), t4472), t4484)
  thm_store.set("RTHETA_ONE", @tactics.prove(@term_syntax.parse_term("∀ t : Real, real_of_num(1) <= t → rtheta(t) == real_of_num(1)"), t4485))
}

///|
/// RTHETA_BOUNDS
fn step_275() -> Unit raise {
  let t4501 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_MUL_LINV"), @real.thm("REAL_LT_IMP_NZ")]))
  let t4500 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_INV_EQ"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t4502 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_LMUL")), t4500), t4501])
  let t4503 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("inv(real_integral(UNIV, rpsi)) * real_integral(real_interval([(-real_of_num(2), (t : Real))]), rpsi) <= inv(real_integral(UNIV, rpsi)) * real_integral(UNIV, rpsi)"), (x4497 : @kernel.Thm) => @tactics.mp_tac(x4497)), t4502)
  let t4496 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_INV_EQ"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t4504 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), t4496), t4503])
  let t4493 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET_UNIV"), thm_store.get("RPSI_POS"), thm_store.get("RPSI_REAL_INT"), thm_store.get("RTHETA_INT_HALF")]))
  let t4494 = @tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRAL_SUBSET_LE")), t4493)
  let t4492 = @simp.rewrite_tac(@list.List([thm_store.get("RTHETA_INT_HALF"), thm_store.get("RPSI_POS")]))
  let t4495 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_INTEGRAL_POS")), t4492), t4494])), @tactics.all_tac])
  let t4491 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= real_integral(real_interval([(-real_of_num(2), (t : Real))]), rpsi) && real_integral(real_interval([(-real_of_num(2), t)]), rpsi) <= real_integral(UNIV, rpsi)"), @tactics.strip_assume_tac)
  let t4490 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("IPSI_POS")])), @tactics.all_tac])
  let t4489 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < real_integral(UNIV, rpsi)"), (x4486 : @kernel.Thm) => @tactics.assume_tac(x4486))
  let t4505 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("rtheta")]))), t4489), t4490), t4491), t4495), @tactics.conj_tac), t4504)
  thm_store.set("RTHETA_BOUNDS", @tactics.prove(@term_syntax.parse_term("∀ t : Real, real_of_num(0) <= rtheta(t) && rtheta(t) <= real_of_num(1)"), t4505))
}

///|
/// RTHETA_CHAIN
fn step_276() -> Unit raise {
  let t4519 = @simp.asm_rewrite_tac(@list.List([]))
  let t4518 = @tactics.match_mp_tac(thm_store.get("CONST_CHAIN_DERIV"))
  let t4517 = @list.List([@tactics.then_tac(@tactics.ap_term_tac, @int.asm_arith_tac), @tactics.all_tac])
  let t4520 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(p : (Num, Real) -> Cart[Real, 2])((n : Num)) == p(SUC(n - 1))"), (x4514 : @kernel.Thm) => @tactics.subst1_tac(x4514)), t4517), t4518), t4519)
  let t4513 = @simp.rewrite_tac(@list.List([thm_store.get("RTHETA_DERIV")]))
  let t4512 = @tactics.match_mp_tac(thm_store.get("CX_VECTOR_DERIV_BRIDGE"))
  let t4521 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("CPSI_RPSI"), @equal.gsym(@complexes.thm("CX_MUL"))])), t4512), t4513), t4520])
  let t4511 = @simp.asm_rewrite_tac(@list.List([@nums.thm("NOT_SUC"), @arith.thm("SUC_SUB1"), @calc_num.thm("ARITH")]))
  let t4510 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t4509 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Real)"))
  let t4508 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t4507 = @list.List([@simp.rewrite_tac(@list.List([])), @tactics.all_tac])
  let t4506 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => if n == 0 { (x : Real) => Cx(rtheta(x)) } else { (x : Real) => Cx(inv(real_integral(UNIV, rpsi))) * (p : (Num, Real) -> Cart[Real, 2])(n - 1, x) }"))
  let t4522 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_choose_then(@term_syntax.parse_term("(p : (Num, Real) -> Cart[Real, 2])"))(@tactics.strip_assume_tac)(thm_store.get("PSI_CHAIN")), t4506), @tactics.conj_tac), t4507), t4508), t4509), t4510), t4511), t4521)
  thm_store.set("RTHETA_CHAIN", @tactics.prove(@term_syntax.parse_term("∃ d : (Num, Real) -> Cart[Real, 2], d(0) == ((x : Real) => Cx(rtheta(x))) && (∀ n : Num, ∀ y : Real, has_vector_derivative((z : Cart[Real, Unit]) => d(n, drop(z)), d(SUC(n), y), at(lift(y))))"), t4522))
}

///|
/// eta
fn step_277() -> Unit raise {
  thm_store.set("eta", @pair.new_definition(@term_syntax.parse_term("(eta : (Real, Real) -> Real)((R : Real), (x : Real)) == rtheta(x + (R + real_of_num(1))) * rtheta(R + real_of_num(1) - x)")))
}

///|
/// ETA_SUPPORT
fn step_278() -> Unit raise {
  let t4533 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_RZERO")]))
  let t4534 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("RTHETA_ZERO")), @calc_rat.asm_real_arith_tac), t4533])
  let t4535 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("rtheta((R : Real) + real_of_num(1) - (x : Real)) == real_of_num(0)"), (x4530 : @kernel.Thm) => @tactics.subst1_tac(x4530)), t4534)
  let t4528 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LZERO")]))
  let t4529 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("RTHETA_ZERO")), @calc_rat.asm_real_arith_tac), t4528])
  let t4536 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("rtheta((x : Real) + ((R : Real) + real_of_num(1))) == real_of_num(0)"), (x4525 : @kernel.Thm) => @tactics.subst1_tac(x4525)), t4529), t4535])
  let t4524 = @tactics.disj_cases_tac(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) < real_of_num(0) || real_of_num(0) <= x")))
  let t4523 = @simp.rewrite_tac(@list.List([thm_store.get("eta")]))
  let t4537 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4523), t4524), t4536)
  thm_store.set("ETA_SUPPORT", @tactics.prove(@term_syntax.parse_term("∀ R : Real, ∀ x : Real, real_of_num(0) <= R && R + real_of_num(2) < abs(x) → eta(R, x) == real_of_num(0)"), t4537))
}

///|
/// ETA_ONE
fn step_279() -> Unit raise {
  let t4542 = @tactics.match_mp_tac(thm_store.get("RTHETA_ONE"))
  let t4541 = @tactics.subgoal_then(@term_syntax.parse_term("rtheta((x : Real) + ((R : Real) + real_of_num(1))) == real_of_num(1) && rtheta(R + real_of_num(1) - x) == real_of_num(1)"), fn(x4539 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x4539
    @simp.rewrite_tac(@list.List([th, @realax.thm("REAL_MUL_LID")]))
  })
  let t4538 = @simp.rewrite_tac(@list.List([thm_store.get("eta")]))
  let t4543 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4538), t4541), @tactics.conj_tac), t4542), @calc_rat.asm_real_arith_tac)
  thm_store.set("ETA_ONE", @tactics.prove(@term_syntax.parse_term("∀ R : Real, ∀ x : Real, abs(x) <= R → eta(R, x) == real_of_num(1)"), t4543))
}

///|
/// ETA_BOUNDS
fn step_280() -> Unit raise {
  let t4548 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@realarith.thm("REAL_MUL_RID")])), @calc_rat.asm_real_arith_tac)
  let t4549 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_LMUL")), @calc_rat.asm_real_arith_tac), t4548])
  let t4547 = @tactics.exists_tac(@term_syntax.parse_term("rtheta((x : Real) + ((R : Real) + real_of_num(1))) * real_of_num(1)"))
  let t4550 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS")), t4547), @tactics.conj_tac), t4549)
  let t4551 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), @calc_rat.asm_real_arith_tac), t4550])
  let t4546 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(R : Real) + real_of_num(1) - (x : Real)"), thm_store.get("RTHETA_BOUNDS")))
  let t4545 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real) + ((R : Real) + real_of_num(1))"), thm_store.get("RTHETA_BOUNDS")))
  let t4544 = @simp.rewrite_tac(@list.List([thm_store.get("eta")]))
  let t4552 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t4544), t4545), t4546), @tactics.strip_tac), @tactics.strip_tac), @tactics.conj_tac), t4551)
  thm_store.set("ETA_BOUNDS", @tactics.prove(@term_syntax.parse_term("∀ R : Real, ∀ x : Real, real_of_num(0) <= eta(R, x) && eta(R, x) <= real_of_num(1)"), t4552))
}

///|
/// PLATEAU_CHAIN
fn step_281() -> Unit raise {
  let t4570 = @calc_rat.real_arith(@term_syntax.parse_term("(R : Real) + real_of_num(1) + -real_of_num(1) * (x : Real) == R + real_of_num(1) - x"))
  let t4571 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(R : Real) + real_of_num(1) + real_of_num(1) * (x : Real) == x + (R + real_of_num(1))")), t4570]))
  let t4569 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("complex_pow"), @complexes.thm("COMPLEX_MUL_LID")]))
  let t4568 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t4567 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t4566 = @simp.asm_rewrite_tac(@list.List([]))
  let t4565 = @tactics.exists_tac(@term_syntax.parse_term("(q : (Num, Real) -> Cart[Real, 2])"))
  let t4564 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(q : (Num, Real) -> Cart[Real, 2])"))(@tactics.strip_assume_tac))
  let t4563 = @simp.asm_rewrite_tac(@list.List([]))
  let t4561 = @term_syntax.parse_term("(n : Num) => (x : Real) => pow(Cx(-real_of_num(1)), n) * (d : (Num, Real) -> Cart[Real, 2])(n, (R : Real) + real_of_num(1) + -real_of_num(1) * x)")
  let t4562 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(n : Num) => (x : Real) => pow(Cx(real_of_num(1)), n) * (d : (Num, Real) -> Cart[Real, 2])(n, (R : Real) + real_of_num(1) + real_of_num(1) * x)"), t4561]), thm_store.get("LEIBNIZ_CHAIN")))
  let t4560 = @simp.asm_rewrite_tac(@list.List([]))
  let t4557 = @term_syntax.parse_term("-real_of_num(1)")
  let t4558 = @term_syntax.parse_term("(R : Real) + real_of_num(1)")
  let t4559 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(d : (Num, Real) -> Cart[Real, 2])"), t4558, t4557]), thm_store.get("AFFINE_CHAIN")))
  let t4556 = @simp.asm_rewrite_tac(@list.List([]))
  let t4553 = @term_syntax.parse_term("real_of_num(1)")
  let t4554 = @term_syntax.parse_term("(R : Real) + real_of_num(1)")
  let t4555 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(d : (Num, Real) -> Cart[Real, 2])"), t4554, t4553]), thm_store.get("AFFINE_CHAIN")))
  let t4572 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.x_choose_then(@term_syntax.parse_term("(d : (Num, Real) -> Cart[Real, 2])"))(@tactics.strip_assume_tac)(thm_store.get("RTHETA_CHAIN"))), t4555), t4556), @tactics.disch_tac), t4559), t4560), @tactics.disch_tac), t4562), t4563), t4564), t4565), t4566), t4567), t4568), t4569), t4571)
  thm_store.set("PLATEAU_CHAIN", @tactics.prove(@term_syntax.parse_term("∀ R : Real, ∃ q : (Num, Real) -> Cart[Real, 2], q(0) == ((x : Real) => Cx(rtheta(x + (R + real_of_num(1)))) * Cx(rtheta(R + real_of_num(1) - x))) && (∀ n : Num, ∀ y : Real, has_vector_derivative((z : Cart[Real, Unit]) => q(n, drop(z)), q(SUC(n), y), at(lift(y))))"), t4572))
}

///|
/// ETA_CHAIN
fn step_282() -> Unit raise {
  let t4576 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), thm_store.get("eta"), @complexes.thm("CX_MUL")]))
  let t4575 = @simp.asm_rewrite_tac(@list.List([]))
  let t4574 = @tactics.exists_tac(@term_syntax.parse_term("(q : (Num, Real) -> Cart[Real, 2])"))
  let t4573 = @bool.spec(@term_syntax.parse_term("(R : Real)"), thm_store.get("PLATEAU_CHAIN"))
  let t4577 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.x_choose_then(@term_syntax.parse_term("(q : (Num, Real) -> Cart[Real, 2])"))(@tactics.strip_assume_tac)(t4573)), t4574), t4575), t4576)
  thm_store.set("ETA_CHAIN", @tactics.prove(@term_syntax.parse_term("∀ R : Real, ∃ q : (Num, Real) -> Cart[Real, 2], q(0) == ((x : Real) => Cx(eta(R, x))) && (∀ n : Num, ∀ y : Real, has_vector_derivative((z : Cart[Real, Unit]) => q(n, drop(z)), q(SUC(n), y), at(lift(y))))"), t4577))
}

///|
/// POLY_CHAIN
fn step_283() -> Unit raise {
  let t4594 = @simp.asm_rewrite_tac(@list.List([]))
  let t4593 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_DROP"), @class.thm("ETA_AX")]))
  let t4595 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t4593), t4594)
  let t4596 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t4595])
  let t4592 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => (x : Real) => (f : (Num, Cart[Real, Unit]) -> Cart[Real, 2])(n, lift(x))"))
  let t4590 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(f : (Num, Cart[Real, Unit]) -> Cart[Real, 2])"))(@tactics.strip_assume_tac))
  let t4589 = @meson.meson_tac(@list.List([]))
  let t4588 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t4585 = @drule.match_mp(@realanalysis.thm("HAS_VECTOR_DERIVATIVE_VECTOR_POLYNOMIAL_FUNCTION"))
  let t4587 = @tactics.first_assum(fn(x4586 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t4585(x4586))
  })
  let t4591 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4587), t4588), t4589), t4590])
  let t4581 = @simp.asm_rewrite_tac(@list.List([]))
  let t4578 = @term_syntax.parse_term("(P : (Cart[Real, Unit]) -> Cart[Real, 2])")
  let t4579 = @term_syntax.parse_term("(n : Num) => (Q : (Cart[Real, Unit]) -> Cart[Real, 2]) => (Q' : (Cart[Real, Unit]) -> Cart[Real, 2]) => ∀ x : Cart[Real, Unit], has_vector_derivative(Q, Q'(x), at(x))")
  let t4580 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(n : Num) => (Q : (Cart[Real, Unit]) -> Cart[Real, 2]) => vector_polynomial_function(Q)"), t4579, t4578]), @arith.thm("DEPENDENT_CHOICE_FIXED")))
  let t4597 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4580), t4581), @tactics.ants_tac), t4591), t4592), @tactics.conj_tac), t4596)
  thm_store.set("POLY_CHAIN", @tactics.prove(@term_syntax.parse_term("∀ P : (Cart[Real, Unit]) -> Cart[Real, 2], vector_polynomial_function(P) → (∃ e : (Num, Real) -> Cart[Real, 2], e(0) == ((x : Real) => P(lift(x))) && (∀ n : Num, ∀ y : Real, has_vector_derivative((z : Cart[Real, Unit]) => e(n, drop(z)), e(SUC(n), y), at(lift(y)))))"), t4597))
}

///|
/// ETAP_SCHWARTZ
fn step_284() -> Unit raise {
  let t4626 = @simp.rewrite_tac(@list.List([@complexes.thm("CX_MUL"), @complexes.thm("COMPLEX_MUL_LZERO"), @complexes.thm("CX_INJ")]))
  let t4625 = @simp.asm_rewrite_tac(@list.List([]))
  let t4627 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("ETA_SUPPORT")), t4625), @calc_rat.asm_real_arith_tac), t4626])
  let t4624 = @tactics.subgoal_then(@term_syntax.parse_term("eta((R : Real), (x : Real)) == real_of_num(0)"), (x4621 : @kernel.Thm) => @tactics.subst1_tac(x4621))
  let t4620 = @simp.asm_rewrite_tac(@list.List([]))
  let t4628 = @list.List([@calc_rat.asm_real_arith_tac, @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)")), @tactics.disch_tac), t4620), t4624), t4627)])
  let t4619 = @simp.asm_rewrite_tac(@list.List([]))
  let t4618 = @tactics.match_mp_tac(thm_store.get("CHAIN_SUPPORT"))
  let t4617 = @simp.rewrite_tac(@list.List([@realax.thm("real_gt")]))
  let t4616 = @simp.asm_rewrite_tac(@list.List([]))
  let t4615 = @tactics.exists_tac(@term_syntax.parse_term("(R : Real) + real_of_num(2)"))
  let t4614 = @tactics.match_mp_tac(thm_store.get("COMPACT_SUPPORT_SMOOTH_IMP_SCHWARTZ"))
  let t4612 = @simp.asm_rewrite_tac(@list.List([]))
  let t4613 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), t4612), @tactics.all_tac])
  let t4611 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Real) => Cx(eta((R : Real), x)) * (P : (Cart[Real, Unit]) -> Cart[Real, 2])(lift(x))) == (s : (Num, Real) -> Cart[Real, 2])(0)"), (x4608 : @kernel.Thm) => @tactics.subst1_tac(x4608))
  let t4607 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(s : (Num, Real) -> Cart[Real, 2])"))(@tactics.strip_assume_tac))
  let t4606 = @simp.asm_rewrite_tac(@list.List([]))
  let t4604 = @term_syntax.parse_term("(en : (Num, Real) -> Cart[Real, 2])")
  let t4605 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(q : (Num, Real) -> Cart[Real, 2])"), t4604]), thm_store.get("LEIBNIZ_CHAIN")))
  let t4600 = @drule.match_mp(thm_store.get("POLY_CHAIN"))
  let t4601 = @tactics.x_choose_then(@term_syntax.parse_term("(en : (Num, Real) -> Cart[Real, 2])"))(@tactics.strip_assume_tac)
  let t4603 = @tactics.first_assum(fn(x4602 : @kernel.Thm) -> @tactics.Tactic raise {
    t4601(t4600(x4602))
  })
  let t4598 = @bool.spec(@term_syntax.parse_term("(R : Real)"), thm_store.get("ETA_CHAIN"))
  let t4599 = @tactics.x_choose_then(@term_syntax.parse_term("(q : (Num, Real) -> Cart[Real, 2])"))(@tactics.strip_assume_tac)(t4598)
  let t4629 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4599), t4603), t4605), t4606), t4607), t4611), t4613), t4614), t4615), t4616), @tactics.conj_tac), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t4617), t4618), t4619), @tactics.conj_tac), t4628)
  thm_store.set("ETAP_SCHWARTZ", @tactics.prove(@term_syntax.parse_term("∀ R : Real, ∀ P : (Cart[Real, Unit]) -> Cart[Real, 2], real_of_num(0) <= R && vector_polynomial_function(P) → schwartz((x : Real) => Cx(eta(R, x)) * P(lift(x)))"), t4629))
}

///|
/// SCHWARTZ_CONT
fn step_285() -> Unit raise {
  let t4648 = @simp.rewrite_tac(@list.List([]))
  let t4647 = @tactics.first_x_assum(fn(x4645 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x4645
    @simp.rewrite_tac(@list.List([th]))
  })
  let t4644 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("LIFT_DROP"), @derivatives.thm("has_vector_derivative"), @int.arith_rule(@term_syntax.parse_term("SUC(0) == 1"))]))
  let t4639 = @term_syntax.parse_term("drop((x : Cart[Real, Unit]))")
  let t4640 = @list.List([@term_syntax.parse_term("0"), t4639])
  let t4643 = @tactics.first_x_assum(fn(x4642 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x4641 : @kernel.Thm) => @bool.specl(t4640, x4641))(x4642))
  })
  let t4635 = @tactics.exists_tac(@term_syntax.parse_term("(h' : Cart[Real, Unit]) => op_pct(drop(h'), (d : (Num, Real) -> Cart[Real, 2])(1, drop((x : Cart[Real, Unit]))))"))
  let t4634 = @simp.rewrite_tac(@list.List([@derivatives.thm("differentiable")]))
  let t4633 = @tactics.match_mp_tac(@derivatives.thm("DIFFERENTIABLE_IMP_CONTINUOUS_AT"))
  let t4632 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, Unit])"))
  let t4631 = @tactics.match_mp_tac(@topology.thm("CONTINUOUS_AT_IMP_CONTINUOUS_ON"))
  let t4630 = @tactics.repeat_tac(@tactics.strip_tac)
  let t4649 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("schwartz")])), t4630), t4631), t4632), @tactics.disch_tac), t4633), t4634), t4635), t4643), t4644), t4647), t4648)
  thm_store.set("SCHWARTZ_CONT", @tactics.prove(@term_syntax.parse_term("∀ h : (Real) -> Cart[Real, 2], schwartz(h) → continuous_on((z : Cart[Real, Unit]) => h(drop(z)), UNIV)"), t4649))
}

///|
/// SCHWARTZ_BOUNDED
fn step_286() -> Unit raise {
  let t4671 = @simp.asm_rewrite_tac(@list.List([@realax.thm("real_pow"), @realax.thm("REAL_MUL_LID")]))
  let t4667 = @term_syntax.parse_term("(x : Real)")
  let t4670 = @tactics.first_x_assum(fn(x4669 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x4668 : @kernel.Thm) => @bool.spec(t4667, x4668))(x4669))
  })
  let t4663 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t4662 = @tactics.exists_tac(@term_syntax.parse_term("(B : Real)"))
  let t4659 = @term_syntax.parse_term("(B : Real)")
  let t4661 = @tactics.disch_then((x4660 : @kernel.Thm) => @tactics.x_choose_tac(t4659, x4660))
  let t4654 = @term_syntax.parse_term("0")
  let t4655 = @list.List([@term_syntax.parse_term("0"), t4654])
  let t4658 = @tactics.first_x_assum(fn(x4657 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x4656 : @kernel.Thm) => @bool.specl(t4655, x4656))(x4657))
  })
  let t4650 = @tactics.repeat_tac(@tactics.strip_tac)
  let t4672 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("schwartz")])), t4650), t4658), t4661), t4662), t4663), t4670), t4671)
  thm_store.set("SCHWARTZ_BOUNDED", @tactics.prove(@term_syntax.parse_term("∀ h : (Real) -> Cart[Real, 2], schwartz(h) → (∃ B : Real, ∀ x : Real, norm(h(x)) <= B)"), t4672))
}

///|
/// SCHWARTZ_L2
fn step_287() -> Unit raise {
  let t4719 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("NORM_POS_LE")]))
  let t4718 = @tactics.match_mp_tac(@real.thm("REAL_LE_RMUL"))
  let t4717 = @list.List([@simp.rewrite_tac(@list.List([@realarith.thm("REAL_POW_2")])), @tactics.all_tac])
  let t4716 = @tactics.subgoal_then(@term_syntax.parse_term("pow(norm((h : (Real) -> Cart[Real, 2])(drop((z : Cart[Real, Unit])))), 2) == norm(h(drop(z))) * norm(h(drop(z)))"), (x4713 : @kernel.Thm) => @tactics.subst1_tac(x4713))
  let t4712 = @simp.rewrite_tac(@list.List([@transcendentals.thm("RPOW_POW")]))
  let t4711 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_LIFT"), @vectors.thm("DROP_CMUL"), @vectors.thm("LIFT_DROP"), @transcendentals.thm("REAL_ABS_RPOW"), @vectors.thm("REAL_ABS_NORM")]))
  let t4720 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, Unit])")), @tactics.disch_tac), t4711), t4712), t4716), t4717), t4718), t4719)
  let t4710 = @simp.rewrite_tac(@list.List([@integration.thm("ABSOLUTELY_INTEGRABLE_IMP_INTEGRABLE")]))
  let t4709 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t4706 = @drule.match_mp(@integration.thm("ABSOLUTELY_INTEGRABLE_NORM"))
  let t4708 = @tactics.first_assum(fn(x4707 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t4706(x4707))
  })
  let t4721 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@integration.thm("INTEGRABLE_CMUL")), t4708), t4709), t4710)
  let t4701 = @simp.asm_rewrite_tac(@list.List([]))
  let t4702 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@measure.thm("MEASURABLE_ON_NORM")), t4701), @calc_rat.real_arith_tac])
  let t4722 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("MEASURABLE_ON_LIFT_RPOW")), @tactics.conj_tac), t4702), t4721, t4720])
  let t4700 = @tactics.repeat_tac(@tactics.conj_tac)
  let t4699 = @tactics.exists_tac(@term_syntax.parse_term("(z : Cart[Real, Unit]) => op_pct((B : Real), lift(norm((h : (Real) -> Cart[Real, 2])(drop(z)))))"))
  let t4698 = @tactics.match_mp_tac(@measure.thm("MEASURABLE_BOUNDED_BY_INTEGRABLE_IMP_INTEGRABLE"))
  let t4697 = @simp.asm_rewrite_tac(@list.List([]))
  let t4696 = @simp.rewrite_tac(@list.List([@lpspaces.thm("lspace"), @sets.thm("IN_ELIM_THM")]))
  let t4694 = @simp.asm_rewrite_tac(@list.List([]))
  let t4695 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@measure.thm("CONTINUOUS_IMP_MEASURABLE_ON")), t4694), @tactics.all_tac])
  let t4693 = @tactics.subgoal_then(@term_syntax.parse_term("measurable_on((z : Cart[Real, Unit]) => (h : (Real) -> Cart[Real, 2])(drop(z)), UNIV)"), (x4690 : @kernel.Thm) => @tactics.assume_tac(x4690))
  let t4687 = @drule.match_mp(thm_store.get("SCHWARTZ_ABSINT"))
  let t4689 = @tactics.first_assum(fn(x4688 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.assume_tac)(t4687(x4688))
  })
  let t4681 = @drule.match_mp(thm_store.get("SCHWARTZ_BOUNDED"))
  let t4679 = @term_syntax.parse_term("(B : Real)")
  let t4683 = @tactics.first_assum(fn(x4682 : @kernel.Thm) -> @tactics.Tactic raise {
    ((x4680 : @kernel.Thm) => @tactics.x_choose_tac(t4679, x4680))(t4681(x4682))
  })
  let t4676 = @drule.match_mp(thm_store.get("SCHWARTZ_CONT"))
  let t4678 = @tactics.first_assum(fn(x4677 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.assume_tac)(t4676(x4677))
  })
  let t4723 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4678), t4683), t4689), t4693), t4695), t4696), t4697), t4698), t4699), t4700), t4722)
  thm_store.set("SCHWARTZ_L2", @tactics.prove(@term_syntax.parse_term("∀ h : (Real) -> Cart[Real, 2], schwartz(h) → IN((z : Cart[Real, Unit]) => h(drop(z)), lspace(UNIV, real_of_num(2)))"), t4723))
}

///|
/// LNORM_SUPPORTED
fn step_288() -> Unit raise {
  let t4736 = @simp.asm_simp_tac(@list.List([@vectors.thm("NORM_0"), @transcendentals.thm("RPOW_ZERO"), @real.thm("REAL_LT_IMP_NZ"), @vectors.thm("LIFT_NUM")]))
  let t4735 = @simp.rewrite_tac(@list.List([]))
  let t4734 = @simp.rewrite_tac(@list.List([]))
  let t4733 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, Unit])"))
  let t4732 = @tactics.match_mp_tac(@integration.thm("INTEGRAL_EQ"))
  let t4731 = @tactics.disch_then(fn(x4730 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.subst1_tac)(@equal.sym(x4730))
  })
  let t4725 = @term_syntax.parse_term("(s : (Cart[Real, Unit]) -> Bool)")
  let t4726 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Cart[Real, Unit]) => lift(rpow(norm((phi : (Cart[Real, Unit]) -> Cart[Real, 2])(x)), (p : Real)))"), t4725]), @integration.thm("INTEGRAL_RESTRICT_UNIV")))
  let t4724 = @simp.rewrite_tac(@list.List([@lpspaces.thm("lnorm")]))
  let t4737 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4724), @tactics.ap_thm_tac), @tactics.ap_term_tac), @tactics.ap_term_tac), t4726), t4731), t4732), t4733), @tactics.disch_tac), t4734), @class.cond_cases_tac), t4735), t4736)
  thm_store.set("LNORM_SUPPORTED", @tactics.prove(@term_syntax.parse_term("∀ phi : (Cart[Real, Unit]) -> Cart[Real, 2], ∀ s : (Cart[Real, Unit]) -> Bool, ∀ p : Real, real_of_num(0) < p && (∀ x : Cart[Real, Unit], !IN(x, s) → phi(x) == vec(0)) → lnorm(UNIV, p, phi) == lnorm(s, p, phi)"), t4737))
}

///|
/// LSPACE_APPROXIMATE_SCHWARTZ
fn step_289() -> Unit raise {
  let t4868 = @term_syntax.parse_term("drop((x : Cart[Real, Unit]))")
  let t4869 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("abs((R : Real))"), t4868]), thm_store.get("ETA_BOUNDS")))
  let t4867 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_POS_LE")]))
  let t4866 = @tactics.match_mp_tac(@real.thm("REAL_LE_RMUL"))
  let t4865 = @simp.gen_rewrite_tac(fn(x4862 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s4863 = @equal.rand_conv(x4862)
    fn(x4864 : @kernel.Term) -> @kernel.Thm raise {
      s4863(x4864)
    }
  }, @list.List([@equal.gsym(@realax.thm("REAL_MUL_LID"))]))
  let t4861 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_MUL"), @complexes.thm("COMPLEX_NORM_CX")]))
  let t4870 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, Unit])")), @tactics.disch_tac), t4861), t4865), t4866), t4867), t4869), @calc_rat.real_arith_tac)
  let t4860 = @simp.asm_rewrite_tac(@list.List([@sets.thm("SUBSET_UNIV")]))
  let t4859 = @tactics.exists_tac(@term_syntax.parse_term("(UNIV : (Cart[Real, Unit]) -> Bool)"))
  let t4858 = @tactics.match_mp_tac(@lpspaces.thm("LSPACE_SUBSET"))
  let t4857 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= real_of_num(2)"))]))
  let t4871 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@lpspaces.thm("LSPACE_SUB")), t4857), t4858), t4859), t4860)
  let t4856 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= real_of_num(2)"))]))
  let t4855 = @tactics.match_mp_tac(@lpspaces.thm("LSPACE_SUB"))
  let t4853 = @simp.asm_rewrite_tac(@list.List([]))
  let t4852 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_SUB_LDISTRIB")]))
  let t4851 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, Unit])"))
  let t4854 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), t4851), t4852), t4853), @vectors.vector_arith_tac), @tactics.all_tac])
  let t4850 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Cart[Real, Unit]) => Cx(eta(abs((R : Real)), drop(x))) * ((g : (Cart[Real, Unit]) -> Cart[Real, 2])(x) - (P : (Cart[Real, Unit]) -> Cart[Real, 2])(x))) == ((x : Cart[Real, Unit]) => g(x) - Cx(eta(abs(R), drop(x))) * P(x))"), (x4847 : @kernel.Thm) => @tactics.subst1_tac(x4847))
  let t4846 = @simp.asm_rewrite_tac(@list.List([@sets.thm("SUBSET_UNIV")]))
  let t4845 = @tactics.exists_tac(@term_syntax.parse_term("(UNIV : (Cart[Real, Unit]) -> Bool)"))
  let t4872 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@lpspaces.thm("LSPACE_SUBSET")), t4845), t4846), t4850), t4854), t4855), t4856), t4871, t4870])
  let t4844 = @tactics.repeat_tac(@tactics.conj_tac)
  let t4843 = @simp.rewrite_tac(@list.List([@integration.thm("NEGLIGIBLE_EMPTY"), @sets.thm("DIFF_EMPTY"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= real_of_num(2)"))]))
  let t4842 = @tactics.exists_tac(@term_syntax.parse_term("({} : (Cart[Real, Unit]) -> Bool)"))
  let t4841 = @tactics.match_mp_tac(@lpspaces.thm("LNORM_MONO"))
  let t4840 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_LT_IMP_LE")]))
  let t4839 = @tactics.exists_tac(@term_syntax.parse_term("lnorm((s : (Cart[Real, Unit]) -> Bool), real_of_num(2), (x : Cart[Real, Unit]) => (g : (Cart[Real, Unit]) -> Cart[Real, 2])(x) - (P : (Cart[Real, Unit]) -> Cart[Real, 2])(x))"))
  let t4838 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t4835 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_VEC_0"), @complexes.thm("COMPLEX_MUL_LZERO")]))
  let t4834 = @tactics.pop_assum((x4831 : @kernel.Thm) => @tactics.mp_tac(x4831))
  let t4830 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_POS"), @vectors.thm("NORM_REAL"), @equal.gsym(@vectors.thm("drop"))]))
  let t4836 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("ETA_SUPPORT")), t4830), t4834), @calc_rat.real_arith_tac), t4835])
  let t4829 = @tactics.subgoal_then(@term_syntax.parse_term("eta(abs((R : Real)), drop((x : Cart[Real, Unit]))) == real_of_num(0)"), (x4826 : @kernel.Thm) => @tactics.subst1_tac(x4826))
  let t4825 = @simp.rewrite_tac(@list.List([@topology.thm("IN_INTERVAL_1"), @vectors.thm("LIFT_DROP")]))
  let t4824 = @simp.expand_tac("s")
  let t4823 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, Unit])"))
  let t4822 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < real_of_num(2)"))]))
  let t4837 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("LNORM_SUPPORTED")), t4822), t4823), t4824), t4825), @tactics.disch_tac), t4829), t4836), @tactics.all_tac])
  let t4821 = @tactics.subgoal_then(@term_syntax.parse_term("lnorm(UNIV, real_of_num(2), (x : Cart[Real, Unit]) => Cx(eta(abs((R : Real)), drop(x))) * ((g : (Cart[Real, Unit]) -> Cart[Real, 2])(x) - (P : (Cart[Real, Unit]) -> Cart[Real, 2])(x))) == lnorm((s : (Cart[Real, Unit]) -> Bool), real_of_num(2), (x : Cart[Real, Unit]) => Cx(eta(abs(R), drop(x))) * (g(x) - P(x)))"), (x4818 : @kernel.Thm) => @tactics.subst1_tac(x4818))
  let t4816 = @simp.asm_rewrite_tac(@list.List([]))
  let t4815 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_SUB_LDISTRIB")]))
  let t4814 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, Unit])"))
  let t4817 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), t4814), t4815), t4816), @vectors.vector_arith_tac), @tactics.all_tac])
  let t4813 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Cart[Real, Unit]) => (g : (Cart[Real, Unit]) -> Cart[Real, 2])(x) - Cx(eta(abs((R : Real)), drop(x))) * (P : (Cart[Real, Unit]) -> Cart[Real, 2])(x)) == ((x : Cart[Real, Unit]) => Cx(eta(abs(R), drop(x))) * (g(x) - P(x)))"), (x4810 : @kernel.Thm) => @tactics.subst1_tac(x4810))
  let t4809 = @simp.asm_rewrite_tac(@list.List([]))
  let t4808 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) < (e : Real) / real_of_num(2) && (b : Real) <= e / real_of_num(2) → a + b < e")))
  let t4806 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= real_of_num(2)"))]))
  let t4805 = @tactics.match_mp_tac(@lpspaces.thm("LSPACE_SUB"))
  let t4803 = @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= real_of_num(2)"))
  let t4804 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) <= real_of_num(2)")), t4803]))
  let t4802 = @tactics.match_mp_tac(@lpspaces.thm("LNORM_TRIANGLE"))
  let t4801 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @vectors.vector_arith_tac), @tactics.all_tac])
  let t4807 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("((x : Cart[Real, Unit]) => (f : (Cart[Real, Unit]) -> Cart[Real, 2])(x) - Cx(eta(abs((R : Real)), drop(x))) * (P : (Cart[Real, Unit]) -> Cart[Real, 2])(x)) == ((x : Cart[Real, Unit]) => ((x : Cart[Real, Unit]) => f(x) - (g : (Cart[Real, Unit]) -> Cart[Real, 2])(x))(x) + ((x : Cart[Real, Unit]) => g(x) - Cx(eta(abs(R), drop(x))) * P(x))(x))"), (x4798 : @kernel.Thm) => @tactics.subst1_tac(x4798)), t4801), t4802), t4804), @tactics.conj_tac), t4805), t4806), @tactics.all_tac])
  let t4797 = @tactics.exists_tac(@term_syntax.parse_term("lnorm(UNIV, real_of_num(2), (x : Cart[Real, Unit]) => (f : (Cart[Real, Unit]) -> Cart[Real, 2])(x) - (g : (Cart[Real, Unit]) -> Cart[Real, 2])(x)) + lnorm(UNIV, real_of_num(2), (x : Cart[Real, Unit]) => g(x) - Cx(eta(abs((R : Real)), drop(x))) * (P : (Cart[Real, Unit]) -> Cart[Real, 2])(x))"))
  let t4796 = @tactics.match_mp_tac(@realarith.thm("REAL_LET_TRANS"))
  let t4792 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_ABS_POS")]))
  let t4791 = @tactics.match_mp_tac(thm_store.get("ETAP_SCHWARTZ"))
  let t4793 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SCHWARTZ_L2")), t4791), t4792)
  let t4794 = @list.List([@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @vectors.thm("LIFT_DROP")])), t4793])
  let t4795 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("((x : Cart[Real, Unit]) => Cx(eta(abs((R : Real)), drop(x))) * (P : (Cart[Real, Unit]) -> Cart[Real, 2])(x)) == ((z : Cart[Real, Unit]) => ((x : Real) => Cx(eta(abs(R), x)) * P(lift(x)))(drop(z)))"), (x4788 : @kernel.Thm) => @tactics.subst1_tac(x4788)), t4794), @tactics.all_tac])
  let t4787 = @tactics.subgoal_then(@term_syntax.parse_term("IN((x : Cart[Real, Unit]) => Cx(eta(abs((R : Real)), drop(x))) * (P : (Cart[Real, Unit]) -> Cart[Real, 2])(x), lspace(UNIV, real_of_num(2)))"), (x4784 : @kernel.Thm) => @tactics.assume_tac(x4784))
  let t4779 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_VEC_0"), @complexes.thm("COMPLEX_MUL_RZERO")]))
  let t4780 = @list.List([@tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), @calc_rat.asm_real_arith_tac), t4779])
  let t4781 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(g : (Cart[Real, Unit]) -> Cart[Real, 2])((x : Cart[Real, Unit])) == vec(0)"), (x4776 : @kernel.Thm) => @tactics.subst1_tac(x4776)), t4780)
  let t4774 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_LID")]))
  let t4773 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_REAL"), @equal.gsym(@vectors.thm("drop"))]))
  let t4772 = @tactics.pop_assum((x4769 : @kernel.Thm) => @tactics.mp_tac(x4769))
  let t4775 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("ETA_ONE")), t4772), t4773), @calc_rat.real_arith_tac), t4774])
  let t4782 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("eta(abs((R : Real)), drop((x : Cart[Real, Unit]))) == real_of_num(1)"), (x4766 : @kernel.Thm) => @tactics.subst1_tac(x4766)), t4775), t4781])
  let t4765 = @class.asm_cases_tac(@term_syntax.parse_term("norm((x : Cart[Real, Unit])) <= abs((R : Real))"))
  let t4783 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, Unit])")), t4765), t4782), @tactics.all_tac])
  let t4764 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Cart[Real, Unit], Cx(eta(abs((R : Real)), drop(x))) * (g : (Cart[Real, Unit]) -> Cart[Real, 2])(x) == g(x)"), (x4761 : @kernel.Thm) => @tactics.assume_tac(x4761))
  let t4760 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_DROP")]))
  let t4758 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_ABS_POS")]))
  let t4759 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("ETAP_SCHWARTZ")), t4758), @tactics.all_tac])
  let t4757 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real) => Cx(eta(abs((R : Real)), x)) * (P : (Cart[Real, Unit]) -> Cart[Real, 2])(lift(x))"))
  let t4756 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(P : (Cart[Real, Unit]) -> Cart[Real, 2])"))(@tactics.strip_assume_tac))
  let t4754 = @simp.asm_rewrite_tac(@list.List([@sets.thm("SUBSET_UNIV")]))
  let t4753 = @tactics.exists_tac(@term_syntax.parse_term("(UNIV : (Cart[Real, Unit]) -> Bool)"))
  let t4752 = @tactics.match_mp_tac(@lpspaces.thm("LSPACE_SUBSET"))
  let t4755 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@misc.thm("REAL_HALF"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) <= real_of_num(2)"))])), t4752), t4753), t4754), @tactics.all_tac])
  let t4748 = @term_syntax.parse_term("(e : Real) / real_of_num(2)")
  let t4749 = @term_syntax.parse_term("real_of_num(2)")
  let t4750 = @term_syntax.parse_term("(s : (Cart[Real, Unit]) -> Bool)")
  let t4751 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(g : (Cart[Real, Unit]) -> Cart[Real, 2])"), t4750, t4749, t4748]), @lpspaces.thm("LSPACE_APPROXIMATE_VECTOR_POLYNOMIAL_FUNCTION")))
  let t4746 = @simp.rewrite_tac(@list.List([@topology.thm("BOUNDED_INTERVAL"), @measure.thm("MEASURABLE_INTERVAL"), @measure.thm("LEBESGUE_MEASURABLE_INTERVAL")]))
  let t4747 = @list.List([@tactics.then_tac(@simp.expand_tac("s"), t4746), @tactics.all_tac])
  let t4745 = @tactics.subgoal_then(@term_syntax.parse_term("bounded((s : (Cart[Real, Unit]) -> Bool)) && measurable(s) && lebesgue_measurable(s)"), @tactics.strip_assume_tac)
  let t4744 = @simp.abbrev_tac(@term_syntax.parse_term("(s : (Cart[Real, Unit]) -> Bool) == interval([(lift(-(abs((R : Real)) + real_of_num(2))), lift(abs(R) + real_of_num(2)))])"))
  let t4742 = @tactics.x_choose_then(@term_syntax.parse_term("(R : Real)"))(@tactics.strip_assume_tac)
  let t4743 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(g : (Cart[Real, Unit]) -> Cart[Real, 2])"))(t4742))
  let t4741 = @simp.asm_rewrite_tac(@list.List([@misc.thm("REAL_HALF"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < real_of_num(2)"))]))
  let t4738 = @term_syntax.parse_term("(e : Real) / real_of_num(2)")
  let t4739 = @term_syntax.parse_term("real_of_num(2)")
  let t4740 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Cart[Real, Unit]) -> Cart[Real, 2])"), t4739, t4738]), thm_store.get("LSPACE_APPROXIMATE_COMPACT_SUPPORT")))
  let t4873 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4740), t4741), t4743), t4744), t4745), t4747), t4751), @tactics.ants_tac), t4755), t4756), t4757), @tactics.conj_tac), t4759), t4760), t4764), t4783), t4787), t4795), t4796), t4797), @tactics.conj_tac), t4807), t4808), t4809), t4813), t4817), t4821), t4837), t4838), t4839), t4840), t4841), t4842), t4843), t4844), t4872)
  thm_store.set("LSPACE_APPROXIMATE_SCHWARTZ", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Cart[Real, 2], IN(f, lspace(UNIV, real_of_num(2))) → (∀ e : Real, real_of_num(0) < e → (∃ h : (Real) -> Cart[Real, 2], schwartz(h) && lnorm(UNIV, real_of_num(2), (x : Cart[Real, Unit]) => f(x) - ((z : Cart[Real, Unit]) => h(drop(z)))(x)) < e))"), t4873))
}

///|
/// SCHWARTZ_ADD
fn step_290() -> Unit raise {
  let t4913 = @simp.asm_rewrite_tac(@list.List([]))
  let t4914 = @tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_ADD2")), t4913)
  let t4911 = @tactics.conv_tac(@vectors.norm_arith)
  let t4910 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_POS")]))
  let t4912 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_POW_LE")), t4910), t4911])
  let t4909 = @tactics.match_mp_tac(@real.thm("REAL_LE_LMUL"))
  let t4915 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_ADD_LDISTRIB"))])), t4909), @tactics.conj_tac), t4912), t4914])
  let t4908 = @tactics.exists_tac(@term_syntax.parse_term("pow(abs((x : Real)), (k : Num)) * norm((d : (Num, Real) -> Cart[Real, 2])((m : Num), x)) + pow(abs(x), k) * norm((e : (Num, Real) -> Cart[Real, 2])(m, x))"))
  let t4907 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t4906 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t4905 = @tactics.exists_tac(@term_syntax.parse_term("(B1 : Real) + (B2 : Real)"))
  let t4902 = @term_syntax.parse_term("(B2 : Real)")
  let t4904 = @tactics.disch_then((x4903 : @kernel.Thm) => @tactics.x_choose_tac(t4902, x4903))
  let t4899 = @term_syntax.parse_term("(B1 : Real)")
  let t4901 = @tactics.disch_then((x4900 : @kernel.Thm) => @tactics.x_choose_tac(t4899, x4900))
  let t4894 = @term_syntax.parse_term("(m : Num)")
  let t4895 = @list.List([@term_syntax.parse_term("(k : Num)"), t4894])
  let t4898 = @tactics.first_x_assum(fn(x4897 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x4896 : @kernel.Thm) => @bool.specl(t4895, x4896))(x4897))
  })
  let t4886 = @term_syntax.parse_term("(m : Num)")
  let t4887 = @list.List([@term_syntax.parse_term("(k : Num)"), t4886])
  let t4890 = @tactics.first_x_assum(fn(x4889 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x4888 : @kernel.Thm) => @bool.specl(t4887, x4888))(x4889))
  })
  let t4882 = @term_syntax.parse_term("(m : Num)")
  let t4916 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(k : Num)"), t4882])), t4890), t4898), t4901), t4904), t4905), t4906), t4907), t4908), @tactics.conj_tac), t4915)
  let t4881 = @simp.asm_rewrite_tac(@list.List([]))
  let t4880 = @tactics.match_mp_tac(@derivatives.thm("HAS_VECTOR_DERIVATIVE_ADD"))
  let t4917 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t4880), t4881)
  let t4918 = @list.List([@simp.asm_rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), t4917, t4916])
  let t4879 = @tactics.repeat_tac(@tactics.conj_tac)
  let t4878 = @simp.rewrite_tac(@list.List([]))
  let t4877 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => (x : Real) => (d : (Num, Real) -> Cart[Real, 2])(n, x) + (e : (Num, Real) -> Cart[Real, 2])(n, x)"))
  let t4875 = @tactics.x_choose_then(@term_syntax.parse_term("(e : (Num, Real) -> Cart[Real, 2])"))(@tactics.strip_assume_tac)
  let t4876 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.x_choose_then(@term_syntax.parse_term("(d : (Num, Real) -> Cart[Real, 2])"))(@tactics.strip_assume_tac), t4875))
  let t4874 = @simp.rewrite_tac(@list.List([thm_store.get("schwartz")]))
  let t4919 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t4874), t4876), t4877), t4878), t4879), t4918)
  thm_store.set("SCHWARTZ_ADD", @tactics.prove(@term_syntax.parse_term("∀ h1 : (Real) -> Cart[Real, 2], ∀ h2 : (Real) -> Cart[Real, 2], schwartz(h1) && schwartz(h2) → schwartz((x : Real) => h1(x) + h2(x))"), t4919))
}

///|
/// SCHWARTZ_NEG
fn step_291() -> Unit raise {
  let t4937 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_NEG")]))
  let t4936 = @tactics.x_gen_tac(@term_syntax.parse_term("(B : Real)"))
  let t4935 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t4930 = @term_syntax.parse_term("(m : Num)")
  let t4931 = @list.List([@term_syntax.parse_term("(k : Num)"), t4930])
  let t4934 = @tactics.first_x_assum(fn(x4933 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x4932 : @kernel.Thm) => @bool.specl(t4931, x4932))(x4933))
  })
  let t4926 = @term_syntax.parse_term("(m : Num)")
  let t4938 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(k : Num)"), t4926])), t4934), t4935), t4936), t4937)
  let t4925 = @simp.asm_rewrite_tac(@list.List([]))
  let t4924 = @tactics.match_mp_tac(@derivatives.thm("HAS_VECTOR_DERIVATIVE_NEG"))
  let t4939 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t4924), t4925)
  let t4940 = @list.List([@simp.asm_rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), t4939, t4938])
  let t4923 = @tactics.repeat_tac(@tactics.conj_tac)
  let t4922 = @simp.rewrite_tac(@list.List([]))
  let t4921 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => (x : Real) => -(d : (Num, Real) -> Cart[Real, 2])(n, x)"))
  let t4920 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d : (Num, Real) -> Cart[Real, 2])"))(@tactics.strip_assume_tac))
  let t4941 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("schwartz")]))), t4920), t4921), t4922), t4923), t4940)
  thm_store.set("SCHWARTZ_NEG", @tactics.prove(@term_syntax.parse_term("∀ h : (Real) -> Cart[Real, 2], schwartz(h) → schwartz((x : Real) => -h(x))"), t4941))
}

///|
/// SCHWARTZ_SUB
fn step_292() -> Unit raise {
  let t4947 = @simp.asm_simp_tac(@list.List([thm_store.get("SCHWARTZ_NEG")]))
  let t4948 = @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SCHWARTZ_ADD")), t4947)
  let t4946 = @tactics.conv_tac(@complexes.complex_ring)
  let t4949 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), t4946), t4948])
  let t4945 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Real) => (h1 : (Real) -> Cart[Real, 2])(x) - (h2 : (Real) -> Cart[Real, 2])(x)) == ((x : Real) => h1(x) + ((x : Real) => -h2(x))(x))"), (x4942 : @kernel.Thm) => @tactics.subst1_tac(x4942))
  let t4950 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4945), t4949)
  thm_store.set("SCHWARTZ_SUB", @tactics.prove(@term_syntax.parse_term("∀ h1 : (Real) -> Cart[Real, 2], ∀ h2 : (Real) -> Cart[Real, 2], schwartz(h1) && schwartz(h2) → schwartz((x : Real) => h1(x) - h2(x))"), t4950))
}

///|
/// SCHWARTZ_FOURIER_L2
fn step_293() -> Unit raise {
  let t4999 = @simp.asm_rewrite_tac(@list.List([]))
  let t4998 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_POS_LE")]))
  let t4997 = @tactics.match_mp_tac(@real.thm("REAL_LE_RMUL"))
  let t4996 = @list.List([@simp.rewrite_tac(@list.List([@realarith.thm("REAL_POW_2")])), @tactics.all_tac])
  let t4995 = @tactics.subgoal_then(@term_syntax.parse_term("pow(norm(fourier((f : (Real) -> Cart[Real, 2]), drop((z : Cart[Real, Unit])))), 2) == norm(fourier(f, drop(z))) * norm(fourier(f, drop(z)))"), (x4992 : @kernel.Thm) => @tactics.subst1_tac(x4992))
  let t4991 = @simp.rewrite_tac(@list.List([@transcendentals.thm("RPOW_POW")]))
  let t4990 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_LIFT"), @vectors.thm("DROP_CMUL"), @vectors.thm("LIFT_DROP"), @transcendentals.thm("REAL_ABS_RPOW"), @vectors.thm("REAL_ABS_NORM")]))
  let t5000 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, Unit])")), @tactics.disch_tac), t4990), t4991), t4995), t4996), t4997), t4998), t4999)
  let t4989 = @simp.rewrite_tac(@list.List([@integration.thm("ABSOLUTELY_INTEGRABLE_IMP_INTEGRABLE")]))
  let t4988 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t4985 = @drule.match_mp(@integration.thm("ABSOLUTELY_INTEGRABLE_NORM"))
  let t4987 = @tactics.first_assum(fn(x4986 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t4985(x4986))
  })
  let t5001 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@integration.thm("INTEGRABLE_CMUL")), t4987), t4988), t4989)
  let t4980 = @simp.asm_rewrite_tac(@list.List([]))
  let t4981 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@measure.thm("MEASURABLE_ON_NORM")), t4980), @calc_rat.real_arith_tac])
  let t5002 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("MEASURABLE_ON_LIFT_RPOW")), @tactics.conj_tac), t4981), t5001, t5000])
  let t4979 = @tactics.repeat_tac(@tactics.conj_tac)
  let t4978 = @tactics.exists_tac(@term_syntax.parse_term("(z : Cart[Real, Unit]) => op_pct((K : Real), lift(norm(fourier((f : (Real) -> Cart[Real, 2]), drop(z)))))"))
  let t4977 = @tactics.match_mp_tac(@measure.thm("MEASURABLE_BOUNDED_BY_INTEGRABLE_IMP_INTEGRABLE"))
  let t4976 = @simp.asm_rewrite_tac(@list.List([]))
  let t4975 = @simp.rewrite_tac(@list.List([@lpspaces.thm("lspace"), @sets.thm("IN_ELIM_THM")]))
  let t4973 = @simp.asm_rewrite_tac(@list.List([]))
  let t4972 = @tactics.match_mp_tac(thm_store.get("FOURIER_CONTINUOUS_ON"))
  let t4974 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@measure.thm("CONTINUOUS_IMP_MEASURABLE_ON")), t4972), t4973), @tactics.all_tac])
  let t4971 = @tactics.subgoal_then(@term_syntax.parse_term("measurable_on((z : Cart[Real, Unit]) => fourier((f : (Real) -> Cart[Real, 2]), drop(z)), UNIV)"), (x4968 : @kernel.Thm) => @tactics.assume_tac(x4968))
  let t4965 = @drule.match_mp(thm_store.get("SCHWARTZ_FHAT_ABSINT"))
  let t4967 = @tactics.first_assum(fn(x4966 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.assume_tac)(t4965(x4966))
  })
  let t4959 = @drule.match_mp(thm_store.get("FOURIER_BOUND_UNIFORM"))
  let t4957 = @term_syntax.parse_term("(K : Real)")
  let t4961 = @tactics.first_assum(fn(x4960 : @kernel.Thm) -> @tactics.Tactic raise {
    ((x4958 : @kernel.Thm) => @tactics.x_choose_tac(t4957, x4958))(t4959(x4960))
  })
  let t4954 = @drule.match_mp(thm_store.get("SCHWARTZ_ABSINT"))
  let t4956 = @tactics.first_assum(fn(x4955 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.assume_tac)(t4954(x4955))
  })
  let t5003 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4956), t4961), t4967), t4971), t4974), t4975), t4976), t4977), t4978), t4979), t5002)
  thm_store.set("SCHWARTZ_FOURIER_L2", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], schwartz(f) → IN((z : Cart[Real, Unit]) => fourier(f, drop(z)), lspace(UNIV, real_of_num(2)))"), t5003))
}

///|
/// PLANCHEREL_LNORM_SCHWARTZ
fn step_294() -> Unit raise {
  let t5013 = @simp.asm_rewrite_tac(@list.List([]))
  let t5012 = @tactics.match_mp_tac(thm_store.get("PARSEVAL_SCHWARTZ"))
  let t5011 = @simp.rewrite_tac(@list.List([@lpspaces.thm("lproduct")]))
  let t5010 = @simp.asm_simp_tac(@list.List([@equal.gsym(@lpspaces.thm("LPRODUCT_SELF_LNORM"))]))
  let t5009 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_INJ"))]))
  let t5008 = @simp.asm_simp_tac(@list.List([@lpspaces.thm("LNORM_POS_LE"), @calc_num.thm("ARITH")]))
  let t5007 = @tactics.exists_tac(@term_syntax.parse_term("2"))
  let t5006 = @tactics.match_mp_tac(@real.thm("REAL_POW_EQ"))
  let t5005 = @list.List([@simp.asm_simp_tac(@list.List([thm_store.get("SCHWARTZ_L2"), thm_store.get("SCHWARTZ_FOURIER_L2")])), @tactics.all_tac])
  let t5004 = @tactics.subgoal_then(@term_syntax.parse_term("IN((z : Cart[Real, Unit]) => (h : (Real) -> Cart[Real, 2])(drop(z)), lspace(UNIV, real_of_num(2))) && IN((z : Cart[Real, Unit]) => fourier(h, drop(z)), lspace(UNIV, real_of_num(2)))"), @tactics.strip_assume_tac)
  let t5014 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5004), t5005), t5006), t5007), t5008), t5009), t5010), t5011), t5012), t5013)
  thm_store.set("PLANCHEREL_LNORM_SCHWARTZ", @tactics.prove(@term_syntax.parse_term("∀ h : (Real) -> Cart[Real, 2], schwartz(h) → lnorm(UNIV, real_of_num(2), (z : Cart[Real, Unit]) => fourier(h, drop(z))) == lnorm(UNIV, real_of_num(2), (z : Cart[Real, Unit]) => h(drop(z)))"), t5014))
}

///|
/// SCHWARTZ_MOD_INT
fn step_295() -> Unit raise {
  let t5018 = @simp.asm_rewrite_tac(@list.List([]))
  let t5017 = @tactics.match_mp_tac(thm_store.get("SCHWARTZ_ABSINT"))
  let t5016 = @tactics.match_mp_tac(thm_store.get("FOURIER_MODULATION_ABSINT"))
  let t5015 = @tactics.match_mp_tac(@integration.thm("ABSOLUTELY_INTEGRABLE_IMP_INTEGRABLE"))
  let t5019 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5015), t5016), t5017), t5018)
  thm_store.set("SCHWARTZ_MOD_INT", @tactics.prove(@term_syntax.parse_term("∀ h : (Real) -> Cart[Real, 2], ∀ y : Real, schwartz(h) → integrable_on((x : Cart[Real, Unit]) => cexp(-(ii * (Cx(y) * Cx(drop(x))))) * h(drop(x)), UNIV)"), t5019))
}

///|
/// FOURIER_SUB_SCHWARTZ
fn step_296() -> Unit raise {
  let t5068 = @tactics.conv_tac(@complexes.complex_ring)
  let t5066 = @simp.simp_tac(@list.List([]))
  let t5065 = @simp.asm_rewrite_tac(@list.List([]))
  let t5067 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SCHWARTZ_MOD_INT")), t5065), t5066])
  let t5059 = @drule.part_match(fn(x5058 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x5058))
  }, thm_store.get("FOURIER_LMUL"))
  let t5069 = @list.List([@tactics.thenl(@tactics.then_tac(fn(x5064 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x5063 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x5061 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x5060 : @kernel.Term) -> @tactics.Tactic raise {
          (@tactics.mp_tac)(t5059(x5060))
        })(@equal.lhs(x5061))
      })((fn(x5062 : @tactics.Goal) -> @kernel.Term {
        x5062.1
      })(x5063))
    })(x5064)(x5064)
  }, @tactics.ants_tac), t5067), t5068])
  let t5054 = @tactics.subgoal_then(@term_syntax.parse_term("fourier((x : Real) => -Cx(real_of_num(1)) * (h2 : (Real) -> Cart[Real, 2])(x), (y : Real)) == -Cx(real_of_num(1)) * fourier(h2, y)"), (x5051 : @kernel.Thm) => @tactics.subst1_tac(x5051))
  let t5049 = @tactics.disch_then((x5046 : @kernel.Thm) => @tactics.subst1_tac(x5046))
  let t5042 = @simp.asm_rewrite_tac(@list.List([]))
  let t5041 = @tactics.match_mp_tac(thm_store.get("SCHWARTZ_MOD_INT"))
  let t5043 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@canal.thm("INTEGRABLE_COMPLEX_LMUL")), t5041), t5042)
  let t5040 = @tactics.conv_tac(@complexes.complex_ring)
  let t5044 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @tactics.gen_tac), t5040), t5043])
  let t5045 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("((x : Cart[Real, Unit]) => cexp(-(ii * (Cx((y : Real)) * Cx(drop(x))))) * ((x : Real) => -Cx(real_of_num(1)) * (h2 : (Real) -> Cart[Real, 2])(x))(drop(x))) == ((x : Cart[Real, Unit]) => -Cx(real_of_num(1)) * ((x : Cart[Real, Unit]) => cexp(-(ii * (Cx(y) * Cx(drop(x))))) * h2(drop(x)))(x))"), (x5037 : @kernel.Thm) => @tactics.subst1_tac(x5037)), t5044)
  let t5036 = @simp.asm_rewrite_tac(@list.List([]))
  let t5050 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SCHWARTZ_MOD_INT")), t5036), t5045])), t5049])
  let t5030 = @drule.part_match(fn(x5029 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x5029))
  }, thm_store.get("FOURIER_ADD"))
  let t5024 = @tactics.conv_tac(@complexes.complex_ring)
  let t5025 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), t5024), @tactics.all_tac])
  let t5023 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Real) => (h1 : (Real) -> Cart[Real, 2])(x) - (h2 : (Real) -> Cart[Real, 2])(x)) == ((x : Real) => h1(x) + ((x : Real) => -Cx(real_of_num(1)) * h2(x))(x))"), (x5020 : @kernel.Thm) => @tactics.subst1_tac(x5020))
  let t5070 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), @tactics.gen_tac), t5023), t5025), fn(x5035 : @tactics.Goal) -> @tactics.Goalstate raise {
    (fn(x5034 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x5032 : @kernel.Term) -> @tactics.Tactic raise {
        (fn(x5031 : @kernel.Term) -> @tactics.Tactic raise {
          (@tactics.mp_tac)(t5030(x5031))
        })(@equal.lhs(x5032))
      })((fn(x5033 : @tactics.Goal) -> @kernel.Term {
        x5033.1
      })(x5034))
    })(x5035)(x5035)
  }), @tactics.ants_tac), t5050), t5054), t5069)
  thm_store.set("FOURIER_SUB_SCHWARTZ", @tactics.prove(@term_syntax.parse_term("∀ h1 : (Real) -> Cart[Real, 2], ∀ h2 : (Real) -> Cart[Real, 2], schwartz(h1) && schwartz(h2) → (∀ y : Real, fourier((x : Real) => h1(x) - h2(x), y) == fourier(h1, y) - fourier(h2, y))"), t5070))
}

///|
/// LNORM_TRIANGLE_SUB
fn step_297() -> Unit raise {
  let t5077 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= real_of_num(2)"))]))
  let t5076 = @tactics.match_mp_tac(@lpspaces.thm("LSPACE_SUB"))
  let t5075 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) <= real_of_num(2)"))]))
  let t5078 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@lpspaces.thm("LNORM_TRIANGLE")), t5075), @tactics.conj_tac), t5076), t5077)
  let t5079 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @vectors.vector_arith_tac), t5078])
  let t5074 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Cart[Real, M]) => (a : (Cart[Real, M]) -> Cart[Real, N])(x) - (c : (Cart[Real, M]) -> Cart[Real, N])(x)) == ((x : Cart[Real, M]) => ((x : Cart[Real, M]) => a(x) - (b : (Cart[Real, M]) -> Cart[Real, N])(x))(x) + ((x : Cart[Real, M]) => b(x) - c(x))(x))"), (x5071 : @kernel.Thm) => @tactics.subst1_tac(x5071))
  let t5080 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5074), t5079)
  thm_store.set("LNORM_TRIANGLE_SUB", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, M]) -> Bool, ∀ a : (Cart[Real, M]) -> Cart[Real, N], ∀ b : (Cart[Real, M]) -> Cart[Real, N], ∀ c : (Cart[Real, M]) -> Cart[Real, N], IN(a, lspace(s, real_of_num(2))) && IN(b, lspace(s, real_of_num(2))) && IN(c, lspace(s, real_of_num(2))) → lnorm(s, real_of_num(2), (x : Cart[Real, M]) => a(x) - c(x)) <= lnorm(s, real_of_num(2), (x : Cart[Real, M]) => a(x) - b(x)) + lnorm(s, real_of_num(2), (x : Cart[Real, M]) => b(x) - c(x))"), t5080))
}

///|
/// LNORM_REV
fn step_298() -> Unit raise {
  let t5103 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t5102 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(l : Real) == (m : Real) → m <= (r : Real) → l <= r")))
  let t5101 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("LNORM_SUB_SYM")])), @tactics.all_tac])
  let t5100 = @tactics.subgoal_then(@term_syntax.parse_term("lnorm((s : (Cart[Real, M]) -> Bool), real_of_num(2), (x : Cart[Real, M]) => (b : (Cart[Real, M]) -> Cart[Real, N])(x) - (a : (Cart[Real, M]) -> Cart[Real, N])(x)) == lnorm(s, real_of_num(2), (x : Cart[Real, M]) => a(x) - b(x))"), (x5097 : @kernel.Thm) => @tactics.subst1_tac(x5097))
  let t5095 = @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= real_of_num(2)"))
  let t5096 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) <= real_of_num(2)")), @lpspaces.thm("LSPACE_SUB"), t5095]))
  let t5092 = @term_syntax.parse_term("(x : Cart[Real, M]) => (b : (Cart[Real, M]) -> Cart[Real, N])(x) - (a : (Cart[Real, M]) -> Cart[Real, N])(x)")
  let t5093 = @term_syntax.parse_term("(a : (Cart[Real, M]) -> Cart[Real, N])")
  let t5094 = @term_syntax.parse_term("real_of_num(2)")
  let t5104 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(s : (Cart[Real, M]) -> Bool)"), t5094, t5093, t5092]), @lpspaces.thm("LNORM_TRIANGLE"))), t5096), t5100), t5101), t5102), @tactics.ap_term_tac), t5103), @vectors.vector_arith_tac)
  let t5091 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t5090 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(l : Real) == (m : Real) → m <= (r : Real) → l <= r")))
  let t5088 = @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= real_of_num(2)"))
  let t5089 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) <= real_of_num(2)")), @lpspaces.thm("LSPACE_SUB"), t5088]))
  let t5085 = @term_syntax.parse_term("(x : Cart[Real, M]) => (a : (Cart[Real, M]) -> Cart[Real, N])(x) - (b : (Cart[Real, M]) -> Cart[Real, N])(x)")
  let t5086 = @term_syntax.parse_term("(b : (Cart[Real, M]) -> Cart[Real, N])")
  let t5087 = @term_syntax.parse_term("real_of_num(2)")
  let t5105 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(s : (Cart[Real, M]) -> Bool)"), t5087, t5086, t5085]), @lpspaces.thm("LNORM_TRIANGLE"))), t5089), t5090), @tactics.ap_term_tac), t5091), @vectors.vector_arith_tac), t5104])), @calc_rat.real_arith_tac])
  let t5084 = @tactics.subgoal_then(@term_syntax.parse_term("lnorm((s : (Cart[Real, M]) -> Bool), real_of_num(2), (a : (Cart[Real, M]) -> Cart[Real, N])) <= lnorm(s, real_of_num(2), (b : (Cart[Real, M]) -> Cart[Real, N])) + lnorm(s, real_of_num(2), (x : Cart[Real, M]) => a(x) - b(x)) && lnorm(s, real_of_num(2), b) <= lnorm(s, real_of_num(2), a) + lnorm(s, real_of_num(2), (x : Cart[Real, M]) => a(x) - b(x))"), (x5081 : @kernel.Thm) => @tactics.mp_tac(x5081))
  let t5106 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5084), t5105)
  thm_store.set("LNORM_REV", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, M]) -> Bool, ∀ a : (Cart[Real, M]) -> Cart[Real, N], ∀ b : (Cart[Real, M]) -> Cart[Real, N], IN(a, lspace(s, real_of_num(2))) && IN(b, lspace(s, real_of_num(2))) → abs(lnorm(s, real_of_num(2), a) - lnorm(s, real_of_num(2), b)) <= lnorm(s, real_of_num(2), (x : Cart[Real, M]) => a(x) - b(x))"), t5106))
}

///|
/// PLANCHEREL_DIFF
fn step_299() -> Unit raise {
  let t5119 = @simp.rewrite_tac(@list.List([]))
  let t5120 = @tactics.then_tac(@tactics.disch_then((x5116 : @kernel.Thm) => @tactics.subst1_tac(x5116)), t5119)
  let t5115 = @simp.asm_rewrite_tac(@list.List([]))
  let t5121 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SCHWARTZ_SUB")), t5115), t5120])
  let t5122 = @tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(x : Real) => (a : (Real) -> Cart[Real, 2])(x) - (b : (Real) -> Cart[Real, 2])(x)"), thm_store.get("PLANCHEREL_LNORM_SCHWARTZ"))), @tactics.ants_tac), t5121)
  let t5114 = @simp.asm_rewrite_tac(@list.List([]))
  let t5123 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), t5114), t5122])
  let t5113 = @tactics.subgoal_then(@term_syntax.parse_term("((z : Cart[Real, Unit]) => fourier((a : (Real) -> Cart[Real, 2]), drop(z)) - fourier((b : (Real) -> Cart[Real, 2]), drop(z))) == ((z : Cart[Real, Unit]) => fourier((x : Real) => a(x) - b(x), drop(z)))"), (x5110 : @kernel.Thm) => @tactics.subst1_tac(x5110))
  let t5109 = @simp.asm_rewrite_tac(@list.List([]))
  let t5107 = @term_syntax.parse_term("(b : (Real) -> Cart[Real, 2])")
  let t5108 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(a : (Real) -> Cart[Real, 2])"), t5107]), thm_store.get("FOURIER_SUB_SCHWARTZ")))
  let t5124 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5108), t5109), @tactics.disch_tac), t5113), t5123)
  thm_store.set("PLANCHEREL_DIFF", @tactics.prove(@term_syntax.parse_term("∀ a : (Real) -> Cart[Real, 2], ∀ b : (Real) -> Cart[Real, 2], schwartz(a) && schwartz(b) → lnorm(UNIV, real_of_num(2), (z : Cart[Real, Unit]) => fourier(a, drop(z)) - fourier(b, drop(z))) == lnorm(UNIV, real_of_num(2), (z : Cart[Real, Unit]) => a(drop(z)) - b(drop(z)))"), t5124))
}

///|
/// SCHWARTZ_SEQ
fn step_300() -> Unit raise {
  let t5147 = @simp.asm_rewrite_tac(@list.List([]))
  let t5146 = @simp.rewrite_tac(@list.List([@theorems.thm("FORALL_AND_THM")]))
  let t5145 = @tactics.x_gen_tac(@term_syntax.parse_term("(fn_ : (Num, Real) -> Cart[Real, 2])"))
  let t5144 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t5143 = @simp.rewrite_tac(@list.List([@class.thm("SKOLEM_THM")]))
  let t5142 = @simp.simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= real_of_num((n : Num)) → real_of_num(0) < real_of_num(n) + real_of_num(1)")), @realarith.thm("REAL_POS")]))
  let t5141 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LT_INV_EQ")]))
  let t5137 = @term_syntax.parse_term("inv(real_of_num((n : Num)) + real_of_num(1))")
  let t5134 = @term_syntax.parse_term("(n : Num)")
  let t5140 = @tactics.disch_then(fn(x5139 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x5136 : @kernel.Thm) -> @tactics.Tactic raise {
      (@tactics.mp_tac)(((x5135 : @kernel.Thm) => @bool.gen(t5134, x5135))(x5136))
    })(((x5138 : @kernel.Thm) => @bool.spec(t5137, x5138))(x5139))
  })
  let t5128 = @drule.match_mp(thm_store.get("LSPACE_APPROXIMATE_SCHWARTZ"))
  let t5130 = @tactics.first_assum(fn(x5129 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t5128(x5129))
  })
  let t5148 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5130), t5140), t5141), t5142), t5143), t5144), t5145), t5146), @tactics.strip_tac), t5147)
  thm_store.set("SCHWARTZ_SEQ", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Cart[Real, 2], IN(f, lspace(UNIV, real_of_num(2))) → (∃ fn_ : (Num, Real) -> Cart[Real, 2], (∀ n : Num, schwartz(fn_(n))) && (∀ n : Num, lnorm(UNIV, real_of_num(2), (z : Cart[Real, Unit]) => f(z) - fn_(n, drop(z))) < inv(real_of_num(n) + real_of_num(1))))"), t5148))
}

///|
/// ABS_EPS_EQ
fn step_301() -> Unit raise {
  let t5157 = @simp.asm_rewrite_tac(@list.List([]))
  let t5153 = @term_syntax.parse_term("abs((a : Real) - (b : Real))")
  let t5156 = @tactics.first_x_assum(fn(x5155 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x5154 : @kernel.Thm) => @bool.spec(t5153, x5154))(x5155))
  })
  let t5149 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("!(real_of_num(0) < abs((a : Real) - (b : Real))) → a == b")))
  let t5158 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5149), @tactics.disch_tac), t5156), t5157), @calc_rat.real_arith_tac)
  thm_store.set("ABS_EPS_EQ", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, (∀ e : Real, real_of_num(0) < e → abs(a - b) < e) → a == b"), t5158))
}

///|
/// L2LIM_NORM
fn step_302() -> Unit raise {
  let t5192 = @simp.asm_rewrite_tac(@list.List([]))
  let t5191 = @tactics.disch_then(@tactics.match_mp_tac)
  let t5190 = @simp.rewrite_tac(@list.List([@metric.thm("TRIVIAL_LIMIT_SEQUENTIALLY")]))
  let t5186 = @term_syntax.parse_term("(c : Real)")
  let t5187 = @term_syntax.parse_term("lnorm(UNIV, real_of_num(2), (g : (Cart[Real, Unit]) -> Cart[Real, 2]))")
  let t5188 = @term_syntax.parse_term("(n : Num) => lnorm(UNIV, real_of_num(2), (gn : (Num, Cart[Real, Unit]) -> Cart[Real, 2])(n))")
  let t5189 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("sequentially"), t5188, t5187, t5186]), @realanalysis.thm("REALLIM_UNIQUE")))
  let t5182 = @simp.asm_rewrite_tac(@list.List([@arith.thm("GE")]))
  let t5183 = @tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), t5182)
  let t5181 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_ABS_SUB")]))
  let t5179 = @term_syntax.parse_term("(g : (Cart[Real, Unit]) -> Cart[Real, 2])")
  let t5180 = @term_syntax.parse_term("(gn : (Num, Cart[Real, Unit]) -> Cart[Real, 2])((n : Num))")
  let t5184 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(UNIV : (Cart[Real, Unit]) -> Bool)"), t5180, t5179]), thm_store.get("LNORM_REV"))), t5181), t5183])
  let t5178 = @tactics.exists_tac(@term_syntax.parse_term("lnorm(UNIV, real_of_num(2), (x : Cart[Real, Unit]) => (gn : (Num, Cart[Real, Unit]) -> Cart[Real, 2])((n : Num), x) - (g : (Cart[Real, Unit]) -> Cart[Real, 2])(x))"))
  let t5177 = @tactics.match_mp_tac(@realarith.thm("REAL_LET_TRANS"))
  let t5176 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t5175 = @tactics.exists_tac(@term_syntax.parse_term("(N : Num)"))
  let t5172 = @term_syntax.parse_term("(N : Num)")
  let t5174 = @tactics.disch_then((x5173 : @kernel.Thm) => @tactics.x_choose_tac(t5172, x5173))
  let t5171 = @simp.asm_rewrite_tac(@list.List([]))
  let t5167 = @term_syntax.parse_term("(e : Real)")
  let t5170 = @tactics.first_x_assum(fn(x5169 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x5168 : @kernel.Thm) => @bool.spec(t5167, x5168))(x5169))
  })
  let t5163 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t5185 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_SEQUENTIALLY")])), t5163), @tactics.disch_tac), t5170), t5171), t5174), t5175), t5176), @tactics.disch_tac), t5177), t5178), @tactics.conj_tac), t5184), @tactics.all_tac])
  let t5162 = @tactics.subgoal_then(@term_syntax.parse_term("op_minus_minus_minus_gt((n : Num) => lnorm(UNIV, real_of_num(2), (gn : (Num, Cart[Real, Unit]) -> Cart[Real, 2])(n)), lnorm(UNIV, real_of_num(2), (g : (Cart[Real, Unit]) -> Cart[Real, 2])), sequentially)"), (x5159 : @kernel.Thm) => @tactics.assume_tac(x5159))
  let t5193 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5162), t5185), t5189), t5190), t5191), t5192)
  thm_store.set("L2LIM_NORM", @tactics.prove(@term_syntax.parse_term("∀ gn : (Num, Cart[Real, Unit]) -> Cart[Real, 2], ∀ g : (Cart[Real, Unit]) -> Cart[Real, 2], ∀ c : Real, (∀ n : Num, IN(gn(n), lspace(UNIV, real_of_num(2)))) && IN(g, lspace(UNIV, real_of_num(2))) && (∀ e : Real, real_of_num(0) < e → (∃ N : Num, ∀ n : Num, n >= N → lnorm(UNIV, real_of_num(2), (x : Cart[Real, Unit]) => gn(n, x) - g(x)) < e)) && op_minus_minus_minus_gt((n : Num) => lnorm(UNIV, real_of_num(2), gn(n)), c, sequentially) → lnorm(UNIV, real_of_num(2), g) == c"), t5193))
}

///|
/// PARSEVAL_SCHWARTZ_BILINEAR
fn step_303() -> Unit raise {
  let t5247 = @tactics.disch_then((x5244 : @kernel.Thm) => @tactics.subst1_tac(x5244))
  let t5243 = @simp.rewrite_tac(@list.List([]))
  let t5242 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(t : Real) => (f : (Real) -> Cart[Real, 2])(t) * cnj((g : (Real) -> Cart[Real, 2])(t))"), thm_store.get("INTEGRAL_REFLECT_R")))
  let t5240 = @tactics.disch_then((x5237 : @kernel.Thm) => @tactics.subst1_tac(x5237))
  let t5236 = @simp.asm_simp_tac(@list.List([thm_store.get("DOUBLE_TRANSFORM"), @calc_int.thm("REAL_NEG_NEG")]))
  let t5235 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@calc_int.thm("REAL_NEG_NEG"))]))
  let t5234 = @simp.rewrite_tac(@list.List([]))
  let t5233 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, Unit])"))
  let t5241 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@integration.thm("INTEGRAL_EQ")), t5233), @tactics.disch_tac), t5234), @tactics.ap_thm_tac), @tactics.ap_term_tac), t5235), t5236), t5240])
  let t5232 = @tactics.subgoal_then(@term_syntax.parse_term("integral(UNIV, (z : Cart[Real, Unit]) => fourier(fourier((f : (Real) -> Cart[Real, 2])), drop(z)) * ((x : Real) => cnj((g : (Real) -> Cart[Real, 2])(-x)))(drop(z))) == integral(UNIV, (z : Cart[Real, Unit]) => f(-drop(z)) * cnj(g(-drop(z))))"), (x5229 : @kernel.Thm) => @tactics.subst1_tac(x5229))
  let t5227 = @simp.asm_rewrite_tac(@list.List([]))
  let t5226 = @tactics.match_mp_tac(thm_store.get("MODINT"))
  let t5225 = @tactics.match_mp_tac(thm_store.get("FOURIER_CNJ_REFLECT"))
  let t5224 = @simp.rewrite_tac(@list.List([]))
  let t5223 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, Unit])"))
  let t5228 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@integration.thm("INTEGRAL_EQ")), t5223), @tactics.disch_tac), t5224), @tactics.ap_term_tac), t5225), t5226), t5227), @tactics.all_tac])
  let t5222 = @tactics.subgoal_then(@term_syntax.parse_term("integral(UNIV, (z : Cart[Real, Unit]) => fourier((f : (Real) -> Cart[Real, 2]), drop(z)) * fourier((x : Real) => cnj((g : (Real) -> Cart[Real, 2])(-x)), drop(z))) == integral(UNIV, (z : Cart[Real, Unit]) => fourier(f, drop(z)) * cnj(fourier(g, drop(z))))"), (x5219 : @kernel.Thm) => @tactics.subst1_tac(x5219))
  let t5217 = @simp.asm_rewrite_tac(@list.List([]))
  let t5216 = @tactics.match_mp_tac(thm_store.get("CNJ_REFLECT_ABSINT"))
  let t5218 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t5216), t5217), @tactics.all_tac])
  let t5214 = @term_syntax.parse_term("(x : Real) => cnj((g : (Real) -> Cart[Real, 2])(-x))")
  let t5215 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("fourier((f : (Real) -> Cart[Real, 2]))"), t5214]), thm_store.get("FOURIER_283O")))
  let t5207 = @drule.match_mp(thm_store.get("SCHWARTZ_FHAT_ABSINT"))
  let t5213 = @tactics.first_assum(fn(x5212 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x5208 : @kernel.Thm) -> @tactics.Tactic raise {
      (@tactics.assume_tac)(t5207(x5208))
    })(((x5211 : @kernel.Thm) => @lib.check(fn(x5209 : @kernel.Thm) -> Bool raise {
      let th_1 = x5209
      let t5210 = @term_syntax.parse_term("schwartz((f : (Real) -> Cart[Real, 2]))")
      (@kernel.concl(th_1) == t5210)
    }, x5211))(x5212))
  })
  let t5197 = @drule.match_mp(thm_store.get("SCHWARTZ_ABSINT"))
  let t5203 = @tactics.first_assum(fn(x5202 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x5198 : @kernel.Thm) -> @tactics.Tactic raise {
      (@tactics.assume_tac)(t5197(x5198))
    })(((x5201 : @kernel.Thm) => @lib.check(fn(x5199 : @kernel.Thm) -> Bool raise {
      let th = x5199
      let t5200 = @term_syntax.parse_term("schwartz((g : (Real) -> Cart[Real, 2]))")
      (@kernel.concl(th) == t5200)
    }, x5201))(x5202))
  })
  let t5248 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5203), t5213), t5215), @tactics.ants_tac), t5218), t5222), t5228), t5232), t5241), t5242), t5243), t5247), @tactics.refl_tac)
  thm_store.set("PARSEVAL_SCHWARTZ_BILINEAR", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ g : (Real) -> Cart[Real, 2], schwartz(f) && schwartz(g) → integral(UNIV, (z : Cart[Real, Unit]) => f(drop(z)) * cnj(g(drop(z)))) == integral(UNIV, (z : Cart[Real, Unit]) => fourier(f, drop(z)) * cnj(fourier(g, drop(z))))"), t5248))
}

///|
/// SCHWARTZ_CHAIN_ALL
fn step_304() -> Unit raise {
  let t5267 = @simp.rewrite_tac(@list.List([]))
  let t5266 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t5261 = @term_syntax.parse_term("(n : Num) + (m : Num)")
  let t5262 = @list.List([@term_syntax.parse_term("(k : Num)"), t5261])
  let t5265 = @tactics.first_x_assum(fn(x5264 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x5263 : @kernel.Thm) => @bool.specl(t5262, x5263))(x5264))
  })
  let t5257 = @term_syntax.parse_term("(m : Num)")
  let t5268 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(k : Num)"), t5257])), t5265), t5266), t5267)
  let t5256 = @simp.asm_rewrite_tac(@list.List([]))
  let t5255 = @simp.rewrite_tac(@list.List([@arith.thm("ADD_SUC")]))
  let t5269 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5255), t5256), t5268])
  let t5254 = @simp.rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES")]))
  let t5253 = @tactics.exists_tac(@term_syntax.parse_term("(j : Num) => (d : (Num, Real) -> Cart[Real, 2])((n : Num) + j)"))
  let t5252 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t5251 = @simp.asm_rewrite_tac(@list.List([]))
  let t5250 = @tactics.exists_tac(@term_syntax.parse_term("(d : (Num, Real) -> Cart[Real, 2])"))
  let t5249 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d : (Num, Real) -> Cart[Real, 2])"))(@tactics.strip_assume_tac))
  let t5270 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("schwartz")]))), t5249), t5250), t5251), t5252), t5253), t5254), @tactics.conj_tac), t5269)
  thm_store.set("SCHWARTZ_CHAIN_ALL", @tactics.prove(@term_syntax.parse_term("∀ h : (Real) -> Cart[Real, 2], schwartz(h) → (∃ d : (Num, Real) -> Cart[Real, 2], d(0) == h && (∀ n : Num, schwartz(d(n))) && (∀ n : Num, ∀ x : Real, has_vector_derivative((z : Cart[Real, Unit]) => d(n, drop(z)), d(SUC(n), x), at(lift(x)))))"), t5270))
}

///|
/// SCHWARTZ_DERIV
fn step_305() -> Unit raise {
  let t5312 = @simp.asm_rewrite_tac(@list.List([]))
  let t5311 = @simp.asm_rewrite_tac(@list.List([]))
  let t5309 = @term_syntax.parse_term("lift((x : Real))")
  let t5310 = @tactics.map_every(@tactics.exists_tac, @list.List([@term_syntax.parse_term("(z : Cart[Real, Unit]) => (d : (Num, Real) -> Cart[Real, 2])(0, drop(z))"), t5309]))
  let t5305 = @tactics.match_mp_tac(@derivatives.thm("VECTOR_DERIVATIVE_UNIQUE_AT"))
  let t5304 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t5313 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), t5304), t5305), t5310), t5311), t5312])
  let t5303 = @tactics.subgoal_then(@term_syntax.parse_term("(h' : (Real) -> Cart[Real, 2]) == (d : (Num, Real) -> Cart[Real, 2])(1)"), (x5300 : @kernel.Thm) => @tactics.subst1_tac(x5300))
  let t5298 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("SUC(0) == 1"))]))
  let t5294 = @term_syntax.parse_term("(x : Real)")
  let t5295 = @list.List([@term_syntax.parse_term("0"), t5294])
  let t5299 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.first_x_assum(fn(x5297 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x5296 : @kernel.Thm) => @bool.specl(t5295, x5296))(x5297))
  })), t5298), @tactics.all_tac])
  let t5290 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, has_vector_derivative((z : Cart[Real, Unit]) => (d : (Num, Real) -> Cart[Real, 2])(0, drop(z)), d(1, x), at(lift(x)))"), (x5287 : @kernel.Thm) => @tactics.assume_tac(x5287))
  let t5286 = @tactics.first_x_assum(fn(x5285 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.subst_all_tac)(@equal.sym(x5285))
  })
  let t5278 = @drule.match_mp(thm_store.get("SCHWARTZ_CHAIN_ALL"))
  let t5279 = @tactics.x_choose_then(@term_syntax.parse_term("(d : (Num, Real) -> Cart[Real, 2])"))(@tactics.strip_assume_tac)
  let t5281 = @tactics.disch_then(fn(x5280 : @kernel.Thm) -> @tactics.Tactic raise {
    t5279(t5278(x5280))
  })
  let t5277 = @tactics.disch_then(@tactics.conjuncts_then2((x5271 : @kernel.Thm) => @tactics.mp_tac(x5271), (x5274 : @kernel.Thm) => @tactics.assume_tac(x5274)))
  let t5314 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5277), t5281), t5286), t5290), t5299), t5303), t5313)
  thm_store.set("SCHWARTZ_DERIV", @tactics.prove(@term_syntax.parse_term("∀ h : (Real) -> Cart[Real, 2], ∀ h' : (Real) -> Cart[Real, 2], schwartz(h) && (∀ x : Real, has_vector_derivative((z : Cart[Real, Unit]) => h(drop(z)), h'(x), at(lift(x)))) → schwartz(h')"), t5314))
}

///|
/// MULX_DERIV_STEP
fn step_306() -> Unit raise {
  let t5327 = @tactics.conv_tac(@complexes.complex_ring)
  let t5328 = @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("VDERIV_EQ")), t5327)
  let t5326 = @simp.asm_rewrite_tac(@list.List([]))
  let t5325 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_DROP")]))
  let t5324 = @simp.rewrite_tac(@list.List([@realanalysis.thm("HAS_REAL_DERIVATIVE_ID"), @class.thm("ETA_AX")]))
  let t5322 = @term_syntax.parse_term("(x : Real)")
  let t5323 = @term_syntax.parse_term("real_of_num(1)")
  let t5329 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(t : Real) => t"), t5323, t5322]), thm_store.get("CX_VECTOR_DERIV_BRIDGE"))), t5324), t5325), t5326])), t5328])
  let t5321 = @simp.rewrite_tac(@list.List([@complexes.thm("BILINEAR_COMPLEX_MUL"), @vectors.thm("LIFT_DROP")]))
  let t5315 = @term_syntax.parse_term("lift((x : Real))")
  let t5316 = @term_syntax.parse_term("(a' : Cart[Real, 2])")
  let t5317 = @term_syntax.parse_term("Cx(real_of_num(1))")
  let t5318 = @term_syntax.parse_term("(z : Cart[Real, Unit]) => (a : (Real) -> Cart[Real, 2])(drop(z))")
  let t5319 = @term_syntax.parse_term("(z : Cart[Real, Unit]) => Cx(drop(z))")
  let t5320 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("complex_mul"), t5319, t5318, t5317, t5316, t5315]), @derivatives.thm("HAS_VECTOR_DERIVATIVE_BILINEAR_AT")))
  let t5330 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5320), t5321), @tactics.ants_tac), t5329)
  thm_store.set("MULX_DERIV_STEP", @tactics.prove(@term_syntax.parse_term("∀ a : (Real) -> Cart[Real, 2], ∀ a' : Cart[Real, 2], ∀ x : Real, has_vector_derivative((z : Cart[Real, Unit]) => a(drop(z)), a', at(lift(x))) → has_vector_derivative((z : Cart[Real, Unit]) => Cx(drop(z)) * a(drop(z)), a(x) + Cx(x) * a', at(lift(x)))"), t5330))
}

///|
/// CMUL_PRED_DERIV
fn step_307() -> Unit raise {
  let t5338 = @simp.asm_rewrite_tac(@list.List([]))
  let t5337 = @tactics.match_mp_tac(thm_store.get("CONST_CHAIN_DERIV"))
  let t5336 = @simp.once_asm_rewrite_tac(@list.List([]))
  let t5335 = @list.List([@tactics.then_tac(@tactics.ap_term_tac, @int.asm_arith_tac), @tactics.all_tac])
  let t5334 = @tactics.subgoal_then(@term_syntax.parse_term("(d : (Num, Real) -> Cart[Real, 2])((m : Num)) == d(SUC(m - 1))"), (x5331 : @kernel.Thm) => @tactics.assume_tac(x5331))
  let t5339 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t5334), t5335), t5336), t5337), t5338)
  thm_store.set("CMUL_PRED_DERIV", @tactics.prove(@term_syntax.parse_term("∀ d : (Num, Real) -> Cart[Real, 2], ∀ m : Num, ∀ x : Real, !(m == 0) && (∀ n : Num, ∀ x : Real, has_vector_derivative((z : Cart[Real, Unit]) => d(n, drop(z)), d(SUC(n), x), at(lift(x)))) → has_vector_derivative((z : Cart[Real, Unit]) => Cx(real_of_num(m)) * d(m - 1, drop(z)), Cx(real_of_num(m)) * d(m, x), at(lift(x)))"), t5339))
}

///|
/// MULX_CHAIN_DERIV
fn step_308() -> Unit raise {
  let t5355 = @simp.asm_rewrite_tac(@list.List([]))
  let t5356 = @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("CMUL_PRED_DERIV")), t5355)
  let t5354 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("COMPLEX_VEC_0")), @derivatives.thm("HAS_VECTOR_DERIVATIVE_CONST")]))
  let t5353 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_LZERO")]))
  let t5357 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t5353), t5354), t5356])
  let t5352 = @class.asm_cases_tac(@term_syntax.parse_term("(m : Num) == 0"))
  let t5350 = @simp.asm_rewrite_tac(@list.List([]))
  let t5351 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("MULX_DERIV_STEP")), t5350), @tactics.all_tac])
  let t5349 = @tactics.match_mp_tac(@derivatives.thm("HAS_VECTOR_DERIVATIVE_ADD"))
  let t5347 = @tactics.conv_tac(@complexes.complex_ring)
  let t5348 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_OF_NUM_SUC")), @complexes.thm("CX_ADD")])), t5347), @tactics.all_tac])
  let t5346 = @tactics.subgoal_then(@term_syntax.parse_term("Cx((x : Real)) * (d : (Num, Real) -> Cart[Real, 2])(SUC((m : Num)), x) + Cx(real_of_num(SUC(m))) * d(m, x) == d(m, x) + Cx(x) * d(SUC(m), x) + Cx(real_of_num(m)) * d(m, x)"), (x5343 : @kernel.Thm) => @tactics.subst1_tac(x5343))
  let t5342 = @simp.rewrite_tac(@list.List([@arith.thm("SUC_SUB1")]))
  let t5341 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t5340 = @tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)"))
  let t5358 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t5340), t5341), t5342), t5346), t5348), t5349), @tactics.conj_tac), t5351), t5352), t5357)
  thm_store.set("MULX_CHAIN_DERIV", @tactics.prove(@term_syntax.parse_term("∀ d : (Num, Real) -> Cart[Real, 2], (∀ n : Num, ∀ x : Real, has_vector_derivative((z : Cart[Real, Unit]) => d(n, drop(z)), d(SUC(n), x), at(lift(x)))) → (∀ m : Num, ∀ x : Real, has_vector_derivative((z : Cart[Real, Unit]) => Cx(drop(z)) * d(m, drop(z)) + Cx(real_of_num(m)) * d(m - 1, drop(z)), Cx(x) * d(SUC(m), x) + Cx(real_of_num(SUC(m))) * d(SUC(m) - 1, x), at(lift(x))))"), t5358))
}

///|
/// SCHWARTZ_MUL_X
fn step_309() -> Unit raise {
  let t5401 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_POS")]))
  let t5402 = @tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_LMUL")), t5401)
  let t5400 = @tactics.conv_tac(@calc_rat.real_ring)
  let t5403 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_EQ_IMP_LE")), t5400), t5402])
  let t5399 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num((m : Num)) * (pow(abs((x : Real)), (k : Num)) * norm((d : (Num, Real) -> Cart[Real, 2])(m - 1, x)))"))
  let t5404 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS")), t5399), @tactics.conj_tac), t5403)
  let t5397 = @simp.asm_rewrite_tac(@list.List([]))
  let t5396 = @tactics.conv_tac(@calc_rat.real_ring)
  let t5395 = @tactics.match_mp_tac(@real.thm("REAL_EQ_IMP_LE"))
  let t5398 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.thm("real_pow")])), t5395), t5396), t5397])
  let t5394 = @tactics.exists_tac(@term_syntax.parse_term("pow(abs((x : Real)), SUC((k : Num))) * norm((d : (Num, Real) -> Cart[Real, 2])((m : Num), x))"))
  let t5405 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS")), t5394), @tactics.conj_tac), t5398), t5404])
  let t5393 = @tactics.match_mp_tac(@real.thm("REAL_LE_ADD2"))
  let t5406 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.thm("REAL_ADD_LDISTRIB")])), t5393), @tactics.conj_tac), t5405)
  let t5390 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_TRIANGLE"), @complexes.thm("COMPLEX_NORM_MUL"), @complexes.thm("COMPLEX_NORM_CX"), @calc_int.thm("REAL_ABS_NUM"), @realax.thm("REAL_LE_REFL")]))
  let t5389 = @tactics.exists_tac(@term_syntax.parse_term("norm(Cx((x : Real)) * (d : (Num, Real) -> Cart[Real, 2])((m : Num), x)) + norm(Cx(real_of_num(m)) * d(m - 1, x))"))
  let t5391 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS")), t5389), t5390)
  let t5388 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_POS")]))
  let t5392 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_POW_LE")), t5388), t5391])
  let t5387 = @list.List([@tactics.all_tac, @simp.simp_tac(@list.List([]))])
  let t5385 = @term_syntax.parse_term("abs((x : Real)) * norm((d : (Num, Real) -> Cart[Real, 2])((m : Num), x)) + real_of_num(m) * norm(d(m - 1, x))")
  let t5386 = @term_syntax.parse_term("norm(Cx((x : Real)) * (d : (Num, Real) -> Cart[Real, 2])((m : Num), x) + Cx(real_of_num(m)) * d(m - 1, x))")
  let t5407 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("pow(abs((x : Real)), (k : Num))"), t5386, t5385]), @real.thm("REAL_LE_LMUL"))), @tactics.ants_tac), t5387), @tactics.conj_tac), t5392), t5406])
  let t5384 = @tactics.exists_tac(@term_syntax.parse_term("pow(abs((x : Real)), (k : Num)) * (abs(x) * norm((d : (Num, Real) -> Cart[Real, 2])((m : Num), x)) + real_of_num(m) * norm(d(m - 1, x)))"))
  let t5383 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t5382 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t5381 = @tactics.exists_tac(@term_syntax.parse_term("(B1 : Real) + real_of_num((m : Num)) * (B2 : Real)"))
  let t5376 = @term_syntax.parse_term("(m : Num) - 1")
  let t5377 = @list.List([@term_syntax.parse_term("(k : Num)"), t5376])
  let t5374 = @term_syntax.parse_term("(B2 : Real)")
  let t5380 = @tactics.first_assum(fn(x5379 : @kernel.Thm) -> @tactics.Tactic raise {
    ((x5375 : @kernel.Thm) => @tactics.x_choose_tac(t5374, x5375))(((x5378 : @kernel.Thm) => @bool.specl(t5377, x5378))(x5379))
  })
  let t5369 = @term_syntax.parse_term("(m : Num)")
  let t5370 = @list.List([@term_syntax.parse_term("SUC((k : Num))"), t5369])
  let t5367 = @term_syntax.parse_term("(B1 : Real)")
  let t5373 = @tactics.first_assum(fn(x5372 : @kernel.Thm) -> @tactics.Tactic raise {
    ((x5368 : @kernel.Thm) => @tactics.x_choose_tac(t5367, x5368))(((x5371 : @kernel.Thm) => @bool.specl(t5370, x5371))(x5372))
  })
  let t5366 = @term_syntax.parse_term("(m : Num)")
  let t5408 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(k : Num)"), t5366])), t5373), t5380), t5381), t5382), t5383), t5384), @tactics.conj_tac), t5407)
  let t5365 = @simp.asm_rewrite_tac(@list.List([]))
  let t5409 = @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("MULX_CHAIN_DERIV")), t5365)
  let t5364 = @simp.asm_rewrite_tac(@list.List([]))
  let t5363 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_LZERO"), @complexes.thm("COMPLEX_ADD_RID")]))
  let t5410 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @tactics.gen_tac), t5363), t5364), t5409, t5408])
  let t5362 = @tactics.repeat_tac(@tactics.conj_tac)
  let t5361 = @simp.rewrite_tac(@list.List([]))
  let t5360 = @tactics.exists_tac(@term_syntax.parse_term("(m : Num) => (x : Real) => Cx(x) * (d : (Num, Real) -> Cart[Real, 2])(m, x) + Cx(real_of_num(m)) * d(m - 1, x)"))
  let t5359 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d : (Num, Real) -> Cart[Real, 2])"))(@tactics.strip_assume_tac))
  let t5411 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("schwartz")]))), t5359), t5360), t5361), t5362), t5410)
  thm_store.set("SCHWARTZ_MUL_X", @tactics.prove(@term_syntax.parse_term("∀ h : (Real) -> Cart[Real, 2], schwartz(h) → schwartz((x : Real) => Cx(x) * h(x))"), t5411))
}

///|
/// FOURIER_SCHWARTZ_DERIV
fn step_310() -> Unit raise {
  let t5422 = @simp.rewrite_tac(@list.List([]))
  let t5419 = @drule.match_mp(thm_store.get("SCHWARTZ_ABSINT"))
  let t5421 = @tactics.disch_then(fn(x5420 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t5419(x5420))
  })
  let t5415 = @simp.asm_rewrite_tac(@list.List([]))
  let t5423 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(g : (Real) -> Cart[Real, 2])"), thm_store.get("SCHWARTZ_MUL_X"))), t5415), t5421), t5422)
  let t5414 = @simp.asm_rewrite_tac(@list.List([]))
  let t5413 = @tactics.match_mp_tac(thm_store.get("SCHWARTZ_ABSINT"))
  let t5424 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(thm_store.get("FOURIER_MODULATION_ABSINT"))), t5413), t5414), t5423])
  let t5412 = @tactics.match_mp_tac(thm_store.get("FOURIER_283CH"))
  let t5425 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5412), @tactics.conj_tac), t5424)
  thm_store.set("FOURIER_SCHWARTZ_DERIV", @tactics.prove(@term_syntax.parse_term("∀ g : (Real) -> Cart[Real, 2], ∀ y0 : Real, schwartz(g) → has_vector_derivative((z : Cart[Real, Unit]) => fourier(g, drop(z)), -ii * fourier((x : Real) => Cx(x) * g(x), y0), at(lift(y0)))"), t5425))
}

///|
/// FOURIER_SCHWARTZ_DIFF
fn step_311() -> Unit raise {
  let t5441 = @simp.asm_rewrite_tac(@list.List([]))
  let t5440 = @tactics.match_mp_tac(thm_store.get("SCHWARTZ_ABSINT"))
  let t5442 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FOURIER_MODULATION_ABSINT")), t5440), t5441)
  let t5439 = @simp.asm_rewrite_tac(@list.List([]))
  let t5438 = @tactics.match_mp_tac(thm_store.get("SCHWARTZ_ABSINT"))
  let t5443 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FOURIER_MODULATION_ABSINT")), t5438), t5439)
  let t5437 = @simp.asm_rewrite_tac(@list.List([]))
  let t5444 = @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SCHWARTZ_TENDSTO_NEG")), t5437)
  let t5436 = @simp.asm_rewrite_tac(@list.List([]))
  let t5445 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SCHWARTZ_TENDSTO_POS")), t5436), t5444, t5443, t5442])
  let t5435 = @tactics.repeat_tac(@tactics.conj_tac)
  let t5433 = @simp.asm_rewrite_tac(@list.List([]))
  let t5432 = @tactics.exists_tac(@term_syntax.parse_term("(h : (Real) -> Cart[Real, 2])"))
  let t5434 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SCHWARTZ_DERIV")), t5432), t5433), @tactics.all_tac])
  let t5431 = @tactics.subgoal_then(@term_syntax.parse_term("schwartz((h' : (Real) -> Cart[Real, 2]))"), (x5428 : @kernel.Thm) => @tactics.assume_tac(x5428))
  let t5427 = @simp.asm_rewrite_tac(@list.List([]))
  let t5426 = @tactics.match_mp_tac(thm_store.get("FOURIER_283CI"))
  let t5446 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5426), t5427), t5431), t5434), t5435), t5445)
  thm_store.set("FOURIER_SCHWARTZ_DIFF", @tactics.prove(@term_syntax.parse_term("∀ h : (Real) -> Cart[Real, 2], ∀ h' : (Real) -> Cart[Real, 2], ∀ y : Real, schwartz(h) && (∀ x : Real, has_vector_derivative((z : Cart[Real, Unit]) => h(drop(z)), h'(x), at(lift(x)))) → fourier(h', y) == ii * Cx(y) * fourier(h, y)"), t5446))
}

///|
/// XPOW_SCHWARTZ_SEQ
fn step_312() -> Unit raise {
  let t5455 = @simp.asm_rewrite_tac(@list.List([]))
  let t5454 = @simp.rewrite_tac(@list.List([@theorems.thm("FORALL_AND_THM")]))
  let t5453 = @tactics.x_gen_tac(@term_syntax.parse_term("(gg : (Num, Real) -> Cart[Real, 2])"))
  let t5456 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("MONO_EXISTS")), t5453), t5454), @tactics.strip_tac), t5455)
  let t5452 = @simp.asm_simp_tac(@list.List([thm_store.get("SCHWARTZ_MUL_X")]))
  let t5451 = @tactics.exists_tac(@term_syntax.parse_term("(t : Real) => Cx(t) * (f : (Real) -> Cart[Real, 2])(t)"))
  let t5457 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(f : (Real) -> Cart[Real, 2])")), @tactics.disch_tac), t5451), t5452), t5456])
  let t5450 = @simp.asm_rewrite_tac(@list.List([]))
  let t5447 = @term_syntax.parse_term("(g : (Real) -> Cart[Real, 2])")
  let t5448 = @term_syntax.parse_term("(n : Num) => (f : (Real) -> Cart[Real, 2]) => (f' : (Real) -> Cart[Real, 2]) => f' == ((t : Real) => Cx(t) * f(t))")
  let t5449 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(n : Num) => (f : (Real) -> Cart[Real, 2]) => schwartz(f)"), t5448, t5447]), @arith.thm("DEPENDENT_CHOICE_FIXED")))
  let t5458 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5449), t5450), @tactics.ants_tac), t5457)
  thm_store.set("XPOW_SCHWARTZ_SEQ", @tactics.prove(@term_syntax.parse_term("∀ g : (Real) -> Cart[Real, 2], schwartz(g) → (∃ gg : (Num, Real) -> Cart[Real, 2], gg(0) == g && (∀ n : Num, schwartz(gg(n))) && (∀ n : Num, gg(SUC(n)) == ((t : Real) => Cx(t) * gg(n, t))))"), t5458))
}

///|
/// FOURIER_SCHWARTZ_CHAIN
fn step_313() -> Unit raise {
  let t5475 = @simp.asm_rewrite_tac(@list.List([]))
  let t5473 = @term_syntax.parse_term("(y : Real)")
  let t5474 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(gg : (Num, Real) -> Cart[Real, 2])((n : Num))"), t5473]), thm_store.get("FOURIER_SCHWARTZ_DERIV")))
  let t5472 = @tactics.match_mp_tac(thm_store.get("CONST_CHAIN_DERIV"))
  let t5470 = @tactics.conv_tac(@complexes.complex_ring)
  let t5471 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@complexes.thm("complex_pow")])), t5470), @tactics.all_tac])
  let t5469 = @tactics.subgoal_then(@term_syntax.parse_term("pow(-ii, SUC((n : Num))) * fourier((gg : (Num, Real) -> Cart[Real, 2])(SUC(n)), (y : Real)) == pow(-ii, n) * (-ii * fourier((t : Real) => Cx(t) * gg(n, t), y))"), (x5466 : @kernel.Thm) => @tactics.subst1_tac(x5466))
  let t5476 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5469), t5471), t5472), t5474), t5475)
  let t5465 = @simp.asm_rewrite_tac(@list.List([]))
  let t5477 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.thm("complex_pow"), @complexes.thm("COMPLEX_MUL_LID")])), t5465), t5476])
  let t5464 = @simp.rewrite_tac(@list.List([]))
  let t5463 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => (y : Real) => pow(-ii, n) * fourier((gg : (Num, Real) -> Cart[Real, 2])(n), y)"))
  let t5459 = @drule.match_mp(thm_store.get("XPOW_SCHWARTZ_SEQ"))
  let t5460 = @tactics.x_choose_then(@term_syntax.parse_term("(gg : (Num, Real) -> Cart[Real, 2])"))(@tactics.strip_assume_tac)
  let t5462 = @tactics.first_assum(fn(x5461 : @kernel.Thm) -> @tactics.Tactic raise {
    t5460(t5459(x5461))
  })
  let t5478 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5462), t5463), t5464), @tactics.conj_tac), t5477)
  thm_store.set("FOURIER_SCHWARTZ_CHAIN", @tactics.prove(@term_syntax.parse_term("∀ g : (Real) -> Cart[Real, 2], schwartz(g) → (∃ D : (Num, Real) -> Cart[Real, 2], D(0) == ((y : Real) => fourier(g, y)) && (∀ n : Num, ∀ y : Real, has_vector_derivative((z : Cart[Real, Unit]) => D(n, drop(z)), D(SUC(n), y), at(lift(y)))))"), t5478))
}

///|
/// INV_ABS_LIM
fn step_314() -> Unit raise {
  let t5491 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_INV"), @real.thm("REAL_INV_INV")]))
  let t5490 = @tactics.match_mp_tac(@real.thm("REAL_LT_INV2"))
  let t5489 = @simp.gen_rewrite_tac(fn(x5486 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s5487 = @equal.rand_conv(x5486)
    fn(x5488 : @kernel.Term) -> @kernel.Thm raise {
      s5487(x5488)
    }
  }, @list.List([@equal.gsym(@real.thm("REAL_INV_INV"))]))
  let t5485 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_INV_INV"))]))
  let t5484 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) → abs(x) == x")), @real.thm("REAL_SUB_RZERO"), @real.thm("REAL_ABS_INV")]))
  let t5483 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(e : Real)"), @real.thm("REAL_LT_INV"))), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t5482 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (x : Real) && inv((e : Real)) < x"), @tactics.strip_assume_tac)
  let t5481 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t5480 = @tactics.exists_tac(@term_syntax.parse_term("inv((e : Real)) + real_of_num(1)"))
  let t5479 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t5492 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_AT_POSINFINITY")])), t5479), @tactics.disch_tac), t5480), t5481), @tactics.disch_tac), t5482), t5483), t5484), t5485), t5489), t5490), t5491)
  thm_store.set("INV_ABS_LIM", @tactics.prove(@term_syntax.parse_term("op_minus_minus_minus_gt((x : Real) => inv(abs(x)), real_of_num(0), at_posinfinity)"), t5492))
}

///|
/// BINV_LIFT_LIM
fn step_315() -> Unit raise {
  let t5497 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @vectors.thm("LIFT_DROP"), @vectors.thm("DROP_VEC")]))
  let t5496 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REAL_TENDSTO")]))
  let t5495 = @tactics.mp_tac(thm_store.get("INV_ABS_LIM"))
  let t5494 = @tactics.match_mp_tac(@topology.thm("LIM_CMUL"))
  let t5493 = @tactics.subst1_tac(@vectors.vector_arith(@term_syntax.parse_term("(vec : (Num) -> Cart[Real, Unit])(0) == (op_pct : (Real, Cart[Real, Unit]) -> Cart[Real, Unit])((B : Real), (vec : (Num) -> Cart[Real, Unit])(0))")))
  let t5498 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_CMUL")]))), t5493), t5494), t5495), t5496), t5497)
  thm_store.set("BINV_LIFT_LIM", @tactics.prove(@term_syntax.parse_term("∀ B : Real, op_minus_minus_gt((x : Real) => lift(B * inv(abs(x))), vec(0), at_posinfinity)"), t5498))
}

///|
/// SCHWARTZ_VANISH
fn step_316() -> Unit raise {
  let t5528 = @term_syntax.parse_term("(x : Real)")
  let t5531 = @tactics.first_x_assum(fn(x5530 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x5529 : @kernel.Thm) => @bool.spec(t5528, x5529))(x5530))
  })
  let t5524 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_RDIV_EQ")]))
  let t5523 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("real_div"))]))
  let t5522 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < abs((x : Real))"), (x5519 : @kernel.Thm) => @tactics.assume_tac(x5519))
  let t5518 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t5517 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t5516 = @simp.rewrite_tac(@list.List([@topology.thm("EVENTUALLY_AT_POSINFINITY")]))
  let t5515 = @simp.rewrite_tac(@list.List([thm_store.get("BINV_LIFT_LIM")]))
  let t5514 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real) => (B : Real) * inv(abs(x))"))
  let t5513 = @tactics.match_mp_tac(@topology.thm("LIM_NULL_COMPARISON"))
  let t5512 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@real.thm("REAL_POW_1")])))
  let t5507 = @term_syntax.parse_term("0")
  let t5508 = @list.List([@term_syntax.parse_term("1"), t5507])
  let t5505 = @term_syntax.parse_term("(B : Real)")
  let t5511 = @tactics.first_assum(fn(x5510 : @kernel.Thm) -> @tactics.Tactic raise {
    ((x5506 : @kernel.Thm) => @tactics.x_choose_tac(t5505, x5506))(((x5509 : @kernel.Thm) => @bool.specl(t5508, x5509))(x5510))
  })
  let t5504 = @tactics.first_x_assum(fn(x5503 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.subst_all_tac)(@equal.sym(x5503))
  })
  let t5499 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d : (Num, Real) -> Cart[Real, 2])"))(@tactics.strip_assume_tac))
  let t5532 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("schwartz")]))), t5499), t5504), t5511), t5512), t5513), t5514), t5515), t5516), t5517), t5518), @tactics.disch_tac), t5522), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t5523), t5524), t5531), @calc_rat.real_arith_tac)
  thm_store.set("SCHWARTZ_VANISH", @tactics.prove(@term_syntax.parse_term("∀ h : (Real) -> Cart[Real, 2], schwartz(h) → op_minus_minus_gt(h, vec(0), at_posinfinity)"), t5532))
}

///|
/// SCHWARTZ_REFLECT
fn step_317() -> Unit raise {
  let t5564 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_ABS_NEG")]))
  let t5560 = @term_syntax.parse_term("-(x : Real)")
  let t5563 = @tactics.first_x_assum(fn(x5562 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x5561 : @kernel.Thm) => @bool.spec(t5560, x5561))(x5562))
  })
  let t5556 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real)) == abs(-x)"))]))
  let t5555 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_ABS_NEG"), @calc_int.thm("REAL_ABS_NUM"), @real.thm("REAL_POW_ONE"), @realax.thm("REAL_MUL_LID")]))
  let t5554 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_MUL"), @complexes.thm("COMPLEX_NORM_POW"), @complexes.thm("COMPLEX_NORM_CX")]))
  let t5553 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t5552 = @tactics.exists_tac(@term_syntax.parse_term("(B : Real)"))
  let t5547 = @term_syntax.parse_term("(m : Num)")
  let t5548 = @list.List([@term_syntax.parse_term("(k : Num)"), t5547])
  let t5545 = @term_syntax.parse_term("(B : Real)")
  let t5551 = @tactics.first_assum(fn(x5550 : @kernel.Thm) -> @tactics.Tactic raise {
    ((x5546 : @kernel.Thm) => @tactics.x_choose_tac(t5545, x5546))(((x5549 : @kernel.Thm) => @bool.specl(t5548, x5549))(x5550))
  })
  let t5544 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) + -real_of_num(1) * (x : Real) == -x"))]))
  let t5543 = @term_syntax.parse_term("(m : Num)")
  let t5565 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(k : Num)"), t5543])), t5544), t5551), t5552), t5553), t5554), t5555), t5556), t5563), t5564)
  let t5542 = @simp.asm_rewrite_tac(@list.List([]))
  let t5539 = @term_syntax.parse_term("-real_of_num(1)")
  let t5540 = @term_syntax.parse_term("real_of_num(0)")
  let t5541 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(d : (Num, Real) -> Cart[Real, 2])"), t5540, t5539]), thm_store.get("AFFINE_CHAIN")))
  let t5566 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("complex_pow"))])), t5541), t5542)
  let t5538 = @simp.asm_rewrite_tac(@list.List([]))
  let t5537 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) + -real_of_num(1) * (x : Real) == -x"))]))
  let t5567 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @tactics.gen_tac), t5537), t5538), t5566, t5565])
  let t5536 = @tactics.repeat_tac(@tactics.conj_tac)
  let t5535 = @simp.rewrite_tac(@list.List([@complexes.thm("complex_pow"), @complexes.thm("COMPLEX_MUL_LID")]))
  let t5534 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => (x : Real) => pow(Cx(-real_of_num(1)), n) * (d : (Num, Real) -> Cart[Real, 2])(n, real_of_num(0) + -real_of_num(1) * x)"))
  let t5533 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d : (Num, Real) -> Cart[Real, 2])"))(@tactics.strip_assume_tac))
  let t5568 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("schwartz")]))), t5533), t5534), t5535), t5536), t5567)
  thm_store.set("SCHWARTZ_REFLECT", @tactics.prove(@term_syntax.parse_term("∀ h : (Real) -> Cart[Real, 2], schwartz(h) → schwartz((x : Real) => h(-x))"), t5568))
}

///|
/// SCHWARTZ_VANISH_NEG
fn step_318() -> Unit raise {
  let t5570 = @simp.asm_simp_tac(@list.List([thm_store.get("SCHWARTZ_REFLECT")]))
  let t5569 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(x : Real) => (h : (Real) -> Cart[Real, 2])(-x)"), thm_store.get("SCHWARTZ_VANISH")))
  let t5571 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5569), t5570)
  thm_store.set("SCHWARTZ_VANISH_NEG", @tactics.prove(@term_syntax.parse_term("∀ h : (Real) -> Cart[Real, 2], schwartz(h) → op_minus_minus_gt((a : Real) => h(-a), vec(0), at_posinfinity)"), t5571))
}

///|
/// SCHWARTZ_MOD_ABSINT
fn step_319() -> Unit raise {
  let t5574 = @simp.asm_rewrite_tac(@list.List([]))
  let t5573 = @tactics.match_mp_tac(thm_store.get("SCHWARTZ_ABSINT"))
  let t5572 = @tactics.match_mp_tac(thm_store.get("FOURIER_MODULATION_ABSINT"))
  let t5575 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5572), t5573), t5574)
  thm_store.set("SCHWARTZ_MOD_ABSINT", @tactics.prove(@term_syntax.parse_term("∀ h : (Real) -> Cart[Real, 2], ∀ y : Real, schwartz(h) → absolutely_integrable_on((x : Cart[Real, Unit]) => cexp(-(ii * (Cx(y) * Cx(drop(x))))) * h(drop(x)), UNIV)"), t5575))
}

///|
/// FOURIER_SCHWARTZ_YMUL_U
fn step_320() -> Unit raise {
  let t5605 = @simp.asm_rewrite_tac(@list.List([]))
  let t5604 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t5606 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SCHWARTZ_MOD_ABSINT")), t5604), t5605)
  let t5603 = @simp.asm_rewrite_tac(@list.List([]))
  let t5602 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t5607 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SCHWARTZ_MOD_ABSINT")), t5602), t5603)
  let t5601 = @simp.asm_rewrite_tac(@list.List([]))
  let t5600 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t5608 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SCHWARTZ_VANISH_NEG")), t5600), t5601)
  let t5599 = @simp.asm_rewrite_tac(@list.List([]))
  let t5598 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t5609 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SCHWARTZ_VANISH")), t5598), t5599)
  let t5597 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("SUC(0) == 1"))]))
  let t5592 = @term_syntax.parse_term("(x : Real)")
  let t5593 = @list.List([@term_syntax.parse_term("0"), t5592])
  let t5596 = @tactics.first_x_assum(fn(x5595 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x5594 : @kernel.Thm) => @bool.specl(t5593, x5594))(x5595))
  })
  let t5610 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)")), t5596), t5597), t5609, t5608, t5607, t5606])
  let t5588 = @tactics.repeat_tac(@tactics.conj_tac)
  let t5587 = @tactics.match_mp_tac(thm_store.get("FOURIER_283CI"))
  let t5586 = @tactics.first_x_assum(fn(x5583 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x5583
    let t5585 = @term_syntax.parse_term("(d : (Num, Real) -> Cart[Real, 2])(0) == (h : (Real) -> Cart[Real, 2])")
    if (@kernel.concl(th) == t5585) {
      @tactics.subst1_tac(@equal.sym(th))
    } else {
      @tactics.no_tac
    }
  })
  let t5582 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Real)"))
  let t5581 = @list.List([@simp.asm_rewrite_tac(@list.List([])), @tactics.all_tac])
  let t5580 = @tactics.exists_tac(@term_syntax.parse_term("(d : (Num, Real) -> Cart[Real, 2])(1)"))
  let t5576 = @drule.match_mp(thm_store.get("SCHWARTZ_CHAIN_ALL"))
  let t5577 = @tactics.x_choose_then(@term_syntax.parse_term("(d : (Num, Real) -> Cart[Real, 2])"))(@tactics.strip_assume_tac)
  let t5579 = @tactics.first_assum(fn(x5578 : @kernel.Thm) -> @tactics.Tactic raise {
    t5577(t5576(x5578))
  })
  let t5611 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5579), t5580), @tactics.conj_tac), t5581), t5582), t5586), t5587), t5588), t5610)
  thm_store.set("FOURIER_SCHWARTZ_YMUL_U", @tactics.prove(@term_syntax.parse_term("∀ h : (Real) -> Cart[Real, 2], schwartz(h) → (∃ hp : (Real) -> Cart[Real, 2], schwartz(hp) && (∀ y : Real, fourier(hp, y) == ii * Cx(y) * fourier(h, y)))"), t5611))
}

///|
/// FOURIER_SCHWARTZ_YPOW_BOUND
fn step_321() -> Unit raise {
  let t5645 = @simp.rewrite_tac(@list.List([@realax.thm("real_pow")]))
  let t5644 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_MUL"), @complexes.thm("COMPLEX_NORM_II"), @complexes.thm("COMPLEX_NORM_CX")]))
  let t5643 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) == (b : Real) → b <= (B : Real) → a <= B")))
  let t5642 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Real)"))
  let t5641 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t5640 = @tactics.x_gen_tac(@term_syntax.parse_term("(B : Real)"))
  let t5639 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t5638 = @simp.asm_rewrite_tac(@list.List([]))
  let t5634 = @term_syntax.parse_term("(hp : (Real) -> Cart[Real, 2])")
  let t5637 = @tactics.first_x_assum(fn(x5636 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x5635 : @kernel.Thm) => @bool.spec(t5634, x5635))(x5636))
  })
  let t5627 = @drule.match_mp(thm_store.get("FOURIER_SCHWARTZ_YMUL_U"))
  let t5628 = @tactics.x_choose_then(@term_syntax.parse_term("(hp : (Real) -> Cart[Real, 2])"))(@tactics.strip_assume_tac)
  let t5630 = @tactics.first_assum(fn(x5629 : @kernel.Thm) -> @tactics.Tactic raise {
    t5628(t5627(x5629))
  })
  let t5646 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5630), t5637), t5638), t5639), t5640), t5641), t5642), t5643), t5644), t5645), @calc_rat.real_arith_tac)
  let t5626 = @simp.rewrite_tac(@list.List([]))
  let t5625 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t5622 = @drule.match_mp(thm_store.get("FOURIER_BOUND_UNIFORM"))
  let t5624 = @tactics.disch_then(fn(x5623 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t5622(x5623))
  })
  let t5616 = @drule.match_mp(thm_store.get("SCHWARTZ_ABSINT"))
  let t5618 = @tactics.first_assum(fn(x5617 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t5616(x5617))
  })
  let t5612 = @simp.rewrite_tac(@list.List([@realax.thm("real_pow"), @realax.thm("REAL_MUL_LID")]))
  let t5647 = @tactics.thenl(@nums.induct_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5612), t5618), t5624), t5625), t5626), t5646]))
  thm_store.set("FOURIER_SCHWARTZ_YPOW_BOUND", @tactics.prove(@term_syntax.parse_term("∀ k : Num, ∀ h : (Real) -> Cart[Real, 2], schwartz(h) → (∃ B : Real, ∀ y : Real, pow(abs(y), k) * norm(fourier(h, y)) <= B)"), t5647))
}

///|
/// SCHWARTZ_FOURIER
fn step_322() -> Unit raise {
  let t5676 = @simp.rewrite_tac(@list.List([@real.thm("REAL_POW_ONE"), @realax.thm("REAL_MUL_LID")]))
  let t5675 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_MUL"), @complexes.thm("COMPLEX_NORM_POW"), @vectors.thm("NORM_NEG"), @complexes.thm("COMPLEX_NORM_II")]))
  let t5674 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t5673 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t5672 = @tactics.x_gen_tac(@term_syntax.parse_term("(B : Real)"))
  let t5671 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t5670 = @simp.asm_rewrite_tac(@list.List([]))
  let t5668 = @term_syntax.parse_term("(gg : (Num, Real) -> Cart[Real, 2])((m : Num))")
  let t5669 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(k : Num)"), t5668]), thm_store.get("FOURIER_SCHWARTZ_YPOW_BOUND")))
  let t5667 = @term_syntax.parse_term("(m : Num)")
  let t5677 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(k : Num)"), t5667])), t5669), t5670), t5671), t5672), t5673), t5674), t5675), t5676)
  let t5666 = @simp.asm_rewrite_tac(@list.List([]))
  let t5664 = @term_syntax.parse_term("(x : Real)")
  let t5665 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(gg : (Num, Real) -> Cart[Real, 2])((n : Num))"), t5664]), thm_store.get("FOURIER_SCHWARTZ_DERIV")))
  let t5663 = @tactics.match_mp_tac(thm_store.get("CONST_CHAIN_DERIV"))
  let t5661 = @tactics.conv_tac(@complexes.complex_ring)
  let t5662 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@complexes.thm("complex_pow")])), t5661), @tactics.all_tac])
  let t5660 = @tactics.subgoal_then(@term_syntax.parse_term("pow(-ii, SUC((n : Num))) * fourier((gg : (Num, Real) -> Cart[Real, 2])(SUC(n)), (x : Real)) == pow(-ii, n) * (-ii * fourier((t : Real) => Cx(t) * gg(n, t), x))"), (x5657 : @kernel.Thm) => @tactics.subst1_tac(x5657))
  let t5678 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5660), t5662), t5663), t5665), t5666)
  let t5656 = @simp.asm_rewrite_tac(@list.List([]))
  let t5679 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.thm("complex_pow"), @complexes.thm("COMPLEX_MUL_LID"), @class.thm("FUN_EQ_THM")])), t5656), t5678, t5677])
  let t5655 = @tactics.repeat_tac(@tactics.conj_tac)
  let t5654 = @simp.rewrite_tac(@list.List([]))
  let t5653 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => (y : Real) => pow(-ii, n) * fourier((gg : (Num, Real) -> Cart[Real, 2])(n), y)"))
  let t5652 = @simp.rewrite_tac(@list.List([thm_store.get("schwartz")]))
  let t5648 = @drule.match_mp(thm_store.get("XPOW_SCHWARTZ_SEQ"))
  let t5649 = @tactics.x_choose_then(@term_syntax.parse_term("(gg : (Num, Real) -> Cart[Real, 2])"))(@tactics.strip_assume_tac)
  let t5651 = @tactics.first_assum(fn(x5650 : @kernel.Thm) -> @tactics.Tactic raise {
    t5649(t5648(x5650))
  })
  let t5680 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t5651), t5652), t5653), t5654), t5655), t5679)
  thm_store.set("SCHWARTZ_FOURIER", @tactics.prove(@term_syntax.parse_term("∀ g : (Real) -> Cart[Real, 2], schwartz(g) → schwartz(fourier(g))"), t5680))
}

///|
/// FOURIER_L2_REP
fn step_323() -> Unit raise {
  let t5908 = @tactics.use_then("FNCONV", fn(x5906 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_5 = x5906
    @simp.rewrite_tac(@list.List([th_5]))
  })
  let t5905 = @tactics.disch_then(@tactics.match_mp_tac)
  let t5904 = @simp.asm_rewrite_tac(@list.List([]))
  let t5900 = @term_syntax.parse_term("(UNIV : (Cart[Real, Unit]) -> Bool)")
  let t5901 = @term_syntax.parse_term("(z : Cart[Real, Unit]) => cnj(fourier((h : (Real) -> Cart[Real, 2]), drop(z)))")
  let t5902 = @term_syntax.parse_term("(f : (Cart[Real, Unit]) -> Cart[Real, 2])")
  let t5903 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(n : Num) => (z : Cart[Real, Unit]) => (fn_ : (Num, Real) -> Cart[Real, 2])(n, drop(z))"), t5902, t5901, t5900]), @lpspaces.thm("LPRODUCT_L2LIM")))
  let t5899 = @list.List([@simp.rewrite_tac(@list.List([@lpspaces.thm("lproduct"), @complexes.thm("CNJ_CNJ")])), @tactics.all_tac])
  let t5898 = @tactics.subgoal_then(@term_syntax.parse_term("integral(UNIV, (z : Cart[Real, Unit]) => (f : (Cart[Real, Unit]) -> Cart[Real, 2])(z) * fourier((h : (Real) -> Cart[Real, 2]), drop(z))) == lproduct(UNIV, f, (z : Cart[Real, Unit]) => cnj(fourier(h, drop(z))))"), (x5895 : @kernel.Thm) => @tactics.subst1_tac(x5895))
  let t5893 = @simp.rewrite_tac(@list.List([@lpspaces.thm("lproduct"), @complexes.thm("CNJ_CNJ")]))
  let t5894 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @tactics.gen_tac), t5893), @tactics.all_tac])
  let t5892 = @tactics.subgoal_then(@term_syntax.parse_term("((n : Num) => integral(UNIV, (z : Cart[Real, Unit]) => (fn_ : (Num, Real) -> Cart[Real, 2])(n, drop(z)) * fourier((h : (Real) -> Cart[Real, 2]), drop(z)))) == ((n : Num) => lproduct(UNIV, (z : Cart[Real, Unit]) => fn_(n, drop(z)), (z : Cart[Real, Unit]) => cnj(fourier(h, drop(z)))))"), (x5889 : @kernel.Thm) => @tactics.subst1_tac(x5889))
  let t5887 = @simp.asm_rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t5886 = @tactics.match_mp_tac(thm_store.get("SCHWARTZ_L2"))
  let t5888 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@lpspaces.thm("LSPACE_CNJ")), t5886), t5887), @tactics.all_tac])
  let t5885 = @tactics.subgoal_then(@term_syntax.parse_term("IN((z : Cart[Real, Unit]) => cnj(fourier((h : (Real) -> Cart[Real, 2]), drop(z))), lspace(UNIV, real_of_num(2)))"), (x5882 : @kernel.Thm) => @tactics.assume_tac(x5882))
  let t5880 = @simp.asm_rewrite_tac(@list.List([]))
  let t5881 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SCHWARTZ_FOURIER")), t5880), @tactics.all_tac])
  let t5879 = @tactics.subgoal_then(@term_syntax.parse_term("schwartz(fourier((h : (Real) -> Cart[Real, 2])))"), (x5876 : @kernel.Thm) => @tactics.assume_tac(x5876))
  let t5873 = @tactics.then_tac(@tactics.disch_then(fn(x5872 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.subst1_tac)(@equal.sym(x5872))
  }), @tactics.refl_tac)
  let t5868 = @simp.asm_rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t5874 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @tactics.match_mp_tac(thm_store.get("SCHWARTZ_ABSINT"))), t5868), t5873])
  let t5866 = @term_syntax.parse_term("(h : (Real) -> Cart[Real, 2])")
  let t5867 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(fn_ : (Num, Real) -> Cart[Real, 2])((n : Num))"), t5866]), thm_store.get("FOURIER_283O")))
  let t5865 = @simp.rewrite_tac(@list.List([]))
  let t5875 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.expand_tac("gn")), t5865), t5867), @tactics.ants_tac), t5874), @tactics.all_tac])
  let t5864 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, integral(UNIV, (z : Cart[Real, Unit]) => (gn : (Num, Cart[Real, Unit]) -> Cart[Real, 2])(n, z) * (h : (Real) -> Cart[Real, 2])(drop(z))) == integral(UNIV, (z : Cart[Real, Unit]) => (fn_ : (Num, Real) -> Cart[Real, 2])(n, drop(z)) * fourier(h, drop(z)))"), fn(x5862 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_4 = x5862
    @simp.rewrite_tac(@list.List([th_4]))
  })
  let t5860 = @tactics.use_then("RCONV", fn(x5858 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_3 = x5858
    @simp.rewrite_tac(@list.List([th_3]))
  })
  let t5857 = @simp.asm_rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t5856 = @tactics.match_mp_tac(@lpspaces.thm("LPRODUCT_L2LIM"))
  let t5855 = @list.List([@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@lpspaces.thm("lproduct"), @complexes.thm("CNJ_CNJ")]))), @tactics.all_tac])
  let t5854 = @tactics.subgoal_then(@term_syntax.parse_term("∀ a : (Cart[Real, Unit]) -> Cart[Real, 2], integral(UNIV, (z : Cart[Real, Unit]) => a(z) * (h : (Real) -> Cart[Real, 2])(drop(z))) == lproduct(UNIV, a, (z : Cart[Real, Unit]) => cnj(h(drop(z))))"), fn(x5852 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_2 = x5852
    @simp.rewrite_tac(@list.List([th_2]))
  })
  let t5850 = @simp.asm_rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t5849 = @tactics.match_mp_tac(thm_store.get("SCHWARTZ_L2"))
  let t5851 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@lpspaces.thm("LSPACE_CNJ")), t5849), t5850), @tactics.all_tac])
  let t5861 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("IN((z : Cart[Real, Unit]) => cnj((h : (Real) -> Cart[Real, 2])(drop(z))), lspace(UNIV, real_of_num(2)))"), (x5846 : @kernel.Thm) => @tactics.assume_tac(x5846)), t5851), t5854), t5855), t5856), t5857), t5860), @tactics.all_tac])
  let t5845 = @simp.rewrite_tac(@list.List([@metric.thm("TRIVIAL_LIMIT_SEQUENTIALLY")]))
  let t5844 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => integral(UNIV, (z : Cart[Real, Unit]) => (gn : (Num, Cart[Real, Unit]) -> Cart[Real, 2])(n, z) * (h : (Real) -> Cart[Real, 2])(drop(z)))"))
  let t5843 = @tactics.match_mp_tac(@bool.ispec(@term_syntax.parse_term("sequentially"), @topology.thm("LIM_UNIQUE")))
  let t5842 = @tactics.x_gen_tac(@term_syntax.parse_term("(h : (Real) -> Cart[Real, 2])"))
  let t5840 = @tactics.use_then("RCONV", fn(x5838 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x5838
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t5837 = @simp.asm_rewrite_tac(@list.List([]))
  let t5836 = @tactics.exists_tac(@term_syntax.parse_term("(gn : (Num, Cart[Real, Unit]) -> Cart[Real, 2])"))
  let t5841 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("L2LIM_NORM")), t5836), t5837), t5840), @tactics.all_tac])
  let t5832 = @simp.asm_rewrite_tac(@list.List([@arith.thm("GE")]))
  let t5831 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t5833 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([])), t5831), t5832)
  let t5830 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_ABS_SUB")]))
  let t5828 = @term_syntax.parse_term("(f : (Cart[Real, Unit]) -> Cart[Real, 2])")
  let t5829 = @term_syntax.parse_term("(z : Cart[Real, Unit]) => (fn_ : (Num, Real) -> Cart[Real, 2])((n : Num), drop(z))")
  let t5834 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(UNIV : (Cart[Real, Unit]) -> Bool)"), t5829, t5828]), thm_store.get("LNORM_REV"))), t5830), t5833])
  let t5827 = @tactics.exists_tac(@term_syntax.parse_term("lnorm(UNIV, real_of_num(2), (z : Cart[Real, Unit]) => ((z : Cart[Real, Unit]) => (fn_ : (Num, Real) -> Cart[Real, 2])((n : Num), drop(z)))(z) - (f : (Cart[Real, Unit]) -> Cart[Real, 2])(z))"))
  let t5826 = @tactics.match_mp_tac(@realarith.thm("REAL_LET_TRANS"))
  let t5825 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t5824 = @tactics.exists_tac(@term_syntax.parse_term("(N : Num)"))
  let t5821 = @term_syntax.parse_term("(N : Num)")
  let t5823 = @tactics.disch_then((x5822 : @kernel.Thm) => @tactics.x_choose_tac(t5821, x5822))
  let t5817 = @term_syntax.parse_term("(e : Real)")
  let t5820 = @tactics.use_then("FNCONV", fn(x5819 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x5818 : @kernel.Thm) => @bool.spec(t5817, x5818))(x5819))
  })
  let t5813 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t5812 = @simp.rewrite_tac(@list.List([@realanalysis.thm("REALLIM_SEQUENTIALLY")]))
  let t5810 = @tactics.use_then("PNORM", fn(x5808 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x5808
    @simp.rewrite_tac(@list.List([th]))
  })
  let t5811 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @tactics.gen_tac), t5810), @tactics.all_tac])
  let t5835 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("((n : Num) => lnorm(UNIV, real_of_num(2), (gn : (Num, Cart[Real, Unit]) -> Cart[Real, 2])(n))) == ((n : Num) => lnorm(UNIV, real_of_num(2), (z : Cart[Real, Unit]) => (fn_ : (Num, Real) -> Cart[Real, 2])(n, drop(z))))"), (x5805 : @kernel.Thm) => @tactics.subst1_tac(x5805)), t5811), t5812), t5813), @tactics.disch_tac), t5820), @tactics.ants_tac), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t5823), t5824), t5825), @tactics.disch_tac), t5826), t5827), @tactics.conj_tac), t5834), @tactics.all_tac])
  let t5804 = @tactics.subgoal_then(@term_syntax.parse_term("op_minus_minus_minus_gt((n : Num) => lnorm(UNIV, real_of_num(2), (gn : (Num, Cart[Real, Unit]) -> Cart[Real, 2])(n)), lnorm(UNIV, real_of_num(2), (f : (Cart[Real, Unit]) -> Cart[Real, 2])), sequentially)"), (x5801 : @kernel.Thm) => @tactics.label_tac("GNORMLIM", x5801))
  let t5798 = @simp.asm_rewrite_tac(@list.List([]))
  let t5797 = @tactics.match_mp_tac(thm_store.get("PLANCHEREL_LNORM_SCHWARTZ"))
  let t5796 = @simp.rewrite_tac(@list.List([]))
  let t5799 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.expand_tac("gn")), t5796), t5797), t5798), @tactics.all_tac])
  let t5795 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, lnorm(UNIV, real_of_num(2), (gn : (Num, Cart[Real, Unit]) -> Cart[Real, 2])(n)) == lnorm(UNIV, real_of_num(2), (z : Cart[Real, Unit]) => (fn_ : (Num, Real) -> Cart[Real, 2])(n, drop(z)))"), (x5792 : @kernel.Thm) => @tactics.label_tac("PNORM", x5792))
  let t5790 = @simp.asm_rewrite_tac(@list.List([]))
  let t5789 = @tactics.exists_tac(@term_syntax.parse_term("(g : (Cart[Real, Unit]) -> Cart[Real, 2])"))
  let t5787 = @tactics.conjuncts_then2((x5780 : @kernel.Thm) => @tactics.assume_tac(x5780), (x5784 : @kernel.Thm) => @tactics.label_tac("RCONV", x5784))
  let t5788 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(g : (Cart[Real, Unit]) -> Cart[Real, 2])"))(t5787))
  let t5779 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) <= real_of_num(2)"))]))
  let t5776 = @term_syntax.parse_term("(UNIV : (Cart[Real, Unit]) -> Bool)")
  let t5777 = @term_syntax.parse_term("real_of_num(2)")
  let t5778 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(gn : (Num, Cart[Real, Unit]) -> Cart[Real, 2])"), t5777, t5776]), @lpspaces.thm("RIESZ_FISCHER")))
  let t5771 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_LT_IMP_LE")]))
  let t5769 = @tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@arith.thm("GE"), @equal.gsym(@realax.thm("REAL_OF_NUM_LE"))]))), @calc_rat.asm_real_arith_tac)
  let t5770 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_OF_NUM_LT")])), @int.asm_arith_tac), t5769])
  let t5772 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_INV2")), @tactics.conj_tac), t5770), t5771])
  let t5768 = @tactics.exists_tac(@term_syntax.parse_term("inv(real_of_num((N : Num)))"))
  let t5767 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t5766 = @simp.asm_rewrite_tac(@list.List([]))
  let t5765 = @tactics.exists_tac(@term_syntax.parse_term("inv(real_of_num((n : Num)) + real_of_num(1))"))
  let t5773 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realarith.thm("REAL_LTE_TRANS")), t5765), t5766), t5767), t5768), @tactics.conj_tac), t5772)
  let t5763 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_LT_IMP_LE")]))
  let t5761 = @tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@arith.thm("GE"), @equal.gsym(@realax.thm("REAL_OF_NUM_LE"))]))), @calc_rat.asm_real_arith_tac)
  let t5762 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_OF_NUM_LT")])), @int.asm_arith_tac), t5761])
  let t5764 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_INV2")), @tactics.conj_tac), t5762), t5763])
  let t5760 = @tactics.exists_tac(@term_syntax.parse_term("inv(real_of_num((N : Num)))"))
  let t5759 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t5758 = @simp.asm_rewrite_tac(@list.List([]))
  let t5757 = @tactics.exists_tac(@term_syntax.parse_term("inv(real_of_num((m : Num)) + real_of_num(1))"))
  let t5756 = @tactics.match_mp_tac(@realarith.thm("REAL_LTE_TRANS"))
  let t5755 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("LNORM_SUB_SYM")])), @tactics.all_tac])
  let t5774 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("lnorm(UNIV, real_of_num(2), (z : Cart[Real, Unit]) => (fn_ : (Num, Real) -> Cart[Real, 2])((m : Num), drop(z)) - (f : (Cart[Real, Unit]) -> Cart[Real, 2])(z)) == lnorm(UNIV, real_of_num(2), (z : Cart[Real, Unit]) => f(z) - fn_(m, drop(z)))"), (x5752 : @kernel.Thm) => @tactics.subst1_tac(x5752)), t5755), t5756), t5757), t5758), t5759), t5760), @tactics.conj_tac), t5764), t5773])
  let t5751 = @tactics.match_mp_tac(@real.thm("REAL_LT_ADD2"))
  let t5750 = @tactics.exists_tac(@term_syntax.parse_term("(e : Real) / real_of_num(2) + e / real_of_num(2)"))
  let t5749 = @tactics.match_mp_tac(@realarith.thm("REAL_LTE_TRANS"))
  let t5747 = @simp.asm_rewrite_tac(@list.List([]))
  let t5748 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("LNORM_TRIANGLE_SUB")), t5747), @tactics.all_tac])
  let t5746 = @tactics.exists_tac(@term_syntax.parse_term("lnorm(UNIV, real_of_num(2), (z : Cart[Real, Unit]) => (fn_ : (Num, Real) -> Cart[Real, 2])((m : Num), drop(z)) - (f : (Cart[Real, Unit]) -> Cart[Real, 2])(z)) + lnorm(UNIV, real_of_num(2), (z : Cart[Real, Unit]) => f(z) - fn_((n : Num), drop(z)))"))
  let t5745 = @tactics.match_mp_tac(@realarith.thm("REAL_LET_TRANS"))
  let t5744 = @simp.asm_rewrite_tac(@list.List([]))
  let t5743 = @tactics.repeat_tac(@tactics.strip_tac)
  let t5742 = @tactics.exists_tac(@term_syntax.parse_term("(N : Num)"))
  let t5741 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(N : Num)"))(@tactics.strip_assume_tac))
  let t5740 = @simp.asm_rewrite_tac(@list.List([@misc.thm("REAL_HALF")]))
  let t5739 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(e : Real) / real_of_num(2)"), @real.thm("REAL_ARCH_INV")))
  let t5775 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)")), @tactics.disch_tac), t5739), t5740), t5741), t5742), t5743), t5744), t5745), t5746), @tactics.conj_tac), t5748), t5749), t5750), @tactics.conj_tac), @list.List([@tactics.all_tac, @calc_rat.real_arith_tac])), t5751), @tactics.conj_tac), t5774), @tactics.all_tac])
  let t5738 = @tactics.subgoal_then(@term_syntax.parse_term("∀ e : Real, real_of_num(0) < e → (∃ N : Num, ∀ m : Num, ∀ n : Num, m >= N && n >= N → lnorm(UNIV, real_of_num(2), (z : Cart[Real, Unit]) => (gn : (Num, Cart[Real, Unit]) -> Cart[Real, 2])(m, z) - gn(n, z)) < e)"), (x5735 : @kernel.Thm) => @tactics.assume_tac(x5735))
  let t5733 = @simp.asm_rewrite_tac(@list.List([]))
  let t5732 = @tactics.match_mp_tac(thm_store.get("PLANCHEREL_DIFF"))
  let t5731 = @simp.rewrite_tac(@list.List([]))
  let t5730 = @simp.expand_tac("gn")
  let t5734 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5730), t5731), t5732), t5733), @tactics.all_tac])
  let t5729 = @tactics.subgoal_then(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, lnorm(UNIV, real_of_num(2), (z : Cart[Real, Unit]) => (gn : (Num, Cart[Real, Unit]) -> Cart[Real, 2])(m, z) - gn(n, z)) == lnorm(UNIV, real_of_num(2), (z : Cart[Real, Unit]) => (fn_ : (Num, Real) -> Cart[Real, 2])(m, drop(z)) - fn_(n, drop(z)))"), (x5726 : @kernel.Thm) => @tactics.assume_tac(x5726))
  let t5723 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_LT_IMP_LE")]))
  let t5721 = @tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@arith.thm("GE"), @equal.gsym(@realax.thm("REAL_OF_NUM_LE"))]))), @calc_rat.asm_real_arith_tac)
  let t5722 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_OF_NUM_LT")])), @int.asm_arith_tac), t5721])
  let t5724 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_INV2")), @tactics.conj_tac), t5722), t5723])
  let t5720 = @tactics.exists_tac(@term_syntax.parse_term("inv(real_of_num((N : Num)))"))
  let t5719 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t5718 = @simp.asm_rewrite_tac(@list.List([]))
  let t5717 = @tactics.exists_tac(@term_syntax.parse_term("inv(real_of_num((n : Num)) + real_of_num(1))"))
  let t5716 = @tactics.match_mp_tac(@realarith.thm("REAL_LTE_TRANS"))
  let t5715 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("LNORM_SUB_SYM")])), @tactics.all_tac])
  let t5714 = @tactics.subgoal_then(@term_syntax.parse_term("lnorm(UNIV, real_of_num(2), (z : Cart[Real, Unit]) => (fn_ : (Num, Real) -> Cart[Real, 2])((n : Num), drop(z)) - (f : (Cart[Real, Unit]) -> Cart[Real, 2])(z)) == lnorm(UNIV, real_of_num(2), (z : Cart[Real, Unit]) => f(z) - fn_(n, drop(z)))"), (x5711 : @kernel.Thm) => @tactics.subst1_tac(x5711))
  let t5710 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t5709 = @tactics.exists_tac(@term_syntax.parse_term("(N : Num)"))
  let t5708 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(N : Num)"))(@tactics.strip_assume_tac))
  let t5707 = @simp.asm_rewrite_tac(@list.List([]))
  let t5706 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(e : Real)"), @real.thm("REAL_ARCH_INV")))
  let t5725 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)")), @tactics.disch_tac), t5706), t5707), t5708), t5709), t5710), @tactics.disch_tac), t5714), t5715), t5716), t5717), t5718), t5719), t5720), @tactics.conj_tac), t5724), @tactics.all_tac])
  let t5705 = @tactics.subgoal_then(@term_syntax.parse_term("∀ e : Real, real_of_num(0) < e → (∃ N : Num, ∀ n : Num, n >= N → lnorm(UNIV, real_of_num(2), (z : Cart[Real, Unit]) => (fn_ : (Num, Real) -> Cart[Real, 2])(n, drop(z)) - (f : (Cart[Real, Unit]) -> Cart[Real, 2])(z)) < e)"), (x5702 : @kernel.Thm) => @tactics.label_tac("FNCONV", x5702))
  let t5699 = @simp.asm_rewrite_tac(@list.List([]))
  let t5698 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t5700 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(thm_store.get("SCHWARTZ_L2"))), t5698), t5699), @tactics.all_tac])
  let t5697 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, IN((z : Cart[Real, Unit]) => (fn_ : (Num, Real) -> Cart[Real, 2])(n, drop(z)), lspace(UNIV, real_of_num(2)))"), (x5694 : @kernel.Thm) => @tactics.assume_tac(x5694))
  let t5692 = @simp.asm_rewrite_tac(@list.List([]))
  let t5691 = @tactics.match_mp_tac(thm_store.get("SCHWARTZ_FOURIER_L2"))
  let t5690 = @simp.rewrite_tac(@list.List([]))
  let t5693 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.expand_tac("gn")), t5690), t5691), t5692), @tactics.all_tac])
  let t5689 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, IN((gn : (Num, Cart[Real, Unit]) -> Cart[Real, 2])(n), lspace(UNIV, real_of_num(2)))"), (x5686 : @kernel.Thm) => @tactics.assume_tac(x5686))
  let t5685 = @simp.abbrev_tac(@term_syntax.parse_term("(gn : (Num, Cart[Real, Unit]) -> Cart[Real, 2]) == ((n : Num) => (z : Cart[Real, Unit]) => fourier((fn_ : (Num, Real) -> Cart[Real, 2])(n), drop(z)))"))
  let t5681 = @drule.match_mp(thm_store.get("SCHWARTZ_SEQ"))
  let t5682 = @tactics.x_choose_then(@term_syntax.parse_term("(fn_ : (Num, Real) -> Cart[Real, 2])"))(@tactics.strip_assume_tac)
  let t5684 = @tactics.first_assum(fn(x5683 : @kernel.Thm) -> @tactics.Tactic raise {
    t5682(t5681(x5683))
  })
  let t5909 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5684), t5685), t5689), t5693), t5697), t5700), t5705), t5725), t5729), t5734), t5738), t5775), t5778), t5779), t5788), t5789), t5790), t5795), t5799), t5804), t5835), @tactics.conj_tac), t5841), t5842), @tactics.disch_tac), t5843), t5844), t5845), @tactics.conj_tac), t5861), t5864), t5875), t5879), t5881), t5885), t5888), t5892), t5894), t5898), t5899), t5903), t5904), t5905), t5908)
  thm_store.set("FOURIER_L2_REP", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Cart[Real, 2], IN(f, lspace(UNIV, real_of_num(2))) → (∃ g : (Cart[Real, Unit]) -> Cart[Real, 2], IN(g, lspace(UNIV, real_of_num(2))) && lnorm(UNIV, real_of_num(2), g) == lnorm(UNIV, real_of_num(2), f) && (∀ h : (Real) -> Cart[Real, 2], schwartz(h) → integral(UNIV, (z : Cart[Real, Unit]) => g(z) * h(drop(z))) == integral(UNIV, (z : Cart[Real, Unit]) => f(z) * fourier(h, drop(z)))))"), t5909))
}

///|
/// AFFINE_IMAGE_UNIV
fn step_324() -> Unit raise {
  let t5914 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_MUL_LINV"), @vectors.thm("VECTOR_MUL_LID")]))
  let t5913 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_ADD_LDISTRIB"), @vectors.thm("VECTOR_MUL_ASSOC")]))
  let t5912 = @tactics.exists_tac(@term_syntax.parse_term("op_pct((c : Real), (x : Cart[Real, Unit])) + (b : Cart[Real, Unit])"))
  let t5911 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, Unit])"))
  let t5910 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_IMAGE"), @sets.thm("IN_UNIV")]))
  let t5915 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t5910), t5911), t5912), t5913), t5914), @vectors.vector_arith_tac)
  thm_store.set("AFFINE_IMAGE_UNIV", @tactics.prove(@term_syntax.parse_term("∀ c : Real, ∀ b : Cart[Real, Unit], !(c == real_of_num(0)) → IMAGE((x : Cart[Real, Unit]) => op_pct(inv(c), x) + -op_pct(inv(c), b), UNIV) == UNIV"), t5915))
}

///|
/// INTEGRAL_DILATE_UNIV
fn step_325() -> Unit raise {
  let t5925 = @drule.match_mp(@integration.thm("INTEGRAL_UNIQUE"))
  let t5927 = @tactics.disch_then(fn(x5926 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.subst1_tac)(t5925(x5926))
  })
  let t5921 = @simp.asm_simp_tac(@list.List([@integration.thm("INTEGRABLE_INTEGRAL"), thm_store.get("AFFINE_IMAGE_UNIV"), @cart.thm("DIMINDEX_1"), @real.thm("REAL_POW_1")]))
  let t5916 = @term_syntax.parse_term("(b : Cart[Real, Unit])")
  let t5917 = @term_syntax.parse_term("(c : Real)")
  let t5918 = @term_syntax.parse_term("(UNIV : (Cart[Real, Unit]) -> Bool)")
  let t5919 = @term_syntax.parse_term("integral(UNIV, (ff : (Cart[Real, Unit]) -> Cart[Real, N]))")
  let t5920 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(ff : (Cart[Real, Unit]) -> Cart[Real, N])"), t5919, t5918, t5917, t5916]), @integration.thm("HAS_INTEGRAL_AFFINITY")))
  let t5928 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5920), t5921), t5927), @tactics.refl_tac)
  thm_store.set("INTEGRAL_DILATE_UNIV", @tactics.prove(@term_syntax.parse_term("∀ ff : (Cart[Real, Unit]) -> Cart[Real, N], ∀ c : Real, ∀ b : Cart[Real, Unit], !(c == real_of_num(0)) && integrable_on(ff, UNIV) → integral(UNIV, (x : Cart[Real, Unit]) => ff(op_pct(c, x) + b)) == op_pct(inv(abs(c)), integral(UNIV, ff))"), t5928))
}

///|
/// INTEGRABLE_DILATE_UNIV
fn step_326() -> Unit raise {
  let t5941 = @simp.rewrite_tac(@list.List([]))
  let t5938 = @drule.match_mp(@integration.thm("HAS_INTEGRAL_INTEGRABLE"))
  let t5940 = @tactics.disch_then(fn(x5939 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t5938(x5939))
  })
  let t5934 = @simp.asm_simp_tac(@list.List([@integration.thm("INTEGRABLE_INTEGRAL"), thm_store.get("AFFINE_IMAGE_UNIV")]))
  let t5929 = @term_syntax.parse_term("(b : Cart[Real, Unit])")
  let t5930 = @term_syntax.parse_term("(c : Real)")
  let t5931 = @term_syntax.parse_term("(UNIV : (Cart[Real, Unit]) -> Bool)")
  let t5932 = @term_syntax.parse_term("integral(UNIV, (ff : (Cart[Real, Unit]) -> Cart[Real, N]))")
  let t5933 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(ff : (Cart[Real, Unit]) -> Cart[Real, N])"), t5932, t5931, t5930, t5929]), @integration.thm("HAS_INTEGRAL_AFFINITY")))
  let t5942 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5933), t5934), t5940), t5941)
  thm_store.set("INTEGRABLE_DILATE_UNIV", @tactics.prove(@term_syntax.parse_term("∀ ff : (Cart[Real, Unit]) -> Cart[Real, N], ∀ c : Real, ∀ b : Cart[Real, Unit], !(c == real_of_num(0)) && integrable_on(ff, UNIV) → integrable_on((x : Cart[Real, Unit]) => ff(op_pct(c, x) + b), UNIV)"), t5942))
}

///|
/// MAXPOW_LE
fn step_327() -> Unit raise {
  let t5949 = @simp.asm_rewrite_tac(@list.List([]))
  let t5948 = @tactics.match_mp_tac(@real.thm("REAL_POW_LE"))
  let t5947 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → (y : Real) <= x + y")))
  let t5950 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(C : Real) <= (t : Real) → max(C, t) == t"))])), t5947), t5948), t5949)
  let t5946 = @simp.asm_rewrite_tac(@list.List([]))
  let t5945 = @tactics.match_mp_tac(@real.thm("REAL_POW_LE"))
  let t5944 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (y : Real) → (x : Real) <= x + y")))
  let t5951 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(t : Real) <= (C : Real) → max(C, t) == C"))])), t5944), t5945), t5946), t5950])
  let t5943 = @tactics.disj_cases_tac(@calc_rat.real_arith(@term_syntax.parse_term("(t : Real) <= (C : Real) || C <= t")))
  let t5952 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5943), t5951)
  thm_store.set("MAXPOW_LE", @tactics.prove(@term_syntax.parse_term("∀ C : Real, ∀ t : Real, ∀ k : Num, real_of_num(0) <= C && real_of_num(0) <= t → pow(max(C, t), k) <= pow(C, k) + pow(t, k)"), t5952))
}

///|
/// POW_ADD_2BOUND
fn step_328() -> Unit raise {
  let t5963 = @simp.rewrite_tac(@list.List([]))
  let t5962 = @tactics.match_mp_tac(@real.thm("REAL_POW_LE"))
  let t5964 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t5962), @calc_rat.real_arith_tac), t5963])
  let t5959 = @term_syntax.parse_term("pow((C : Real), (k : Num)) + pow((t : Real), k)")
  let t5960 = @term_syntax.parse_term("pow(max((C : Real), (t : Real)), (k : Num))")
  let t5961 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("pow(real_of_num(2), (k : Num))"), t5960, t5959]), @real.thm("REAL_LE_LMUL")))
  let t5958 = @simp.asm_rewrite_tac(@list.List([]))
  let t5955 = @term_syntax.parse_term("(k : Num)")
  let t5956 = @term_syntax.parse_term("(t : Real)")
  let t5957 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(C : Real)"), t5956, t5955]), thm_store.get("MAXPOW_LE")))
  let t5965 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_POW_MUL")])), t5957), t5958), @tactics.disch_tac), t5961), @tactics.ants_tac), t5964)
  let t5966 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_POW_LE2")), @calc_rat.asm_real_arith_tac), t5965])
  let t5954 = @tactics.exists_tac(@term_syntax.parse_term("pow(real_of_num(2) * max((C : Real), (t : Real)), (k : Num))"))
  let t5953 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t5967 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5953), t5954), @tactics.conj_tac), t5966)
  thm_store.set("POW_ADD_2BOUND", @tactics.prove(@term_syntax.parse_term("∀ C : Real, ∀ t : Real, ∀ k : Num, real_of_num(0) <= C && real_of_num(0) <= t → pow(C + t, k) <= pow(real_of_num(2), k) * (pow(C, k) + pow(t, k))"), t5967))
}

///|
/// AFFINE_XPOW_BOUND
fn step_329() -> Unit raise {
  let t5987 = @simp.rewrite_tac(@list.List([]))
  let t5983 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_POS")]))
  let t5984 = @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("POW_ADD_2BOUND")), t5983)
  let t5982 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_POS")]))
  let t5985 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_POW_LE2")), t5982), @calc_rat.real_arith_tac), t5984])
  let t5981 = @tactics.exists_tac(@term_syntax.parse_term("pow(abs((c : Real) + (s : Real) * (x : Real)) + abs(c), (k : Num))"))
  let t5986 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS")), t5981), @tactics.conj_tac), t5985)
  let t5980 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LE_INV_EQ"), @real.thm("REAL_ABS_POS")]))
  let t5988 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_POW_LE")), t5980), t5986])), t5987])
  let t5977 = @term_syntax.parse_term("pow(real_of_num(2), (k : Num)) * (pow(abs((c : Real) + (s : Real) * (x : Real)), k) + pow(abs(c), k))")
  let t5978 = @term_syntax.parse_term("pow(abs((c : Real) + (s : Real) * (x : Real) - c), (k : Num))")
  let t5979 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("pow(inv(abs((s : Real))), (k : Num))"), t5978, t5977]), @real.thm("REAL_LE_LMUL")))
  let t5976 = @simp.rewrite_tac(@list.List([@real.thm("REAL_POW_MUL"), @equal.gsym(@real.thm("REAL_POW_INV"))]))
  let t5974 = @tactics.conv_tac(@calc_rat.real_field)
  let t5973 = @tactics.undisch_tac(@term_syntax.parse_term("!((s : Real) == real_of_num(0))"))
  let t5972 = @equal.gsym(@real.thm("REAL_ABS_MUL"))
  let t5975 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_ABS_INV")), t5972])), @tactics.ap_term_tac), t5973), t5974), @tactics.all_tac])
  let t5971 = @tactics.subgoal_then(@term_syntax.parse_term("abs((x : Real)) == inv(abs((s : Real))) * abs((c : Real) + s * x - c)"), (x5968 : @kernel.Thm) => @tactics.subst1_tac(x5968))
  let t5989 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5971), t5975), t5976), t5979), @tactics.ants_tac), t5988)
  thm_store.set("AFFINE_XPOW_BOUND", @tactics.prove(@term_syntax.parse_term("∀ s : Real, ∀ c : Real, ∀ k : Num, ∀ x : Real, !(s == real_of_num(0)) → pow(abs(x), k) <= inv(pow(abs(s), k)) * (pow(real_of_num(2), k) * (pow(abs(c + s * x), k) + pow(abs(c), k)))"), t5989))
}

///|
/// AFFINE_WEIGHT_BOUND
fn step_330() -> Unit raise {
  let t6014 = @simp.rewrite_tac(@list.List([]))
  let t6011 = @simp.rewrite_tac(@list.List([]))
  let t6009 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_POW_LE"), @real.thm("REAL_ABS_POS")]))
  let t6006 = @term_syntax.parse_term("(B0 : Real)")
  let t6007 = @term_syntax.parse_term("(N : Real)")
  let t6008 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("pow(abs((c : Real)), (k : Num))"), t6007, t6006]), @real.thm("REAL_LE_LMUL")))
  let t6005 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_MUL_ASSOC"))]))
  let t6004 = @simp.asm_rewrite_tac(@list.List([]))
  let t6003 = @tactics.match_mp_tac(@real.thm("REAL_LE_ADD2"))
  let t6010 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_ADD_RDISTRIB")])), t6003), t6004), t6005), t6008), t6009)
  let t6012 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_POW_LE")), @calc_rat.real_arith_tac), t6010])), t6011])
  let t6000 = @term_syntax.parse_term("(Bk : Real) + pow(abs((c : Real)), (k : Num)) * (B0 : Real)")
  let t6001 = @term_syntax.parse_term("(pow(abs((c : Real) + (s : Real) * (x : Real)), (k : Num)) + pow(abs(c), k)) * (N : Real)")
  let t6002 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("pow(real_of_num(2), (k : Num))"), t6001, t6000]), @real.thm("REAL_LE_LMUL")))
  let t6013 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_MUL_ASSOC"))])), t6002), @tactics.ants_tac), t6012)
  let t5999 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_POS")]))
  let t5998 = @tactics.match_mp_tac(@real.thm("REAL_POW_LE"))
  let t6015 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LE_INV")), t5998), t5999), t6013])), t6014])
  let t5995 = @term_syntax.parse_term("pow(real_of_num(2), (k : Num)) * ((Bk : Real) + pow(abs((c : Real)), k) * (B0 : Real))")
  let t5996 = @term_syntax.parse_term("pow(real_of_num(2), (k : Num)) * ((pow(abs((c : Real) + (s : Real) * (x : Real)), k) + pow(abs(c), k)) * (N : Real))")
  let t5997 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("inv(pow(abs((s : Real)), (k : Num)))"), t5996, t5995]), @real.thm("REAL_LE_LMUL")))
  let t6016 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_MUL_ASSOC"))])), t5997), @tactics.ants_tac), t6015)
  let t5994 = @simp.asm_simp_tac(@list.List([thm_store.get("AFFINE_XPOW_BOUND")]))
  let t5992 = @term_syntax.parse_term("(N : Real)")
  let t5993 = @term_syntax.parse_term("inv(pow(abs((s : Real)), (k : Num))) * (pow(real_of_num(2), k) * (pow(abs((c : Real) + s * (x : Real)), k) + pow(abs(c), k)))")
  let t6017 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("pow(abs((x : Real)), (k : Num))"), t5993, t5992]), @real.thm("REAL_LE_RMUL"))), t5994), t6016])
  let t5991 = @tactics.exists_tac(@term_syntax.parse_term("inv(pow(abs((s : Real)), (k : Num))) * (pow(real_of_num(2), k) * (pow(abs((c : Real) + s * (x : Real)), k) + pow(abs(c), k))) * (N : Real)"))
  let t5990 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t6018 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5990), t5991), @tactics.conj_tac), t6017)
  thm_store.set("AFFINE_WEIGHT_BOUND", @tactics.prove(@term_syntax.parse_term("∀ s : Real, ∀ c : Real, ∀ k : Num, ∀ x : Real, ∀ N : Real, ∀ B0 : Real, ∀ Bk : Real, !(s == real_of_num(0)) && real_of_num(0) <= N && pow(abs(c + s * x), k) * N <= Bk && N <= B0 → pow(abs(x), k) * N <= inv(pow(abs(s), k)) * (pow(real_of_num(2), k) * (Bk + pow(abs(c), k) * B0))"), t6018))
}

///|
/// SCHWARTZ_AFFINE
fn step_331() -> Unit raise {
  let t6058 = @simp.rewrite_tac(@list.List([@real.thm("REAL_MUL_AC")]))
  let t6059 = @tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) == (y : Real) → (a : Real) <= x → a <= y"))), t6058)
  let t6056 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("NORM_POS_LE")]))
  let t6057 = @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("AFFINE_WEIGHT_BOUND")), t6056)
  let t6055 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_POS")]))
  let t6060 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_POW_LE")), t6055), t6057])), t6059])
  let t6052 = @term_syntax.parse_term("inv(pow(abs((s : Real)), (k : Num))) * (pow(real_of_num(2), k) * ((Bk : Real) + pow(abs((c : Real)), k) * (B0 : Real)))")
  let t6053 = @term_syntax.parse_term("pow(abs((x : Real)), (k : Num)) * norm((d : (Num, Real) -> Cart[Real, 2])((m : Num), (c : Real) + (s : Real) * x))")
  let t6054 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("pow(abs((s : Real)), (m : Num))"), t6053, t6052]), @real.thm("REAL_LE_LMUL")))
  let t6051 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(ak : Real) * ((asm : Real) * (n : Real)) == asm * (ak * n)"))]))
  let t6050 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_MUL"), @complexes.thm("COMPLEX_NORM_POW"), @complexes.thm("COMPLEX_NORM_CX")]))
  let t6049 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t6048 = @tactics.exists_tac(@term_syntax.parse_term("pow(abs((s : Real)), (m : Num)) * (inv(pow(abs(s), (k : Num))) * (pow(real_of_num(2), k) * ((Bk : Real) + pow(abs((c : Real)), k) * (B0 : Real))))"))
  let t6047 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@realax.thm("real_pow"), @realax.thm("REAL_MUL_LID")])))
  let t6042 = @term_syntax.parse_term("(m : Num)")
  let t6043 = @list.List([@term_syntax.parse_term("(k : Num)"), t6042])
  let t6040 = @term_syntax.parse_term("(Bk : Real)")
  let t6046 = @tactics.first_assum(fn(x6045 : @kernel.Thm) -> @tactics.Tactic raise {
    ((x6041 : @kernel.Thm) => @tactics.x_choose_tac(t6040, x6041))(((x6044 : @kernel.Thm) => @bool.specl(t6043, x6044))(x6045))
  })
  let t6035 = @term_syntax.parse_term("(m : Num)")
  let t6036 = @list.List([@term_syntax.parse_term("0"), t6035])
  let t6033 = @term_syntax.parse_term("(B0 : Real)")
  let t6039 = @tactics.first_assum(fn(x6038 : @kernel.Thm) -> @tactics.Tactic raise {
    ((x6034 : @kernel.Thm) => @tactics.x_choose_tac(t6033, x6034))(((x6037 : @kernel.Thm) => @bool.specl(t6036, x6037))(x6038))
  })
  let t6032 = @term_syntax.parse_term("(m : Num)")
  let t6061 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(k : Num)"), t6032])), t6039), t6046), t6047), t6048), t6049), t6050), t6051), t6054), @tactics.ants_tac), t6060)
  let t6031 = @simp.rewrite_tac(@list.List([@complexes.thm("complex_pow")]))
  let t6030 = @simp.asm_rewrite_tac(@list.List([]))
  let t6028 = @term_syntax.parse_term("(s : Real)")
  let t6029 = @term_syntax.parse_term("(c : Real)")
  let t6062 = @tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(d : (Num, Real) -> Cart[Real, 2])"), t6029, t6028]), thm_store.get("AFFINE_CHAIN"))), t6030), t6031)
  let t6027 = @simp.asm_rewrite_tac(@list.List([]))
  let t6063 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), t6027), t6062, t6061])
  let t6026 = @tactics.repeat_tac(@tactics.conj_tac)
  let t6025 = @simp.rewrite_tac(@list.List([@complexes.thm("complex_pow"), @complexes.thm("COMPLEX_MUL_LID")]))
  let t6024 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => (x : Real) => pow(Cx((s : Real)), n) * (d : (Num, Real) -> Cart[Real, 2])(n, (c : Real) + s * x)"))
  let t6023 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.x_choose_then(@term_syntax.parse_term("(d : (Num, Real) -> Cart[Real, 2])"))(@tactics.strip_assume_tac), (x6020 : @kernel.Thm) => @tactics.assume_tac(x6020)))
  let t6019 = @simp.rewrite_tac(@list.List([thm_store.get("schwartz")]))
  let t6064 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t6019), t6023), t6024), t6025), t6026), t6063)
  thm_store.set("SCHWARTZ_AFFINE", @tactics.prove(@term_syntax.parse_term("∀ phi : (Real) -> Cart[Real, 2], ∀ s : Real, ∀ c : Real, schwartz(phi) && !(s == real_of_num(0)) → schwartz((x : Real) => phi(c + s * x))"), t6064))
}

///|
/// SCHWARTZ_CMUL
fn step_332() -> Unit raise {
  let t6093 = @tactics.disch_then((x6090 : @kernel.Thm) => @tactics.accept_tac(x6090))
  let t6089 = @simp.asm_rewrite_tac(@list.List([]))
  let t6094 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@simp.rewrite_tac(@list.List([@vectors.thm("NORM_POS_LE")])), t6089])), t6093])
  let t6086 = @term_syntax.parse_term("(B : Real)")
  let t6087 = @term_syntax.parse_term("pow(abs((x : Real)), (k : Num)) * norm((d : (Num, Real) -> Cart[Real, 2])((m : Num), x))")
  let t6088 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("norm((c : Cart[Real, 2]))"), t6087, t6086]), @real.thm("REAL_LE_LMUL")))
  let t6085 = @simp.gen_rewrite_tac(fn(x6082 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s6083 = @equal.land_conv(x6082)
    fn(x6084 : @kernel.Term) -> @kernel.Thm raise {
      s6083(x6084)
    }
  }, @list.List([@calc_rat.real_arith(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, ∀ cc : Real, a * (b * cc) == b * (a * cc)"))]))
  let t6081 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_MUL")]))
  let t6080 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t6079 = @tactics.exists_tac(@term_syntax.parse_term("norm((c : Cart[Real, 2])) * (B : Real)"))
  let t6074 = @term_syntax.parse_term("(m : Num)")
  let t6075 = @list.List([@term_syntax.parse_term("(k : Num)"), t6074])
  let t6072 = @term_syntax.parse_term("(B : Real)")
  let t6078 = @tactics.first_x_assum(fn(x6077 : @kernel.Thm) -> @tactics.Tactic raise {
    ((x6073 : @kernel.Thm) => @tactics.x_choose_tac(t6072, x6073))(((x6076 : @kernel.Thm) => @bool.specl(t6075, x6076))(x6077))
  })
  let t6095 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t6078), t6079), t6080), t6081), t6085), t6088), @tactics.ants_tac), t6094)
  let t6071 = @simp.asm_rewrite_tac(@list.List([]))
  let t6070 = @tactics.match_mp_tac(thm_store.get("CONST_CHAIN_DERIV"))
  let t6096 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t6070), t6071)
  let t6097 = @list.List([@simp.asm_rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), t6096, t6095])
  let t6069 = @tactics.repeat_tac(@tactics.conj_tac)
  let t6068 = @simp.rewrite_tac(@list.List([]))
  let t6067 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => (x : Real) => (c : Cart[Real, 2]) * (d : (Num, Real) -> Cart[Real, 2])(n, x)"))
  let t6066 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d : (Num, Real) -> Cart[Real, 2])"))(@tactics.strip_assume_tac))
  let t6065 = @simp.rewrite_tac(@list.List([thm_store.get("schwartz")]))
  let t6098 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t6065), t6066), t6067), t6068), t6069), t6097)
  thm_store.set("SCHWARTZ_CMUL", @tactics.prove(@term_syntax.parse_term("∀ h : (Real) -> Cart[Real, 2], ∀ c : Cart[Real, 2], schwartz(h) → schwartz((x : Real) => c * h(x))"), t6098))
}

///|
/// PHI_IS_FOURIER
fn step_333() -> Unit raise {
  let t6107 = @simp.asm_rewrite_tac(@list.List([]))
  let t6105 = @term_syntax.parse_term("(y : Real)")
  let t6106 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(phi : (Real) -> Cart[Real, 2])"), t6105]), thm_store.get("DOUBLE_TRANSFORM")))
  let t6104 = @tactics.disch_then((x6101 : @kernel.Thm) => @tactics.subst1_tac(x6101))
  let t6099 = @term_syntax.parse_term("(y : Real)")
  let t6100 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("fourier((phi : (Real) -> Cart[Real, 2]))"), t6099]), thm_store.get("FOURIER_REFLECT")))
  let t6108 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t6100), t6104), t6106), t6107)
  thm_store.set("PHI_IS_FOURIER", @tactics.prove(@term_syntax.parse_term("∀ phi : (Real) -> Cart[Real, 2], schwartz(phi) → (∀ y : Real, fourier((x : Real) => fourier(phi, -x), y) == phi(y))"), t6108))
}

///|
/// SCHWARTZ_MODULATE
fn step_334() -> Unit raise {
  let t6145 = @simp.asm_rewrite_tac(@list.List([]))
  let t6146 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SCHWARTZ_AFFINE")), t6145), @calc_rat.real_arith_tac)
  let t6147 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @tactics.gen_tac), @tactics.ap_term_tac), @calc_rat.real_arith_tac), t6146])
  let t6144 = @tactics.subgoal_then(@term_syntax.parse_term("((u : Real) => (psi : (Real) -> Cart[Real, 2])(u + (b : Real))) == ((u : Real) => psi(b + real_of_num(1) * u))"), (x6141 : @kernel.Thm) => @tactics.subst1_tac(x6141))
  let t6148 = @tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SCHWARTZ_FOURIER")), t6144), t6147)
  let t6138 = @simp.asm_rewrite_tac(@list.List([]))
  let t6139 = @tactics.then_tac(@tactics.disch_then((x6135 : @kernel.Thm) => @tactics.subst1_tac(x6135)), t6138)
  let t6134 = @simp.asm_rewrite_tac(@list.List([]))
  let t6133 = @tactics.match_mp_tac(thm_store.get("SCHWARTZ_MOD_ABSINT"))
  let t6140 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@integration.thm("ABSOLUTELY_INTEGRABLE_IMP_INTEGRABLE")), t6133), t6134), t6139])
  let t6130 = @term_syntax.parse_term("(x : Real)")
  let t6131 = @term_syntax.parse_term("(b : Real)")
  let t6132 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(psi : (Real) -> Cart[Real, 2])"), t6131, t6130]), thm_store.get("FOURIER_SHIFT")))
  let t6129 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t6149 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), t6129), t6132), @tactics.ants_tac), t6140), t6148])
  let t6128 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Real) => cexp(ii * (Cx((b : Real)) * Cx(x))) * (phi : (Real) -> Cart[Real, 2])(x)) == fourier((u : Real) => (psi : (Real) -> Cart[Real, 2])(u + b))"), (x6125 : @kernel.Thm) => @tactics.subst1_tac(x6125))
  let t6123 = @simp.asm_simp_tac(@list.List([thm_store.get("PHI_IS_FOURIER")]))
  let t6124 = @list.List([@tactics.then_tac(@simp.expand_tac("psi"), t6123), @tactics.all_tac])
  let t6122 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, fourier((psi : (Real) -> Cart[Real, 2]), x) == (phi : (Real) -> Cart[Real, 2])(x)"), (x6119 : @kernel.Thm) => @tactics.assume_tac(x6119))
  let t6117 = @simp.asm_rewrite_tac(@list.List([]))
  let t6116 = @tactics.match_mp_tac(thm_store.get("SCHWARTZ_FOURIER"))
  let t6115 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX")]))
  let t6114 = @tactics.match_mp_tac(thm_store.get("SCHWARTZ_REFLECT"))
  let t6118 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("psi"), t6114), t6115), t6116), t6117), @tactics.all_tac])
  let t6113 = @tactics.subgoal_then(@term_syntax.parse_term("schwartz((psi : (Real) -> Cart[Real, 2]))"), (x6110 : @kernel.Thm) => @tactics.assume_tac(x6110))
  let t6109 = @simp.abbrev_tac(@term_syntax.parse_term("(psi : (Real) -> Cart[Real, 2]) == ((x : Real) => fourier((phi : (Real) -> Cart[Real, 2]), -x))"))
  let t6150 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t6109), t6113), t6118), t6122), t6124), t6128), t6149)
  thm_store.set("SCHWARTZ_MODULATE", @tactics.prove(@term_syntax.parse_term("∀ phi : (Real) -> Cart[Real, 2], ∀ b : Real, schwartz(phi) → schwartz((x : Real) => cexp(ii * (Cx(b) * Cx(x))) * phi(x))"), t6150))
}

///|
/// SCHWARTZ_MODAFFINE
fn step_335() -> Unit raise {
  let t6156 = @simp.asm_rewrite_tac(@list.List([]))
  let t6157 = @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SCHWARTZ_AFFINE")), t6156)
  let t6158 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @tactics.gen_tac), @tactics.ap_term_tac), @calc_rat.real_arith_tac), t6157])
  let t6155 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Real) => (phi : (Real) -> Cart[Real, 2])((mJ : Real) * (x - (a : Real)))) == ((x : Real) => phi(-(mJ * a) + mJ * x))"), (x6152 : @kernel.Thm) => @tactics.subst1_tac(x6152))
  let t6151 = @tactics.match_mp_tac(thm_store.get("SCHWARTZ_MODULATE"))
  let t6159 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t6151), t6155), t6158)
  thm_store.set("SCHWARTZ_MODAFFINE", @tactics.prove(@term_syntax.parse_term("∀ phi : (Real) -> Cart[Real, 2], ∀ mJ : Real, ∀ a : Real, ∀ b : Real, schwartz(phi) && !(mJ == real_of_num(0)) → schwartz((x : Real) => cexp(ii * (Cx(b) * Cx(x))) * phi(mJ * (x - a)))"), t6159))
}

///|
/// SQRT_SCALE_ID
fn step_336() -> Unit raise {
  let t6172 = @tactics.conv_tac(@calc_rat.real_field)
  let t6171 = @tactics.undisch_tac(@term_syntax.parse_term("!(sqrt((mJ : Real)) == real_of_num(0))"))
  let t6170 = @tactics.undisch_tac(@term_syntax.parse_term("(mJ : Real) == sqrt(mJ) * sqrt(mJ)"))
  let t6169 = @list.List([@simp.asm_simp_tac(@list.List([@equal.gsym(@realarith.thm("REAL_POW_2")), @real.thm("SQRT_POW_2"), @realarith.thm("REAL_LT_IMP_LE")])), @tactics.all_tac])
  let t6168 = @tactics.subgoal_then(@term_syntax.parse_term("(mJ : Real) == sqrt(mJ) * sqrt(mJ)"), (x6165 : @kernel.Thm) => @tactics.assume_tac(x6165))
  let t6164 = @list.List([@tactics.then_tac(@simp.asm_simp_tac(@list.List([@real.thm("SQRT_EQ_0")])), @calc_rat.asm_real_arith_tac), @tactics.all_tac])
  let t6163 = @tactics.subgoal_then(@term_syntax.parse_term("!(sqrt((mJ : Real)) == real_of_num(0))"), (x6160 : @kernel.Thm) => @tactics.assume_tac(x6160))
  let t6173 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t6163), t6164), t6168), t6169), t6170), t6171), t6172)
  thm_store.set("SQRT_SCALE_ID", @tactics.prove(@term_syntax.parse_term("∀ mJ : Real, real_of_num(0) < mJ → sqrt(mJ) * (real_of_num(1) / mJ) == real_of_num(1) / sqrt(mJ)"), t6173))
}

///|
/// SCHWARTZ_ORTHO_DISJOINT_FHAT
fn step_337() -> Unit raise {
  let t6189 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("COMPLEX_VEC_0")), @integration.thm("INTEGRAL_0")]))
  let t6190 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_VEC_0")])), t6189)
  let t6188 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_LZERO"), @complexes.thm("CNJ_CX"), @complexes.thm("COMPLEX_MUL_RZERO")]))
  let t6184 = @term_syntax.parse_term("drop((z : Cart[Real, Unit]))")
  let t6187 = @tactics.first_x_assum(fn(x6186 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x6185 : @kernel.Thm) => @bool.spec(t6184, x6185))(x6186))
  })
  let t6180 = @simp.rewrite_tac(@list.List([]))
  let t6179 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, Unit])"))
  let t6191 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), t6179), t6180), t6187), @tactics.strip_tac), t6188), t6190])
  let t6178 = @tactics.subgoal_then(@term_syntax.parse_term("((z : Cart[Real, Unit]) => fourier((f : (Real) -> Cart[Real, 2]), drop(z)) * cnj(fourier((g : (Real) -> Cart[Real, 2]), drop(z)))) == ((z : Cart[Real, Unit]) => Cx(real_of_num(0)))"), (x6175 : @kernel.Thm) => @tactics.subst1_tac(x6175))
  let t6174 = @simp.asm_simp_tac(@list.List([thm_store.get("PARSEVAL_SCHWARTZ_BILINEAR")]))
  let t6192 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t6174), t6178), t6191)
  thm_store.set("SCHWARTZ_ORTHO_DISJOINT_FHAT", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ g : (Real) -> Cart[Real, 2], schwartz(f) && schwartz(g) && (∀ u : Real, fourier(f, u) == Cx(real_of_num(0)) || fourier(g, u) == Cx(real_of_num(0))) → integral(UNIV, (z : Cart[Real, Unit]) => f(drop(z)) * cnj(g(drop(z)))) == Cx(real_of_num(0))"), t6192))
}

///|
/// convol
fn step_338() -> Unit raise {
  thm_store.set("convol", @pair.new_definition(@term_syntax.parse_term("(convol : ((Real) -> Cart[Real, 2], (Real) -> Cart[Real, 2], Real) -> Cart[Real, 2])((f : (Real) -> Cart[Real, 2]), (g : (Real) -> Cart[Real, 2]), (x : Real)) == integral(UNIV, (t : Cart[Real, Unit]) => f(x - drop(t)) * g(drop(t)))")))
}

///|
/// CONVOL_INTEGRAND_ABSINT
fn step_339() -> Unit raise {
  let t6227 = @simp.rewrite_tac(@list.List([]))
  let t6226 = @kernel.assume_rule(@term_syntax.parse_term("schwartz((g : (Real) -> Cart[Real, 2]))"))
  let t6228 = @tactics.then_tac(@tactics.mp_tac(@drule.match_mp(thm_store.get("SCHWARTZ_ABSINT"))(t6226)), t6227)
  let t6225 = @simp.asm_rewrite_tac(@list.List([]))
  let t6224 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNIV")]))
  let t6223 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : Cart[Real, Unit])"))
  let t6222 = @tactics.exists_tac(@term_syntax.parse_term("(B : Real)"))
  let t6221 = @simp.rewrite_tac(@list.List([@topology.thm("bounded"), @sets.thm("FORALL_IN_IMAGE")]))
  let t6219 = @simp.rewrite_tac(@list.List([]))
  let t6217 = @kernel.assume_rule(@term_syntax.parse_term("schwartz((u : Real) => (f : (Real) -> Cart[Real, 2])((x : Real) - u))"))
  let t6218 = @tactics.mp_tac(@drule.match_mp(thm_store.get("SCHWARTZ_BOUNDED"))(t6217))
  let t6216 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) + -real_of_num(1) * (u : Real) == x - u"))]))
  let t6215 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("!(-real_of_num(1) == real_of_num(0))"))]))
  let t6213 = @term_syntax.parse_term("(x : Real)")
  let t6214 = @term_syntax.parse_term("-real_of_num(1)")
  let t6220 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Cart[Real, 2])"), t6214, t6213]), thm_store.get("SCHWARTZ_AFFINE"))), t6215), t6216), @tactics.disch_tac), t6218), t6219), @tactics.all_tac])
  let t6229 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∃ B : Real, ∀ u : Real, norm((f : (Real) -> Cart[Real, 2])((x : Real) - u)) <= B"), @tactics.strip_assume_tac), t6220), t6221), t6222), t6223), t6224), t6225)
  let t6212 = @simp.rewrite_tac(@list.List([]))
  let t6210 = @kernel.assume_rule(@term_syntax.parse_term("schwartz((u : Real) => (f : (Real) -> Cart[Real, 2])((x : Real) - u))"))
  let t6211 = @tactics.mp_tac(@drule.match_mp(thm_store.get("SCHWARTZ_CONT"))(t6210))
  let t6209 = @tactics.match_mp_tac(@measure.thm("CONTINUOUS_IMP_MEASURABLE_ON"))
  let t6207 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("!(-real_of_num(1) == real_of_num(0))"))]))
  let t6206 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) + -real_of_num(1) * (u : Real) == x - u"))]))
  let t6205 = @simp.asm_rewrite_tac(@list.List([]))
  let t6203 = @term_syntax.parse_term("(x : Real)")
  let t6204 = @term_syntax.parse_term("-real_of_num(1)")
  let t6208 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Cart[Real, 2])"), t6204, t6203]), thm_store.get("SCHWARTZ_AFFINE"))), t6205), t6206), t6207), @tactics.all_tac])
  let t6230 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("schwartz((u : Real) => (f : (Real) -> Cart[Real, 2])((x : Real) - u))"), (x6200 : @kernel.Thm) => @tactics.assume_tac(x6200)), t6208), t6209), t6211), t6212), t6229, t6228])
  let t6199 = @tactics.repeat_tac(@tactics.conj_tac)
  let t6198 = @tactics.disch_then(@tactics.match_mp_tac)
  let t6197 = @simp.rewrite_tac(@list.List([@complexes.thm("BILINEAR_COMPLEX_MUL")]))
  let t6193 = @term_syntax.parse_term("(UNIV : (Cart[Real, Unit]) -> Bool)")
  let t6194 = @term_syntax.parse_term("(t : Cart[Real, Unit]) => (g : (Real) -> Cart[Real, 2])(drop(t))")
  let t6195 = @term_syntax.parse_term("(t : Cart[Real, Unit]) => (f : (Real) -> Cart[Real, 2])((x : Real) - drop(t))")
  let t6196 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("complex_mul"), t6195, t6194, t6193]), @measure.thm("ABSOLUTELY_INTEGRABLE_BOUNDED_MEASURABLE_PRODUCT")))
  let t6231 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t6196), t6197), t6198), t6199), t6230)
  thm_store.set("CONVOL_INTEGRAND_ABSINT", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ g : (Real) -> Cart[Real, 2], ∀ x : Real, schwartz(f) && schwartz(g) → absolutely_integrable_on((t : Cart[Real, Unit]) => f(x - drop(t)) * g(drop(t)), UNIV)"), t6231))
}

///|
/// CONVOL_INTEGRAND_INTEGRABLE
fn step_340() -> Unit raise {
  let t6234 = @simp.asm_rewrite_tac(@list.List([]))
  let t6233 = @tactics.match_mp_tac(thm_store.get("CONVOL_INTEGRAND_ABSINT"))
  let t6232 = @tactics.match_mp_tac(@integration.thm("ABSOLUTELY_INTEGRABLE_IMP_INTEGRABLE"))
  let t6235 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t6232), t6233), t6234)
  thm_store.set("CONVOL_INTEGRAND_INTEGRABLE", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ g : (Real) -> Cart[Real, 2], ∀ x : Real, schwartz(f) && schwartz(g) → integrable_on((t : Cart[Real, Unit]) => f(x - drop(t)) * g(drop(t)), UNIV)"), t6235))
}

///|
/// CONVOL_NORM_BOUND
fn step_341() -> Unit raise {
  let t6256 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_DROP"), @complexes.thm("COMPLEX_NORM_MUL"), @realax.thm("REAL_LE_REFL")]))
  let t6257 = @tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(t : Cart[Real, Unit])")), @tactics.disch_tac), t6256)
  let t6255 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @complexes.thm("COMPLEX_NORM_MUL")]))
  let t6252 = @drule.match_mp(@integration.thm("ABSOLUTELY_INTEGRABLE_IMP_INTEGRABLE"))
  let t6254 = @tactics.disch_then(fn(x6253 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t6252(x6253))
  })
  let t6246 = @drule.match_mp(@integration.thm("ABSOLUTELY_INTEGRABLE_NORM"))
  let t6248 = @tactics.disch_then(fn(x6247 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t6246(x6247))
  })
  let t6242 = @simp.asm_rewrite_tac(@list.List([]))
  let t6240 = @term_syntax.parse_term("(x : Real)")
  let t6241 = @term_syntax.parse_term("(g : (Real) -> Cart[Real, 2])")
  let t6258 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Cart[Real, 2])"), t6241, t6240]), thm_store.get("CONVOL_INTEGRAND_ABSINT"))), t6242), t6248), t6254), t6255)
  let t6239 = @simp.asm_rewrite_tac(@list.List([]))
  let t6259 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("CONVOL_INTEGRAND_INTEGRABLE")), t6239), t6258, t6257])
  let t6238 = @tactics.repeat_tac(@tactics.conj_tac)
  let t6237 = @tactics.match_mp_tac(@integration.thm("INTEGRAL_NORM_BOUND_INTEGRAL"))
  let t6236 = @simp.rewrite_tac(@list.List([thm_store.get("convol")]))
  let t6260 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t6236), t6237), t6238), t6259)
  thm_store.set("CONVOL_NORM_BOUND", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ g : (Real) -> Cart[Real, 2], ∀ x : Real, schwartz(f) && schwartz(g) → norm(convol(f, g, x)) <= drop(integral(UNIV, (t : Cart[Real, Unit]) => lift(norm(f(x - drop(t))) * norm(g(drop(t))))))"), t6260))
}

///|
/// IMAGE_ADD_LEFT_UNIV
fn step_342() -> Unit raise {
  let t6262 = @tactics.exists_tac(@term_syntax.parse_term("(y : Cart[Real, N]) - (a : Cart[Real, N])"))
  let t6261 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, N])"))
  let t6263 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_IMAGE"), @sets.thm("IN_UNIV")]))), t6261), t6262), @vectors.vector_arith_tac)
  thm_store.set("IMAGE_ADD_LEFT_UNIV", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, N], IMAGE((x : Cart[Real, N]) => a + x, UNIV) == UNIV"), t6263))
}

///|
/// INTEGRAL_NORM_TRANSLATION_UNIV
fn step_343() -> Unit raise {
  let t6273 = @simp.rewrite_tac(@list.List([]))
  let t6272 = @tactics.disch_then(fn(x6271 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.subst1_tac)(@equal.sym(x6271))
  })
  let t6267 = @simp.rewrite_tac(@list.List([thm_store.get("IMAGE_ADD_LEFT_UNIV")]))
  let t6264 = @term_syntax.parse_term("(a : Cart[Real, Unit])")
  let t6265 = @term_syntax.parse_term("(UNIV : (Cart[Real, Unit]) -> Bool)")
  let t6266 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Cart[Real, Unit]) => lift(norm((f : (Cart[Real, Unit]) -> Cart[Real, 2])(x)))"), t6265, t6264]), @integration.thm("INTEGRAL_TRANSLATION")))
  let t6274 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t6266), t6267), t6272), t6273)
  thm_store.set("INTEGRAL_NORM_TRANSLATION_UNIV", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, Unit]) -> Cart[Real, 2], ∀ a : Cart[Real, Unit], integral(UNIV, (x : Cart[Real, Unit]) => lift(norm(f(a + x)))) == integral(UNIV, (x : Cart[Real, Unit]) => lift(norm(f(x))))"), t6274))
}

///|
/// FOURIER_MODULATE_ABSINT
fn step_344() -> Unit raise {
  let t6275 = @tactics.match_accept_tac(thm_store.get("SCHWARTZ_MOD_ABSINT"))
  thm_store.set("FOURIER_MODULATE_ABSINT", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ w : Real, schwartz(f) → absolutely_integrable_on((u : Cart[Real, Unit]) => cexp(-(ii * (Cx(w) * Cx(drop(u))))) * f(drop(u)), UNIV)"), t6275))
}

///|
/// CEXP_PROD_REARR
fn step_345() -> Unit raise {
  let t6281 = @tactics.conv_tac(@complexes.complex_ring)
  let t6280 = @tactics.first_x_assum(fn(x6279 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.subst1_tac)(@equal.sym(x6279))
  })
  let t6282 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t6280), t6281)
  thm_store.set("CEXP_PROD_REARR", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, 2], ∀ b : Cart[Real, 2], ∀ c : Cart[Real, 2], ∀ p : Cart[Real, 2], ∀ q : Cart[Real, 2], a * b == c → a * p * (b * q) == c * (p * q)"), t6282))
}

///|
/// CONV283M_INNER
fn step_346() -> Unit raise {
  let t6300 = @simp.asm_simp_tac(@list.List([@canal.thm("INTEGRAL_COMPLEX_LMUL")]))
  let t6298 = @simp.asm_rewrite_tac(@list.List([]))
  let t6296 = @term_syntax.parse_term("drop((x : Cart[Real, Unit]))")
  let t6297 = @term_syntax.parse_term("(g : (Real) -> Cart[Real, 2])")
  let t6299 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Cart[Real, 2])"), t6297, t6296]), thm_store.get("CONVOL_INTEGRAND_INTEGRABLE"))), t6298), @tactics.all_tac])
  let t6295 = @tactics.subgoal_then(@term_syntax.parse_term("integrable_on((y : Cart[Real, Unit]) => (f : (Real) -> Cart[Real, 2])(drop((x : Cart[Real, Unit])) - drop(y)) * (g : (Real) -> Cart[Real, 2])(drop(y)), UNIV)"), (x6292 : @kernel.Thm) => @tactics.assume_tac(x6292))
  let t6290 = @simp.rewrite_tac(@list.List([@complexes.thm("CX_SUB")]))
  let t6289 = @simp.rewrite_tac(@list.List([@equal.gsym(@transcendentals.thm("CEXP_ADD"))]))
  let t6288 = @tactics.match_mp_tac(thm_store.get("CEXP_PROD_REARR"))
  let t6287 = @simp.rewrite_tac(@list.List([@vectors.thm("DROP_SUB")]))
  let t6286 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, Unit])"))
  let t6291 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@integration.thm("INTEGRAL_EQ")), t6286), @tactics.disch_tac), @tactics.beta_tac), t6287), t6288), t6289), @tactics.ap_term_tac), t6290), @complexes.simple_complex_arith_tac), @tactics.all_tac])
  let t6285 = @tactics.exists_tac(@term_syntax.parse_term("integral(UNIV, (y : Cart[Real, Unit]) => cexp(-(ii * (Cx((w : Real)) * Cx(drop((x : Cart[Real, Unit])))))) * ((f : (Real) -> Cart[Real, 2])(drop(x) - drop(y)) * (g : (Real) -> Cart[Real, 2])(drop(y))))"))
  let t6284 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t6283 = @simp.rewrite_tac(@list.List([thm_store.get("convol")]))
  let t6301 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t6283), t6284), t6285), @tactics.conj_tac), t6291), t6295), t6299), t6300)
  thm_store.set("CONV283M_INNER", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ g : (Real) -> Cart[Real, 2], ∀ w : Real, ∀ x : Cart[Real, Unit], schwartz(f) && schwartz(g) → integral(UNIV, (y : Cart[Real, Unit]) => ((u : Cart[Real, Unit]) => cexp(-(ii * (Cx(w) * Cx(drop(u))))) * f(drop(u)))(x - y) * ((u : Cart[Real, Unit]) => cexp(-(ii * (Cx(w) * Cx(drop(u))))) * g(drop(u)))(y)) == cexp(-(ii * (Cx(w) * Cx(drop(x))))) * convol(f, g, drop(x))"), t6301))
}

///|
/// FOURIER_CONVOLUTION
fn step_347() -> Unit raise {
  let t6322 = @tactics.conv_tac(@complexes.complex_field)
  let t6321 = @tactics.mp_tac(@transcendentals.thm("PI_POS"))
  let t6320 = @simp.rewrite_tac(@list.List([thm_store.get("INNER_INT_FOURIER")]))
  let t6319 = @tactics.disch_then((x6316 : @kernel.Thm) => @tactics.subst1_tac(x6316))
  let t6314 = @simp.asm_rewrite_tac(@list.List([]))
  let t6315 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @tactics.match_mp_tac(thm_store.get("FOURIER_MODULATE_ABSINT"))), t6314), @tactics.all_tac])
  let t6313 = @simp.rewrite_tac(@list.List([@complexes.thm("BILINEAR_COMPLEX_MUL")]))
  let t6310 = @term_syntax.parse_term("(u : Cart[Real, Unit]) => cexp(-(ii * (Cx((w : Real)) * Cx(drop(u))))) * (g : (Real) -> Cart[Real, 2])(drop(u))")
  let t6311 = @term_syntax.parse_term("(u : Cart[Real, Unit]) => cexp(-(ii * (Cx((w : Real)) * Cx(drop(u))))) * (f : (Real) -> Cart[Real, 2])(drop(u))")
  let t6312 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("complex_mul"), t6311, t6310]), @measure.thm("DOUBLE_INTEGRAL_CONVOLUTION")))
  let t6308 = @simp.asm_simp_tac(@list.List([thm_store.get("CONV283M_INNER")]))
  let t6307 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, Unit])"))
  let t6309 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@integration.thm("INTEGRAL_EQ")), t6307), @tactics.disch_tac), t6308), @tactics.all_tac])
  let t6306 = @tactics.subgoal_then(@term_syntax.parse_term("integral(UNIV, (x : Cart[Real, Unit]) => cexp(-(ii * (Cx((w : Real)) * Cx(drop(x))))) * convol((f : (Real) -> Cart[Real, 2]), (g : (Real) -> Cart[Real, 2]), drop(x))) == integral(UNIV, (x : Cart[Real, Unit]) => integral(UNIV, (y : Cart[Real, Unit]) => ((u : Cart[Real, Unit]) => cexp(-(ii * (Cx(w) * Cx(drop(u))))) * f(drop(u)))(x - y) * ((u : Cart[Real, Unit]) => cexp(-(ii * (Cx(w) * Cx(drop(u))))) * g(drop(u)))(y)))"), (x6303 : @kernel.Thm) => @tactics.subst1_tac(x6303))
  let t6302 = @simp.rewrite_tac(@list.List([thm_store.get("fourier")]))
  let t6323 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t6302), t6306), t6309), t6312), t6313), @tactics.ants_tac), t6315), t6319), t6320), t6321), t6322)
  thm_store.set("FOURIER_CONVOLUTION", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ g : (Real) -> Cart[Real, 2], ∀ w : Real, schwartz(f) && schwartz(g) → fourier(convol(f, g), w) == Cx(sqrt(real_of_num(2) * pi)) * (fourier(f, w) * fourier(g, w))"), t6323))
}

///|
/// SCHWARTZ_MEASURABLE_BOUNDED
fn step_348() -> Unit raise {
  let t6335 = @simp.asm_rewrite_tac(@list.List([]))
  let t6334 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNIV")]))
  let t6333 = @tactics.x_gen_tac(@term_syntax.parse_term("(v : Cart[Real, Unit])"))
  let t6332 = @tactics.exists_tac(@term_syntax.parse_term("(B : Real)"))
  let t6331 = @simp.rewrite_tac(@list.List([@topology.thm("bounded"), @sets.thm("FORALL_IN_IMAGE")]))
  let t6329 = @drule.match_mp(thm_store.get("SCHWARTZ_BOUNDED"))
  let t6327 = @term_syntax.parse_term("(B : Real)")
  let t6336 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(fn(x6330 : @kernel.Thm) -> @tactics.Tactic raise {
    ((x6328 : @kernel.Thm) => @tactics.x_choose_tac(t6327, x6328))(t6329(x6330))
  }), t6331), t6332), t6333), t6334), t6335)
  let t6326 = @simp.rewrite_tac(@list.List([]))
  let t6324 = @kernel.assume_rule(@term_syntax.parse_term("schwartz((g : (Real) -> Cart[Real, 2]))"))
  let t6325 = @tactics.mp_tac(@drule.match_mp(thm_store.get("SCHWARTZ_CONT"))(t6324))
  let t6337 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@measure.thm("CONTINUOUS_IMP_MEASURABLE_ON")), t6325), t6326), t6336])
  let t6338 = @tactics.thenl(@tactics.repeat_tac(@tactics.strip_tac), t6337)
  thm_store.set("SCHWARTZ_MEASURABLE_BOUNDED", @tactics.prove(@term_syntax.parse_term("∀ g : (Real) -> Cart[Real, 2], schwartz(g) → measurable_on((v : Cart[Real, Unit]) => g(drop(v)), UNIV) && bounded(IMAGE((v : Cart[Real, Unit]) => g(drop(v)), UNIV))"), t6338))
}

///|
/// CONVOL_CONTINUOUS
fn step_349() -> Unit raise {
  let t6357 = @simp.simp_tac(@list.List([]))
  let t6356 = @kernel.assume_rule(@term_syntax.parse_term("schwartz((g : (Real) -> Cart[Real, 2]))"))
  let t6358 = @tactics.then_tac(@tactics.mp_tac(@drule.match_mp(thm_store.get("SCHWARTZ_MEASURABLE_BOUNDED"))(t6356)), t6357)
  let t6355 = @simp.simp_tac(@list.List([]))
  let t6354 = @kernel.assume_rule(@term_syntax.parse_term("schwartz((g : (Real) -> Cart[Real, 2]))"))
  let t6359 = @tactics.then_tac(@tactics.mp_tac(@drule.match_mp(thm_store.get("SCHWARTZ_MEASURABLE_BOUNDED"))(t6354)), t6355)
  let t6353 = @simp.rewrite_tac(@list.List([]))
  let t6352 = @kernel.assume_rule(@term_syntax.parse_term("schwartz((f : (Real) -> Cart[Real, 2]))"))
  let t6360 = @list.List([@tactics.then_tac(@tactics.mp_tac(@drule.match_mp(thm_store.get("SCHWARTZ_ABSINT"))(t6352)), t6353), t6359, t6358])
  let t6351 = @tactics.repeat_tac(@tactics.conj_tac)
  let t6350 = @simp.rewrite_tac(@list.List([@complexes.thm("BILINEAR_COMPLEX_MUL")]))
  let t6349 = @tactics.match_mp_tac(@measure.thm("CONTINUOUS_ON_CONVOLUTION_L1_LINF"))
  let t6347 = @simp.rewrite_tac(@list.List([@vectors.thm("DROP_SUB")]))
  let t6346 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, Unit])"))
  let t6345 = @tactics.match_mp_tac(@integration.thm("INTEGRAL_EQ"))
  let t6344 = @simp.rewrite_tac(@list.List([thm_store.get("convol")]))
  let t6343 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, Unit])"))
  let t6348 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), t6343), t6344), t6345), t6346), @tactics.disch_tac), t6347), @tactics.all_tac])
  let t6342 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Cart[Real, Unit]) => convol((f : (Real) -> Cart[Real, 2]), (g : (Real) -> Cart[Real, 2]), drop(x))) == ((x : Cart[Real, Unit]) => integral(UNIV, (y : Cart[Real, Unit]) => ((v : Cart[Real, Unit]) => f(drop(v)))(x - y) * ((v : Cart[Real, Unit]) => g(drop(v)))(y)))"), (x6339 : @kernel.Thm) => @tactics.subst1_tac(x6339))
  let t6361 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t6342), t6348), t6349), t6350), t6351), t6360)
  thm_store.set("CONVOL_CONTINUOUS", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ g : (Real) -> Cart[Real, 2], schwartz(f) && schwartz(g) → continuous_on((x : Cart[Real, Unit]) => convol(f, g, drop(x)), UNIV)"), t6361))
}

///|
/// CONVOL_LIPSCHITZ
fn step_350() -> Unit raise {
  let t6440 = @simp.expand_tac("Ng")
  let t6439 = @simp.asm_simp_tac(@list.List([@integration.thm("INTEGRAL_CMUL"), @vectors.thm("DROP_CMUL")]))
  let t6438 = @list.List([@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @vectors.thm("LIFT_CMUL")])), @tactics.all_tac])
  let t6437 = @tactics.subgoal_then(@term_syntax.parse_term("((t : Cart[Real, Unit]) => lift((Kf : Real) * abs((u : Real) - (w : Real)) * norm((g : (Real) -> Cart[Real, 2])(drop(t))))) == ((t : Cart[Real, Unit]) => op_pct(Kf * abs(u - w), lift(norm(g(drop(t))))))"), (x6434 : @kernel.Thm) => @tactics.subst1_tac(x6434))
  let t6441 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(Kf : Real) * (abs((u : Real) - (w : Real)) * (n : Real)) == Kf * abs(u - w) * n"))])), t6437), t6438), t6439), t6440), @calc_rat.real_arith_tac)
  let t6430 = @meson.asm_meson_tac(@list.List([]))
  let t6429 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_POS_LE")]))
  let t6428 = @tactics.match_mp_tac(@real.thm("REAL_LE_RMUL"))
  let t6427 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("COMPLEX_SUB_RDISTRIB")), @complexes.thm("COMPLEX_NORM_MUL"), @realax.thm("REAL_MUL_ASSOC")]))
  let t6426 = @tactics.subgoal_then(@term_syntax.parse_term("abs((u : Real) - drop((t : Cart[Real, Unit])) - ((w : Real) - drop(t))) == abs(u - w)"), (x6423 : @kernel.Thm) => @tactics.assume_tac(x6423))
  let t6422 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_DROP")]))
  let t6431 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(t : Cart[Real, Unit])")), @tactics.disch_tac), t6422), @tactics.beta_tac), t6426), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t6427), t6428), t6429), t6430)
  let t6421 = @simp.asm_rewrite_tac(@list.List([]))
  let t6420 = @tactics.match_mp_tac(@integration.thm("INTEGRABLE_CMUL"))
  let t6419 = @list.List([@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @vectors.thm("LIFT_CMUL")])), @tactics.all_tac])
  let t6418 = @tactics.subgoal_then(@term_syntax.parse_term("((t : Cart[Real, Unit]) => lift((Kf : Real) * abs((u : Real) - (w : Real)) * norm((g : (Real) -> Cart[Real, 2])(drop(t))))) == ((t : Cart[Real, Unit]) => op_pct(Kf * abs(u - w), lift(norm(g(drop(t))))))"), (x6415 : @kernel.Thm) => @tactics.subst1_tac(x6415))
  let t6432 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(Kf : Real) * (abs((u : Real) - (w : Real)) * (n : Real)) == Kf * abs(u - w) * n"))])), t6418), t6419), t6420), t6421)
  let t6414 = @simp.asm_simp_tac(@list.List([thm_store.get("CONVOL_INTEGRAND_INTEGRABLE")]))
  let t6412 = @term_syntax.parse_term("(UNIV : (Cart[Real, Unit]) -> Bool)")
  let t6413 = @term_syntax.parse_term("(t : Cart[Real, Unit]) => (f : (Real) -> Cart[Real, 2])((w : Real) - drop(t)) * (g : (Real) -> Cart[Real, 2])(drop(t))")
  let t6433 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(t : Cart[Real, Unit]) => (f : (Real) -> Cart[Real, 2])((u : Real) - drop(t)) * (g : (Real) -> Cart[Real, 2])(drop(t))"), t6413, t6412]), @integration.thm("INTEGRABLE_SUB"))), t6414), t6432, t6431])
  let t6411 = @tactics.repeat_tac(@tactics.conj_tac)
  let t6442 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@integration.thm("INTEGRAL_NORM_BOUND_INTEGRAL")), t6411), t6433), t6441])
  let t6410 = @tactics.exists_tac(@term_syntax.parse_term("drop(integral(UNIV, (t : Cart[Real, Unit]) => lift((Kf : Real) * (abs((u : Real) - (w : Real)) * norm((g : (Real) -> Cart[Real, 2])(drop(t)))))))"))
  let t6409 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t6408 = @simp.rewrite_tac(@list.List([]))
  let t6406 = @tactics.disch_then(fn(x6405 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.subst1_tac)(@equal.sym(x6405))
  })
  let t6401 = @simp.asm_rewrite_tac(@list.List([]))
  let t6407 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @tactics.match_mp_tac(thm_store.get("CONVOL_INTEGRAND_INTEGRABLE"))), t6401), t6406])
  let t6398 = @term_syntax.parse_term("(UNIV : (Cart[Real, Unit]) -> Bool)")
  let t6399 = @term_syntax.parse_term("(t : Cart[Real, Unit]) => (f : (Real) -> Cart[Real, 2])((w : Real) - drop(t)) * (g : (Real) -> Cart[Real, 2])(drop(t))")
  let t6400 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(t : Cart[Real, Unit]) => (f : (Real) -> Cart[Real, 2])((u : Real) - drop(t)) * (g : (Real) -> Cart[Real, 2])(drop(t))"), t6399, t6398]), @integration.thm("INTEGRAL_SUB")))
  let t6397 = @simp.rewrite_tac(@list.List([thm_store.get("convol")]))
  let t6395 = @term_syntax.parse_term("(w : Real)")
  let t6396 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(u : Real)"), t6395]))
  let t6393 = @simp.asm_rewrite_tac(@list.List([]))
  let t6394 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), t6393), @tactics.all_tac])
  let t6392 = @tactics.exists_tac(@term_syntax.parse_term("(Kf : Real) * (Ng : Real)"))
  let t6390 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("LIFT_DROP"), @vectors.thm("NORM_POS_LE")]))
  let t6389 = @tactics.match_mp_tac(@integration.thm("INTEGRAL_DROP_POS"))
  let t6391 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("Ng"), t6389), t6390), @tactics.all_tac])
  let t6388 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (Ng : Real)"), (x6385 : @kernel.Thm) => @tactics.assume_tac(x6385))
  let t6384 = @simp.abbrev_tac(@term_syntax.parse_term("(Ng : Real) == drop(integral(UNIV, (t : Cart[Real, Unit]) => lift(norm((g : (Real) -> Cart[Real, 2])(drop(t))))))"))
  let t6380 = @drule.match_mp(@integration.thm("ABSOLUTELY_INTEGRABLE_IMP_INTEGRABLE"))
  let t6382 = @tactics.disch_then(fn(x6381 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.accept_tac)(t6380(x6381))
  })
  let t6376 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t6373 = @drule.match_mp(@integration.thm("ABSOLUTELY_INTEGRABLE_NORM"))
  let t6375 = @tactics.disch_then(fn(x6374 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t6373(x6374))
  })
  let t6369 = @simp.asm_rewrite_tac(@list.List([]))
  let t6383 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(g : (Real) -> Cart[Real, 2])"), thm_store.get("SCHWARTZ_ABSINT"))), t6369), t6375), t6376), t6382), @tactics.all_tac])
  let t6368 = @tactics.subgoal_then(@term_syntax.parse_term("integrable_on((t : Cart[Real, Unit]) => lift(norm((g : (Real) -> Cart[Real, 2])(drop(t)))), UNIV)"), (x6365 : @kernel.Thm) => @tactics.assume_tac(x6365))
  let t6364 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(Kf : Real)"))(@tactics.strip_assume_tac))
  let t6363 = @simp.asm_rewrite_tac(@list.List([]))
  let t6362 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(f : (Real) -> Cart[Real, 2])"), thm_store.get("SCHWARTZ_LIPSCHITZ")))
  let t6443 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t6362), t6363), t6364), t6368), t6383), t6384), t6388), t6391), t6392), @tactics.conj_tac), t6394), t6396), t6397), t6400), @tactics.ants_tac), t6407), t6408), t6409), t6410), @tactics.conj_tac), t6442)
  thm_store.set("CONVOL_LIPSCHITZ", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ g : (Real) -> Cart[Real, 2], schwartz(f) && schwartz(g) → (∃ K : Real, real_of_num(0) <= K && (∀ u : Real, ∀ w : Real, norm(convol(f, g, u) - convol(f, g, w)) <= K * abs(u - w)))"), t6443))
}

///|
/// CONVOL_ABSINT
fn step_351() -> Unit raise {
  let t6475 = @simp.asm_rewrite_tac(@list.List([]))
  let t6472 = @term_syntax.parse_term("drop((z : Cart[Real, Unit]))")
  let t6473 = @term_syntax.parse_term("(g : (Real) -> Cart[Real, 2])")
  let t6474 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Real) -> Cart[Real, 2])"), t6473, t6472]), thm_store.get("CONVOL_NORM_BOUND")))
  let t6471 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNIV")]))
  let t6476 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, Unit])")), t6471), t6474), t6475)
  let t6469 = @simp.rewrite_tac(@list.List([@vectors.thm("LIFT_DROP"), @vectors.thm("DROP_SUB")]))
  let t6467 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t6464 = @drule.match_mp(@integration.thm("ABSOLUTELY_INTEGRABLE_NORM"))
  let t6466 = @tactics.disch_then(fn(x6465 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t6464(x6465))
  })
  let t6460 = @simp.asm_rewrite_tac(@list.List([]))
  let t6468 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(g : (Real) -> Cart[Real, 2])"), thm_store.get("SCHWARTZ_ABSINT"))), t6460), t6466), t6467)
  let t6459 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t6456 = @drule.match_mp(@integration.thm("ABSOLUTELY_INTEGRABLE_NORM"))
  let t6458 = @tactics.disch_then(fn(x6457 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t6456(x6457))
  })
  let t6452 = @simp.asm_rewrite_tac(@list.List([]))
  let t6470 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(f : (Real) -> Cart[Real, 2])"), thm_store.get("SCHWARTZ_ABSINT"))), t6452), t6458), t6459), t6468])), t6469])
  let t6451 = @simp.rewrite_tac(@list.List([@vectors.thm("BILINEAR_LIFT_MUL")]))
  let t6449 = @term_syntax.parse_term("(z : Cart[Real, Unit]) => lift(norm((g : (Real) -> Cart[Real, 2])(drop(z))))")
  let t6450 = @term_syntax.parse_term("(z : Cart[Real, Unit]) => lift(norm((f : (Real) -> Cart[Real, 2])(drop(z))))")
  let t6477 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Cart[Real, Unit]) => (y : Cart[Real, Unit]) => lift(drop(x) * drop(y))"), t6450, t6449]), @measure.thm("DOUBLE_INTEGRABLE_CONVOLUTION"))), t6451), @tactics.ants_tac), t6470)
  let t6448 = @simp.asm_rewrite_tac(@list.List([]))
  let t6447 = @tactics.match_mp_tac(thm_store.get("CONVOL_CONTINUOUS"))
  let t6478 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@measure.thm("CONTINUOUS_IMP_MEASURABLE_ON")), t6447), t6448), t6477, t6476])
  let t6446 = @tactics.repeat_tac(@tactics.conj_tac)
  let t6445 = @tactics.exists_tac(@term_syntax.parse_term("(z : Cart[Real, Unit]) => integral(UNIV, (t : Cart[Real, Unit]) => lift(norm((f : (Real) -> Cart[Real, 2])(drop(z) - drop(t))) * norm((g : (Real) -> Cart[Real, 2])(drop(t)))))"))
  let t6444 = @tactics.match_mp_tac(@measure.thm("MEASURABLE_BOUNDED_BY_INTEGRABLE_IMP_ABSOLUTELY_INTEGRABLE"))
  let t6479 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t6444), t6445), t6446), t6478)
  thm_store.set("CONVOL_ABSINT", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Cart[Real, 2], ∀ g : (Real) -> Cart[Real, 2], schwartz(f) && schwartz(g) → absolutely_integrable_on((z : Cart[Real, Unit]) => convol(f, g, drop(z)), UNIV)"), t6479))
}

///|
/// CONVOL_SCHWARTZ_EQ
fn step_352() -> Unit raise {
  let t6553 = @tactics.conv_tac(@complexes.complex_ring)
  let t6552 = @tactics.pop_assum_list(fn(_ : @list.List[@kernel.Thm]) -> @tactics.Tactic {
    @tactics.all_tac
  })
  let t6549 = @tactics.mp_tac(@transcendentals.thm("PI_POS"))
  let t6548 = @tactics.match_mp_tac(@real.thm("SQRT_POS_LT"))
  let t6547 = @tactics.match_mp_tac(@real.thm("REAL_LT_IMP_NZ"))
  let t6546 = @tactics.match_mp_tac(@realax.thm("REAL_MUL_LINV"))
  let t6550 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_MUL"))])), @tactics.ap_term_tac), t6546), t6547), t6548), t6549), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t6545 = @tactics.subgoal_then(@term_syntax.parse_term("Cx(inv(sqrt(real_of_num(2) * pi))) * Cx(sqrt(real_of_num(2) * pi)) == Cx(real_of_num(1))"), (x6542 : @kernel.Thm) => @tactics.mp_tac(x6542))
  let t6540 = @simp.asm_rewrite_tac(@list.List([]))
  let t6539 = @tactics.match_mp_tac(thm_store.get("SCHWARTZ_FHAT_ABSINT"))
  let t6538 = @tactics.match_mp_tac(thm_store.get("FOURIER_INV_MODULATED_INTEGRABLE"))
  let t6537 = @tactics.match_mp_tac(@canal.thm("INTEGRAL_COMPLEX_LMUL"))
  let t6536 = @simp.gen_rewrite_tac(fn(x6535 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x6531 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x6525 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s6526 = @equal.land_conv(x6525)
        fn(x6527 : @kernel.Term) -> @kernel.Thm raise {
          s6526(x6527)
        }
      })((fn(x6528 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s6529 = @equal.rand_conv(x6528)
        fn(x6530 : @kernel.Term) -> @kernel.Thm raise {
          s6529(x6530)
        }
      })(x6531))
    })((fn(x6532 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s6533 = @equal.abs_conv(x6532)
      fn(x6534 : @kernel.Term) -> @kernel.Thm raise {
        s6533(x6534)
      }
    })(x6535))
  }, @list.List([@complexes.simple_complex_arith(@term_syntax.parse_term("(a : Cart[Real, 2]) * ((s : Cart[Real, 2]) * (b : Cart[Real, 2])) == s * (a * b)"))]))
  let t6541 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("II"), t6536), t6537), t6538), t6539), t6540), @tactics.all_tac])
  let t6524 = @tactics.subgoal_then(@term_syntax.parse_term("integral(UNIV, (y : Cart[Real, Unit]) => cexp(ii * (Cx((x : Real)) * Cx(drop(y)))) * (Cx(sqrt(real_of_num(2) * pi)) * fourier((gtm : (Real) -> Cart[Real, 2]), drop(y)))) == Cx(sqrt(real_of_num(2) * pi)) * (II : Cart[Real, 2])"), (x6521 : @kernel.Thm) => @tactics.subst1_tac(x6521))
  let t6520 = @simp.abbrev_tac(@term_syntax.parse_term("(II : Cart[Real, 2]) == integral(UNIV, (y : Cart[Real, Unit]) => cexp(ii * (Cx((x : Real)) * Cx(drop(y)))) * fourier((gtm : (Real) -> Cart[Real, 2]), drop(y)))"))
  let t6519 = @simp.asm_rewrite_tac(@list.List([]))
  let t6517 = @term_syntax.parse_term("(x : Real)")
  let t6518 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(gtm : (Real) -> Cart[Real, 2])"), t6517]), thm_store.get("FOURIER_284C_INVERSION")))
  let t6515 = @simp.asm_rewrite_tac(@list.List([]))
  let t6511 = @simp.asm_rewrite_tac(@list.List([]))
  let t6510 = @tactics.match_mp_tac(thm_store.get("SCHWARTZ_FHAT_ABSINT"))
  let t6509 = @tactics.match_mp_tac(@canal.thm("ABSOLUTELY_INTEGRABLE_COMPLEX_LMUL"))
  let t6507 = @simp.asm_rewrite_tac(@list.List([]))
  let t6508 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), t6507), @tactics.all_tac])
  let t6512 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("((z : Cart[Real, Unit]) => fourier(convol((cf : (Real) -> Cart[Real, 2]), (cg : (Real) -> Cart[Real, 2])), drop(z))) == ((z : Cart[Real, Unit]) => Cx(sqrt(real_of_num(2) * pi)) * fourier((gtm : (Real) -> Cart[Real, 2]), drop(z)))"), (x6504 : @kernel.Thm) => @tactics.subst1_tac(x6504)), t6508), t6509), t6510), t6511)
  let t6503 = @simp.asm_rewrite_tac(@list.List([]))
  let t6513 = @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("CONVOL_ABSINT")), t6503)
  let t6502 = @list.List([@calc_rat.real_arith_tac, @simp.rewrite_tac(@list.List([]))])
  let t6501 = @tactics.subgoal_then(@term_syntax.parse_term("abs((x : Real) - (v : Real) - x) == abs(v)"), fn(x6489 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x6489
    let t6499 = @kernel.assume_rule(@term_syntax.parse_term("∀ u : Real, ∀ w : Real, norm(convol((cf : (Real) -> Cart[Real, 2]), (cg : (Real) -> Cart[Real, 2]), u) - convol(cf, cg, w)) <= (Kc : Real) * abs(u - w)"))
    let t6498 = @term_syntax.parse_term("(x : Real)")
    let t6500 = @bool.specl(@list.List([@term_syntax.parse_term("(x : Real) - (v : Real)"), t6498]), t6499)
    @tactics.mp_tac(@simp.gen_rewrite_rule(fn(x6497 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x6491 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s6492 = @equal.rand_conv(x6491)
        fn(x6493 : @kernel.Term) -> @kernel.Thm raise {
          s6492(x6493)
        }
      })((fn(x6494 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s6495 = @equal.rand_conv(x6494)
        fn(x6496 : @kernel.Term) -> @kernel.Thm raise {
          s6495(x6496)
        }
      })(x6497))
    }, @list.List([th]))(t6500))
  })
  let t6514 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(v : Real)")), @tactics.disch_tac), t6501), t6502), t6513, t6512])
  let t6516 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t6514), t6515])
  let t6488 = @simp.asm_rewrite_tac(@list.List([@realax.thm("REAL_LE_REFL"), @real.thm("REAL_LT_01")]))
  let t6484 = @term_syntax.parse_term("real_of_num(1)")
  let t6485 = @term_syntax.parse_term("(Kc : Real)")
  let t6486 = @term_syntax.parse_term("(x : Real)")
  let t6487 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("convol((cf : (Real) -> Cart[Real, 2]), (cg : (Real) -> Cart[Real, 2]))"), t6486, t6485, t6484]), thm_store.get("FOURIER_283J")))
  let t6483 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(Kc : Real)"))(@tactics.strip_assume_tac))
  let t6482 = @simp.asm_rewrite_tac(@list.List([]))
  let t6480 = @term_syntax.parse_term("(cg : (Real) -> Cart[Real, 2])")
  let t6481 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(cf : (Real) -> Cart[Real, 2])"), t6480]), thm_store.get("CONVOL_LIPSCHITZ")))
  let t6554 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t6481), t6482), t6483), t6487), t6488), @tactics.ants_tac), t6516), t6518), t6519), t6520), t6524), t6541), t6545), t6550), t6552), t6553)
  thm_store.set("CONVOL_SCHWARTZ_EQ", @tactics.prove(@term_syntax.parse_term("∀ cf : (Real) -> Cart[Real, 2], ∀ cg : (Real) -> Cart[Real, 2], ∀ gtm : (Real) -> Cart[Real, 2], schwartz(cf) && schwartz(cg) && schwartz(gtm) && (∀ w : Real, fourier(convol(cf, cg), w) == Cx(sqrt(real_of_num(2) * pi)) * fourier(gtm, w)) → (∀ x : Real, convol(cf, cg, x) == Cx(sqrt(real_of_num(2) * pi)) * gtm(x))"), t6554))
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
  step_277()
  step_278()
  step_279()
  step_280()
  step_281()
  step_282()
  step_283()
  step_284()
  step_285()
  step_286()
  step_287()
  step_288()
  step_289()
  step_290()
  step_291()
  step_292()
  step_293()
  step_294()
  step_295()
  step_296()
  step_297()
  step_298()
  step_299()
  step_300()
  step_301()
  step_302()
  step_303()
  step_304()
  step_305()
  step_306()
  step_307()
  step_308()
  step_309()
  step_310()
  step_311()
  step_312()
  step_313()
  step_314()
  step_315()
  step_316()
  step_317()
  step_318()
  step_319()
  step_320()
  step_321()
  step_322()
  step_323()
  step_324()
  step_325()
  step_326()
  step_327()
  step_328()
  step_329()
  step_330()
  step_331()
  step_332()
  step_333()
  step_334()
  step_335()
  step_336()
  step_337()
  step_338()
  step_339()
  step_340()
  step_341()
  step_342()
  step_343()
  step_344()
  step_345()
  step_346()
  step_347()
  step_348()
  step_349()
  step_350()
  step_351()
  step_352()
}
