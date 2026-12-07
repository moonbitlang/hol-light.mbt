// Translated from upstream EC/montwe.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("EC/montwe")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// wcurve_of_mcurve
fn step_1() -> Unit raise {
  thm_store.set("wcurve_of_mcurve", @define.define_(@term_syntax.parse_term("(wcurve_of_mcurve : ((Ring[A], A, A)) -> (Ring[A], A, A))(((f : Ring[A]), (a : A), (b : A))) == (f, ring_div(f, ring_sub(f, ring_of_num(f, 1), ring_div(f, ring_pow(f, a, 2), ring_of_num(f, 3))), ring_pow(f, b, 2)), ring_div(f, ring_mul(f, a, ring_sub(f, ring_mul(f, ring_of_num(f, 2), ring_pow(f, a, 2)), ring_of_num(f, 9))), ring_mul(f, ring_of_num(f, 27), ring_pow(f, b, 3))))")))
}

///|
/// WCURVE_OF_MCURVE_NONSINGULAR_EQ
fn step_2() -> Unit raise {
  let t1 = @simp.rewrite_tac(@list.List([@montgomery.thm("montgomery_nonsingular"), @weierstrass.thm("weierstrass_nonsingular"), thm_store.get("wcurve_of_mcurve")]))
  let t2 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.thm("FIELD_CHAR_NOT23")])), t1), @ringtheory.field_tac), @misc.not_ring_char_divides_tac)
  thm_store.set("WCURVE_OF_MCURVE_NONSINGULAR_EQ", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, field(f) && !(ring_char(f) == 2) && !(ring_char(f) == 3) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && !(b == ring_0(f)) → weierstrass_nonsingular(wcurve_of_mcurve((f, a, b))) == !(ring_pow(f, a, 2) == ring_of_num(f, 4))"), t2))
}

///|
/// WCURVE_OF_MCURVE_NONSINGULAR
fn step_3() -> Unit raise {
  let t3 = @simp.simp_tac(@list.List([@montgomery.thm("montgomery_nonsingular"), @class.thm("DE_MORGAN_THM"), thm_store.get("WCURVE_OF_MCURVE_NONSINGULAR_EQ")]))
  thm_store.set("WCURVE_OF_MCURVE_NONSINGULAR", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, field(f) && !(ring_char(f) == 2) && !(ring_char(f) == 3) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && montgomery_nonsingular((f, a, b)) → weierstrass_nonsingular(wcurve_of_mcurve((f, a, b)))"), t3))
}

///|
/// weierstrass_of_montgomery
fn step_4() -> Unit raise {
  thm_store.set("weierstrass_of_montgomery", @define.define_(@term_syntax.parse_term("(weierstrass_of_montgomery : ((Ring[A], A, A), Option[(A, A)]) -> Option[(A, A)])(((f : Ring[A]), (a : A), (b : A)), NONE) == NONE && weierstrass_of_montgomery((f, a, b), SOME(((x : A), (y : A)))) == SOME((ring_div(f, ring_add(f, x, ring_div(f, a, ring_of_num(f, 3))), b), ring_div(f, y, b)))")))
}

///|
/// montgomery_of_weierstrass
fn step_5() -> Unit raise {
  thm_store.set("montgomery_of_weierstrass", @define.define_(@term_syntax.parse_term("(montgomery_of_weierstrass : ((Ring[A], A, A), Option[(A, A)]) -> Option[(A, A)])(((f : Ring[A]), (a : A), (b : A)), NONE) == NONE && montgomery_of_weierstrass((f, a, b), SOME(((x : A), (y : A)))) == SOME((ring_sub(f, ring_mul(f, b, x), ring_div(f, a, ring_of_num(f, 3))), ring_mul(f, b, y)))")))
}

///|
/// MONTGOMERY_OF_WEIERSTRASS_OF_MONTGOMERY
fn step_6() -> Unit raise {
  let t7 = @tactics.repeat_tac(@tactics.strip_tac)
  let t6 = @simp.rewrite_tac(@list.List([@montgomery.thm("montgomery_point"), @ind_types.thm("option_INJ"), @pair.thm("PAIR_EQ")]))
  let t5 = @simp.rewrite_tac(@list.List([thm_store.get("montgomery_of_weierstrass"), thm_store.get("weierstrass_of_montgomery")]))
  let t4 = @simp.rewrite_tac(@list.List([@ind_types.thm("FORALL_OPTION_THM"), @pair.thm("FORALL_PAIR_THM")]))
  let t8 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.thm("FIELD_CHAR_NOT3")])), t4), t5), t6), t7), @ringtheory.field_tac)
  thm_store.set("MONTGOMERY_OF_WEIERSTRASS_OF_MONTGOMERY", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : Option[(A, A)], field(f) && !(ring_char(f) == 3) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && !(b == ring_0(f)) && montgomery_point(f, p) → montgomery_of_weierstrass((f, a, b), weierstrass_of_montgomery((f, a, b), p)) == p"), t8))
}

///|
/// WEIERSTRASS_OF_MONTGOMERY_OF_WEIERSTRASS
fn step_7() -> Unit raise {
  let t12 = @tactics.repeat_tac(@tactics.strip_tac)
  let t11 = @simp.rewrite_tac(@list.List([@weierstrass.thm("weierstrass_point"), @ind_types.thm("option_INJ"), @pair.thm("PAIR_EQ")]))
  let t10 = @simp.rewrite_tac(@list.List([thm_store.get("montgomery_of_weierstrass"), thm_store.get("weierstrass_of_montgomery")]))
  let t9 = @simp.rewrite_tac(@list.List([@ind_types.thm("FORALL_OPTION_THM"), @pair.thm("FORALL_PAIR_THM")]))
  let t13 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.thm("FIELD_CHAR_NOT3")])), t9), t10), t11), t12), @ringtheory.field_tac)
  thm_store.set("WEIERSTRASS_OF_MONTGOMERY_OF_WEIERSTRASS", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : Option[(A, A)], field(f) && !(ring_char(f) == 3) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && !(b == ring_0(f)) && weierstrass_point(f, p) → weierstrass_of_montgomery((f, a, b), montgomery_of_weierstrass((f, a, b), p)) == p"), t13))
}

///|
/// WEIERSTRASS_OF_MONTGOMERY
fn step_8() -> Unit raise {
  let t18 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t17 = @tactics.repeat_tac(@tactics.strip_tac)
  let t16 = @simp.rewrite_tac(@list.List([@misc.thm("FIELD_CHAR_NOT3")]))
  let t15 = @tactics.repeat_tac(@tactics.gen_tac)
  let t14 = @simp.rewrite_tac(@list.List([@montgomery.thm("montgomery_curve"), @weierstrass.thm("weierstrass_curve"), thm_store.get("weierstrass_of_montgomery"), thm_store.get("wcurve_of_mcurve")]))
  let t19 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@ind_types.thm("FORALL_OPTION_THM"), @pair.thm("FORALL_PAIR_THM")])), t14), t15), t16), t17), t18), @ringtheory.field_tac), @misc.not_ring_char_divides_tac)
  thm_store.set("WEIERSTRASS_OF_MONTGOMERY", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : Option[(A, A)], field(f) && !(ring_char(f) == 3) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && montgomery_curve((f, a, b), p) → weierstrass_curve(wcurve_of_mcurve((f, a, b)), weierstrass_of_montgomery((f, a, b), p))"), t19))
}

///|
/// MONTGOMERY_OF_WEIERSTRASS
fn step_9() -> Unit raise {
  let t24 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t23 = @tactics.repeat_tac(@tactics.strip_tac)
  let t22 = @simp.rewrite_tac(@list.List([@misc.thm("FIELD_CHAR_NOT23")]))
  let t21 = @tactics.repeat_tac(@tactics.gen_tac)
  let t20 = @simp.rewrite_tac(@list.List([@montgomery.thm("montgomery_curve"), @weierstrass.thm("weierstrass_curve"), thm_store.get("montgomery_of_weierstrass"), thm_store.get("wcurve_of_mcurve")]))
  let t25 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@ind_types.thm("FORALL_OPTION_THM"), @pair.thm("FORALL_PAIR_THM")])), t20), t21), t22), t23), t24), @ringtheory.field_tac), @misc.not_ring_char_divides_tac)
  thm_store.set("MONTGOMERY_OF_WEIERSTRASS", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : Option[(A, A)], field(f) && !(ring_char(f) == 2) && !(ring_char(f) == 3) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && !(b == ring_0(f)) && weierstrass_curve(wcurve_of_mcurve((f, a, b)), p) → montgomery_curve((f, a, b), montgomery_of_weierstrass((f, a, b), p))"), t25))
}

///|
/// WEIERSTRASS_OF_MONTGOMERY_NEG
fn step_10() -> Unit raise {
  let t30 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t29 = @tactics.repeat_tac(@tactics.strip_tac)
  let t28 = @simp.rewrite_tac(@list.List([@ind_types.thm("option_INJ"), @pair.thm("PAIR_EQ"), @misc.thm("FIELD_CHAR_NOT3")]))
  let t27 = @tactics.repeat_tac(@tactics.gen_tac)
  let t26 = @simp.rewrite_tac(@list.List([@montgomery.thm("montgomery_curve"), thm_store.get("weierstrass_of_montgomery"), thm_store.get("montgomery_of_weierstrass"), thm_store.get("wcurve_of_mcurve"), @montgomery.thm("montgomery_neg"), @weierstrass.thm("weierstrass_neg")]))
  let t31 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@ind_types.thm("FORALL_OPTION_THM"), @pair.thm("FORALL_PAIR_THM")])), t26), t27), t28), t29), t30), @ringtheory.field_tac), @misc.not_ring_char_divides_tac)
  thm_store.set("WEIERSTRASS_OF_MONTGOMERY_NEG", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : Option[(A, A)], field(f) && !(ring_char(f) == 3) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && !(b == ring_0(f)) && montgomery_curve((f, a, b), p) → weierstrass_of_montgomery((f, a, b), montgomery_neg((f, a, b), p)) == weierstrass_neg(wcurve_of_mcurve((f, a, b)), weierstrass_of_montgomery((f, a, b), p))"), t31))
}

///|
/// WEIERSTRASS_OF_MONTGOMERY_ADD
fn step_11() -> Unit raise {
  let t42 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t41 = @tactics.repeat_tac(@tactics.strip_tac)
  let t40 = @simp.rewrite_tac(@list.List([@ind_types.thm("option_INJ"), @ind_types.thm("option_DISTINCT"), @pair.thm("PAIR_EQ")]))
  let t39 = @simp.asm_rewrite_tac(@list.List([thm_store.get("montgomery_of_weierstrass"), thm_store.get("weierstrass_of_montgomery")]))
  let t38 = @tactics.repeat_tac(@pair.let_tac)
  let t37 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([thm_store.get("weierstrass_of_montgomery")]))))
  let t36 = @tactics.repeat_tac(@tactics.orelse_tac(@tactics.gen_tac, @tactics.conj_tac))
  let t35 = @simp.rewrite_tac(@list.List([@misc.thm("FIELD_CHAR_NOT23")]))
  let t34 = @simp.rewrite_tac(@list.List([@ind_types.thm("option_INJ"), @pair.thm("PAIR_EQ")]))
  let t33 = @tactics.repeat_tac(@tactics.gen_tac)
  let t32 = @simp.rewrite_tac(@list.List([@montgomery.thm("montgomery_curve"), thm_store.get("weierstrass_of_montgomery"), thm_store.get("montgomery_of_weierstrass"), thm_store.get("wcurve_of_mcurve"), @montgomery.thm("montgomery_add"), @weierstrass.thm("weierstrass_add")]))
  let t43 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@ind_types.thm("FORALL_OPTION_THM"), @pair.thm("FORALL_PAIR_THM")])), t32), t33), t34), t35), t36), t37), t38), t39), t40), t41), t42), @ringtheory.field_tac), @misc.not_ring_char_divides_tac)
  thm_store.set("WEIERSTRASS_OF_MONTGOMERY_ADD", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : Option[(A, A)], ∀ q : Option[(A, A)], field(f) && !(ring_char(f) == 2) && !(ring_char(f) == 3) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && !(b == ring_0(f)) && montgomery_curve((f, a, b), p) && montgomery_curve((f, a, b), q) → weierstrass_of_montgomery((f, a, b), montgomery_add((f, a, b), p, q)) == weierstrass_add(wcurve_of_mcurve((f, a, b)), weierstrass_of_montgomery((f, a, b), p), weierstrass_of_montgomery((f, a, b), q))"), t43))
}

///|
/// GROUP_ISOMORPHISMS_MONTGOMERY_WEIERSTRASS_GROUP
fn step_12() -> Unit raise {
  let t59 = @simp.asm_simp_tac(@list.List([thm_store.get("WEIERSTRASS_OF_MONTGOMERY"), thm_store.get("WEIERSTRASS_OF_MONTGOMERY_ADD"), thm_store.get("MONTGOMERY_OF_WEIERSTRASS"), thm_store.get("MONTGOMERY_OF_WEIERSTRASS_OF_MONTGOMERY"), thm_store.get("WEIERSTRASS_OF_MONTGOMERY_OF_WEIERSTRASS")]))
  let t57 = @simp.simp_tac(@list.List([@weierstrass.thm("weierstrass_curve"), @weierstrass.thm("weierstrass_point"), thm_store.get("wcurve_of_mcurve"), @montgomery.thm("montgomery_curve"), @montgomery.thm("montgomery_point")]))
  let t58 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.thm("FORALL_PAIR_THM"), @ind_types.thm("FORALL_OPTION_THM")])), t57), @tactics.all_tac])
  let t56 = @tactics.subgoal_then(@term_syntax.parse_term("(∀ x : Option[(A, A)], weierstrass_curve(wcurve_of_mcurve(((f : Ring[A]), (a : A), (b : A))), x) → weierstrass_point(f, x)) && (∀ y : Option[(A, A)], montgomery_curve((f, a, b), y) → montgomery_point(f, y))"), @tactics.strip_assume_tac)
  let t55 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@montgomery.thm("montgomery_nonsingular")])))
  let t54 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN")]))
  let t53 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE")]))
  let t52 = @simp.asm_rewrite_tac(@list.List([@grouptheory.thm("GROUP_ISOMORPHISMS"), @grouptheory.thm("GROUP_HOMOMORPHISM")]))
  let t51 = @simp.asm_rewrite_tac(@list.List([]))
  let t48 = @term_syntax.parse_term("(b : A)")
  let t49 = @term_syntax.parse_term("(a : A)")
  let t50 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : Ring[A])"), t49, t48]), @montgomery.thm("MONTGOMERY_GROUP")))
  let t46 = @tactics.repeat_tac(@tactics.conj_tac)
  let t47 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([thm_store.get("WCURVE_OF_MCURVE_NONSINGULAR")])), t46), @ringtheory.ring_carrier_tac), @tactics.strip_tac])
  let t45 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("wcurve_of_mcurve"))]))
  let t44 = @tactics.mp_tac(@bool.ispecl(@lib.striplist(@pair.dest_pair, @kernel.rand(@kernel.concl(thm_store.get("wcurve_of_mcurve")))), @weierstrass.thm("WEIERSTRASS_GROUP")))
  let t60 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t44), t45), @tactics.ants_tac), t47), t50), t51), @tactics.strip_tac), t52), t53), t54), t55), t56), t58), t59)
  thm_store.set("GROUP_ISOMORPHISMS_MONTGOMERY_WEIERSTRASS_GROUP", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, field(f) && !(ring_char(f) == 2) && !(ring_char(f) == 3) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && montgomery_nonsingular((f, a, b)) → group_isomorphisms((montgomery_group((f, a, b)), weierstrass_group(wcurve_of_mcurve((f, a, b)))), (weierstrass_of_montgomery((f, a, b)), montgomery_of_weierstrass((f, a, b))))"), t60))
}

///|
/// GROUP_ISOMORPHISMS_WEIERSTRASS_MONTGOMERY_GROUP
fn step_13() -> Unit raise {
  let t61 = @tactics.accept_tac(thm_store.get("GROUP_ISOMORPHISMS_MONTGOMERY_WEIERSTRASS_GROUP"))
  let t62 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@grouptheory.thm("GROUP_ISOMORPHISMS_SYM")])), t61)
  thm_store.set("GROUP_ISOMORPHISMS_WEIERSTRASS_MONTGOMERY_GROUP", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, field(f) && !(ring_char(f) == 2) && !(ring_char(f) == 3) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && montgomery_nonsingular((f, a, b)) → group_isomorphisms((weierstrass_group(wcurve_of_mcurve((f, a, b))), montgomery_group((f, a, b))), (montgomery_of_weierstrass((f, a, b)), weierstrass_of_montgomery((f, a, b))))"), t62))
}

///|
/// ISOMORPHIC_MONTGOMERY_WEIERSTRASS_GROUP
fn step_14() -> Unit raise {
  let t69 = @meson.meson_tac(@list.List([@grouptheory.thm("GROUP_ISOMORPHISMS_IMP_ISOMORPHISM"), @grouptheory.thm("isomorphic_group")]))
  let t66 = @drule.match_mp(thm_store.get("GROUP_ISOMORPHISMS_MONTGOMERY_WEIERSTRASS_GROUP"))
  let t68 = @tactics.disch_then(fn(x67 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x63 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s64 = @tactics.mp_tac(x63)
      fn(x65 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s64(x65)
      }
    })(t66(x67))
  })
  let t70 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t68), t69)
  thm_store.set("ISOMORPHIC_MONTGOMERY_WEIERSTRASS_GROUP", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, field(f) && !(ring_char(f) == 2) && !(ring_char(f) == 3) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && montgomery_nonsingular((f, a, b)) → isomorphic_group(montgomery_group((f, a, b)), weierstrass_group(wcurve_of_mcurve((f, a, b))))"), t70))
}

///|
/// ISOMORPHIC_WEIERSTRASS_MONTGOMERY_GROUP
fn step_15() -> Unit raise {
  let t71 = @tactics.accept_tac(thm_store.get("ISOMORPHIC_MONTGOMERY_WEIERSTRASS_GROUP"))
  let t72 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@grouptheory.thm("ISOMORPHIC_GROUP_SYM")])), t71)
  thm_store.set("ISOMORPHIC_WEIERSTRASS_MONTGOMERY_GROUP", @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, field(f) && !(ring_char(f) == 2) && !(ring_char(f) == 3) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && montgomery_nonsingular((f, a, b)) → isomorphic_group(weierstrass_group(wcurve_of_mcurve((f, a, b))), montgomery_group((f, a, b)))"), t72))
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
}
