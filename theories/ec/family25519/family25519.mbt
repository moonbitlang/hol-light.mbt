// Translated from upstream EC/family25519.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("EC/family25519")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// c_25519
fn step_1() -> Unit raise {
  thm_store.set("c_25519", @define.define_(@term_syntax.parse_term("(c_25519 : Num) == 51042569399160536130206135233146329284152202253034631822681833788666877215207")))
}

///|
/// curve25519_of_edwards25519
fn step_2() -> Unit raise {
  thm_store.set("curve25519_of_edwards25519", @define.define_(@term_syntax.parse_term("(curve25519_of_edwards25519 : ((Int, Int)) -> Option[(Int, Int)]) == montgomery_of_edwards(integer_mod_ring(p_25519), int_of_num(c_25519))")))
}

///|
/// edwards25519_of_curve25519
fn step_3() -> Unit raise {
  thm_store.set("edwards25519_of_curve25519", @define.define_(@term_syntax.parse_term("(edwards25519_of_curve25519 : (Option[(Int, Int)]) -> (Int, Int)) == edwards_of_montgomery(integer_mod_ring(p_25519), int_of_num(c_25519))")))
}

///|
/// MCURVE_OF_ECURVE_25519
fn step_4() -> Unit raise {
  let t3 = @simp.rewrite_tac(@list.List([]))
  let t2 = @tactics.conv_tac(@equal.depth_conv(@ringtheory.integer_mod_ring_red_conv))
  let t1 = @simp.rewrite_tac(@list.List([@wei25519.thm("p_25519"), @curve25519.thm("A_25519"), @edwards25519.thm("e_25519"), @edwards25519.thm("d_25519"), thm_store.get("c_25519")]))
  let t4 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@edmont.thm("mcurve_of_ecurve"), @pair.thm("PAIR_EQ")])), t1), t2), t3)
  thm_store.set("MCURVE_OF_ECURVE_25519", @tactics.prove(@term_syntax.parse_term("mcurve_of_ecurve((integer_mod_ring(p_25519), int_of_num(e_25519), int_of_num(d_25519)), int_of_num(c_25519)) == (integer_mod_ring(p_25519), int_of_num(A_25519), int_of_num(1))"), t4))
}

///|
/// GROUP_ISOMORPHISMS_EDWARDS25519_CURVE25519
fn step_5() -> Unit raise {
  let t18 = @tactics.conv_tac(@int.int_reduce_conv)
  let t17 = @simp.rewrite_tac(@list.List([@wei25519.thm("p_25519"), @edwards25519.thm("e_25519"), @edwards25519.thm("d_25519"), thm_store.get("c_25519")]))
  let t16 = @simp.rewrite_tac(@list.List([@ringtheory.thm("IN_INTEGER_MOD_RING_CARRIER"), @ringtheory.thm("INTEGER_MOD_RING")]))
  let t15 = @simp.rewrite_tac(@list.List([@ringtheory.thm("INTEGER_MOD_RING_CHAR"), @equal.gsym(@int.thm("INT_OF_NUM_EQ"))]))
  let t14 = @simp.rewrite_tac(@list.List([@ringtheory.thm("FIELD_INTEGER_MOD_RING"), @wei25519.thm("PRIME_P25519")]))
  let t13 = @simp.rewrite_tac(@list.List([@edwards25519.thm("EDWARDS_NONSINGULAR_25519")]))
  let t12 = @tactics.disch_then(@tactics.match_mp_tac)
  let t8 = @equal.gsym(@edwards25519.thm("edwards25519_group"))
  let t9 = @equal.gsym(@curve25519.thm("curve25519_group"))
  let t10 = @equal.gsym(thm_store.get("edwards25519_of_curve25519"))
  let t11 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("curve25519_of_edwards25519")), t10, t9, t8, thm_store.get("MCURVE_OF_ECURVE_25519")]))
  let t5 = @term_syntax.parse_term("int_of_num(c_25519)")
  let t6 = @term_syntax.parse_term("int_of_num(d_25519)")
  let t7 = @term_syntax.parse_term("int_of_num(e_25519)")
  let t19 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("integer_mod_ring(p_25519)"), t7, t6, t5]), @edmont.thm("GROUP_ISOMORPHISMS_EDWARDS_MONTGOMERY_GROUP"))), t11), t12), t13), t14), t15), t16), t17), t18)
  thm_store.set("GROUP_ISOMORPHISMS_EDWARDS25519_CURVE25519", @tactics.prove(@term_syntax.parse_term("group_isomorphisms((edwards25519_group, curve25519_group), (curve25519_of_edwards25519, edwards25519_of_curve25519))"), t19))
}

///|
/// ISOMORPHIC_GROUPS_EDWARDS25519_CURVE25519
fn step_6() -> Unit raise {
  let t20 = @meson.meson_tac(@list.List([@grouptheory.thm("isomorphic_group"), @grouptheory.thm("GROUP_ISOMORPHISMS_IMP_ISOMORPHISM")]))
  let t21 = @tactics.then_tac(@tactics.mp_tac(thm_store.get("GROUP_ISOMORPHISMS_EDWARDS25519_CURVE25519")), t20)
  thm_store.set("ISOMORPHIC_GROUPS_EDWARDS25519_CURVE25519", @tactics.prove(@term_syntax.parse_term("isomorphic_group(edwards25519_group, curve25519_group)"), t21))
}

///|
/// ISOMORPHIC_GROUPS_CURVE25519_EDWARDS25519
fn step_7() -> Unit raise {
  let t22 = @simp.rewrite_tac(@list.List([thm_store.get("ISOMORPHIC_GROUPS_EDWARDS25519_CURVE25519")]))
  let t23 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@grouptheory.thm("ISOMORPHIC_GROUP_SYM")])), t22)
  thm_store.set("ISOMORPHIC_GROUPS_CURVE25519_EDWARDS25519", @tactics.prove(@term_syntax.parse_term("isomorphic_group(curve25519_group, edwards25519_group)"), t23))
}

///|
/// CURVE25519_OF_EDWARDS25519_E25519
fn step_8() -> Unit raise {
  let t25 = @tactics.conv_tac(@int.int_reduce_conv)
  let t24 = @tactics.conv_tac(@equal.depth_conv(@ringtheory.integer_mod_ring_red_conv))
  let t26 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("curve25519_of_edwards25519"), @edmont.thm("montgomery_of_edwards"), @curve25519.thm("C_25519"), @edwards25519.thm("E_25519"), @pair.thm("PAIR_EQ"), @wei25519.thm("p_25519"), @edwards25519.thm("e_25519"), @edwards25519.thm("d_25519"), thm_store.get("c_25519")])), t24), t25)
  thm_store.set("CURVE25519_OF_EDWARDS25519_E25519", @tactics.prove(@term_syntax.parse_term("curve25519_of_edwards25519(E_25519) == C_25519"), t26))
}

///|
/// CURVE25519_OF_EDWARDS25519_EE25519
fn step_9() -> Unit raise {
  let t28 = @tactics.conv_tac(@int.int_reduce_conv)
  let t27 = @tactics.conv_tac(@equal.depth_conv(@ringtheory.integer_mod_ring_red_conv))
  let t29 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("curve25519_of_edwards25519"), @edmont.thm("montgomery_of_edwards"), @curve25519.thm("CC_25519"), @edwards25519.thm("EE_25519"), @pair.thm("PAIR_EQ"), @wei25519.thm("p_25519"), @edwards25519.thm("e_25519"), @edwards25519.thm("d_25519"), thm_store.get("c_25519")])), t27), t28)
  thm_store.set("CURVE25519_OF_EDWARDS25519_EE25519", @tactics.prove(@term_syntax.parse_term("curve25519_of_edwards25519(EE_25519) == CC_25519"), t29))
}

///|
/// EDWARDS25519_OF_CURVE25519_C25519
fn step_10() -> Unit raise {
  let t31 = @tactics.conv_tac(@int.int_reduce_conv)
  let t30 = @tactics.conv_tac(@equal.depth_conv(@ringtheory.integer_mod_ring_red_conv))
  let t32 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("edwards25519_of_curve25519"), @edmont.thm("edwards_of_montgomery"), @curve25519.thm("C_25519"), @edwards25519.thm("E_25519"), @pair.thm("PAIR_EQ"), @wei25519.thm("p_25519"), @edwards25519.thm("e_25519"), @edwards25519.thm("d_25519"), thm_store.get("c_25519")])), t30), t31)
  thm_store.set("EDWARDS25519_OF_CURVE25519_C25519", @tactics.prove(@term_syntax.parse_term("edwards25519_of_curve25519(C_25519) == E_25519"), t32))
}

///|
/// EDWARDS25519_OF_CURVE25519_CC25519
fn step_11() -> Unit raise {
  let t34 = @tactics.conv_tac(@int.int_reduce_conv)
  let t33 = @tactics.conv_tac(@equal.depth_conv(@ringtheory.integer_mod_ring_red_conv))
  let t35 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("edwards25519_of_curve25519"), @edmont.thm("edwards_of_montgomery"), @curve25519.thm("CC_25519"), @edwards25519.thm("EE_25519"), @pair.thm("PAIR_EQ"), @wei25519.thm("p_25519"), @edwards25519.thm("e_25519"), @edwards25519.thm("d_25519"), thm_store.get("c_25519")])), t33), t34)
  thm_store.set("EDWARDS25519_OF_CURVE25519_CC25519", @tactics.prove(@term_syntax.parse_term("edwards25519_of_curve25519(CC_25519) == EE_25519"), t35))
}

///|
/// wei25519_of_curve25519
fn step_12() -> Unit raise {
  thm_store.set("wei25519_of_curve25519", @define.define_(@term_syntax.parse_term("(wei25519_of_curve25519 : (Option[(Int, Int)]) -> Option[(Int, Int)]) == weierstrass_of_montgomery((integer_mod_ring(p_25519), int_of_num(A_25519), int_of_num(1)))")))
}

///|
/// curve25519_of_wei25519
fn step_13() -> Unit raise {
  thm_store.set("curve25519_of_wei25519", @define.define_(@term_syntax.parse_term("(curve25519_of_wei25519 : (Option[(Int, Int)]) -> Option[(Int, Int)]) == montgomery_of_weierstrass((integer_mod_ring(p_25519), int_of_num(A_25519), int_of_num(1)))")))
}

///|
/// WCURVE_OF_MCURVE_25519
fn step_14() -> Unit raise {
  let t37 = @simp.rewrite_tac(@list.List([]))
  let t36 = @tactics.conv_tac(@equal.depth_conv(@ringtheory.integer_mod_ring_red_conv))
  let t38 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@montwe.thm("wcurve_of_mcurve"), @wei25519.thm("p_25519"), @pair.thm("PAIR_EQ"), @wei25519.thm("a_25519"), @wei25519.thm("b_25519"), @curve25519.thm("A_25519")])), t36), t37)
  thm_store.set("WCURVE_OF_MCURVE_25519", @tactics.prove(@term_syntax.parse_term("wcurve_of_mcurve((integer_mod_ring(p_25519), int_of_num(A_25519), int_of_num(1))) == (integer_mod_ring(p_25519), int_of_num(a_25519), int_of_num(b_25519))"), t38))
}

///|
/// GROUP_ISOMORPHISMS_CURVE25519_WEI25519
fn step_15() -> Unit raise {
  let t51 = @tactics.conv_tac(@int.int_reduce_conv)
  let t50 = @simp.rewrite_tac(@list.List([@wei25519.thm("p_25519"), @curve25519.thm("A_25519")]))
  let t49 = @simp.rewrite_tac(@list.List([@ringtheory.thm("IN_INTEGER_MOD_RING_CARRIER"), @ringtheory.thm("INTEGER_MOD_RING_CLAUSES")]))
  let t48 = @simp.rewrite_tac(@list.List([@ringtheory.thm("INTEGER_MOD_RING_CHAR"), @equal.gsym(@int.thm("INT_OF_NUM_EQ"))]))
  let t47 = @simp.rewrite_tac(@list.List([@ringtheory.thm("FIELD_INTEGER_MOD_RING"), @wei25519.thm("PRIME_P25519")]))
  let t46 = @simp.rewrite_tac(@list.List([@montgomery.thm("montgomery_nonsingular")]))
  let t45 = @tactics.disch_then(@tactics.match_mp_tac)
  let t41 = @equal.gsym(@curve25519.thm("curve25519_group"))
  let t42 = @equal.gsym(@wei25519.thm("wei25519_group"))
  let t43 = @equal.gsym(thm_store.get("curve25519_of_wei25519"))
  let t44 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("wei25519_of_curve25519")), t43, t42, t41, thm_store.get("WCURVE_OF_MCURVE_25519")]))
  let t39 = @term_syntax.parse_term("int_of_num(1)")
  let t40 = @term_syntax.parse_term("int_of_num(A_25519)")
  let t52 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("integer_mod_ring(p_25519)"), t40, t39]), @montwe.thm("GROUP_ISOMORPHISMS_MONTGOMERY_WEIERSTRASS_GROUP"))), t44), t45), t46), t47), t48), t49), t50), t51)
  thm_store.set("GROUP_ISOMORPHISMS_CURVE25519_WEI25519", @tactics.prove(@term_syntax.parse_term("group_isomorphisms((curve25519_group, wei25519_group), (wei25519_of_curve25519, curve25519_of_wei25519))"), t52))
}

///|
/// ISOMORPHIC_GROUPS_CURVE25519_WEI25519
fn step_16() -> Unit raise {
  let t53 = @meson.meson_tac(@list.List([@grouptheory.thm("isomorphic_group"), @grouptheory.thm("GROUP_ISOMORPHISMS_IMP_ISOMORPHISM")]))
  let t54 = @tactics.then_tac(@tactics.mp_tac(thm_store.get("GROUP_ISOMORPHISMS_CURVE25519_WEI25519")), t53)
  thm_store.set("ISOMORPHIC_GROUPS_CURVE25519_WEI25519", @tactics.prove(@term_syntax.parse_term("isomorphic_group(curve25519_group, wei25519_group)"), t54))
}

///|
/// ISOMORPHIC_GROUPS_WEI25519_CURVE25519
fn step_17() -> Unit raise {
  let t55 = @simp.rewrite_tac(@list.List([thm_store.get("ISOMORPHIC_GROUPS_CURVE25519_WEI25519")]))
  let t56 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@grouptheory.thm("ISOMORPHIC_GROUP_SYM")])), t55)
  thm_store.set("ISOMORPHIC_GROUPS_WEI25519_CURVE25519", @tactics.prove(@term_syntax.parse_term("isomorphic_group(wei25519_group, curve25519_group)"), t56))
}

///|
/// WEI25519_OF_CURVE25519_C25519
fn step_18() -> Unit raise {
  let t58 = @tactics.conv_tac(@int.int_reduce_conv)
  let t57 = @tactics.conv_tac(@equal.depth_conv(@ringtheory.integer_mod_ring_red_conv))
  let t59 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("wei25519_of_curve25519"), @montwe.thm("weierstrass_of_montgomery"), @curve25519.thm("C_25519"), @wei25519.thm("G_25519"), @pair.thm("PAIR_EQ"), @wei25519.thm("p_25519"), @curve25519.thm("A_25519")])), t57), t58)
  thm_store.set("WEI25519_OF_CURVE25519_C25519", @tactics.prove(@term_syntax.parse_term("wei25519_of_curve25519(C_25519) == G_25519"), t59))
}

///|
/// WEI25519_OF_CURVE25519_CC25519
fn step_19() -> Unit raise {
  let t61 = @tactics.conv_tac(@int.int_reduce_conv)
  let t60 = @tactics.conv_tac(@equal.depth_conv(@ringtheory.integer_mod_ring_red_conv))
  let t62 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("wei25519_of_curve25519"), @montwe.thm("weierstrass_of_montgomery"), @curve25519.thm("CC_25519"), @wei25519.thm("GG_25519"), @pair.thm("PAIR_EQ"), @wei25519.thm("p_25519"), @curve25519.thm("A_25519")])), t60), t61)
  thm_store.set("WEI25519_OF_CURVE25519_CC25519", @tactics.prove(@term_syntax.parse_term("wei25519_of_curve25519(CC_25519) == GG_25519"), t62))
}

///|
/// CURVE25519_OF_WEI25519_G25519
fn step_20() -> Unit raise {
  let t64 = @tactics.conv_tac(@int.int_reduce_conv)
  let t63 = @tactics.conv_tac(@equal.depth_conv(@ringtheory.integer_mod_ring_red_conv))
  let t65 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("curve25519_of_wei25519"), @montwe.thm("montgomery_of_weierstrass"), @curve25519.thm("C_25519"), @wei25519.thm("G_25519"), @pair.thm("PAIR_EQ"), @wei25519.thm("p_25519"), @curve25519.thm("A_25519")])), t63), t64)
  thm_store.set("CURVE25519_OF_WEI25519_G25519", @tactics.prove(@term_syntax.parse_term("curve25519_of_wei25519(G_25519) == C_25519"), t65))
}

///|
/// CURVE25519_OF_WEI25519_GG25519
fn step_21() -> Unit raise {
  let t67 = @tactics.conv_tac(@int.int_reduce_conv)
  let t66 = @tactics.conv_tac(@equal.depth_conv(@ringtheory.integer_mod_ring_red_conv))
  let t68 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("curve25519_of_wei25519"), @montwe.thm("montgomery_of_weierstrass"), @curve25519.thm("CC_25519"), @wei25519.thm("GG_25519"), @pair.thm("PAIR_EQ"), @wei25519.thm("p_25519"), @curve25519.thm("A_25519")])), t66), t67)
  thm_store.set("CURVE25519_OF_WEI25519_GG25519", @tactics.prove(@term_syntax.parse_term("curve25519_of_wei25519(GG_25519) == CC_25519"), t68))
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
