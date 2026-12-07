// Translated from upstream Model/modelset.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Model/modelset")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// INJ_LEMMA
fn step_1() -> Unit raise {
  let t1 = @meson.meson_tac(@list.List([]))
  thm_store.set("INJ_LEMMA", @tactics.prove(@term_syntax.parse_term("(∀ x : _, ∀ y : _, (f : (_) -> _)(x) == f(y) → x == y) == (∀ x : _, ∀ y : _, (f(x) == f(y)) == (x == y))"), t1))
}

///|
/// Model/modelset.ml:13
fn step_2() -> Unit {
  @printer.parse_as_infix("|->", (12L, "right"))
}

///|
/// valmod
fn step_3() -> Unit raise {
  thm_store.set("valmod", @pair.new_definition(@term_syntax.parse_term("(op_bar_minus_gt : (A, B, (A) -> B, A) -> B)((x : A), (a : B), (v : (A) -> B)) == ((y : A) => if y == x { a } else { v(y) })")))
}

///|
/// VALMOD
fn step_4() -> Unit raise {
  let t2 = @simp.rewrite_tac(@list.List([thm_store.get("valmod")]))
  thm_store.set("VALMOD", @tactics.prove(@term_syntax.parse_term("∀ v : (_) -> _, ∀ x : _, ∀ y : _, ∀ a : _, op_bar_minus_gt(x, y, v, a) == (if a == x { y } else { v(a) })"), t2))
}

///|
/// VALMOD_BASIC
fn step_5() -> Unit raise {
  let t3 = @simp.rewrite_tac(@list.List([thm_store.get("valmod")]))
  thm_store.set("VALMOD_BASIC", @tactics.prove(@term_syntax.parse_term("∀ v : (_) -> _, ∀ x : _, ∀ y : _, op_bar_minus_gt(x, y, v, x) == y"), t3))
}

///|
/// VALMOD_VALMOD_BASIC
fn step_6() -> Unit raise {
  let t5 = @simp.asm_rewrite_tac(@list.List([]))
  let t4 = @tactics.repeat_tac(@tactics.gen_tac)
  let t6 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("valmod"), @class.thm("FUN_EQ_THM")])), t4), @class.cond_cases_tac), t5)
  thm_store.set("VALMOD_VALMOD_BASIC", @tactics.prove(@term_syntax.parse_term("∀ v : (_) -> _, ∀ a : _, ∀ b : _, ∀ x : _, op_bar_minus_gt(x, a, op_bar_minus_gt(x, b, v)) == op_bar_minus_gt(x, a, v)"), t6))
}

///|
/// VALMOD_REPEAT
fn step_7() -> Unit raise {
  let t7 = @meson.meson_tac(@list.List([]))
  let t8 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("valmod"), @class.thm("FUN_EQ_THM")])), t7)
  thm_store.set("VALMOD_REPEAT", @tactics.prove(@term_syntax.parse_term("∀ v : (_) -> _, ∀ x : _, op_bar_minus_gt(x, v(x), v) == v"), t8))
}

///|
/// FORALL_VALMOD
fn step_8() -> Unit raise {
  let t9 = @meson.meson_tac(@list.List([thm_store.get("VALMOD_REPEAT")]))
  thm_store.set("FORALL_VALMOD", @tactics.prove(@term_syntax.parse_term("∀ x : _, (∀ v : (_) -> _, ∀ a : _, (P : ((_) -> _) -> Bool)(op_bar_minus_gt(x, a, v))) == (∀ v : (_) -> _, P(v))"), t9))
}

///|
/// VALMOD_SWAP
fn step_9() -> Unit raise {
  let t10 = @meson.meson_tac(@list.List([]))
  let t11 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("valmod"), @class.thm("FUN_EQ_THM")])), t10)
  thm_store.set("VALMOD_SWAP", @tactics.prove(@term_syntax.parse_term("∀ v : (_) -> _, ∀ x : _, ∀ y : _, ∀ a : _, ∀ b : _, !(x == y) → op_bar_minus_gt(x, a, op_bar_minus_gt(y, b, v)) == op_bar_minus_gt(y, b, op_bar_minus_gt(x, a, v))"), t11))
}

///|
/// ind_model_tybij_th
fn step_10() -> Unit raise {
  let t12 = @meson.meson_tac(@list.List([@sets.thm("MEMBER_NOT_EMPTY"), @sets.thm("IN_SING"), @sets.thm("FINITE_RULES")]))
  thm_store.set("ind_model_tybij_th", @tactics.prove(@term_syntax.parse_term("∃ x : Num, IN(x, select((s : (Num) -> Bool) => !(s == {}) && FINITE(s)))"), t12))
}

///|
/// ind_model_tybij
fn step_11() -> Unit raise {
  thm_store.set("ind_model_tybij", @class.new_type_definition("ind_model", ("mk_ind", "dest_ind"), thm_store.get("ind_model_tybij_th")))
}

///|
/// inacc_tybij_th
fn step_12() -> Unit raise {
  let t13 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNIV")]))
  thm_store.set("inacc_tybij_th", @tactics.prove(@term_syntax.parse_term("∃ x : Num, IN(x, UNIV)"), t13))
}

///|
/// inacc_tybij
fn step_13() -> Unit raise {
  thm_store.set("inacc_tybij", @class.new_type_definition("I", ("mk_I", "dest_I"), thm_store.get("inacc_tybij_th")))
}

///|
/// I_AXIOM
fn step_14() -> Unit raise {
  let t17 = @meson.meson_tac(@list.List([thm_store.get("inacc_tybij"), @sets.thm("IN_UNIV")]))
  let t16 = @simp.rewrite_tac(@list.List([@equal.gsym(@card.thm("CARD_LE_ANTISYM")), @sets.thm("le_c"), @sets.thm("IN_UNIV")]))
  let t15 = @simp.rewrite_tac(@list.List([@card.thm("CARD_EQ_REFL")]))
  let t14 = @tactics.match_mp_tac(@card.thm("CARD_LT_CONG"))
  let t18 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@card.thm("FINITE_CARD_LT")]))), t14), t15), t16), t17)
  let lemma = @tactics.prove(@term_syntax.parse_term("∀ s : (_) -> Bool, (op_lt_us_c : ((_) -> Bool, (I) -> Bool) -> Bool)(s, (UNIV : (I) -> Bool)) == (FINITE : ((_) -> Bool) -> Bool)(s)"), t18)
  let t23 = @meson.meson_tac(@list.List([@sets.thm("FINITE_IMAGE"), @sets.thm("NOT_INSERT_EMPTY"), @sets.thm("FINITE_RULES")]))
  let t24 = @list.List([@meson.meson_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_IMAGE"), @sets.thm("IN_UNIV"), thm_store.get("ind_model_tybij")])), t23])
  let t22 = @tactics.subgoal_then(@term_syntax.parse_term("UNIV == IMAGE(mk_ind, select((s : (Num) -> Bool) => !(s == {}) && FINITE(s)))"), fn(x19 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s20 = @tactics.subst1_tac(x19)
    fn(x21 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s20(x21)
    }
  })
  let t25 = @tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([lemma, @sets.thm("FINITE_POWERSET")])), t22), t24)
  thm_store.set("I_AXIOM", @tactics.prove(@term_syntax.parse_term("(op_lt_us_c : ((Ind_model) -> Bool, (I) -> Bool) -> Bool)((UNIV : (Ind_model) -> Bool), (UNIV : (I) -> Bool)) && (∀ s : (A) -> Bool, (op_lt_us_c : ((A) -> Bool, (I) -> Bool) -> Bool)(s, (UNIV : (I) -> Bool)) → (op_lt_us_c : (((A) -> Bool) -> Bool, (I) -> Bool) -> Bool)({(t : (A) -> Bool) | (SUBSET : ((A) -> Bool, (A) -> Bool) -> Bool)(t, s)}, (UNIV : (I) -> Bool)))"), t25))
}

///|
/// I_INFINITE
fn step_15() -> Unit raise {
  let t45 = @tactics.pop_assum(fn(x42 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s43 = @tactics.mp_tac(x42)
    fn(x44 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s43(x44)
    }
  })
  let t41 = @simp.rewrite_tac(@list.List([@arith.thm("EXP"), @calc_num.thm("ARITH")]))
  let t40 = @tactics.pop_assum(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    @tactics.all_tac
  })
  let t37 = @term_syntax.parse_term("(n : Num)")
  let t38 = @tactics.spec_tac(@term_syntax.parse_term("(CARD : ((I) -> Bool) -> Num)((UNIV : (I) -> Bool)) - 1"), t37)
  let t36 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(a : Num) - 1 < (b : Num) → !(a == 0) → a <= b")))
  let t35 = @simp.simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) → n - 1 < n")), @arith.thm("NOT_LT")]))
  let t34 = @list.List([@simp.asm_simp_tac(@list.List([@sets.thm("CARD_EQ_0"), @equal.gsym(@sets.thm("MEMBER_NOT_EMPTY")), @sets.thm("IN_UNIV")])), @tactics.all_tac])
  let t33 = @tactics.subgoal_then(@term_syntax.parse_term("!((CARD : ((I) -> Bool) -> Num)((UNIV : (I) -> Bool)) == 0)"), fn(x30 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s31 = @tactics.mp_tac(x30)
    fn(x32 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s31(x32)
    }
  })
  let t29 = @simp.simp_tac(@list.List([@sets.thm("CARD_NUMSEG_LT"), @sets.thm("CARD_POWERSET"), @sets.thm("FINITE_NUMSEG_LT")]))
  let t28 = @simp.asm_simp_tac(@list.List([@card.thm("CARD_LT_CARD"), @sets.thm("FINITE_NUMSEG_LT"), @sets.thm("FINITE_POWERSET")]))
  let t26 = @bool.conjunct2(thm_store.get("I_AXIOM"))
  let t27 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("{(n : Num) | n < (CARD : ((I) -> Bool) -> Num)((UNIV : (I) -> Bool)) - 1}"), t26))
  let t46 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("INFINITE")])), @tactics.disch_tac), t27), t28), t29), t33), t34), t35), t36), t38), t40), @nums.induct_tac), t41), t45), @int.arith_tac)
  thm_store.set("I_INFINITE", @tactics.prove(@term_syntax.parse_term("(INFINITE : ((I) -> Bool) -> Bool)((UNIV : (I) -> Bool))"), t46))
}

///|
/// I_PAIR_EXISTS
fn step_16() -> Unit raise {
  let t55 = @meson.meson_tac(@list.List([@pair.thm("PAIR")]))
  let t54 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @card.thm("mul_c"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_UNIV")]))
  let t53 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(a : Bool) == (b : Bool) → a → b")))
  let t52 = @tactics.mp_tac(@drule.match_mp(@card.thm("CARD_SQUARE_INFINITE"))(thm_store.get("I_INFINITE")))
  let t51 = @tactics.match_mp_tac(@card.thm("CARD_EQ_IMP_LE"))
  let t50 = @list.List([@tactics.all_tac, @simp.rewrite_tac(@list.List([@sets.thm("le_c"), @sets.thm("IN_UNIV")]))])
  let t56 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(op_lt_eq_us_c : (((I, I)) -> Bool, (I) -> Bool) -> Bool)((UNIV : ((I, I)) -> Bool), (UNIV : (I) -> Bool))"), fn(x47 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s48 = @tactics.mp_tac(x47)
    fn(x49 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s48(x49)
    }
  }), t50), t51), t52), t53), @tactics.ap_thm_tac), @tactics.ap_term_tac), t54), t55)
  thm_store.set("I_PAIR_EXISTS", @tactics.prove(@term_syntax.parse_term("∃ f : ((I, I)) -> I, ∀ x : (I, I), ∀ y : (I, I), f(x) == f(y) → x == y"), t56))
}

///|
/// I_PAIR
fn step_17() -> Unit raise {
  let t57 = @nums.new_specification(@list.List(["I_PAIR"]))(thm_store.get("I_PAIR_EXISTS"))
  thm_store.set("I_PAIR", @simp.rewrite_rule(@list.List([thm_store.get("INJ_LEMMA")]))(t57))
}

///|
/// CARD_BOOL_LT_I
fn step_18() -> Unit raise {
  let t68 = @simp.simp_tac(@list.List([@sets.thm("FINITE_RULES")]))
  let t67 = @meson.meson_tac(@list.List([]))
  let t69 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_UNIV"), @sets.thm("IN_INSERT")])), t67), t68])
  let t66 = @tactics.subgoal_then(@term_syntax.parse_term("UNIV == {false, true}"), fn(x63 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s64 = @tactics.subst1_tac(x63)
    fn(x65 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s64(x65)
    }
  })
  let t62 = @tactics.subgoal_then(@term_syntax.parse_term("(FINITE : ((Bool) -> Bool) -> Bool)((UNIV : (Bool) -> Bool))"), fn(x60 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x60
    @meson.asm_meson_tac(@list.List([th, @card.thm("CARD_LE_FINITE")]))
  })
  let t59 = @simp.rewrite_tac(@list.List([@sets.thm("INFINITE")]))
  let t58 = @tactics.mp_tac(thm_store.get("I_INFINITE"))
  let t70 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@card.thm("CARD_NOT_LE"))])), @tactics.disch_tac), t58), t59), t62), t66), t69)
  thm_store.set("CARD_BOOL_LT_I", @tactics.prove(@term_syntax.parse_term("(op_lt_us_c : ((Bool) -> Bool, (I) -> Bool) -> Bool)((UNIV : (Bool) -> Bool), (UNIV : (I) -> Bool))"), t70))
}

///|
/// I_BOOL_EXISTS
fn step_19() -> Unit raise {
  let t71 = @simp.simp_tac(@list.List([@sets.thm("lt_c"), @sets.thm("le_c"), @sets.thm("IN_UNIV")]))
  let t72 = @tactics.then_tac(@tactics.mp_tac(@drule.match_mp(@card.thm("CARD_LT_IMP_LE"))(thm_store.get("CARD_BOOL_LT_I"))), t71)
  thm_store.set("I_BOOL_EXISTS", @tactics.prove(@term_syntax.parse_term("∃ f : (Bool) -> I, ∀ x : Bool, ∀ y : Bool, f(x) == f(y) → x == y"), t72))
}

///|
/// I_BOOL
fn step_20() -> Unit raise {
  let t73 = @nums.new_specification(@list.List(["I_BOOL"]))(thm_store.get("I_BOOL_EXISTS"))
  thm_store.set("I_BOOL", @simp.rewrite_rule(@list.List([thm_store.get("INJ_LEMMA")]))(t73))
}

///|
/// I_IND_EXISTS
fn step_21() -> Unit raise {
  let t74 = @simp.simp_tac(@list.List([@sets.thm("lt_c"), @sets.thm("le_c"), @sets.thm("IN_UNIV")]))
  let t75 = @tactics.then_tac(@tactics.mp_tac(@bool.conjunct1(thm_store.get("I_AXIOM"))), t74)
  thm_store.set("I_IND_EXISTS", @tactics.prove(@term_syntax.parse_term("∃ f : (Ind_model) -> I, ∀ x : Ind_model, ∀ y : Ind_model, f(x) == f(y) → x == y"), t75))
}

///|
/// I_IND
fn step_22() -> Unit raise {
  let t76 = @nums.new_specification(@list.List(["I_IND"]))(thm_store.get("I_IND_EXISTS"))
  thm_store.set("I_IND", @simp.rewrite_rule(@list.List([thm_store.get("INJ_LEMMA")]))(t76))
}

///|
/// I_SET_EXISTS
fn step_23() -> Unit raise {
  let t88 = @simp.rewrite_tac(@list.List([@sets.thm("le_c"), @sets.thm("IN_UNIV"), @sets.thm("IN_ELIM_THM")]))
  let t85 = @drule.match_mp(@card.thm("CARD_LT_IMP_LE"))
  let t87 = @tactics.disch_then(fn(x86 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x82 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s83 = @tactics.mp_tac(x82)
      fn(x84 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s83(x84)
      }
    })(t85(x86))
  })
  let t80 = @drule.match_mp(@bool.conjunct2(thm_store.get("I_AXIOM")))
  let t89 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then(fn(x81 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x77 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s78 = @tactics.mp_tac(x77)
      fn(x79 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s78(x79)
      }
    })(t80(x81))
  })), t87), t88)
  thm_store.set("I_SET_EXISTS", @tactics.prove(@term_syntax.parse_term("∀ s : (I) -> Bool, (op_lt_us_c : ((I) -> Bool, (I) -> Bool) -> Bool)(s, (UNIV : (I) -> Bool)) → (∃ f : ((I) -> Bool) -> I, ∀ t : (I) -> Bool, ∀ u : (I) -> Bool, (SUBSET : ((I) -> Bool, (I) -> Bool) -> Bool)(t, s) && (SUBSET : ((I) -> Bool, (I) -> Bool) -> Bool)(u, s) && f(t) == f(u) → t == u)"), t89))
}

///|
/// I_SET
fn step_24() -> Unit raise {
  let t90 = @simp.rewrite_rule(@list.List([@class.thm("RIGHT_IMP_EXISTS_THM"), @class.thm("SKOLEM_THM")]))(thm_store.get("I_SET_EXISTS"))
  thm_store.set("I_SET", @nums.new_specification(@list.List(["I_SET"]))(t90))
}

///|
/// setlevel_INDUCT, setlevel_RECURSION
fn step_25() -> Unit raise {
  let (setlevel_induct, setlevel_recursion) = @ind_types.define_type("enum Setlevel { Ur_bool; Ur_ind; Powerset(Setlevel); Cartprod(Setlevel, Setlevel) }")
  thm_store.set("setlevel_INDUCT", setlevel_induct)
  thm_store.set("setlevel_RECURSION", setlevel_recursion)
}

///|
/// setlevel_DISTINCT
fn step_26() -> Unit raise {
  thm_store.set("setlevel_DISTINCT", @ind_types.distinctness("setlevel"))
}

///|
/// setlevel_INJ
fn step_27() -> Unit raise {
  thm_store.set("setlevel_INJ", @ind_types.injectivity("setlevel"))
}

///|
/// setlevel
fn step_28() -> Unit raise {
  let t91 = @term_syntax.parse_term("(setlevel : (Setlevel, I) -> Bool)(Ur_bool) == IMAGE(I_BOOL, UNIV) && setlevel(Ur_ind) == IMAGE(I_IND, UNIV) && setlevel(Cartprod((l1 : Setlevel), (l2 : Setlevel))) == IMAGE(I_PAIR, {((x : I), (y : I)) | IN(x, setlevel(l1)) && IN(y, setlevel(l2))}) && setlevel(Powerset((l : Setlevel))) == IMAGE(I_SET(setlevel(l)), {(s : (I) -> Bool) | SUBSET(s, setlevel(l))})")
  thm_store.set("setlevel", @recursion.new_recursive_definition(thm_store.get("setlevel_RECURSION"))(t91))
}

///|
/// SETLEVEL_CARD
fn step_29() -> Unit raise {
  let t108 = @simp.asm_simp_tac(@list.List([@card.thm("CARD_MUL_LT_INFINITE"), thm_store.get("I_INFINITE"), @equal.gsym(@card.thm("mul_c")), @card.thm("CARD_LE_IMAGE")]))
  let t106 = @term_syntax.parse_term("op_star_us_c(setlevel((l1 : Setlevel)), setlevel((l2 : Setlevel)))")
  let t107 = @tactics.trans_tac(@card.thm("CARD_LET_TRANS"))(t106)
  let t104 = @term_syntax.parse_term("(l2 : Setlevel)")
  let t105 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(l1 : Setlevel)"), t104]))
  let t100 = @simp.asm_simp_tac(@list.List([thm_store.get("I_AXIOM"), @card.thm("CARD_LE_IMAGE")]))
  let t98 = @term_syntax.parse_term("{(s : (I) -> Bool) | SUBSET(s, setlevel((l : Setlevel)))}")
  let t99 = @tactics.trans_tac(@card.thm("CARD_LET_TRANS"))(t98)
  let t101 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(l : Setlevel)")), @tactics.disch_tac), t99), t100)
  let t97 = @simp.rewrite_tac(@list.List([@card.thm("CARD_LE_IMAGE"), thm_store.get("I_AXIOM")]))
  let t96 = @term_syntax.parse_term("(UNIV : (Ind_model) -> Bool)")
  let t102 = @tactics.then_tac(@tactics.trans_tac(@card.thm("CARD_LET_TRANS"))(t96), t97)
  let t95 = @simp.rewrite_tac(@list.List([@card.thm("CARD_LE_IMAGE"), thm_store.get("CARD_BOOL_LT_I")]))
  let t94 = @term_syntax.parse_term("(UNIV : (Bool) -> Bool)")
  let t103 = @list.List([@tactics.then_tac(@tactics.trans_tac(@card.thm("CARD_LET_TRANS"))(t94), t95), t102, t101, @tactics.all_tac])
  let t93 = @tactics.repeat_tac(@tactics.conj_tac)
  let t92 = @simp.rewrite_tac(@list.List([thm_store.get("setlevel")]))
  let t109 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("setlevel_INDUCT")), t92), t93), t103), t105), @tactics.strip_tac), t107), t108)
  thm_store.set("SETLEVEL_CARD", @tactics.prove(@term_syntax.parse_term("∀ l : Setlevel, (op_lt_us_c : ((I) -> Bool, (I) -> Bool) -> Bool)(setlevel(l), (UNIV : (I) -> Bool))"), t109))
}

///|
/// I_SET_SETLEVEL
fn step_30() -> Unit raise {
  let t110 = @meson.meson_tac(@list.List([thm_store.get("SETLEVEL_CARD"), thm_store.get("I_SET")]))
  thm_store.set("I_SET_SETLEVEL", @tactics.prove(@term_syntax.parse_term("∀ l : Setlevel, ∀ s : (I) -> Bool, ∀ t : (I) -> Bool, SUBSET(s, setlevel(l)) && SUBSET(t, setlevel(l)) && I_SET(setlevel(l), s) == I_SET(setlevel(l), t) → s == t"), t110))
}

///|
/// universe
fn step_31() -> Unit raise {
  thm_store.set("universe", @pair.new_definition(@term_syntax.parse_term("(universe : ((Setlevel, I)) -> Bool) == {((t : Setlevel), (x : I)) | IN(x, setlevel(t))}")))
}

///|
/// v_tybij_th
fn step_32() -> Unit raise {
  let t112 = @meson.meson_tac(@list.List([]))
  let t111 = @simp.rewrite_tac(@list.List([thm_store.get("universe"), @sets.thm("IN_ELIM_THM"), @pair.thm("PAIR_EQ"), @theorems.thm("CONJ_ASSOC"), @simp.once_rewrite_rule(@list.List([@theorems.thm("CONJ_SYM")]))(@theorems.thm("UNWIND_THM1")), thm_store.get("setlevel"), @sets.thm("IN_IMAGE"), @sets.thm("IN_UNIV")]))
  let t113 = @tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(Ur_bool, I_BOOL(true))")), t111), t112)
  thm_store.set("v_tybij_th", @tactics.prove(@term_syntax.parse_term("∃ a : (Setlevel, I), IN(a, universe)"), t113))
}

///|
/// v_tybij
fn step_33() -> Unit raise {
  thm_store.set("v_tybij", @class.new_type_definition("V", ("mk_V", "dest_V"), thm_store.get("v_tybij_th")))
}

///|
/// V_TYBIJ
fn step_34() -> Unit raise {
  let t115 = @meson.meson_tac(@list.List([]))
  let t114 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), thm_store.get("universe"), @pair.thm("FORALL_PAIR_THM"), @pair.thm("PAIR_EQ")]))
  let t116 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@bool.conjunct2(thm_store.get("v_tybij")))])), t114), t115)
  thm_store.set("V_TYBIJ", @tactics.prove(@term_syntax.parse_term("∀ l : Setlevel, ∀ e : I, IN(e, setlevel(l)) == (dest_V(mk_V((l, e))) == (l, e))"), t116))
}

///|
/// droplevel
fn step_35() -> Unit raise {
  let t117 = @term_syntax.parse_term("(droplevel : (Setlevel) -> Setlevel)(Powerset((l : Setlevel))) == l")
  thm_store.set("droplevel", @recursion.new_recursive_definition(thm_store.get("setlevel_RECURSION"))(t117))
}

///|
/// isasetlevel
fn step_36() -> Unit raise {
  let t118 = @term_syntax.parse_term("(isasetlevel : (Setlevel) -> Bool)(Ur_bool) == false && isasetlevel(Ur_ind) == false && isasetlevel(Cartprod((l1 : Setlevel), (l2 : Setlevel))) == false && isasetlevel(Powerset((l : Setlevel))) == true")
  thm_store.set("isasetlevel", @recursion.new_recursive_definition(thm_store.get("setlevel_RECURSION"))(t118))
}

///|
/// level
fn step_37() -> Unit raise {
  thm_store.set("level", @pair.new_definition(@term_syntax.parse_term("(level : (V) -> Setlevel)((x : V)) == FST(dest_V(x))")))
}

///|
/// element
fn step_38() -> Unit raise {
  thm_store.set("element", @pair.new_definition(@term_syntax.parse_term("(element : (V) -> I)((x : V)) == SND(dest_V(x))")))
}

///|
/// ELEMENT_IN_LEVEL
fn step_39() -> Unit raise {
  let t119 = @simp.rewrite_tac(@list.List([thm_store.get("V_TYBIJ"), thm_store.get("v_tybij"), thm_store.get("level"), thm_store.get("element"), @pair.thm("PAIR")]))
  thm_store.set("ELEMENT_IN_LEVEL", @tactics.prove(@term_syntax.parse_term("∀ x : V, IN(element(x), setlevel(level(x)))"), t119))
}

///|
/// SET
fn step_40() -> Unit raise {
  let t120 = @simp.rewrite_tac(@list.List([thm_store.get("level"), thm_store.get("element"), @pair.thm("PAIR"), thm_store.get("v_tybij")]))
  thm_store.set("SET", @tactics.prove(@term_syntax.parse_term("∀ x : V, mk_V((level(x), element(x))) == x"), t120))
}

///|
/// set
fn step_41() -> Unit raise {
  thm_store.set("set", @pair.new_definition(@term_syntax.parse_term("(set : (V, I) -> Bool)((x : V)) == select((s : (I) -> Bool) => SUBSET(s, setlevel(droplevel(level(x)))) && I_SET(setlevel(droplevel(level(x))), s) == element(x))")))
}

///|
/// isaset
fn step_42() -> Unit raise {
  thm_store.set("isaset", @pair.new_definition(@term_syntax.parse_term("(isaset : (V) -> Bool)((x : V)) == (∃ l : Setlevel, level(x) == Powerset(l))")))
}

///|
/// Model/modelset.ml:303
fn step_43() -> Unit {
  @printer.parse_as_infix("<:", (11L, "right"))
}

///|
/// inset
fn step_44() -> Unit raise {
  thm_store.set("inset", @pair.new_definition(@term_syntax.parse_term("(op_lt_colon : (V, V) -> Bool)((x : V), (s : V)) == (level(s) == Powerset(level(x)) && IN(element(x), set(s)))")))
}

///|
/// Model/modelset.ml:308
fn step_45() -> Unit {
  @printer.parse_as_infix("<=:", (12L, "right"))
}

///|
/// subset_def
fn step_46() -> Unit raise {
  thm_store.set("subset_def", @pair.new_definition(@term_syntax.parse_term("(op_lt_eq_colon : (V, V) -> Bool)((s : V), (t : V)) == (level(s) == level(t) && (∀ x : V, op_lt_colon(x, s) → op_lt_colon(x, t)))")))
}

///|
/// MEMBERS_ISASET
fn step_47() -> Unit raise {
  let t121 = @meson.meson_tac(@list.List([]))
  let t122 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("inset"), thm_store.get("isaset")])), t121)
  thm_store.set("MEMBERS_ISASET", @tactics.prove(@term_syntax.parse_term("∀ x : V, ∀ s : V, op_lt_colon(x, s) → isaset(s)"), t122))
}

///|
/// LEVEL_NONEMPTY
fn step_48() -> Unit raise {
  let t127 = @meson.meson_tac(@list.List([@sets.thm("EMPTY_SUBSET")]))
  let t126 = @simp.rewrite_tac(@list.List([@pair.thm("EXISTS_PAIR_THM"), @sets.thm("IN_ELIM_THM")]))
  let t125 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.thm("MEMBER_NOT_EMPTY")), @sets.thm("IN_UNIV")]))
  let t124 = @simp.rewrite_tac(@list.List([thm_store.get("setlevel"), @sets.thm("IMAGE_EQ_EMPTY")]))
  let t123 = @tactics.match_mp_tac(thm_store.get("setlevel_INDUCT"))
  let t128 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("MEMBER_NOT_EMPTY")])), t123), t124), t125), t126), t127)
  thm_store.set("LEVEL_NONEMPTY", @tactics.prove(@term_syntax.parse_term("∀ l : Setlevel, ∃ x : I, IN(x, setlevel(l))"), t128))
}

///|
/// LEVEL_SET_EXISTS
fn step_49() -> Unit raise {
  let t131 = @meson.meson_tac(@list.List([@pair.thm("FST"), @pair.thm("PAIR"), thm_store.get("V_TYBIJ")]))
  let t130 = @simp.rewrite_tac(@list.List([thm_store.get("level")]))
  let t129 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t132 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(thm_store.get("LEVEL_NONEMPTY")), t129), t130), t131)
  thm_store.set("LEVEL_SET_EXISTS", @tactics.prove(@term_syntax.parse_term("∀ l : Setlevel, ∃ s : V, level(s) == l"), t132))
}

///|
/// MK_V_CLAUSES
fn step_50() -> Unit raise {
  let t133 = @simp.rewrite_tac(@list.List([thm_store.get("level"), thm_store.get("element"), @pair.thm("PAIR"), @equal.gsym(@pair.thm("PAIR_EQ")), thm_store.get("V_TYBIJ")]))
  thm_store.set("MK_V_CLAUSES", @tactics.prove(@term_syntax.parse_term("IN((e : I), setlevel((l : Setlevel))) → level(mk_V((l, e))) == l && element(mk_V((l, e))) == e"), t133))
}

///|
/// MK_V_SET
fn step_51() -> Unit raise {
  let t150 = @meson.asm_meson_tac(@list.List([thm_store.get("I_SET_SETLEVEL")]))
  let t149 = @simp.rewrite_tac(@list.List([]))
  let t148 = @tactics.match_mp_tac(@class.thm("SELECT_UNIQUE"))
  let t147 = @simp.asm_simp_tac(@list.List([thm_store.get("MK_V_CLAUSES"), thm_store.get("droplevel")]))
  let t145 = @meson.asm_meson_tac(@list.List([]))
  let t146 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("setlevel"), @sets.thm("IN_IMAGE"), @sets.thm("IN_ELIM_THM")])), t145), @tactics.all_tac])
  let t144 = @tactics.subgoal_then(@term_syntax.parse_term("IN(I_SET(setlevel((l : Setlevel)), (s : (I) -> Bool)), setlevel(Powerset(l)))"), fn(x141 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s142 = @tactics.assume_tac(x141)
    fn(x143 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s142(x143)
    }
  })
  let t140 = @simp.asm_simp_tac(@list.List([thm_store.get("MK_V_CLAUSES"), thm_store.get("set")]))
  let t138 = @meson.asm_meson_tac(@list.List([]))
  let t139 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("setlevel"), @sets.thm("IN_IMAGE"), @sets.thm("IN_ELIM_THM")])), t138), @tactics.all_tac])
  let t137 = @tactics.subgoal_then(@term_syntax.parse_term("IN(I_SET(setlevel((l : Setlevel)), (s : (I) -> Bool)), setlevel(Powerset(l)))"), fn(x134 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s135 = @tactics.assume_tac(x134)
    fn(x136 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s135(x136)
    }
  })
  let t151 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t137), t139), t140), t144), t146), t147), t148), t149), t150)
  thm_store.set("MK_V_SET", @tactics.prove(@term_syntax.parse_term("SUBSET((s : (I) -> Bool), setlevel((l : Setlevel))) → set(mk_V((Powerset(l), I_SET(setlevel(l), s)))) == s && level(mk_V((Powerset(l), I_SET(setlevel(l), s)))) == Powerset(l) && element(mk_V((Powerset(l), I_SET(setlevel(l), s)))) == I_SET(setlevel(l), s)"), t151))
}

///|
/// EMPTY_EXISTS
fn step_52() -> Unit raise {
  let t158 = @meson.meson_tac(@list.List([thm_store.get("LEVEL_SET_EXISTS"), thm_store.get("MEMBERS_ISASET"), thm_store.get("isaset"), thm_store.get("setlevel_DISTINCT")]))
  let t156 = @simp.simp_tac(@list.List([thm_store.get("inset"), thm_store.get("MK_V_CLAUSES"), thm_store.get("MK_V_SET"), @sets.thm("EMPTY_SUBSET"), @sets.thm("NOT_IN_EMPTY")]))
  let t155 = @tactics.exists_tac(@term_syntax.parse_term("mk_V((Powerset((l : Setlevel)), I_SET(setlevel(l), {})))"))
  let t154 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    @tactics.all_tac
  })
  let t157 = @list.List([@tactics.all_tac, @tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(l : Setlevel)")), t154), t155), t156), @tactics.all_tac])
  let t152 = @tactics.repeat_tac(@tactics.conj_tac)
  let t159 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("setlevel_INDUCT")), t152), t157), t158)
  thm_store.set("EMPTY_EXISTS", @tactics.prove(@term_syntax.parse_term("∀ l : Setlevel, ∃ s : V, level(s) == l && (∀ x : V, !op_lt_colon(x, s))"), t159))
}

///|
/// EMPTY_SET
fn step_53() -> Unit raise {
  let t160 = @simp.rewrite_rule(@list.List([@class.thm("SKOLEM_THM")]))(thm_store.get("EMPTY_EXISTS"))
  thm_store.set("EMPTY_SET", @nums.new_specification(@list.List(["emptyset"]))(t160))
}

///|
/// COMPREHENSION_EXISTS
fn step_54() -> Unit raise {
  let t182 = @meson.asm_meson_tac(@list.List([thm_store.get("SET"), thm_store.get("MK_V_SET")]))
  let t181 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t180 = @simp.rewrite_tac(@list.List([thm_store.get("setlevel_INJ")]))
  let t179 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : V)"))
  let t178 = @simp.asm_simp_tac(@list.List([thm_store.get("MK_V_SET"), thm_store.get("inset")]))
  let t176 = @meson.asm_meson_tac(@list.List([@sets.thm("SUBSET")]))
  let t177 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM")])), t176), @tactics.all_tac])
  let t175 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET({(i : I) | IN(i, (u : (I) -> Bool)) && (p : (V) -> Bool)(mk_V(((l : Setlevel), i)))}, setlevel(l))"), fn(x172 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s173 = @tactics.assume_tac(x172)
    fn(x174 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s173(x174)
    }
  })
  let t171 = @tactics.exists_tac(@term_syntax.parse_term("mk_V((Powerset((l : Setlevel)), I_SET(setlevel(l), {(i : I) | IN(i, (u : (I) -> Bool)) && (p : (V) -> Bool)(mk_V((l, i)))})))"))
  let t170 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(u : (I) -> Bool)"))(@tactics.strip_assume_tac))
  let t169 = @simp.asm_rewrite_tac(@list.List([thm_store.get("setlevel"), @sets.thm("IN_IMAGE"), @sets.thm("IN_ELIM_THM")]))
  let t168 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(s : V)"), thm_store.get("ELEMENT_IN_LEVEL")))
  let t165 = @simp.rewrite_rule(@list.List([thm_store.get("isaset")]))
  let t163 = @term_syntax.parse_term("(l : Setlevel)")
  let t167 = @tactics.pop_assum(fn(x166 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    ((x164 : @kernel.Thm) => @tactics.x_choose_tac(t163, x164))(t165(x166))
  })
  let t162 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([thm_store.get("MEMBERS_ISASET")]))])
  let t161 = @class.asm_cases_tac(@term_syntax.parse_term("isaset((s : V))"))
  let t183 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t161), t162), t167), t168), t169), t170), t171), t175), t177), t178), t179), t180), t181), t182)
  thm_store.set("COMPREHENSION_EXISTS", @tactics.prove(@term_syntax.parse_term("∀ s : V, ∀ p : (V) -> Bool, ∃ t : V, level(t) == level(s) && (∀ x : V, op_lt_colon(x, t) == (op_lt_colon(x, s) && p(x)))"), t183))
}

///|
/// Model/modelset.ml:402
fn step_55() -> Unit {
  @printer.parse_as_infix("suchthat", (21L, "left"))
}

///|
/// SUCHTHAT
fn step_56() -> Unit raise {
  let t184 = @simp.rewrite_rule(@list.List([@class.thm("SKOLEM_THM")]))(thm_store.get("COMPREHENSION_EXISTS"))
  thm_store.set("SUCHTHAT", @nums.new_specification(@list.List(["suchthat"]))(t184))
}

///|
/// SETLEVEL_EXISTS
fn step_57() -> Unit raise {
  let t186 = @meson.meson_tac(@list.List([]))
  let t185 = @simp.simp_tac(@list.List([thm_store.get("MK_V_SET"), @sets.thm("SUBSET_REFL"), thm_store.get("inset"), thm_store.get("setlevel_INJ")]))
  let t187 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.exists_tac(@term_syntax.parse_term("mk_V((Powerset((l : Setlevel)), I_SET(setlevel(l), setlevel(l))))"))), t185), t186)
  thm_store.set("SETLEVEL_EXISTS", @tactics.prove(@term_syntax.parse_term("∀ l : Setlevel, ∃ s : V, level(s) == Powerset(l) && (∀ x : V, op_lt_colon(x, s) == (level(x) == l && IN(element(x), setlevel(l))))"), t187))
}

///|
/// SET_DECOMP
fn step_58() -> Unit raise {
  let t197 = @meson.meson_tac(@list.List([]))
  let t196 = @simp.asm_rewrite_tac(@list.List([thm_store.get("setlevel"), @sets.thm("IN_IMAGE"), @sets.thm("IN_ELIM_THM")]))
  let t195 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(s : V)"), thm_store.get("ELEMENT_IN_LEVEL")))
  let t194 = @simp.asm_rewrite_tac(@list.List([thm_store.get("setlevel"), thm_store.get("droplevel")]))
  let t193 = @tactics.conv_tac(@class.select_conv)
  let t192 = @simp.rewrite_tac(@list.List([thm_store.get("set")]))
  let t189 = @term_syntax.parse_term("(l : Setlevel)")
  let t191 = @tactics.disch_then((x190 : @kernel.Thm) => @tactics.x_choose_tac(t189, x190))
  let t188 = @simp.rewrite_tac(@list.List([thm_store.get("isaset")]))
  let t198 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t188), t191), t192), t193), t194), t195), t196), t197)
  thm_store.set("SET_DECOMP", @tactics.prove(@term_syntax.parse_term("∀ s : V, isaset(s) → SUBSET(set(s), setlevel(droplevel(level(s)))) && I_SET(setlevel(droplevel(level(s))), set(s)) == element(s)"), t198))
}

///|
/// SET_SUBSET_SETLEVEL
fn step_59() -> Unit raise {
  let t199 = @meson.meson_tac(@list.List([thm_store.get("SET_DECOMP")]))
  thm_store.set("SET_SUBSET_SETLEVEL", @tactics.prove(@term_syntax.parse_term("∀ s : V, isaset(s) → SUBSET(set(s), setlevel(droplevel(level(s))))"), t199))
}

///|
/// POWERSET_EXISTS
fn step_60() -> Unit raise {
  let t226 = @meson.asm_meson_tac(@list.List([thm_store.get("ELEMENT_IN_LEVEL"), thm_store.get("MEMBERS_ISASET"), thm_store.get("isaset")]))
  let t225 = @simp.asm_rewrite_tac(@list.List([thm_store.get("subset_def")]))
  let t224 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : V)"))
  let t223 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t227 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("level((s : V))"), thm_store.get("SETLEVEL_EXISTS"))), t223), t224), @tactics.strip_tac), t225), t226)
  let t222 = @meson.asm_meson_tac(@list.List([thm_store.get("ELEMENT_IN_LEVEL")]))
  let t221 = @simp.asm_rewrite_tac(@list.List([thm_store.get("subset_def")]))
  let t220 = @tactics.x_gen_tac(@term_syntax.parse_term("(u : V)"))
  let t219 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t217 = @term_syntax.parse_term("(v : V) => ∀ x : V, op_lt_colon(x, v) → op_lt_colon(x, (s : V))")
  let t218 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(t : V)"), t217]), thm_store.get("COMPREHENSION_EXISTS")))
  let t215 = @bool.spec(@term_syntax.parse_term("Powerset((l : Setlevel))"), thm_store.get("SETLEVEL_EXISTS"))
  let t216 = @tactics.x_choose_then(@term_syntax.parse_term("(t : V)"))(@tactics.strip_assume_tac)(t215)
  let t214 = @simp.asm_rewrite_tac(@list.List([thm_store.get("droplevel")]))
  let t213 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(l : Setlevel)"))(@tactics.strip_assume_tac))
  let t210 = @simp.gen_rewrite_rule(fn(x209 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x209
  }, @list.List([thm_store.get("isaset")]))
  let t212 = @tactics.first_assum(fn(x211 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x206 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s207 = @tactics.mp_tac(x206)
      fn(x208 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s207(x208)
      }
    })(t210(x211))
  })
  let t204 = @drule.match_mp(thm_store.get("SET_DECOMP"))
  let t228 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(fn(x205 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x203 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x200 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s201 = @tactics.mp_tac(x200)
        fn(x202 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s201(x202)
        }
      })(@equal.gsym(x203))
    })(t204(x205))
  }), t212), t213), t214), @tactics.strip_tac), t216), t218), t219), t220), @tactics.strip_tac), t221), t222), t227])
  let t229 = @tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("isaset((s : V))"))), t228)
  thm_store.set("POWERSET_EXISTS", @tactics.prove(@term_syntax.parse_term("∀ s : V, ∃ t : V, level(t) == Powerset(level(s)) && (∀ x : V, op_lt_colon(x, t) == op_lt_eq_colon(x, s))"), t229))
}

///|
/// POWERSET
fn step_61() -> Unit raise {
  let t230 = @simp.rewrite_rule(@list.List([@class.thm("SKOLEM_THM")]))(thm_store.get("POWERSET_EXISTS"))
  thm_store.set("POWERSET", @nums.new_specification(@list.List(["powerset"]))(t230))
}

///|
/// pair
fn step_62() -> Unit raise {
  thm_store.set("pair", @pair.new_definition(@term_syntax.parse_term("(pair : (V, V) -> V)((x : V), (y : V)) == mk_V((Cartprod(level(x), level(y)), I_PAIR((element(x), element(y)))))")))
}

///|
/// PAIR_IN_LEVEL
fn step_63() -> Unit raise {
  let t231 = @meson.meson_tac(@list.List([]))
  let t232 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("setlevel"), @sets.thm("IN_IMAGE"), @sets.thm("IN_ELIM_THM")])), t231)
  thm_store.set("PAIR_IN_LEVEL", @tactics.prove(@term_syntax.parse_term("∀ x : I, ∀ y : I, ∀ l : Setlevel, ∀ m : Setlevel, IN(x, setlevel(l)) && IN(y, setlevel(m)) → IN(I_PAIR((x, y)), setlevel(Cartprod(l, m)))"), t232))
}

///|
/// DEST_MK_PAIR
fn step_64() -> Unit raise {
  let t233 = @simp.simp_tac(@list.List([thm_store.get("PAIR_IN_LEVEL"), thm_store.get("ELEMENT_IN_LEVEL")]))
  let t234 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("V_TYBIJ"))])), t233)
  thm_store.set("DEST_MK_PAIR", @tactics.prove(@term_syntax.parse_term("dest_V(mk_V((Cartprod(level((x : V)), level((y : V))), I_PAIR((element(x), element(y)))))) == (Cartprod(level(x), level(y)), I_PAIR((element(x), element(y))))"), t234))
}

///|
/// PAIR_INJ
fn step_65() -> Unit raise {
  let t247 = @meson.meson_tac(@list.List([@pair.thm("PAIR"), @bool.conjunct1(thm_store.get("v_tybij"))]))
  let t246 = @simp.rewrite_tac(@list.List([thm_store.get("level"), thm_store.get("element")]))
  let t245 = @simp.rewrite_tac(@list.List([thm_store.get("setlevel_INJ"), @pair.thm("PAIR_EQ"), thm_store.get("I_PAIR")]))
  let t244 = @simp.rewrite_tac(@list.List([thm_store.get("DEST_MK_PAIR")]))
  let t240 = @term_syntax.parse_term("dest_V")
  let t243 = @tactics.disch_then(fn(x242 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x237 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s238 = @tactics.mp_tac(x237)
      fn(x239 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s238(x239)
      }
    })(((x241 : @kernel.Thm) => @equal.ap_term(t240, x241))(x242))
  })
  let t236 = @simp.rewrite_tac(@list.List([thm_store.get("pair")]))
  let t235 = @list.List([@tactics.all_tac, @simp.simp_tac(@list.List([]))])
  let t248 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.eq_tac), t235), t236), t243), t244), t245), t246), t247)
  thm_store.set("PAIR_INJ", @tactics.prove(@term_syntax.parse_term("∀ x1 : V, ∀ y1 : V, ∀ x2 : V, ∀ y2 : V, (pair(x1, y1) == pair(x2, y2)) == (x1 == x2 && y1 == y2)"), t248))
}

///|
/// LEVEL_PAIR
fn step_66() -> Unit raise {
  let t249 = @bool.spec_all(thm_store.get("pair"))
  let t250 = @equal.ap_term(@term_syntax.parse_term("dest_V"), t249)
  let t251 = @simp.rewrite_tac(@list.List([thm_store.get("level"), @simp.rewrite_rule(@list.List([thm_store.get("DEST_MK_PAIR")]))(t250)]))
  thm_store.set("LEVEL_PAIR", @tactics.prove(@term_syntax.parse_term("∀ x : V, ∀ y : V, level(pair(x, y)) == Cartprod(level(x), level(y))"), t251))
}

///|
/// fst_def
fn step_67() -> Unit raise {
  thm_store.set("fst_def", @pair.new_definition(@term_syntax.parse_term("(fst : (V) -> V)((p : V)) == select((x : V) => ∃ y : V, p == pair(x, y))")))
}

///|
/// snd_def
fn step_68() -> Unit raise {
  thm_store.set("snd_def", @pair.new_definition(@term_syntax.parse_term("(snd : (V) -> V)((p : V)) == select((y : V) => ∃ x : V, p == pair(x, y))")))
}

///|
/// PAIR_CLAUSES
fn step_69() -> Unit raise {
  let t252 = @meson.meson_tac(@list.List([thm_store.get("PAIR_INJ")]))
  let t253 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("fst_def"), thm_store.get("snd_def")])), t252)
  thm_store.set("PAIR_CLAUSES", @tactics.prove(@term_syntax.parse_term("∀ x : V, ∀ y : V, fst(pair(x, y)) == x && snd(pair(x, y)) == y"), t253))
}

///|
/// CARTESIAN_EXISTS
fn step_70() -> Unit raise {
  let t274 = @meson.asm_meson_tac(@list.List([thm_store.get("inset"), thm_store.get("setlevel_INJ")]))
  let t273 = @simp.asm_rewrite_tac(@list.List([thm_store.get("LEVEL_PAIR")]))
  let t272 = @list.List([@meson.meson_tac(@list.List([thm_store.get("ELEMENT_IN_LEVEL")])), @tactics.all_tac])
  let t271 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool)) && ((c : Bool) → a) → ((a && b) && c) == c")))
  let t270 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : V)"))
  let t269 = @simp.asm_rewrite_tac(@list.List([]))
  let t268 = @tactics.x_gen_tac(@term_syntax.parse_term("(w : V)"))
  let t267 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t265 = @term_syntax.parse_term("(z : V) => ∃ x : V, ∃ y : V, z == pair(x, y) && op_lt_colon(x, (s : V)) && op_lt_colon(y, (t : V))")
  let t266 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(u : V)"), t265]), thm_store.get("COMPREHENSION_EXISTS")))
  let t264 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(u : V)"))(@tactics.strip_assume_tac))
  let t263 = @simp.asm_rewrite_tac(@list.List([thm_store.get("droplevel")]))
  let t262 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("Cartprod((l : Setlevel), (m : Setlevel))"), thm_store.get("SETLEVEL_EXISTS")))
  let t261 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("isaset")])), @tactics.all_tac])
  let t260 = @tactics.subgoal_then(@term_syntax.parse_term("∃ m : Setlevel, level((t : V)) == Powerset(m)"), @tactics.choose_tac)
  let t259 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([thm_store.get("EMPTY_EXISTS"), thm_store.get("MEMBERS_ISASET")]))])
  let t258 = @class.asm_cases_tac(@term_syntax.parse_term("isaset((t : V))"))
  let t257 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("isaset")])), @tactics.all_tac])
  let t256 = @tactics.subgoal_then(@term_syntax.parse_term("∃ l : Setlevel, level((s : V)) == Powerset(l)"), @tactics.choose_tac)
  let t255 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([thm_store.get("EMPTY_EXISTS"), thm_store.get("MEMBERS_ISASET")]))])
  let t254 = @class.asm_cases_tac(@term_syntax.parse_term("isaset((s : V))"))
  let t275 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t254), t255), t256), t257), t258), t259), t260), t261), t262), t263), t264), t266), t267), t268), @tactics.strip_tac), t269), t270), t271), @tactics.conj_tac), t272), @tactics.strip_tac), t273), @tactics.binop_tac), t274)
  thm_store.set("CARTESIAN_EXISTS", @tactics.prove(@term_syntax.parse_term("∀ s : V, ∀ t : V, ∃ u : V, level(u) == Powerset(Cartprod(droplevel(level(s)), droplevel(level(t)))) && (∀ z : V, op_lt_colon(z, u) == (∃ x : V, ∃ y : V, z == pair(x, y) && op_lt_colon(x, s) && op_lt_colon(y, t)))"), t275))
}

///|
/// CARTPRODUCT
fn step_71() -> Unit raise {
  let t276 = @simp.rewrite_rule(@list.List([@class.thm("SKOLEM_THM")]))(thm_store.get("CARTESIAN_EXISTS"))
  thm_store.set("CARTPRODUCT", @nums.new_specification(@list.List(["cartproduct"]))(t276))
}

///|
/// IN_SET_ELEMENT
fn step_72() -> Unit raise {
  let t287 = @meson.asm_meson_tac(@list.List([thm_store.get("SET_SUBSET_SETLEVEL"), @sets.thm("SUBSET"), thm_store.get("droplevel")]))
  let t286 = @tactics.subgoal_then(@term_syntax.parse_term("IN((e : I), setlevel((l : Setlevel)))"), fn(x284 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let t = x284
    @simp.asm_simp_tac(@list.List([t, thm_store.get("MK_V_CLAUSES")]))
  })
  let t283 = @simp.rewrite_tac(@list.List([thm_store.get("inset")]))
  let t282 = @tactics.exists_tac(@term_syntax.parse_term("mk_V(((l : Setlevel), (e : I)))"))
  let t279 = @simp.rewrite_rule(@list.List([thm_store.get("isaset")]))
  let t277 = @term_syntax.parse_term("(l : Setlevel)")
  let t281 = @tactics.first_assum(fn(x280 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    ((x278 : @kernel.Thm) => @tactics.x_choose_tac(t277, x278))(t279(x280))
  })
  let t288 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t281), t282), t283), t286), t287)
  thm_store.set("IN_SET_ELEMENT", @tactics.prove(@term_syntax.parse_term("∀ s : V, isaset(s) && IN((e : I), set(s)) → (∃ x : V, e == element(x) && level(s) == Powerset(level(x)) && op_lt_colon(x, s))"), t288))
}

///|
/// SUBSET_ALT
fn step_73() -> Unit raise {
  let t293 = @meson.asm_meson_tac(@list.List([thm_store.get("IN_SET_ELEMENT")]))
  let t292 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([]))])
  let t291 = @simp.asm_rewrite_tac(@list.List([@sets.thm("SUBSET")]))
  let t290 = @class.asm_cases_tac(@term_syntax.parse_term("level((s : V)) == level((t : V))"))
  let t289 = @simp.rewrite_tac(@list.List([thm_store.get("subset_def"), thm_store.get("inset")]))
  let t294 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t289), t290), t291), @tactics.strip_tac), @tactics.eq_tac), t292), t293)
  thm_store.set("SUBSET_ALT", @tactics.prove(@term_syntax.parse_term("isaset((s : V)) && isaset((t : V)) → op_lt_eq_colon(s, t) == (level(s) == level(t) && SUBSET(set(s), set(t)))"), t294))
}

///|
/// SUBSET_ANTISYM_LEVEL
fn step_74() -> Unit raise {
  let t318 = @meson.asm_meson_tac(@list.List([@sets.thm("SUBSET_ANTISYM")]))
  let t317 = @tactics.repeat_tac(@tactics.disch_then(fn(x316 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x313 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s314 = @tactics.subst1_tac(x313)
      fn(x315 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s314(x315)
      }
    })(@equal.sym(x316))
  }))
  let t312 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(t : V)"), thm_store.get("SET")))
  let t311 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(s : V)"), thm_store.get("SET")))
  let t310 = @tactics.repeat_tac(@tactics.strip_tac)
  let t307 = @drule.match_mp(thm_store.get("SET_DECOMP"))
  let t309 = @tactics.every_assum(fn(x308 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x306 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x303 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s304 = @tactics.mp_tac(x303)
        fn(x305 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s304(x305)
        }
      })(@equal.gsym(x306))
    })(t307(x308))
  })
  let t302 = @simp.asm_simp_tac(@list.List([thm_store.get("SUBSET_ALT")]))
  let t301 = @tactics.replicate_tac(2, @tactics.disch_then(@tactics.conjuncts_then2(fn(x295 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s296 = @tactics.assume_tac(x295)
    fn(x297 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s296(x297)
    }
  }, fn(x298 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s299 = @tactics.mp_tac(x298)
    fn(x300 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s299(x300)
    }
  })))
  let t319 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t301), t302), t309), t310), t311), t312), t317), @tactics.ap_term_tac), @tactics.binop_tac), t318)
  thm_store.set("SUBSET_ANTISYM_LEVEL", @tactics.prove(@term_syntax.parse_term("∀ s : V, ∀ t : V, isaset(s) && isaset(t) && op_lt_eq_colon(s, t) && op_lt_eq_colon(t, s) → s == t"), t319))
}

///|
/// EXTENSIONALITY_LEVEL
fn step_75() -> Unit raise {
  let t320 = @meson.meson_tac(@list.List([thm_store.get("SUBSET_ANTISYM_LEVEL"), thm_store.get("subset_def")]))
  thm_store.set("EXTENSIONALITY_LEVEL", @tactics.prove(@term_syntax.parse_term("∀ s : V, ∀ t : V, isaset(s) && isaset(t) && level(s) == level(t) && (∀ x : V, op_lt_colon(x, s) == op_lt_colon(x, t)) → s == t"), t320))
}

///|
/// EXTENSIONALITY_NONEMPTY
fn step_76() -> Unit raise {
  let t322 = @meson.asm_meson_tac(@list.List([thm_store.get("MEMBERS_ISASET"), thm_store.get("inset")]))
  let t321 = @tactics.match_mp_tac(thm_store.get("EXTENSIONALITY_LEVEL"))
  let t323 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t321), t322)
  thm_store.set("EXTENSIONALITY_NONEMPTY", @tactics.prove(@term_syntax.parse_term("∀ s : V, ∀ t : V, (∃ x : V, op_lt_colon(x, s)) && (∃ x : V, op_lt_colon(x, t)) && (∀ x : V, op_lt_colon(x, s) == op_lt_colon(x, t)) → s == t"), t323))
}

///|
/// UNION_EXISTS
fn step_77() -> Unit raise {
  let t351 = @meson.asm_meson_tac(@list.List([thm_store.get("inset"), thm_store.get("ELEMENT_IN_LEVEL"), thm_store.get("setlevel_INJ")]))
  let t350 = @simp.asm_rewrite_tac(@list.List([]))
  let t349 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t347 = @term_syntax.parse_term("(x : V) => ∃ u : V, op_lt_colon(x, u) && op_lt_colon(u, (s : V))")
  let t348 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(t : V)"), t347]), thm_store.get("COMPREHENSION_EXISTS")))
  let t346 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(t : V)"))(@tactics.strip_assume_tac))
  let t345 = @simp.asm_rewrite_tac(@list.List([thm_store.get("droplevel")]))
  let t344 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(m : Setlevel)"), thm_store.get("SETLEVEL_EXISTS")))
  let t343 = @tactics.first_x_assum(@tactics.x_choose_then(@term_syntax.parse_term("(m : Setlevel)"))(fn(x340 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s341 = @tactics.subst_all_tac(x340)
    fn(x342 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s341(x342)
    }
  }))
  let t338 = @meson.asm_meson_tac(@list.List([thm_store.get("setlevel_INJ")]))
  let t337 = @simp.rewrite_tac(@list.List([thm_store.get("inset")]))
  let t336 = @simp.asm_rewrite_tac(@list.List([]))
  let t335 = @tactics.repeat_tac(@tactics.strip_tac)
  let t334 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t339 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(l : Setlevel)"), thm_store.get("EMPTY_EXISTS"))), t334), t335), t336), t337), t338)])
  let t333 = @class.asm_cases_tac(@term_syntax.parse_term("∃ m : Setlevel, (l : Setlevel) == Powerset(m)"))
  let t332 = @simp.asm_rewrite_tac(@list.List([thm_store.get("droplevel")]))
  let t329 = @simp.rewrite_rule(@list.List([thm_store.get("isaset")]))
  let t327 = @term_syntax.parse_term("(l : Setlevel)")
  let t331 = @tactics.first_assum(fn(x330 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    ((x328 : @kernel.Thm) => @tactics.x_choose_tac(t327, x328))(t329(x330))
  })
  let t325 = @meson.asm_meson_tac(@list.List([thm_store.get("MEMBERS_ISASET")]))
  let t324 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t326 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("droplevel(level((s : V)))"), thm_store.get("EMPTY_EXISTS"))), t324), t325)])
  let t352 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("isaset((s : V))"))), t326), t331), t332), t333), t339), t343), t344), t345), t346), t348), t349), @tactics.gen_tac), @tactics.strip_tac), t350), t351)
  thm_store.set("UNION_EXISTS", @tactics.prove(@term_syntax.parse_term("∀ s : V, ∃ t : V, level(t) == droplevel(level(s)) && (∀ x : V, op_lt_colon(x, t) == (∃ u : V, op_lt_colon(x, u) && op_lt_colon(u, s)))"), t352))
}

///|
/// SETUNION
fn step_78() -> Unit raise {
  let t353 = @simp.rewrite_rule(@list.List([@class.thm("SKOLEM_THM")]))(thm_store.get("UNION_EXISTS"))
  thm_store.set("SETUNION", @nums.new_specification(@list.List(["setunion"]))(t353))
}

///|
/// true_def
fn step_79() -> Unit raise {
  thm_store.set("true_def", @pair.new_definition(@term_syntax.parse_term("(True : V) == mk_V((Ur_bool, I_BOOL(true)))")))
}

///|
/// false_def
fn step_80() -> Unit raise {
  thm_store.set("false_def", @pair.new_definition(@term_syntax.parse_term("(False : V) == mk_V((Ur_bool, I_BOOL(false)))")))
}

///|
/// boolset
fn step_81() -> Unit raise {
  thm_store.set("boolset", @pair.new_definition(@term_syntax.parse_term("(boolset : V) == mk_V((Powerset(Ur_bool), I_SET(setlevel(Ur_bool), setlevel(Ur_bool))))")))
}

///|
/// IN_BOOL
fn step_82() -> Unit raise {
  let t380 = @meson.asm_meson_tac(@list.List([thm_store.get("V_TYBIJ"), thm_store.get("ELEMENT_IN_LEVEL"), @pair.thm("PAIR_EQ")]))
  let t379 = @meson.meson_tac(@list.List([]))
  let t381 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("setlevel"), @sets.thm("IN_IMAGE"), @sets.thm("IN_UNIV")])), t379), t380])
  let t378 = @tactics.subgoal_then(@term_syntax.parse_term("∀ b : Bool, IN(I_BOOL(b), setlevel(Ur_bool))"), fn(x375 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s376 = @tactics.assume_tac(x375)
    fn(x377 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s376(x377)
    }
  })
  let t374 = @simp.rewrite_tac(@list.List([@sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY")]))
  let t373 = @simp.gen_rewrite_tac(fn(x372 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x368 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x362 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s363 = @equal.rand_conv(x362)
        fn(x364 : @kernel.Term) -> @kernel.Thm raise {
          s363(x364)
        }
      })((fn(x365 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s366 = @equal.binop_conv(x365)
        fn(x367 : @kernel.Term) -> @kernel.Thm raise {
          s366(x367)
        }
      })(x368))
    })((fn(x369 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s370 = @equal.land_conv(x369)
      fn(x371 : @kernel.Term) -> @kernel.Thm raise {
        s370(x371)
      }
    })(x372))
  }, @list.List([@equal.gsym(thm_store.get("SET"))]))
  let t360 = @meson.meson_tac(@list.List([thm_store.get("I_BOOL")]))
  let t361 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_IMAGE"), @sets.thm("IN_UNIV"), @sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY")])), t360), @tactics.all_tac])
  let t359 = @tactics.subgoal_then(@term_syntax.parse_term("IMAGE(I_BOOL, UNIV) == {I_BOOL(false), I_BOOL(true)}"), fn(x356 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s357 = @tactics.subst1_tac(x356)
    fn(x358 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s357(x358)
    }
  })
  let t355 = @simp.rewrite_tac(@list.List([thm_store.get("setlevel_INJ"), thm_store.get("setlevel")]))
  let t354 = @simp.simp_tac(@list.List([thm_store.get("MK_V_SET"), @sets.thm("SUBSET_REFL")]))
  let t382 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("inset"), thm_store.get("boolset"), thm_store.get("true_def"), thm_store.get("false_def")])), t354), t355), t359), t361), @tactics.gen_tac), t373), t374), t378), t381)
  thm_store.set("IN_BOOL", @tactics.prove(@term_syntax.parse_term("∀ x : V, op_lt_colon(x, boolset) == (x == True || x == False)"), t382))
}

///|
/// TRUE_NE_FALSE
fn step_83() -> Unit raise {
  let t395 = @meson.asm_meson_tac(@list.List([thm_store.get("V_TYBIJ"), thm_store.get("I_BOOL"), @pair.thm("PAIR_EQ")]))
  let t394 = @meson.meson_tac(@list.List([]))
  let t396 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("setlevel"), @sets.thm("IN_IMAGE"), @sets.thm("IN_UNIV")])), t394), t395])
  let t393 = @tactics.subgoal_then(@term_syntax.parse_term("∀ b : Bool, IN(I_BOOL(b), setlevel(Ur_bool))"), fn(x390 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s391 = @tactics.assume_tac(x390)
    fn(x392 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s391(x392)
    }
  })
  let t386 = @term_syntax.parse_term("dest_V")
  let t389 = @tactics.disch_then(fn(x388 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x383 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s384 = @tactics.mp_tac(x383)
      fn(x385 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s384(x385)
      }
    })(((x387 : @kernel.Thm) => @equal.ap_term(t386, x387))(x388))
  })
  let t397 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("true_def"), thm_store.get("false_def")])), t389), t393), t396)
  thm_store.set("TRUE_NE_FALSE", @tactics.prove(@term_syntax.parse_term("!(True == False)"), t397))
}

///|
/// BOOLEAN_EQ
fn step_84() -> Unit raise {
  let t398 = @meson.meson_tac(@list.List([thm_store.get("TRUE_NE_FALSE"), thm_store.get("IN_BOOL")]))
  thm_store.set("BOOLEAN_EQ", @tactics.prove(@term_syntax.parse_term("∀ x : V, ∀ y : V, op_lt_colon(x, boolset) && op_lt_colon(y, boolset) && (x == True) == (y == True) → x == y"), t398))
}

///|
/// indset
fn step_85() -> Unit raise {
  thm_store.set("indset", @pair.new_definition(@term_syntax.parse_term("(indset : V) == mk_V((Powerset(Ur_ind), I_SET(setlevel(Ur_ind), setlevel(Ur_ind))))")))
}

///|
/// INDSET_IND_MODEL
fn step_86() -> Unit raise {
  let t407 = @meson.asm_meson_tac(@list.List([thm_store.get("V_TYBIJ"), thm_store.get("I_IND"), thm_store.get("ELEMENT_IN_LEVEL"), @pair.thm("PAIR_EQ")]))
  let t406 = @simp.asm_simp_tac(@list.List([thm_store.get("MK_V_SET"), @sets.thm("SUBSET_REFL"), thm_store.get("inset"), thm_store.get("indset"), thm_store.get("MK_V_CLAUSES")]))
  let t404 = @meson.meson_tac(@list.List([]))
  let t405 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("setlevel"), @sets.thm("IN_IMAGE"), @sets.thm("IN_UNIV")])), t404), @tactics.all_tac])
  let t403 = @tactics.subgoal_then(@term_syntax.parse_term("∀ i : Ind_model, IN(I_IND(i), setlevel(Ur_ind))"), fn(x400 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s401 = @tactics.assume_tac(x400)
    fn(x402 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s401(x402)
    }
  })
  let t399 = @simp.rewrite_tac(@list.List([]))
  let t408 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(i : Ind_model) => mk_V((Ur_ind, I_IND(i)))")), t399), t403), t405), t406), t407)
  thm_store.set("INDSET_IND_MODEL", @tactics.prove(@term_syntax.parse_term("∃ f : (Ind_model) -> V, (∀ i : Ind_model, op_lt_colon(f(i), indset)) && (∀ i : Ind_model, ∀ j : Ind_model, f(i) == f(j) → i == j)"), t408))
}

///|
/// INDSET_INHABITED
fn step_87() -> Unit raise {
  let t409 = @meson.meson_tac(@list.List([thm_store.get("INDSET_IND_MODEL")]))
  thm_store.set("INDSET_INHABITED", @tactics.prove(@term_syntax.parse_term("∃ x : V, op_lt_colon(x, indset)"), t409))
}

///|
/// ch
fn step_88() -> Unit raise {
  let t410 = @meson.meson_tac(@list.List([]))
  let t411 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@class.thm("SKOLEM_THM"))])), t410)
  let th = @tactics.prove(@term_syntax.parse_term("∃ ch : (V) -> V, ∀ s : V, (∃ x : V, op_lt_colon(x, s)) → op_lt_colon(ch(s), s)"), t411)
  thm_store.set("ch", @nums.new_specification(@list.List(["ch"]))(th))
}

///|
/// IN_POWERSET
fn step_89() -> Unit raise {
  let t412 = @meson.meson_tac(@list.List([thm_store.get("POWERSET")]))
  thm_store.set("IN_POWERSET", @tactics.prove(@term_syntax.parse_term("∀ x : V, ∀ s : V, op_lt_colon(x, powerset(s)) == op_lt_eq_colon(x, s)"), t412))
}

///|
/// IN_CARTPRODUCT
fn step_90() -> Unit raise {
  let t413 = @meson.meson_tac(@list.List([thm_store.get("CARTPRODUCT")]))
  thm_store.set("IN_CARTPRODUCT", @tactics.prove(@term_syntax.parse_term("∀ z : V, ∀ s : V, ∀ t : V, op_lt_colon(z, cartproduct(s, t)) == (∃ x : V, ∃ y : V, z == pair(x, y) && op_lt_colon(x, s) && op_lt_colon(y, t))"), t413))
}

///|
/// IN_COMPREHENSION
fn step_91() -> Unit raise {
  let t414 = @meson.meson_tac(@list.List([thm_store.get("SUCHTHAT")]))
  thm_store.set("IN_COMPREHENSION", @tactics.prove(@term_syntax.parse_term("∀ p : (V) -> Bool, ∀ s : V, ∀ x : V, op_lt_colon(x, suchthat(s, p)) == (op_lt_colon(x, s) && p(x))"), t414))
}

///|
/// CARTPRODUCT_INHABITED
fn step_92() -> Unit raise {
  let t415 = @meson.meson_tac(@list.List([thm_store.get("IN_CARTPRODUCT")]))
  thm_store.set("CARTPRODUCT_INHABITED", @tactics.prove(@term_syntax.parse_term("(∃ x : V, op_lt_colon(x, (s : V))) && (∃ y : V, op_lt_colon(y, (t : V))) → (∃ z : V, op_lt_colon(z, cartproduct(s, t)))"), t415))
}

///|
/// funspace
fn step_93() -> Unit raise {
  thm_store.set("funspace", @pair.new_definition(@term_syntax.parse_term("(funspace : (V, V) -> V)((s : V), (t : V)) == suchthat(powerset(cartproduct(s, t)), (u : V) => ∀ x : V, op_lt_colon(x, s) → existsunique((y : V) => op_lt_colon(pair(x, y), u)))")))
}

///|
/// apply_def
fn step_94() -> Unit raise {
  thm_store.set("apply_def", @pair.new_definition(@term_syntax.parse_term("(apply : (V, V) -> V)((f : V), (x : V)) == select((y : V) => op_lt_colon(pair(x, y), f))")))
}

///|
/// abstract
fn step_95() -> Unit raise {
  thm_store.set("abstract", @pair.new_definition(@term_syntax.parse_term("(abstract_ : (V, V, (V) -> V) -> V)((s : V), (t : V), (f : (V) -> V)) == suchthat(cartproduct(s, t), (z : V) => ∀ x : V, ∀ y : V, pair(x, y) == z → y == f(x))")))
}

///|
/// APPLY_ABSTRACT
fn step_96() -> Unit raise {
  let t419 = @meson.asm_meson_tac(@list.List([]))
  let t418 = @simp.rewrite_tac(@list.List([thm_store.get("PAIR_INJ")]))
  let t417 = @tactics.match_mp_tac(@class.thm("SELECT_UNIQUE"))
  let t416 = @simp.rewrite_tac(@list.List([thm_store.get("apply_def"), thm_store.get("abstract"), thm_store.get("IN_CARTPRODUCT"), thm_store.get("SUCHTHAT")]))
  let t420 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t416), t417), t418), t419)
  thm_store.set("APPLY_ABSTRACT", @tactics.prove(@term_syntax.parse_term("∀ x : V, ∀ s : V, ∀ t : V, op_lt_colon(x, s) && op_lt_colon((f : (V) -> V)(x), t) → apply(abstract_(s, t, f), x) == f(x)"), t420))
}

///|
/// APPLY_IN_RANSPACE
fn step_97() -> Unit raise {
  let t422 = @meson.meson_tac(@list.List([thm_store.get("PAIR_INJ")]))
  let t421 = @simp.rewrite_tac(@list.List([thm_store.get("apply_def")]))
  let t423 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("funspace"), thm_store.get("SUCHTHAT"), thm_store.get("IN_POWERSET"), thm_store.get("IN_CARTPRODUCT"), thm_store.get("subset_def")])), t421), t422)
  thm_store.set("APPLY_IN_RANSPACE", @tactics.prove(@term_syntax.parse_term("∀ f : V, ∀ x : V, ∀ s : V, ∀ t : V, op_lt_colon(x, s) && op_lt_colon(f, funspace(s, t)) → op_lt_colon(apply(f, x), t)"), t423))
}

///|
/// ABSTRACT_IN_FUNSPACE
fn step_98() -> Unit raise {
  let t426 = @meson.meson_tac(@list.List([]))
  let t425 = @simp.rewrite_tac(@list.List([@theorems.thm("UNWIND_THM1"), @theorems.thm("EXISTS_REFL")]))
  let t424 = @simp.simp_tac(@list.List([@theorems.thm("LEFT_FORALL_IMP_THM"), @equal.gsym(@theorems.thm("CONJ_ASSOC")), @theorems.thm("RIGHT_EXISTS_AND_THM")]))
  let t427 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("funspace"), thm_store.get("abstract"), thm_store.get("SUCHTHAT"), thm_store.get("IN_POWERSET"), thm_store.get("IN_CARTPRODUCT"), thm_store.get("subset_def"), thm_store.get("PAIR_INJ")])), t424), t425), t426)
  thm_store.set("ABSTRACT_IN_FUNSPACE", @tactics.prove(@term_syntax.parse_term("∀ f : (V) -> V, ∀ x : _, ∀ s : V, ∀ t : V, (∀ x : V, op_lt_colon(x, s) → op_lt_colon(f(x), t)) → op_lt_colon(abstract_(s, t, f), funspace(s, t))"), t427))
}

///|
/// FUNSPACE_INHABITED
fn step_99() -> Unit raise {
  let t430 = @meson.asm_meson_tac(@list.List([]))
  let t429 = @tactics.match_mp_tac(thm_store.get("ABSTRACT_IN_FUNSPACE"))
  let t428 = @tactics.exists_tac(@term_syntax.parse_term("abstract_((s : V), (t : V), (x : V) => select((y : V) => op_lt_colon(y, t)))"))
  let t431 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t428), t429), t430)
  thm_store.set("FUNSPACE_INHABITED", @tactics.prove(@term_syntax.parse_term("∀ s : V, ∀ t : V, ((∃ x : V, op_lt_colon(x, s)) → (∃ y : V, op_lt_colon(y, t))) → (∃ f : V, op_lt_colon(f, funspace(s, t)))"), t431))
}

///|
/// ABSTRACT_EQ
fn step_100() -> Unit raise {
  let t446 = @meson.asm_meson_tac(@list.List([]))
  let t445 = @simp.asm_rewrite_tac(@list.List([thm_store.get("PAIR_INJ")]))
  let t444 = @simp.rewrite_tac(@list.List([@class.thm("NOT_IMP")]))
  let t443 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_EXISTS_AND_THM"), @theorems.thm("EXISTS_REFL")]))
  let t442 = @simp.asm_rewrite_tac(@list.List([thm_store.get("PAIR_INJ")]))
  let t440 = @meson.asm_meson_tac(@list.List([]))
  let t441 = @list.List([@meson.asm_meson_tac(@list.List([])), t440, @tactics.all_tac])
  let t439 = @simp.simp_tac(@list.List([@theorems.thm("LEFT_FORALL_IMP_THM")]))
  let t438 = @simp.rewrite_tac(@list.List([thm_store.get("PAIR_INJ")]))
  let t437 = @simp.simp_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) && (b : Bool) && (c : Bool)) && (d : Bool)) == !(a → b && c → !d)"))]))
  let t436 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_AND_EXISTS_THM")]))
  let t435 = @tactics.repeat_tac(@tactics.conj_tac)
  let t434 = @simp.rewrite_tac(@list.List([thm_store.get("SUCHTHAT"), thm_store.get("IN_CARTPRODUCT")]))
  let t433 = @tactics.match_mp_tac(thm_store.get("EXTENSIONALITY_NONEMPTY"))
  let t432 = @tactics.repeat_tac(@tactics.strip_tac)
  let t447 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("abstract")])), t432), t433), t434), t435), t436), t437), t438), t439), t441), t442), t443), t444), @tactics.gen_tac), @tactics.eq_tac), @tactics.strip_tac), t445), t446)
  thm_store.set("ABSTRACT_EQ", @tactics.prove(@term_syntax.parse_term("∀ s : V, ∀ t1 : V, ∀ t2 : V, ∀ f : (V) -> V, ∀ g : (V) -> V, (∃ x : V, op_lt_colon(x, s)) && (∀ x : V, op_lt_colon(x, s) → op_lt_colon(f(x), t1) && op_lt_colon(g(x), t2) && f(x) == g(x)) → abstract_(s, t1, f) == abstract_(s, t2, g)"), t447))
}

///|
/// boolean
fn step_101() -> Unit raise {
  thm_store.set("boolean", @pair.new_definition(@term_syntax.parse_term("(boolean : (Bool) -> V)((b : Bool)) == (if b { True } else { False })")))
}

///|
/// holds
fn step_102() -> Unit raise {
  thm_store.set("holds", @pair.new_definition(@term_syntax.parse_term("(holds : (V, V) -> Bool)((s : V), (x : V)) == (apply(s, x) == True)")))
}

///|
/// BOOLEAN_IN_BOOLSET
fn step_103() -> Unit raise {
  let t448 = @meson.meson_tac(@list.List([thm_store.get("IN_BOOL")]))
  let t449 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("boolean")])), t448)
  thm_store.set("BOOLEAN_IN_BOOLSET", @tactics.prove(@term_syntax.parse_term("∀ b : Bool, op_lt_colon(boolean(b), boolset)"), t449))
}

///|
/// BOOLEAN_EQ_TRUE
fn step_104() -> Unit raise {
  let t450 = @meson.meson_tac(@list.List([thm_store.get("TRUE_NE_FALSE")]))
  let t451 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("boolean")])), t450)
  thm_store.set("BOOLEAN_EQ_TRUE", @tactics.prove(@term_syntax.parse_term("∀ b : Bool, (boolean(b) == True) == b"), t451))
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
