// Translated from upstream Examples/complexpolygon.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Examples/complexpolygon")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// circle_group
fn step_1() -> Unit raise {
  thm_store.set("circle_group", @pair.new_definition(@term_syntax.parse_term("(circle_group : Group[Cart[Real, 2]]) == group(({(z : Cart[Real, 2]) | norm(z) == real_of_num(1)}, Cx(real_of_num(1)), inv, op_star))")))
}

///|
/// CIRCLE_GROUP
fn step_2() -> Unit raise {
  let t15 = @tactics.conv_tac(@complexes.complex_field)
  let t14 = @tactics.pop_assum(fn(x11 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s12 = @tactics.mp_tac(x11)
    fn(x13 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s12(x13)
    }
  })
  let t10 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    @tactics.all_tac
  })
  let t8 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("COMPLEX_NORM_0"), @realax.thm("REAL_OF_NUM_EQ"), @calc_num.thm("ARITH_EQ")]))
  let t7 = @class.asm_cases_tac(@term_syntax.parse_term("(z : Cart[Real, 2]) == Cx(real_of_num(0))"))
  let t6 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Cart[Real, 2])"))
  let t5 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_ASSOC")]))
  let t4 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t3 = @simp.simp_tac(@list.List([@complexes.thm("COMPLEX_NORM_INV"), @complexes.thm("COMPLEX_NORM_MUL"), @complexes.thm("COMPLEX_NORM_CX")]))
  let t2 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @complexes.thm("COMPLEX_MUL_LID"), @complexes.thm("COMPLEX_MUL_RID")]))
  let t1 = @simp.rewrite_tac(@list.List([thm_store.get("circle_group"), @equal.gsym(@bool.conjunct2(@grouptheory.thm("group_tybij")))]))
  let t16 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@grouptheory.thm("group_carrier"), @grouptheory.thm("group_id"), @grouptheory.thm("group_inv"), @grouptheory.thm("group_mul"), @equal.gsym(@pair.thm("PAIR_EQ"))])), t1), t2), t3), t4), t5), t6), t7), t8), t10), t14), t15)
  thm_store.set("CIRCLE_GROUP", @tactics.prove(@term_syntax.parse_term("group_carrier(circle_group) == {(z : Cart[Real, 2]) | norm(z) == real_of_num(1)} && group_id(circle_group) == Cx(real_of_num(1)) && group_inv(circle_group) == inv && group_mul(circle_group) == op_star"), t16))
}

///|
/// ABELIAN_CIRCLE_GROUP
fn step_3() -> Unit raise {
  let t17 = @simp.rewrite_tac(@list.List([@grouptheory.thm("abelian_group"), thm_store.get("CIRCLE_GROUP"), @complexes.thm("COMPLEX_MUL_SYM")]))
  thm_store.set("ABELIAN_CIRCLE_GROUP", @tactics.prove(@term_syntax.parse_term("abelian_group(circle_group)"), t17))
}

///|
/// GROUP_POW_CIRCLE_GROUP
fn step_4() -> Unit raise {
  let t18 = @simp.asm_rewrite_tac(@list.List([@grouptheory.thm("group_pow"), thm_store.get("CIRCLE_GROUP"), @complexes.thm("complex_pow")]))
  let t19 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @nums.induct_tac), t18)
  thm_store.set("GROUP_POW_CIRCLE_GROUP", @tactics.prove(@term_syntax.parse_term("∀ z : Cart[Real, 2], ∀ n : Num, group_pow(circle_group, z, n) == pow(z, n)"), t19))
}

///|
/// FINITE_SUBGROUP_OF_CIRCLE_GROUP
fn step_5() -> Unit raise {
  let t42 = @meson.asm_meson_tac(@list.List([@sets.thm("CARD_EQ_0"), @sets.thm("NOT_IN_EMPTY"), @int.thm("DIVIDES_LE_IMP")]))
  let t41 = @simp.asm_simp_tac(@list.List([@grouptheory.thm("CARRIER_SUBGROUP_GENERATED_SUBGROUP")]))
  let t39 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t40 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("subgroup_generated(circle_group, (s : (Cart[Real, 2]) -> Bool))"), t39]), @grouptheory.thm("GROUP_ELEMENT_ORDER_DIVIDES_GROUP_ORDER")))
  let t38 = @simp.asm_rewrite_tac(@list.List([]))
  let t37 = @term_syntax.parse_term("(n : Num)")
  let t43 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.trans_tac(@arith.thm("LE_TRANS"))(t37), t38), t40), t41), t42)
  let t36 = @simp.asm_simp_tac(@list.List([@grouptheory.thm("CARRIER_SUBGROUP_GENERATED_SUBGROUP"), thm_store.get("CIRCLE_GROUP"), @bool.conjunct2(@grouptheory.thm("SUBGROUP_GENERATED")), @grouptheory.thm("GROUP_POW_SUBGROUP_GENERATED"), thm_store.get("GROUP_POW_CIRCLE_GROUP")]))
  let t33 = @term_syntax.parse_term("(n : Num)")
  let t34 = @term_syntax.parse_term("(w : Cart[Real, 2])")
  let t35 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("subgroup_generated(circle_group, (s : (Cart[Real, 2]) -> Bool))"), t34, t33]), @grouptheory.thm("GROUP_POW_EQ_ID")))
  let t32 = @tactics.x_gen_tac(@term_syntax.parse_term("(w : Cart[Real, 2])"))
  let t44 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM")])), t32), @tactics.disch_tac), t35), t36), t43])
  let t31 = @simp.asm_simp_tac(@list.List([@arith.thm("LE_1")]))
  let t30 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(n : Num)"), @transcendentals.thm("FINITE_CARD_COMPLEX_ROOTS_UNITY")))
  let t29 = @tactics.match_mp_tac(@sets.thm("CARD_SUBSET_LE"))
  let t28 = @simp.asm_simp_tac(@list.List([@arith.thm("LE_1")]))
  let t27 = @simp.asm_simp_tac(@list.List([@grouptheory.thm("CARRIER_SUBGROUP_GENERATED_SUBGROUP")]))
  let t25 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t26 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("subgroup_generated(circle_group, (s : (Cart[Real, 2]) -> Bool))"), t25]), @grouptheory.thm("FINITE_GROUP_ELEMENT_ORDER_NONZERO")))
  let t24 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))
  let t23 = @simp.abbrev_tac(@term_syntax.parse_term("(n : Num) == group_element_order(subgroup_generated(circle_group, (s : (Cart[Real, 2]) -> Bool)), (z : Cart[Real, 2]))"))
  let t22 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(z : Cart[Real, 2])"))(@tactics.strip_assume_tac))
  let t21 = @simp.asm_simp_tac(@list.List([@grouptheory.thm("CYCLIC_GROUP_ELEMENT_ORDER"), @grouptheory.thm("CARRIER_SUBGROUP_GENERATED_SUBGROUP"), @grouptheory.thm("ABELIAN_SUBGROUP_GENERATED"), thm_store.get("ABELIAN_CIRCLE_GROUP")]))
  let t20 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("subgroup_generated(circle_group, (s : (Cart[Real, 2]) -> Bool))"), @grouptheory.thm("ABELIAN_GROUP_ORDER_DIVIDES_MAXIMAL")))
  let t45 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t20), t21), t22), t23), t24), t26), t27), @tactics.disch_tac), t28), t29), t30), t31), @tactics.strip_tac), @tactics.conj_tac), t44)
  thm_store.set("FINITE_SUBGROUP_OF_CIRCLE_GROUP", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 2]) -> Bool, FINITE(s) && subgroup_of(s, circle_group) → (∃ n : Num, 1 <= n && s == {(z : Cart[Real, 2]) | pow(z, n) == Cx(real_of_num(1))})"), t45))
}

///|
/// DARIO_LEMMA1
fn step_6() -> Unit raise {
  let t59 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t58 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @theorems.thm("RIGHT_IMP_FORALL_THM")]))(@misc.thm("HULL_MONO")))
  let t57 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("BILINEAR_COMPLEX_MUL")]))
  let t53 = @term_syntax.parse_term("(z : Cart[Real, 2])")
  let t54 = @term_syntax.parse_term("(w : Cart[Real, 2])")
  let t55 = @term_syntax.parse_term("(s : (Cart[Real, 2]) -> Bool)")
  let t56 = @term_syntax.parse_term("(s : (Cart[Real, 2]) -> Bool)")
  let t60 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("complex_mul"), t56, t55, t54, t53]), @convex.thm("BILINEAR_IN_CONVEX_HULL"))), t57), t58), t59)
  let t52 = @meson.asm_meson_tac(@list.List([@realarith.thm("REAL_LT_REFL")]))
  let t51 = @simp.asm_simp_tac(@list.List([@complexes.thm("COMPLEX_NORM_MUL"), @realax.thm("REAL_MUL_LID")]))
  let t50 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("!(q : Bool) → (!(p : Bool) → q) → p")))
  let t49 = @simp.asm_simp_tac(@list.List([@misc.thm("HULL_INC"), @complexes.thm("COMPLEX_SUB_RZERO")]))
  let t47 = @term_syntax.parse_term("(w : Cart[Real, 2]) * (z : Cart[Real, 2])")
  let t48 = @term_syntax.parse_term("(s : (Cart[Real, 2]) -> Bool)")
  let t61 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("Cx(real_of_num(0))"), t48, t47]), @convex.thm("SIMPLEX_FURTHEST_LT_EXISTS"))), t49), t50), t51), t52), t60])
  let t46 = @tactics.repeat_tac(@tactics.strip_tac)
  let t62 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), @tactics.eq_tac), t46), t61)
  thm_store.set("DARIO_LEMMA1", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 2]) -> Bool, (∀ z : Cart[Real, 2], IN(z, s) → norm(z) == real_of_num(1)) → (∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], IN(w, hull(convex, s)) && IN(z, hull(convex, s)) → IN(w * z, hull(convex, s))) == (∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], IN(w, s) && IN(z, s) → IN(w * z, s))"), t62))
}

///|
/// DARIO_LEMMA2
fn step_7() -> Unit raise {
  let t71 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t70 = @simp.rewrite_tac(@list.List([@grouptheory.thm("group_setmul"), @sets.thm("SUBSET"), @sets.thm("FORALL_IN_GSPEC"), thm_store.get("CIRCLE_GROUP")]))
  let t69 = @tactics.disch_then(fn(x66 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s67 = @tactics.subst1_tac(x66)
    fn(x68 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s67(x68)
    }
  })
  let t65 = @simp.asm_rewrite_tac(@list.List([]))
  let t63 = @term_syntax.parse_term("(s : (Cart[Real, 2]) -> Bool)")
  let t64 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("circle_group"), t63]), @grouptheory.thm("FINITE_SUBGROUP_OF_SETWISE")))
  let t72 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t64), t65), t69), t70), t71)
  thm_store.set("DARIO_LEMMA2", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 2]) -> Bool, FINITE(s) && !(s == {}) && (∀ z : Cart[Real, 2], IN(z, s) → norm(z) == real_of_num(1)) → (∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], IN(w, s) && IN(z, s) → IN(w * z, s)) == subgroup_of(s, circle_group)"), t72))
}

///|
/// DARIO
fn step_8() -> Unit raise {
  let t74 = @tactics.then_tac(@tactics.strip_tac, @simp.asm_simp_tac(@list.List([@sets.thm("IN_ELIM_THM"), @complexes.thm("COMPLEX_POW_MUL"), @complexes.thm("COMPLEX_MUL_LID")])))
  let t75 = @list.List([@simp.asm_simp_tac(@list.List([thm_store.get("DARIO_LEMMA2"), thm_store.get("FINITE_SUBGROUP_OF_CIRCLE_GROUP")])), t74])
  let t73 = @simp.asm_simp_tac(@list.List([thm_store.get("DARIO_LEMMA1")]))
  let t76 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t73), @tactics.eq_tac), t75)
  thm_store.set("DARIO", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, 2]) -> Bool, FINITE(s) && !(s == {}) && (∀ z : Cart[Real, 2], IN(z, s) → norm(z) == real_of_num(1)) → (∀ w : Cart[Real, 2], ∀ z : Cart[Real, 2], IN(w, hull(convex, s)) && IN(z, hull(convex, s)) → IN(w * z, hull(convex, s))) == (∃ n : Num, 1 <= n && s == {(z : Cart[Real, 2]) | pow(z, n) == Cx(real_of_num(1))})"), t76))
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
