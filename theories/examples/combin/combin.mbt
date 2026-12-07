// Translated from upstream Examples/combin.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Examples/combin")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// confluent
fn step_1() -> Unit raise {
  thm_store.set("confluent", @define.define_(@term_syntax.parse_term("(confluent : ((_, _) -> Bool) -> Bool)((R : (_, _) -> Bool)) == (∀ x : _, ∀ y : _, ∀ z : _, RTC(R, x, y) && RTC(R, x, z) → (∃ u : _, RTC(R, y, u) && RTC(R, z, u)))")))
}

///|
/// confluent_diamond_RTC
fn step_2() -> Unit raise {
  let t1 = @simp.rewrite_tac(@list.List([thm_store.get("confluent"), @reduct.thm("CR")]))
  thm_store.set("confluent_diamond_RTC", @tactics.prove(@term_syntax.parse_term("∀ R : (_, _) -> Bool, confluent(R) == CR(RTC(R))"), t1))
}

///|
/// Examples/combin.ml:29
fn step_3() -> Unit {
  @printer.parse_as_infix("%", (20L, "left"))
}

///|
/// cl_INDUCT, cl_RECURSION
fn step_4() -> Unit raise {
  let (cl_induct, cl_recursion) = @ind_types.define_type("enum Cl { S; K; `%`(Cl, Cl) }")
  thm_store.set("cl_INDUCT", cl_induct)
  thm_store.set("cl_RECURSION", cl_recursion)
}

///|
/// Examples/combin.ml:37
fn step_5() -> Unit {
  @printer.parse_as_infix("-->", (12L, "right"))
}

///|
/// redn_rules, redn_ind, redn_cases
fn step_6() -> Unit raise {
  let (redn_rules, redn_ind, redn_cases) = @ind_defs.new_inductive_definition(@term_syntax.parse_term("(∀ x : Cl, ∀ y : Cl, ∀ f : Cl, (op_minus_minus_gt : (Cl, Cl) -> Bool)(x, y) → op_minus_minus_gt(op_pct(f, x), op_pct(f, y))) && (∀ f : Cl, ∀ g : Cl, ∀ x : Cl, op_minus_minus_gt(f, g) → op_minus_minus_gt(op_pct(f, x), op_pct(g, x))) && (∀ x : Cl, ∀ y : Cl, op_minus_minus_gt(op_pct(op_pct(K, x), y), x)) && (∀ f : Cl, ∀ g : Cl, ∀ x : Cl, op_minus_minus_gt(op_pct(op_pct(op_pct(S, f), g), x), op_pct(op_pct(f, x), op_pct(g, x))))"))
  thm_store.set("redn_rules", redn_rules)
  thm_store.set("redn_ind", redn_ind)
  thm_store.set("redn_cases", redn_cases)
}

///|
/// Examples/combin.ml:49
fn step_7() -> Unit {
  @printer.parse_as_infix("-||->", (12L, "right"))
}

///|
/// predn_rules, predn_ind, predn_cases
fn step_8() -> Unit raise {
  let (predn_rules, predn_ind, predn_cases) = @ind_defs.new_inductive_definition(@term_syntax.parse_term("(∀ x : Cl, (op_minus_bar_bar_minus_gt : (Cl, Cl) -> Bool)(x, x)) && (∀ x : Cl, ∀ y : Cl, ∀ u : Cl, ∀ v : Cl, op_minus_bar_bar_minus_gt(x, y) && op_minus_bar_bar_minus_gt(u, v) → op_minus_bar_bar_minus_gt(op_pct(x, u), op_pct(y, v))) && (∀ x : Cl, ∀ y : Cl, op_minus_bar_bar_minus_gt(op_pct(op_pct(K, x), y), x)) && (∀ f : Cl, ∀ g : Cl, ∀ x : Cl, op_minus_bar_bar_minus_gt(op_pct(op_pct(op_pct(S, f), g), x), op_pct(op_pct(f, x), op_pct(g, x))))"))
  thm_store.set("predn_rules", predn_rules)
  thm_store.set("predn_ind", predn_ind)
  thm_store.set("predn_cases", predn_cases)
}

///|
/// Examples/combin.ml:61
fn step_9() -> Unit {
  @printer.parse_as_infix("-->*", (12L, "right"))
}

///|
/// Examples/combin.ml:62
fn step_10() -> Unit {
  @printer.parse_as_infix("-||->*", (12L, "right"))
}

///|
/// RTCredn
fn step_11() -> Unit raise {
  thm_store.set("RTCredn", @define.define_(@term_syntax.parse_term("(op_minus_minus_gt_star : (Cl, Cl) -> Bool) == RTC(op_minus_minus_gt)")))
}

///|
/// RTCpredn
fn step_12() -> Unit raise {
  thm_store.set("RTCpredn", @define.define_(@term_syntax.parse_term("(op_minus_bar_bar_minus_gt_star : (Cl, Cl) -> Bool) == RTC(op_minus_bar_bar_minus_gt)")))
}

///|
/// RTCredn_rules
fn step_13() -> Unit raise {
  let t2 = @bool.ispec(@term_syntax.parse_term("op_minus_minus_gt"), @rstc.thm("RTC_RULES"))
  thm_store.set("RTCredn_rules", @simp.rewrite_rule(@list.List([@equal.sym(thm_store.get("RTCredn"))]))(t2))
}

///|
/// RTCredn_ind
fn step_14() -> Unit raise {
  let t3 = @bool.ispec(@term_syntax.parse_term("op_minus_minus_gt"), @rstc.thm("RTC_INDUCT"))
  thm_store.set("RTCredn_ind", @simp.rewrite_rule(@list.List([@equal.sym(thm_store.get("RTCredn"))]))(t3))
}

///|
/// RTCpredn_rules
fn step_15() -> Unit raise {
  let t4 = @bool.ispec(@term_syntax.parse_term("op_minus_bar_bar_minus_gt"), @rstc.thm("RTC_RULES"))
  thm_store.set("RTCpredn_rules", @simp.rewrite_rule(@list.List([@equal.sym(thm_store.get("RTCpredn"))]))(t4))
}

///|
/// RTCpredn_ind
fn step_16() -> Unit raise {
  let t5 = @bool.ispec(@term_syntax.parse_term("op_minus_bar_bar_minus_gt"), @rstc.thm("RTC_INDUCT"))
  thm_store.set("RTCpredn_ind", @simp.rewrite_rule(@list.List([@equal.sym(thm_store.get("RTCpredn"))]))(t5))
}

///|
/// RTCredn_RTCpredn
fn step_17() -> Unit raise {
  let t8 = @meson.meson_tac(@list.List([thm_store.get("predn_rules")]))
  let t7 = @tactics.match_mp_tac(thm_store.get("redn_ind"))
  let t6 = @tactics.match_mp_tac(@rstc.thm("RTC_MONO"))
  let t9 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("RTCredn"), thm_store.get("RTCpredn")])), t6), t7), t8)
  thm_store.set("RTCredn_RTCpredn", @tactics.prove(@term_syntax.parse_term("∀ x : Cl, ∀ y : Cl, op_minus_minus_gt_star(x, y) → op_minus_bar_bar_minus_gt_star(x, y)"), t9))
}

///|
/// RTCredn_ap_monotonic
fn step_18() -> Unit raise {
  let t10 = @meson.meson_tac(@list.List([thm_store.get("RTCredn_rules"), thm_store.get("redn_rules")]))
  let t11 = @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("RTCredn_ind")), t10)
  thm_store.set("RTCredn_ap_monotonic", @tactics.prove(@term_syntax.parse_term("∀ x : Cl, ∀ y : Cl, op_minus_minus_gt_star(x, y) → (∀ z : Cl, op_minus_minus_gt_star(op_pct(x, z), op_pct(y, z)) && op_minus_minus_gt_star(op_pct(z, x), op_pct(z, y)))"), t11))
}

///|
/// predn_RTCredn
fn step_19() -> Unit raise {
  let t12 = @meson.meson_tac(@list.List([thm_store.get("RTCredn_rules"), thm_store.get("redn_rules"), thm_store.get("RTCredn_ap_monotonic")]))
  let t13 = @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("predn_ind")), t12)
  thm_store.set("predn_RTCredn", @tactics.prove(@term_syntax.parse_term("∀ x : Cl, ∀ y : Cl, op_minus_bar_bar_minus_gt(x, y) → op_minus_minus_gt_star(x, y)"), t13))
}

///|
/// RTCpredn_RTCredn
fn step_20() -> Unit raise {
  let t14 = @meson.meson_tac(@list.List([thm_store.get("predn_RTCredn"), thm_store.get("RTCredn_rules")]))
  let t15 = @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("RTCpredn_ind")), t14)
  thm_store.set("RTCpredn_RTCredn", @tactics.prove(@term_syntax.parse_term("∀ x : Cl, ∀ y : Cl, op_minus_bar_bar_minus_gt_star(x, y) → op_minus_minus_gt_star(x, y)"), t15))
}

///|
/// RTCpredn_EQ_RTCredn
fn step_21() -> Unit raise {
  let t16 = @meson.meson_tac(@list.List([thm_store.get("RTCpredn_RTCredn"), thm_store.get("RTCredn_RTCpredn")]))
  let t17 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), t16)
  thm_store.set("RTCpredn_EQ_RTCredn", @tactics.prove(@term_syntax.parse_term("op_minus_bar_bar_minus_gt_star == op_minus_minus_gt_star"), t17))
}

///|
/// `characterise`
pub fn characterise(x18 : @kernel.Term) -> @kernel.Thm raise {
  let t = x18
  let t22 = @bool.spec(t, thm_store.get("predn_cases"))
  let t19 = @equal.gsym(@theorems.thm("CONJ_ASSOC"))
  let t20 = @equal.gsym(@theorems.thm("EXISTS_REFL"))
  let t21 = @ind_types.injectivity("cl")
  @simp.simp_rule(@list.List([@ind_types.distinctness("cl"), t21, t20, @theorems.thm("RIGHT_EXISTS_AND_THM"), t19, @theorems.thm("UNWIND_THM1")]))(t22)
}

///|
/// Sx_PREDN
fn step_22() -> Unit raise {
  let t23 = @meson.meson_tac(@list.List([thm_store.get("predn_rules"), characterise(@term_syntax.parse_term("S"))]))
  let t24 = @tactics.then_tac(@simp.rewrite_tac(@list.List([characterise(@term_syntax.parse_term("op_pct(S, (x : Cl))"))])), t23)
  thm_store.set("Sx_PREDN", @tactics.prove(@term_syntax.parse_term("∀ x : Cl, ∀ y : Cl, op_minus_bar_bar_minus_gt(op_pct(S, x), y) == (∃ z : Cl, y == op_pct(S, z) && op_minus_bar_bar_minus_gt(x, z))"), t24))
}

///|
/// Kx_PREDN
fn step_23() -> Unit raise {
  let t25 = @meson.meson_tac(@list.List([thm_store.get("predn_rules"), characterise(@term_syntax.parse_term("K"))]))
  let t26 = @tactics.then_tac(@simp.rewrite_tac(@list.List([characterise(@term_syntax.parse_term("op_pct(K, (x : Cl))"))])), t25)
  thm_store.set("Kx_PREDN", @tactics.prove(@term_syntax.parse_term("∀ x : Cl, ∀ y : Cl, op_minus_bar_bar_minus_gt(op_pct(K, x), y) == (∃ z : Cl, y == op_pct(K, z) && op_minus_bar_bar_minus_gt(x, z))"), t26))
}

///|
/// Kxy_PREDN
fn step_24() -> Unit raise {
  let t27 = @meson.meson_tac(@list.List([thm_store.get("predn_rules"), thm_store.get("Kx_PREDN")]))
  let t28 = @tactics.then_tac(@simp.rewrite_tac(@list.List([characterise(@term_syntax.parse_term("op_pct(op_pct(K, (x : Cl)), (y : Cl))"))])), t27)
  thm_store.set("Kxy_PREDN", @tactics.prove(@term_syntax.parse_term("∀ x : Cl, ∀ y : Cl, ∀ z : Cl, op_minus_bar_bar_minus_gt(op_pct(op_pct(K, x), y), z) == ((∃ u : Cl, ∃ v : Cl, z == op_pct(op_pct(K, u), v) && op_minus_bar_bar_minus_gt(x, u) && op_minus_bar_bar_minus_gt(y, v)) || z == x)"), t28))
}

///|
/// Sxy_PREDN
fn step_25() -> Unit raise {
  let t29 = @meson.meson_tac(@list.List([thm_store.get("predn_rules"), characterise(@term_syntax.parse_term("S")), thm_store.get("Sx_PREDN")]))
  let t30 = @tactics.then_tac(@simp.rewrite_tac(@list.List([characterise(@term_syntax.parse_term("op_pct(op_pct(S, (x : Cl)), (y : Cl))"))])), t29)
  thm_store.set("Sxy_PREDN", @tactics.prove(@term_syntax.parse_term("∀ x : Cl, ∀ y : Cl, ∀ z : Cl, op_minus_bar_bar_minus_gt(op_pct(op_pct(S, x), y), z) == (∃ u : Cl, ∃ v : Cl, z == op_pct(op_pct(S, u), v) && op_minus_bar_bar_minus_gt(x, u) && op_minus_bar_bar_minus_gt(y, v))"), t30))
}

///|
/// Sxyz_PREDN
fn step_26() -> Unit raise {
  let t31 = @meson.meson_tac(@list.List([thm_store.get("predn_rules"), thm_store.get("Sxy_PREDN")]))
  let t32 = @tactics.then_tac(@simp.rewrite_tac(@list.List([characterise(@term_syntax.parse_term("op_pct(op_pct(op_pct(S, (w : Cl)), (x : Cl)), (y : Cl))"))])), t31)
  thm_store.set("Sxyz_PREDN", @tactics.prove(@term_syntax.parse_term("∀ w : Cl, ∀ x : Cl, ∀ y : Cl, ∀ z : Cl, op_minus_bar_bar_minus_gt(op_pct(op_pct(op_pct(S, w), x), y), z) == ((∃ p : Cl, ∃ q : Cl, ∃ r : Cl, z == op_pct(op_pct(op_pct(S, p), q), r) && op_minus_bar_bar_minus_gt(w, p) && op_minus_bar_bar_minus_gt(x, q) && op_minus_bar_bar_minus_gt(y, r)) || z == op_pct(op_pct(w, y), op_pct(x, y)))"), t32))
}

///|
/// predn_diamond_lemma
fn step_27() -> Unit raise {
  let t51 = @meson.meson_tac(@list.List([thm_store.get("predn_rules")]))
  let t52 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("Sxyz_PREDN")])), t51)
  let t50 = @meson.meson_tac(@list.List([thm_store.get("predn_rules")]))
  let t53 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("Kxy_PREDN")])), t50)
  let t49 = @meson.asm_meson_tac(@list.List([thm_store.get("Kx_PREDN"), thm_store.get("Sxy_PREDN"), thm_store.get("predn_rules")]))
  let t45 = @tactics.subgoal_then(@term_syntax.parse_term("∃ p : Cl, ∃ q : Cl, (y : Cl) == op_pct(op_pct(S, p), q) && op_minus_bar_bar_minus_gt((f : Cl), p) && op_minus_bar_bar_minus_gt((g : Cl), q)"), fn(x42 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s43 = @tactics.mp_tac(x42)
    fn(x44 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s43(x44)
    }
  })
  let t46 = @tactics.subgoal_then(@term_syntax.parse_term("∃ w : Cl, (y : Cl) == op_pct(K, w) && op_minus_bar_bar_minus_gt((z : Cl), w)"), fn(x39 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s40 = @tactics.mp_tac(x39)
    fn(x41 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s40(x41)
    }
  })
  let t47 = @meson.asm_meson_tac(@list.List([thm_store.get("predn_rules")]))
  let t48 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("predn_rules")])), t47, t46, t45])
  let t36 = @simp.simp_rule(@list.List([characterise(@term_syntax.parse_term("op_pct((x : Cl), (y : Cl))"))]))
  let t38 = @tactics.undisch_then(@term_syntax.parse_term("op_minus_bar_bar_minus_gt(op_pct((x : Cl), (u : Cl)), (z : Cl))"), fn(x37 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.strip_assume_tac(t36(x37))
  })
  let t54 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t38), t48), t49)
  let t55 = @list.List([@meson.meson_tac(@list.List([thm_store.get("predn_rules")])), t54, t53, t52])
  let t35 = @tactics.repeat_tac(@tactics.conj_tac)
  let t34 = @simp.simp_tac(@list.List([thm_store.get("predn_rules")]))
  let t33 = @tactics.match_mp_tac(thm_store.get("predn_ind"))
  let t56 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool)) == (a → a && b)"))])), t33), t34), t35), t55)
  thm_store.set("predn_diamond_lemma", @tactics.prove(@term_syntax.parse_term("∀ x : Cl, ∀ y : Cl, op_minus_bar_bar_minus_gt(x, y) → (∀ z : Cl, op_minus_bar_bar_minus_gt(x, z) → (∃ u : Cl, op_minus_bar_bar_minus_gt(y, u) && op_minus_bar_bar_minus_gt(z, u)))"), t56))
}

///|
/// predn_diamond
fn step_28() -> Unit raise {
  let t57 = @meson.meson_tac(@list.List([@reduct.thm("CR"), thm_store.get("predn_diamond_lemma")]))
  thm_store.set("predn_diamond", @tactics.prove(@term_syntax.parse_term("CR(op_minus_bar_bar_minus_gt)"), t57))
}

///|
/// confluent_redn
fn step_29() -> Unit raise {
  let t58 = @meson.meson_tac(@list.List([thm_store.get("confluent_diamond_RTC"), thm_store.get("RTCpredn_EQ_RTCredn"), thm_store.get("RTCredn"), thm_store.get("RTCpredn"), @reduct.thm("RTC_CR"), thm_store.get("predn_diamond")]))
  thm_store.set("confluent_redn", @tactics.prove(@term_syntax.parse_term("confluent(op_minus_minus_gt)"), t58))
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
}
