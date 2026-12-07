// Translated from upstream Logic/birkhoff.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Logic/birkhoff")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// ALL2_SYM
fn step_1() -> Unit raise {
  let t1 = @simp.asm_rewrite_tac(@list.List([@lists.thm("ALL2")]))
  let t2 = @tactics.then_tac(@tactics.then_tac(@lists.list_induct_tac, @lists.list_induct_tac), t1)
  thm_store.set("ALL2_SYM", @tactics.prove(@term_syntax.parse_term("∀ l1 : List[_], ∀ l2 : List[_], ALL2((P : (_, _) -> Bool), l1, l2) == ALL2((x : _) => (y : _) => P(y, x), l2, l1)"), t2))
}

///|
/// MAP_EQ_ALL2
fn step_2() -> Unit raise {
  let t5 = @simp.asm_rewrite_tac(@list.List([]))
  let t4 = @tactics.first_assum(@tactics.match_mp_tac)
  let t3 = @simp.asm_simp_tac(@list.List([@lists.thm("ALL2"), @lists.thm("MAP"), @lists.thm("CONS_11")]))
  let t6 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @lists.list_induct_tac), @lists.list_induct_tac), t3), @tactics.strip_tac), t4), t5)
  thm_store.set("MAP_EQ_ALL2", @tactics.prove(@term_syntax.parse_term("∀ f : (_) -> _, ∀ l1 : List[_], ∀ l2 : List[_], ALL2((x : _) => (y : _) => f(x) == f(y), l1, l2) → MAP(f, l1) == MAP(f, l2)"), t6))
}

///|
/// FORMSUBST_EQ
fn step_3() -> Unit raise {
  let t7 = @simp.rewrite_tac(@list.List([@fole.thm("Equal_DEF"), @fol.thm("formsubst"), @lists.thm("MAP")]))
  thm_store.set("FORMSUBST_EQ", @tactics.prove(@term_syntax.parse_term("∀ i : (Num) -> Term, ∀ s : Term, ∀ t : Term, formsubst(i, op_eq_eq_eq(s, t)) == op_eq_eq_eq(termsubst(i, s), termsubst(i, t))"), t7))
}

///|
/// TERMS_UNIV
fn step_4() -> Unit raise {
  let t14 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_UNIV")]))
  let t13 = @tactics.match_mp_tac(@bool.conjunct2(@bool.spec_all(@logic_canon.thm("terms_RULES"))))
  let t12 = @tactics.repeat_tac(@tactics.strip_tac)
  let t11 = @tactics.conv_tac(@equal.once_depth_conv(@class.eta_conv))
  let t10 = @simp.rewrite_tac(@list.List([@logic_canon.thm("terms_RULES")]))
  let t9 = @tactics.match_mp_tac(@fol.thm("term_INDUCT"))
  let t8 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t15 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN_UNIV"), @sets.thm("EXTENSION")])), t8), t9), t10), t11), t12), t13), t14)
  thm_store.set("TERMS_UNIV", @tactics.prove(@term_syntax.parse_term("terms(UNIV) == UNIV"), t15))
}

///|
/// FUNCTIONS_UNIV
fn step_5() -> Unit raise {
  let t25 = @simp.rewrite_tac(@list.List([@fol.thm("functions_term"), @sets.thm("IN_INSERT"), @lists.thm("LENGTH_REPLICATE")]))
  let t24 = @simp.rewrite_tac(@list.List([@fol.thm("functions_form"), @lists.thm("MAP"), @fol.thm("LIST_UNION"), @sets.thm("UNION_EMPTY")]))
  let t23 = @tactics.exists_tac(@term_syntax.parse_term("Atom((p : Num), [Fn((f : Num), REPLICATE((n : Num), V((x : Num))))])"))
  let t22 = @simp.rewrite_tac(@list.List([@fol.thm("functions_term"), @sets.thm("IN_INSERT"), @lists.thm("LENGTH_REPLICATE")]))
  let t21 = @simp.rewrite_tac(@list.List([@fol.thm("functions_form"), @lists.thm("MAP"), @fol.thm("LIST_UNION"), @sets.thm("UNION_EMPTY")]))
  let t20 = @tactics.exists_tac(@term_syntax.parse_term("functions_form(Atom((p : Num), [Fn((f : Num), REPLICATE((n : Num), V((x : Num))))]))"))
  let t18 = @term_syntax.parse_term("(n : Num)")
  let t19 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(f : Num)"), t18]))
  let t17 = @simp.once_rewrite_tac(@list.List([@pair.thm("FORALL_PAIR_THM")]))
  let t16 = @simp.rewrite_tac(@list.List([@fol.thm("functions"), @sets.thm("IN_UNIONS"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_UNIV")]))
  let t26 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN_UNIV"), @sets.thm("EXTENSION")])), t16), t17), t19), t20), t21), t22), t23), t24), t25)
  thm_store.set("FUNCTIONS_UNIV", @tactics.prove(@term_syntax.parse_term("functions(UNIV) == UNIV"), t26))
}

///|
/// PREDICATES_UNIV
fn step_6() -> Unit raise {
  let t34 = @simp.rewrite_tac(@list.List([@fol.thm("predicates_form"), @lists.thm("LENGTH_REPLICATE"), @sets.thm("IN_INSERT")]))
  let t33 = @tactics.exists_tac(@term_syntax.parse_term("Atom((p : Num), REPLICATE((n : Num), V((x : Num))))"))
  let t32 = @simp.rewrite_tac(@list.List([@fol.thm("predicates_form"), @lists.thm("LENGTH_REPLICATE"), @sets.thm("IN_INSERT")]))
  let t31 = @tactics.exists_tac(@term_syntax.parse_term("predicates_form(Atom((p : Num), REPLICATE((n : Num), V((x : Num)))))"))
  let t29 = @term_syntax.parse_term("(n : Num)")
  let t30 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(p : Num)"), t29]))
  let t28 = @simp.once_rewrite_tac(@list.List([@pair.thm("FORALL_PAIR_THM")]))
  let t27 = @simp.rewrite_tac(@list.List([@fol.thm("predicates"), @sets.thm("IN_UNIONS"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_UNIV")]))
  let t35 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN_UNIV"), @sets.thm("EXTENSION")])), t27), t28), t30), t31), t32), t33), t34)
  thm_store.set("PREDICATES_UNIV", @tactics.prove(@term_syntax.parse_term("predicates(UNIV) == UNIV"), t35))
}

///|
/// LANGUAGE_UNIV
fn step_7() -> Unit raise {
  let t36 = @simp.rewrite_tac(@list.List([@fol.thm("language"), thm_store.get("FUNCTIONS_UNIV"), thm_store.get("PREDICATES_UNIV")]))
  thm_store.set("LANGUAGE_UNIV", @tactics.prove(@term_syntax.parse_term("language(UNIV) == (UNIV, UNIV)"), t36))
}

///|
/// EQUAL_INJ
fn step_8() -> Unit raise {
  let t37 = @simp.rewrite_tac(@list.List([@fole.thm("Equal_DEF"), @fol.thm("form_INJ"), @lists.thm("CONS_11")]))
  thm_store.set("EQUAL_INJ", @tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, ∀ u : Term, ∀ v : Term, (op_eq_eq_eq(s, t) == op_eq_eq_eq(u, v)) == (s == u && t == v)"), t37))
}

///|
/// EQUAL_INJ_ALT
fn step_9() -> Unit raise {
  let t38 = @simp.rewrite_tac(@list.List([thm_store.get("EQUAL_INJ"), @theorems.thm("EQ_SYM_EQ")]))
  thm_store.set("EQUAL_INJ_ALT", @tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, ∀ u : Term, ∀ v : Term, (op_eq_eq_eq(s, t) == op_eq_eq_eq(u, v)) == (u == s && v == t)"), t38))
}

///|
/// Logic/birkhoff.ml:75
fn step_10() -> Unit {
  @printer.parse_as_infix("|-", (11L, "right"))
}

///|
/// provable_RULES, provable_INDUCT, provable_CASES
fn step_11() -> Unit raise {
  let (provable_rules, provable_induct, provable_cases) = @ind_defs.new_inductive_definition(@term_syntax.parse_term("(∀ s : Term, ∀ t : Term, IN(op_eq_eq_eq(s, t), (E : (Form) -> Bool)) → (op_bar_minus : ((Form) -> Bool, Form) -> Bool)(E, op_eq_eq_eq(s, t))) && (∀ t : Term, op_bar_minus(E, op_eq_eq_eq(t, t))) && (∀ s : Term, ∀ t : Term, op_bar_minus(E, op_eq_eq_eq(s, t)) → op_bar_minus(E, op_eq_eq_eq(t, s))) && (∀ s : Term, ∀ t : Term, ∀ u : Term, op_bar_minus(E, op_eq_eq_eq(s, t)) && op_bar_minus(E, op_eq_eq_eq(t, u)) → op_bar_minus(E, op_eq_eq_eq(s, u))) && (∀ f : Num, ∀ a : List[Term], ∀ b : List[Term], ALL2((l : Term) => (r : Term) => op_bar_minus(E, op_eq_eq_eq(l, r)), a, b) → op_bar_minus(E, op_eq_eq_eq(Fn(f, a), Fn(f, b)))) && (∀ s : Term, ∀ t : Term, ∀ i : (Num) -> Term, op_bar_minus(E, op_eq_eq_eq(s, t)) → op_bar_minus(E, formsubst(i, op_eq_eq_eq(s, t))))"))
  thm_store.set("provable_RULES", provable_rules)
  thm_store.set("provable_INDUCT", provable_induct)
  thm_store.set("provable_CASES", provable_cases)
}

///|
/// Logic/birkhoff.ml:89
fn step_12() -> Unit {
  @printer.parse_as_infix("|--", (11L, "right"))
}

///|
/// wcprovable_RULES, wcprovable_INDUCT, wcprovable_CASES
fn step_13() -> Unit raise {
  let (wcprovable_rules, wcprovable_induct, wcprovable_cases) = @ind_defs.new_inductive_definition(@term_syntax.parse_term("(∀ s : Term, ∀ t : Term, ∀ i : (Num) -> Term, IN(op_eq_eq_eq(s, t), (E : (Form) -> Bool)) → (op_bar_minus_minus : ((Form) -> Bool, Form) -> Bool)(E, formsubst(i, op_eq_eq_eq(s, t)))) && (∀ s : Term, ∀ t : Term, ∀ i : (Num) -> Term, IN(op_eq_eq_eq(s, t), E) → op_bar_minus_minus(E, formsubst(i, op_eq_eq_eq(t, s)))) && (∀ t : Term, op_bar_minus_minus(E, op_eq_eq_eq(t, t))) && (∀ s : Term, ∀ t : Term, ∀ u : Term, op_bar_minus_minus(E, op_eq_eq_eq(s, t)) && op_bar_minus_minus(E, op_eq_eq_eq(t, u)) → op_bar_minus_minus(E, op_eq_eq_eq(s, u))) && (∀ f : Num, ∀ a : List[Term], ∀ b : List[Term], ALL2((l : Term) => (r : Term) => op_bar_minus_minus(E, op_eq_eq_eq(l, r)), a, b) → op_bar_minus_minus(E, op_eq_eq_eq(Fn(f, a), Fn(f, b))))"))
  thm_store.set("wcprovable_RULES", wcprovable_rules)
  thm_store.set("wcprovable_INDUCT", wcprovable_induct)
  thm_store.set("wcprovable_CASES", wcprovable_cases)
}

///|
/// WCPROVABLE_SYM
fn step_14() -> Unit raise {
  let t48 = @simp.rewrite_tac(@list.List([thm_store.get("wcprovable_RULES")]))
  let t47 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("FORMSUBST_EQ"))]))
  let t46 = @simp.simp_tac(@list.List([thm_store.get("EQUAL_INJ_ALT"), @theorems.thm("LEFT_FORALL_IMP_THM"), @theorems.thm("RIGHT_EXISTS_AND_THM"), @theorems.thm("LEFT_EXISTS_AND_THM"), @theorems.thm("EXISTS_REFL")]))
  let t45 = @simp.rewrite_tac(@list.List([thm_store.get("FORMSUBST_EQ")]))
  let t42 = @simp.rewrite_tac(@list.List([thm_store.get("wcprovable_RULES")]))
  let t43 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(thm_store.get("ALL2_SYM"))])), t42)
  let t44 = @list.List([@tactics.all_tac, @tactics.all_tac, @meson.meson_tac(@list.List([thm_store.get("wcprovable_RULES")])), t43])
  let t41 = @tactics.repeat_tac(@tactics.conj_tac)
  let t40 = @simp.rewrite_tac(@list.List([thm_store.get("wcprovable_RULES")]))
  let t39 = @simp.simp_tac(@list.List([thm_store.get("EQUAL_INJ_ALT"), @theorems.thm("LEFT_FORALL_IMP_THM"), @theorems.thm("RIGHT_EXISTS_AND_THM"), @theorems.thm("LEFT_EXISTS_AND_THM"), @theorems.thm("EXISTS_REFL")]))
  let t49 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(thm_store.get("wcprovable_INDUCT"))), t39), t40), t41), t44), t45), t46), t47), t48)
  thm_store.set("WCPROVABLE_SYM", @tactics.prove(@term_syntax.parse_term("∀ E : (Form) -> Bool, ∀ a : Form, op_bar_minus_minus(E, a) → (∀ s : Term, ∀ t : Term, a == op_eq_eq_eq(s, t) → op_bar_minus_minus(E, op_eq_eq_eq(t, s)))"), t49))
}

///|
/// WCPROVABLE_INST
fn step_15() -> Unit raise {
  let t66 = @simp.simp_tac(@list.List([]))
  let t65 = @tactics.match_mp_tac(@lists.thm("MONO_ALL2"))
  let t64 = @tactics.pop_assum(fn(x61 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s62 = @tactics.mp_tac(x61)
    fn(x63 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s62(x63)
    }
  })
  let t60 = @simp.rewrite_tac(@list.List([@lists.thm("ALL2_MAP2")]))
  let t59 = @tactics.match_mp_tac(@lib.last(@bool.conjuncts_rule(@bool.spec_all(thm_store.get("wcprovable_RULES")))))
  let t58 = @simp.rewrite_tac(@list.List([@fol.thm("termsubst")]))
  let t57 = @tactics.repeat_tac(@tactics.strip_tac)
  let t53 = @meson.meson_tac(@list.List([thm_store.get("wcprovable_RULES")]))
  let t54 = @simp.rewrite_tac(@list.List([thm_store.get("wcprovable_RULES")]))
  let t55 = @simp.simp_tac(@list.List([@equal.gsym(thm_store.get("FORMSUBST_EQ")), thm_store.get("wcprovable_RULES")]))
  let t56 = @list.List([@simp.simp_tac(@list.List([@equal.gsym(thm_store.get("FORMSUBST_EQ")), thm_store.get("wcprovable_RULES")])), t55, t54, t53, @tactics.all_tac])
  let t52 = @tactics.repeat_tac(@tactics.conj_tac)
  let t51 = @simp.rewrite_tac(@list.List([@fol.thm("TERMSUBST_TERMSUBST")]))
  let t50 = @simp.simp_tac(@list.List([thm_store.get("EQUAL_INJ_ALT"), @theorems.thm("LEFT_FORALL_IMP_THM"), thm_store.get("FORMSUBST_EQ"), @theorems.thm("RIGHT_EXISTS_AND_THM"), @theorems.thm("LEFT_EXISTS_AND_THM"), @theorems.thm("EXISTS_REFL")]))
  let t67 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(thm_store.get("wcprovable_INDUCT"))), t50), t51), t52), t56), t57), t58), t59), t60), t64), t65), t66)
  thm_store.set("WCPROVABLE_INST", @tactics.prove(@term_syntax.parse_term("∀ E : (Form) -> Bool, ∀ a : Form, op_bar_minus_minus(E, a) → (∀ i : (Num) -> Term, ∀ s : Term, ∀ t : Term, a == op_eq_eq_eq(s, t) → op_bar_minus_minus(E, formsubst(i, op_eq_eq_eq(s, t))))"), t67))
}

///|
/// WCPROVABLE_PROVABLE
fn step_16() -> Unit raise {
  let t74 = @meson.meson_tac(@list.List([@fol.thm("FORMSUBST_TRIV"), thm_store.get("provable_RULES"), @fole.thm("Equal_DEF")]))
  let t75 = @list.List([@meson.meson_tac(@list.List([@fol.thm("FORMSUBST_TRIV"), thm_store.get("wcprovable_RULES"), @fole.thm("Equal_DEF"), thm_store.get("WCPROVABLE_SYM"), thm_store.get("WCPROVABLE_INST")])), t74])
  let t73 = @simp.rewrite_tac(@list.List([thm_store.get("provable_RULES"), thm_store.get("wcprovable_RULES")]))
  let t72 = @simp.simp_tac(@list.List([thm_store.get("EQUAL_INJ_ALT"), @theorems.thm("LEFT_FORALL_IMP_THM"), @theorems.thm("RIGHT_EXISTS_AND_THM"), @theorems.thm("LEFT_EXISTS_AND_THM"), @theorems.thm("EXISTS_REFL")]))
  let t70 = @tactics.match_mp_tac(thm_store.get("wcprovable_INDUCT"))
  let t71 = @list.List([@tactics.match_mp_tac(thm_store.get("provable_INDUCT")), t70])
  let t76 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.subgoal_then(@term_syntax.parse_term("(∀ a : Form, op_bar_minus((E : (Form) -> Bool), a) → (∀ s : Term, ∀ t : Term, a == op_eq_eq_eq(s, t) → op_bar_minus_minus(E, op_eq_eq_eq(s, t)))) && (∀ a : Form, op_bar_minus_minus(E, a) → (∀ s : Term, ∀ t : Term, a == op_eq_eq_eq(s, t) → op_bar_minus(E, op_eq_eq_eq(s, t))))"), fn(x68 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x68
    @meson.meson_tac(@list.List([th]))
  })), @tactics.conj_tac), t71), t72), t73), t75)
  thm_store.set("WCPROVABLE_PROVABLE", @tactics.prove(@term_syntax.parse_term("∀ E : (Form) -> Bool, ∀ s : Term, ∀ t : Term, op_bar_minus_minus(E, op_eq_eq_eq(s, t)) == op_bar_minus(E, op_eq_eq_eq(s, t))"), t76))
}

///|
/// Logic/birkhoff.ml:156
fn step_17() -> Unit {
  @printer.parse_as_infix("|---", (11L, "right"))
}

///|
/// Logic/birkhoff.ml:157
fn step_18() -> Unit {
  @printer.parse_as_infix("|--_axiom", (11L, "right"))
}

///|
/// Logic/birkhoff.ml:158
fn step_19() -> Unit {
  @printer.parse_as_infix("|--_cong", (11L, "right"))
}

///|
/// Logic/birkhoff.ml:159
fn step_20() -> Unit {
  @printer.parse_as_infix("|--_achain", (11L, "right"))
}

///|
/// Logic/birkhoff.ml:160
fn step_21() -> Unit {
  @printer.parse_as_infix("|--_cchain", (11L, "right"))
}

///|
/// aprovable_RULES, aprovable_INDUCT, aprovable_CASES
fn step_22() -> Unit raise {
  let (aprovable_rules, aprovable_induct, aprovable_cases) = @ind_defs.new_inductive_definition(@term_syntax.parse_term("(∀ s : Term, ∀ t : Term, ∀ i : (Num) -> Term, IN(op_eq_eq_eq(s, t), (E : (Form) -> Bool)) → (op_bar_minus_minus_us_axiom : ((Form) -> Bool, Form) -> Bool)(E, formsubst(i, op_eq_eq_eq(s, t)))) && (∀ s : Term, ∀ t : Term, ∀ i : (Num) -> Term, IN(op_eq_eq_eq(s, t), E) → op_bar_minus_minus_us_axiom(E, formsubst(i, op_eq_eq_eq(t, s))))"))
  thm_store.set("aprovable_RULES", aprovable_rules)
  thm_store.set("aprovable_INDUCT", aprovable_induct)
  thm_store.set("aprovable_CASES", aprovable_cases)
}

///|
/// cprovable_RULES, cprovable_INDUCT, cprovable_CASES
fn step_23() -> Unit raise {
  let (cprovable_rules, cprovable_induct, cprovable_cases) = @ind_defs.new_inductive_definition(@term_syntax.parse_term("(∀ s : Term, ∀ t : Term, op_bar_minus_minus_us_axiom((E : (Form) -> Bool), op_eq_eq_eq(s, t)) → (op_bar_minus_minus_us_achain : ((Form) -> Bool, Form) -> Bool)(E, op_eq_eq_eq(s, t))) && (∀ s : Term, ∀ t : Term, (op_bar_minus_minus_us_cong : ((Form) -> Bool, Form) -> Bool)(E, op_eq_eq_eq(s, t)) → (op_bar_minus_minus_us_cchain : ((Form) -> Bool, Form) -> Bool)(E, op_eq_eq_eq(s, t))) && (∀ s : Term, ∀ t : Term, ∀ u : Term, op_bar_minus_minus_us_axiom(E, op_eq_eq_eq(s, t)) && (op_bar_minus_minus_minus : ((Form) -> Bool, Form) -> Bool)(E, op_eq_eq_eq(t, u)) → op_bar_minus_minus_us_achain(E, op_eq_eq_eq(s, u))) && (∀ s : Term, ∀ t : Term, ∀ u : Term, op_bar_minus_minus_us_cong(E, op_eq_eq_eq(s, t)) && op_bar_minus_minus_us_achain(E, op_eq_eq_eq(t, u)) → op_bar_minus_minus_us_cchain(E, op_eq_eq_eq(s, u))) && (∀ f : Num, ∀ a : List[Term], ∀ b : List[Term], ALL2((l : Term) => (r : Term) => op_bar_minus_minus_minus(E, op_eq_eq_eq(l, r)), a, b) → op_bar_minus_minus_us_cong(E, op_eq_eq_eq(Fn(f, a), Fn(f, b)))) && (∀ s : Term, ∀ t : Term, s == t || op_bar_minus_minus_us_achain(E, op_eq_eq_eq(s, t)) || op_bar_minus_minus_us_cchain(E, op_eq_eq_eq(s, t)) → op_bar_minus_minus_minus(E, op_eq_eq_eq(s, t)))"))
  thm_store.set("cprovable_RULES", cprovable_rules)
  thm_store.set("cprovable_INDUCT", cprovable_induct)
  thm_store.set("cprovable_CASES", cprovable_cases)
}

///|
/// CPROVABLE_PROVABLE_LEMMA
fn step_24() -> Unit raise {
  let t221 = @tactics.first_assum(fn(x218 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x218
    let t220 = @simp.asm_rewrite_tac(@list.List([]))
    @tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@kernel.rand(@kernel.concl(th_1))), t220), @tactics.no_tac)
  })
  let t217 = @tactics.first_assum(@tactics.match_mp_tac)
  let t216 = @simp.asm_simp_tac(@list.List([]))
  let t215 = @tactics.repeat_tac(@tactics.strip_tac)
  let t214 = @simp.rewrite_tac(@list.List([@lists.thm("ALL2")]))
  let t211 = @term_syntax.parse_term("(a : List[Term])")
  let t212 = @term_syntax.parse_term("(b : List[Term])")
  let t213 = @tactics.map_every(fn(x209 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let t_1 = x209
    @tactics.spec_tac(t_1, t_1)
  }, @list.List([@term_syntax.parse_term("(c : List[Term])"), t212, t211]))
  let t208 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_IMP")]))
  let t206 = @term_syntax.parse_term("ALL2((l : Term) => (r : Term) => op_bar_minus_minus_minus((E : (Form) -> Bool), op_eq_eq_eq(l, r)), (b : List[Term]), (c : List[Term]))")
  let t207 = @tactics.map_every(fn(x203 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s204 = @tactics.undisch_tac(x203)
    fn(x205 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s204(x205)
    }
  }, @list.List([@term_syntax.parse_term("ALL2((l : Term) => (r : Term) => ∀ u : Term, op_bar_minus_minus_minus((E : (Form) -> Bool), op_eq_eq_eq(r, u)) → op_bar_minus_minus_minus(E, op_eq_eq_eq(l, u)), (a : List[Term]), (b : List[Term]))"), t206]))
  let t202 = @tactics.match_mp_tac(@lib.el(4, @bool.conjuncts_rule(@bool.spec_all(thm_store.get("cprovable_RULES")))))
  let t201 = @simp.asm_rewrite_tac(@list.List([]))
  let t200 = @tactics.exists_tac(@term_syntax.parse_term("Fn((f : Num), (c : List[Term]))"))
  let t199 = @tactics.match_mp_tac(@lib.el(3, @bool.conjuncts_rule(@bool.spec_all(thm_store.get("cprovable_RULES")))))
  let t198 = @tactics.match_mp_tac(@lib.el(5, @bool.conjuncts_rule(@bool.spec_all(thm_store.get("cprovable_RULES")))))
  let t197 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x193 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x190 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s191 = @tactics.subst_all_tac(x190)
      fn(x192 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s191(x192)
      }
    })(@equal.sym(x193))
  }, fn(x194 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s195 = @tactics.assume_tac(x194)
    fn(x196 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s195(x196)
    }
  }))
  let t189 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    @tactics.all_tac
  })
  let t187 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    @tactics.all_tac
  })
  let t185 = @simp.simp_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) && (c : Bool) → (d : Bool)) == (a → b → c → d)"))]))
  let t184 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.thm("CONJ_ASSOC"))]))
  let t183 = @tactics.x_gen_tac(@term_syntax.parse_term("(c : List[Term])"))
  let t182 = @simp.rewrite_tac(@list.List([thm_store.get("EQUAL_INJ_ALT"), @fol.thm("term_INJ"), @theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t181 = @simp.gen_rewrite_tac(fn(x178 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s179 = @equal.land_conv(x178)
    fn(x180 : @kernel.Term) -> @kernel.Thm raise {
      s179(x180)
    }
  }, @list.List([thm_store.get("cprovable_CASES")]))
  let t176 = @tactics.conjuncts_then2(fn(x170 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s171 = @tactics.mp_tac(x170)
    fn(x172 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s171(x172)
    }
  }, fn(x173 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s174 = @tactics.assume_tac(x173)
    fn(x175 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s174(x175)
    }
  })
  let t177 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(s : Term)"))(t176))
  let t168 = @tactics.first_assum(fn(x165 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x165
    let t167 = @simp.asm_rewrite_tac(@list.List([]))
    @tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@kernel.rand(@kernel.concl(th))), t167), @tactics.no_tac)
  })
  let t164 = @tactics.first_assum(@tactics.match_mp_tac)
  let t163 = @simp.asm_simp_tac(@list.List([]))
  let t162 = @tactics.repeat_tac(@tactics.strip_tac)
  let t161 = @simp.rewrite_tac(@list.List([@lists.thm("ALL2")]))
  let t158 = @term_syntax.parse_term("(a : List[Term])")
  let t159 = @term_syntax.parse_term("(b : List[Term])")
  let t160 = @tactics.map_every(fn(x156 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let t = x156
    @tactics.spec_tac(t, t)
  }, @list.List([@term_syntax.parse_term("(c : List[Term])"), t159, t158]))
  let t155 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_IMP")]))
  let t153 = @term_syntax.parse_term("ALL2((l : Term) => (r : Term) => op_bar_minus_minus_minus((E : (Form) -> Bool), op_eq_eq_eq(l, r)), (b : List[Term]), (c : List[Term]))")
  let t154 = @tactics.map_every(fn(x150 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s151 = @tactics.undisch_tac(x150)
    fn(x152 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s151(x152)
    }
  }, @list.List([@term_syntax.parse_term("ALL2((l : Term) => (r : Term) => ∀ u : Term, op_bar_minus_minus_minus((E : (Form) -> Bool), op_eq_eq_eq(r, u)) → op_bar_minus_minus_minus(E, op_eq_eq_eq(l, u)), (a : List[Term]), (b : List[Term]))"), t153]))
  let t149 = @tactics.match_mp_tac(@lib.el(4, @bool.conjuncts_rule(@bool.spec_all(thm_store.get("cprovable_RULES")))))
  let t148 = @tactics.match_mp_tac(@lib.el(1, @bool.conjuncts_rule(@bool.spec_all(thm_store.get("cprovable_RULES")))))
  let t147 = @tactics.match_mp_tac(@lib.el(5, @bool.conjuncts_rule(@bool.spec_all(thm_store.get("cprovable_RULES")))))
  let t146 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x142 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x139 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s140 = @tactics.subst1_tac(x139)
      fn(x141 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s140(x141)
      }
    })(@equal.sym(x142))
  }, fn(x143 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s144 = @tactics.assume_tac(x143)
    fn(x145 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s144(x145)
    }
  }))
  let t138 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    @tactics.all_tac
  })
  let t136 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    @tactics.all_tac
  })
  let t134 = @simp.simp_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) && (c : Bool) → (d : Bool)) == (a → b → c → d)"))]))
  let t133 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.thm("CONJ_ASSOC"))]))
  let t132 = @tactics.x_gen_tac(@term_syntax.parse_term("(c : List[Term])"))
  let t131 = @simp.rewrite_tac(@list.List([thm_store.get("EQUAL_INJ_ALT"), @fol.thm("term_INJ"), @theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t169 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x128 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s129 = @equal.land_conv(x128)
    fn(x130 : @kernel.Term) -> @kernel.Thm raise {
      s129(x130)
    }
  }, @list.List([thm_store.get("cprovable_CASES")])), t131), @tactics.gen_tac), @tactics.gen_tac), t132), t133), t134), t136), t138), t146), t147), @tactics.disj2_tac), @tactics.disj2_tac), t148), t149), t154), t155), t160), @lists.list_induct_tac), @lists.list_induct_tac), @lists.list_induct_tac), t161), t162), t163), t164), t168), @tactics.all_tac])
  let t127 = @tactics.disch_then(@tactics.disj_cases_then(fn(x124 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s125 = @tactics.mp_tac(x124)
    fn(x126 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s125(x126)
    }
  }))
  let t123 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_EXISTS_AND_THM"), @theorems.thm("RIGHT_EXISTS_AND_THM"), @theorems.thm("EXISTS_REFL")]))
  let t122 = @simp.rewrite_tac(@list.List([@class.thm("NOT_IMP"), @theorems.thm("LEFT_EXISTS_AND_THM")]))
  let t121 = @simp.simp_tac(@list.List([]))
  let t120 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool)) == !(a → !b)"))]))
  let t119 = @simp.rewrite_tac(@list.List([thm_store.get("EQUAL_INJ_ALT")]))
  let t116 = @simp.gen_rewrite_rule(fn(x115 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x115
  }, @list.List([thm_store.get("cprovable_CASES")]))
  let t118 = @tactics.first_x_assum(fn(x117 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x112 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s113 = @tactics.mp_tac(x112)
      fn(x114 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s113(x114)
      }
    })(t116(x117))
  })
  let t110 = @simp.asm_simp_tac(@list.List([thm_store.get("cprovable_RULES")]))
  let t109 = @tactics.exists_tac(@term_syntax.parse_term("Fn((f : Num), (b : List[Term]))"))
  let t108 = @tactics.match_mp_tac(@lib.el(3, @bool.conjuncts_rule(@bool.spec_all(thm_store.get("cprovable_RULES")))))
  let t111 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@lib.el(5, @bool.conjuncts_rule(@bool.spec_all(thm_store.get("cprovable_RULES"))))), @tactics.disj2_tac), @tactics.disj2_tac), t108), t109), t110), @tactics.all_tac])
  let t107 = @tactics.disch_then(@tactics.disj_cases_tac)
  let t105 = @simp.asm_rewrite_tac(@list.List([]))
  let t104 = @tactics.match_mp_tac(@lib.el(4, @bool.conjuncts_rule(@bool.spec_all(thm_store.get("cprovable_RULES")))))
  let t103 = @tactics.match_mp_tac(@lib.el(1, @bool.conjuncts_rule(@bool.spec_all(thm_store.get("cprovable_RULES")))))
  let t102 = @tactics.match_mp_tac(@lib.el(5, @bool.conjuncts_rule(@bool.spec_all(thm_store.get("cprovable_RULES")))))
  let t106 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x101 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x98 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s99 = @tactics.subst1_tac(x98)
      fn(x100 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s99(x100)
      }
    })(@equal.sym(x101))
  }), t102), @tactics.disj2_tac), @tactics.disj2_tac), t103), t104), t105), @tactics.all_tac])
  let t97 = @tactics.disch_then(@tactics.disj_cases_then(fn(x94 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s95 = @tactics.mp_tac(x94)
    fn(x96 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s95(x96)
    }
  }))
  let t93 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_EXISTS_AND_THM"), @theorems.thm("RIGHT_EXISTS_AND_THM"), @theorems.thm("EXISTS_REFL")]))
  let t92 = @simp.rewrite_tac(@list.List([@class.thm("NOT_IMP"), @theorems.thm("LEFT_EXISTS_AND_THM")]))
  let t91 = @simp.simp_tac(@list.List([]))
  let t90 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool)) == !(a → !b)"))]))
  let t89 = @simp.rewrite_tac(@list.List([thm_store.get("EQUAL_INJ_ALT")]))
  let t88 = @simp.gen_rewrite_tac(fn(x85 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s86 = @equal.land_conv(x85)
    fn(x87 : @kernel.Term) -> @kernel.Thm raise {
      s86(x87)
    }
  }, @list.List([thm_store.get("cprovable_CASES")]))
  let t84 = @tactics.x_gen_tac(@term_syntax.parse_term("(u : Term)"))
  let t83 = @simp.asm_simp_tac(@list.List([thm_store.get("cprovable_RULES")]))
  let t82 = @tactics.repeat_tac(@tactics.gen_tac)
  let t81 = @simp.simp_tac(@list.List([thm_store.get("wcprovable_RULES")]))
  let t80 = @simp.rewrite_tac(@list.List([@equal.gsym(@lists.thm("AND_ALL2"))]))
  let t79 = @tactics.repeat_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@meson.meson_tac(@list.List([thm_store.get("FORMSUBST_EQ"), thm_store.get("wcprovable_RULES"), thm_store.get("cprovable_RULES"), thm_store.get("aprovable_RULES")])), @tactics.all_tac])))
  let t78 = @simp.rewrite_tac(@list.List([thm_store.get("wcprovable_RULES")]))
  let t77 = @simp.simp_tac(@list.List([thm_store.get("EQUAL_INJ_ALT"), @theorems.thm("LEFT_FORALL_IMP_THM"), @theorems.thm("RIGHT_EXISTS_AND_THM"), @theorems.thm("LEFT_EXISTS_AND_THM"), @theorems.thm("EXISTS_REFL")]))
  let t222 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(thm_store.get("wcprovable_INDUCT"))), t77), t78), t79), t80), t81), t82), @tactics.strip_tac), t83), t84), t88), t89), t90), t91), t92), t93), t97), t106), t107), t111), t118), t119), t120), t121), t122), t123), t127), t169), t177), t181), t182), @tactics.gen_tac), @tactics.gen_tac), t183), t184), t185), t187), t189), t197), t198), @tactics.disj2_tac), @tactics.disj2_tac), t199), t200), t201), t202), t207), t208), t213), @lists.list_induct_tac), @lists.list_induct_tac), @lists.list_induct_tac), t214), t215), t216), t217), t221)
  thm_store.set("CPROVABLE_PROVABLE_LEMMA", @tactics.prove(@term_syntax.parse_term("∀ E : (Form) -> Bool, ∀ a : Form, op_bar_minus_minus(E, a) → op_bar_minus_minus(E, a) && op_bar_minus_minus_minus(E, a) && (∀ u : Term, ∀ s : Term, ∀ t : Term, a == op_eq_eq_eq(s, t) → op_bar_minus_minus_minus(E, op_eq_eq_eq(t, u)) → op_bar_minus_minus_minus(E, op_eq_eq_eq(s, u)))"), t222))
}

///|
/// CPROVABLE_PROVABLE
fn step_25() -> Unit raise {
  let t236 = @meson.meson_tac(@list.List([thm_store.get("provable_RULES"), thm_store.get("FORMSUBST_EQ")]))
  let t235 = @simp.simp_tac(@list.List([]))
  let t234 = @simp.rewrite_tac(@list.List([thm_store.get("FORMSUBST_EQ"), thm_store.get("EQUAL_INJ_ALT")]))
  let t233 = @tactics.match_mp_tac(thm_store.get("aprovable_INDUCT"))
  let t232 = @tactics.subgoal_then(@term_syntax.parse_term("∀ a : Form, op_bar_minus_minus_us_axiom((E : (Form) -> Bool), a) → (∀ s : Term, ∀ t : Term, a == op_eq_eq_eq(s, t) → op_bar_minus(E, op_eq_eq_eq(s, t)))"), fn(x230 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x230
    @meson.meson_tac(@list.List([th_1, thm_store.get("provable_RULES")]))
  })
  let t229 = @simp.rewrite_tac(@list.List([thm_store.get("provable_RULES")]))
  let t228 = @simp.simp_tac(@list.List([thm_store.get("EQUAL_INJ_ALT"), @theorems.thm("LEFT_FORALL_IMP_THM"), @theorems.thm("RIGHT_EXISTS_AND_THM"), @theorems.thm("LEFT_EXISTS_AND_THM"), @theorems.thm("EXISTS_REFL")]))
  let t227 = @tactics.match_mp_tac(thm_store.get("cprovable_INDUCT"))
  let t226 = @tactics.subgoal_then(@term_syntax.parse_term("(∀ a : Form, op_bar_minus_minus_us_achain((E : (Form) -> Bool), a) → (∀ s : Term, ∀ t : Term, a == op_eq_eq_eq(s, t) → op_bar_minus(E, op_eq_eq_eq(s, t)))) && (∀ a : Form, op_bar_minus_minus_us_cchain(E, a) → (∀ s : Term, ∀ t : Term, a == op_eq_eq_eq(s, t) → op_bar_minus(E, op_eq_eq_eq(s, t)))) && (∀ a : Form, op_bar_minus_minus_us_cong(E, a) → (∀ s : Term, ∀ t : Term, a == op_eq_eq_eq(s, t) → op_bar_minus(E, op_eq_eq_eq(s, t)))) && (∀ a : Form, op_bar_minus_minus_minus(E, a) → (∀ s : Term, ∀ t : Term, a == op_eq_eq_eq(s, t) → op_bar_minus(E, op_eq_eq_eq(s, t))))"), fn(x224 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x224
    @meson.meson_tac(@list.List([th]))
  })
  let t223 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([thm_store.get("CPROVABLE_PROVABLE_LEMMA"), thm_store.get("WCPROVABLE_PROVABLE")]))])
  let t237 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.eq_tac), t223), t226), t227), t228), t229), t232), t233), t234), t235), t236)
  thm_store.set("CPROVABLE_PROVABLE", @tactics.prove(@term_syntax.parse_term("∀ E : (Form) -> Bool, ∀ s : Term, ∀ t : Term, op_bar_minus_minus_minus(E, op_eq_eq_eq(s, t)) == op_bar_minus(E, op_eq_eq_eq(s, t))"), t237))
}

///|
/// subterms
fn step_26() -> Unit raise {
  let t238 = @term_syntax.parse_term("(subterms : (Term, Term) -> Bool)(V((x : Num))) == {V(x)} && subterms(Fn((f : Num), (args : List[Term]))) == INSERT(Fn(f, args), LIST_UNION(MAP(subterms, args)))")
  thm_store.set("subterms", @recursion.new_recursive_definition(@fol.thm("term_RECURSION"))(t238))
}

///|
/// subtermsa
fn step_27() -> Unit raise {
  let t239 = @term_syntax.parse_term("(subtermsa : (Form, Term) -> Bool)(Atom((P : Num), (args : List[Term]))) == LIST_UNION(MAP(subterms, args))")
  thm_store.set("subtermsa", @recursion.new_recursive_definition(@fol.thm("form_RECURSION"))(t239))
}

///|
/// subtermss
fn step_28() -> Unit raise {
  thm_store.set("subtermss", @pair.new_definition(@term_syntax.parse_term("(subtermss : ((Form) -> Bool, Term) -> Bool)((E : (Form) -> Bool)) == UNIONS({subtermsa((p : Form)) | IN(p, E)})")))
}

///|
/// SUBTERMS_REFL
fn step_29() -> Unit raise {
  let t240 = @simp.rewrite_tac(@list.List([thm_store.get("subterms"), @sets.thm("IN_INSERT")]))
  let t241 = @tactics.then_tac(@tactics.match_mp_tac(@fol.thm("term_INDUCT")), t240)
  thm_store.set("SUBTERMS_REFL", @tactics.prove(@term_syntax.parse_term("∀ t : Term, IN(t, subterms(t))"), t241))
}

///|
/// esubterms
fn step_30() -> Unit raise {
  thm_store.set("esubterms", @pair.new_definition(@term_syntax.parse_term("(esubterms : ((Form) -> Bool, Term, Term, Term) -> Bool)((E : (Form) -> Bool), (s : Term), (t : Term)) == subtermss(INSERT(op_eq_eq_eq(s, t), {formsubst(i, p) | i : (Num) -> Term, p : Form | IN(p, E)}))")))
}

///|
/// Logic/birkhoff.ml:312
fn step_31() -> Unit {
  @printer.parse_as_infix("|----", (11L, "right"))
}

///|
/// Logic/birkhoff.ml:313
fn step_32() -> Unit {
  @printer.parse_as_infix("|--_scong", (11L, "right"))
}

///|
/// Logic/birkhoff.ml:314
fn step_33() -> Unit {
  @printer.parse_as_infix("|--_sachain", (11L, "right"))
}

///|
/// Logic/birkhoff.ml:315
fn step_34() -> Unit {
  @printer.parse_as_infix("|--_scchain", (11L, "right"))
}

///|
/// scprovable_RULES, scprovable_INDUCT, scprovable_CASES
fn step_35() -> Unit raise {
  let (scprovable_rules, scprovable_induct, scprovable_cases) = @ind_defs.new_inductive_definition(@term_syntax.parse_term("(∀ s : Term, ∀ t : Term, op_bar_minus_minus_us_axiom((E : (Form) -> Bool), op_eq_eq_eq(s, t)) → (op_bar_minus_minus_us_sachain : ((Form) -> Bool, Form) -> Bool)(E, op_eq_eq_eq(s, t))) && (∀ s : Term, ∀ t : Term, (op_bar_minus_minus_us_scong : ((Form) -> Bool, Form) -> Bool)(E, op_eq_eq_eq(s, t)) → (op_bar_minus_minus_us_scchain : ((Form) -> Bool, Form) -> Bool)(E, op_eq_eq_eq(s, t))) && (∀ s : Term, ∀ t : Term, ∀ u : Term, op_bar_minus_minus_us_axiom(E, op_eq_eq_eq(s, t)) && (op_bar_minus_minus_minus_minus : ((Form) -> Bool, Form) -> Bool)(E, op_eq_eq_eq(t, u)) && IN(t, esubterms(E, s, u)) → op_bar_minus_minus_us_sachain(E, op_eq_eq_eq(s, u))) && (∀ s : Term, ∀ t : Term, ∀ u : Term, op_bar_minus_minus_us_scong(E, op_eq_eq_eq(s, t)) && op_bar_minus_minus_us_sachain(E, op_eq_eq_eq(t, u)) && IN(t, esubterms(E, s, u)) → op_bar_minus_minus_us_scchain(E, op_eq_eq_eq(s, u))) && (∀ f : Num, ∀ a : List[Term], ∀ b : List[Term], ALL2((l : Term) => (r : Term) => op_bar_minus_minus_minus_minus(E, op_eq_eq_eq(l, r)), a, b) → op_bar_minus_minus_us_scong(E, op_eq_eq_eq(Fn(f, a), Fn(f, b)))) && (∀ s : Term, ∀ t : Term, s == t || op_bar_minus_minus_us_sachain(E, op_eq_eq_eq(s, t)) || op_bar_minus_minus_us_scchain(E, op_eq_eq_eq(s, t)) → op_bar_minus_minus_minus_minus(E, op_eq_eq_eq(s, t)))"))
  thm_store.set("scprovable_RULES", scprovable_rules)
  thm_store.set("scprovable_INDUCT", scprovable_induct)
  thm_store.set("scprovable_CASES", scprovable_cases)
}

///|
/// ESUBTERMS_TRIVIAL_L
fn step_36() -> Unit raise {
  let t247 = @simp.rewrite_tac(@list.List([@sets.thm("UNION_EMPTY")]))
  let t246 = @simp.rewrite_tac(@list.List([thm_store.get("subtermsa"), @fole.thm("Equal_DEF"), @lists.thm("MAP"), @fol.thm("LIST_UNION")]))
  let t245 = @tactics.exists_tac(@term_syntax.parse_term("op_eq_eq_eq((s : Term), (t : Term))"))
  let t244 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_UNION")]))
  let t243 = @tactics.exists_tac(@term_syntax.parse_term("UNION(subterms((s : Term)), subterms((t : Term)))"))
  let t242 = @tactics.repeat_tac(@tactics.strip_tac)
  let t248 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("esubterms"), thm_store.get("subtermss"), @sets.thm("IN_UNIONS"), @sets.thm("IN_INSERT"), @sets.thm("IN_ELIM_THM")])), t242), t243), t244), t245), t246), t247)
  thm_store.set("ESUBTERMS_TRIVIAL_L", @tactics.prove(@term_syntax.parse_term("∀ u : Term, IN(u, subterms((s : Term))) → IN(u, esubterms((E : (Form) -> Bool), s, (t : Term)))"), t248))
}

///|
/// ESUBTERMS_TRIVIAL_R
fn step_37() -> Unit raise {
  let t254 = @simp.rewrite_tac(@list.List([@sets.thm("UNION_EMPTY")]))
  let t253 = @simp.rewrite_tac(@list.List([thm_store.get("subtermsa"), @fole.thm("Equal_DEF"), @lists.thm("MAP"), @fol.thm("LIST_UNION")]))
  let t252 = @tactics.exists_tac(@term_syntax.parse_term("op_eq_eq_eq((s : Term), (t : Term))"))
  let t251 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_UNION")]))
  let t250 = @tactics.exists_tac(@term_syntax.parse_term("UNION(subterms((s : Term)), subterms((t : Term)))"))
  let t249 = @tactics.repeat_tac(@tactics.strip_tac)
  let t255 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("esubterms"), thm_store.get("subtermss"), @sets.thm("IN_UNIONS"), @sets.thm("IN_INSERT"), @sets.thm("IN_ELIM_THM")])), t249), t250), t251), t252), t253), t254)
  thm_store.set("ESUBTERMS_TRIVIAL_R", @tactics.prove(@term_syntax.parse_term("∀ u : Term, IN(u, subterms((t : Term))) → IN(u, esubterms((E : (Form) -> Bool), (s : Term), t))"), t255))
}

///|
/// SCPROVABLE_SUBTERMS
fn step_38() -> Unit raise {
  let t271 = @meson.meson_tac(@list.List([@sets.thm("IN_UNION"), thm_store.get("SUBTERMS_REFL")]))
  let t270 = @simp.rewrite_tac(@list.List([thm_store.get("subtermsa"), @fole.thm("Equal_DEF"), @lists.thm("MAP"), @fol.thm("LIST_UNION"), @sets.thm("UNION_EMPTY")]))
  let t269 = @simp.rewrite_tac(@list.List([thm_store.get("subtermsa"), thm_store.get("FORMSUBST_EQ")]))
  let t268 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t267 = @tactics.exists_tac(@term_syntax.parse_term("subtermsa(formsubst((i : (Num) -> Term), op_eq_eq_eq((s : Term), (t : Term))))"))
  let t272 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("esubterms"), thm_store.get("subtermss"), @sets.thm("IN_UNIONS"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_INSERT")])), t267), @tactics.conj_tac), t268), t269), t270), t271)
  let t266 = @simp.asm_rewrite_tac(@list.List([]))
  let t265 = @tactics.repeat_tac(@tactics.strip_tac)
  let t264 = @simp.asm_rewrite_tac(@list.List([thm_store.get("FORMSUBST_EQ"), thm_store.get("EQUAL_INJ_ALT")]))
  let t263 = @simp.once_rewrite_tac(@list.List([thm_store.get("aprovable_CASES")]))
  let t262 = @tactics.subgoal_then(@term_syntax.parse_term("∀ a : Form, op_bar_minus_minus_us_axiom((E : (Form) -> Bool), a) → (∀ s : Term, ∀ t : Term, a == op_eq_eq_eq(s, t) → (∀ u : Term, ∀ v : Term, IN(s, esubterms(E, u, v))))"), fn(x259 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x259
    let t261 = @meson.asm_meson_tac(@list.List([th]))
    @tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @simp.asm_rewrite_tac(@list.List([thm_store.get("EQUAL_INJ_ALT")]))), t261)
  })
  let t273 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.gen_rewrite_tac(fn(x256 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s257 = @equal.land_conv(x256)
    fn(x258 : @kernel.Term) -> @kernel.Thm raise {
      s257(x258)
    }
  }, @list.List([thm_store.get("scprovable_CASES")]))), t262), @tactics.gen_tac), t263), @tactics.strip_tac), t264), t265), t266), t272)
  thm_store.set("SCPROVABLE_SUBTERMS", @tactics.prove(@term_syntax.parse_term("∀ a : Form, op_bar_minus_minus_us_sachain((E : (Form) -> Bool), a) → (∀ s : Term, ∀ t : Term, a == op_eq_eq_eq(s, t) → (∀ u : Term, ∀ v : Term, IN(s, esubterms(E, u, v))))"), t273))
}

///|
/// SCPROVABLE_CPROVABLE_LEMMA
fn step_39() -> Unit raise {
  let t308 = @meson.asm_meson_tac(@list.List([thm_store.get("SCPROVABLE_SUBTERMS")]))
  let t307 = @simp.asm_rewrite_tac(@list.List([]))
  let t306 = @tactics.exists_tac(@term_syntax.parse_term("(t : Term)"))
  let t305 = @tactics.match_mp_tac(@lib.el(3, @bool.conjuncts_rule(@bool.spec_all(thm_store.get("scprovable_RULES")))))
  let t302 = @meson.meson_tac(@list.List([@sets.thm("IN_UNION"), thm_store.get("SUBTERMS_REFL")]))
  let t301 = @simp.rewrite_tac(@list.List([thm_store.get("subtermsa"), @fole.thm("Equal_DEF"), @lists.thm("MAP"), @fol.thm("LIST_UNION"), @sets.thm("UNION_EMPTY")]))
  let t300 = @simp.rewrite_tac(@list.List([thm_store.get("subtermsa"), thm_store.get("FORMSUBST_EQ")]))
  let t299 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t298 = @tactics.exists_tac(@term_syntax.parse_term("subtermsa(formsubst((i : (Num) -> Term), op_eq_eq_eq((v : Term), (w : Term))))"))
  let t297 = @simp.rewrite_tac(@list.List([thm_store.get("esubterms"), thm_store.get("subtermss"), @sets.thm("IN_UNIONS"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_INSERT")]))
  let t296 = @simp.asm_rewrite_tac(@list.List([]))
  let t295 = @tactics.disch_then(fn(x294 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.strip_assume_tac(@equal.gsym(x294))
  })
  let t291 = @term_syntax.parse_term("(i : (Num) -> Term)")
  let t292 = @term_syntax.parse_term("(w : Term)")
  let t293 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(v : Term)"), t292, t291]))
  let t303 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")])), t293), t295), t296), t297), t298), @tactics.conj_tac), t299), t300), t301), t302)
  let t290 = @tactics.disch_then(@tactics.repeat_tcl(@tactics.disj_cases_then)(fn(x287 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s288 = @tactics.mp_tac(x287)
    fn(x289 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s288(x289)
    }
  }))
  let t286 = @simp.rewrite_tac(@list.List([thm_store.get("FORMSUBST_EQ"), thm_store.get("EQUAL_INJ_ALT")]))
  let t283 = @simp.gen_rewrite_rule(fn(x282 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x282
  }, @list.List([thm_store.get("aprovable_CASES")]))
  let t285 = @tactics.first_x_assum(fn(x284 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x279 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s280 = @tactics.mp_tac(x279)
      fn(x281 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s280(x281)
      }
    })(t283(x284))
  })
  let t278 = @simp.asm_rewrite_tac(@list.List([]))
  let t277 = @tactics.exists_tac(@term_syntax.parse_term("(t : Term)"))
  let t304 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@lib.el(2, @bool.conjuncts_rule(@bool.spec_all(thm_store.get("scprovable_RULES"))))), t277), t278), t285), t286), t290), t303), @tactics.all_tac])
  let t276 = @tactics.repeat_tac(@tactics.strip_tac)
  let t275 = @simp.rewrite_tac(@list.List([thm_store.get("scprovable_RULES")]))
  let t274 = @simp.simp_tac(@list.List([thm_store.get("EQUAL_INJ_ALT"), @theorems.thm("LEFT_FORALL_IMP_THM"), @theorems.thm("RIGHT_EXISTS_AND_THM"), @theorems.thm("LEFT_EXISTS_AND_THM"), @theorems.thm("EXISTS_REFL")]))
  let t309 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("cprovable_INDUCT")), t274), t275), t276), t304), t305), t306), t307), t308)
  thm_store.set("SCPROVABLE_CPROVABLE_LEMMA", @tactics.prove(@term_syntax.parse_term("(∀ a : Form, op_bar_minus_minus_us_achain((E : (Form) -> Bool), a) → (∀ s : Term, ∀ t : Term, a == op_eq_eq_eq(s, t) → op_bar_minus_minus_us_sachain(E, op_eq_eq_eq(s, t)))) && (∀ a : Form, op_bar_minus_minus_us_cchain(E, a) → (∀ s : Term, ∀ t : Term, a == op_eq_eq_eq(s, t) → op_bar_minus_minus_us_scchain(E, op_eq_eq_eq(s, t)))) && (∀ a : Form, op_bar_minus_minus_us_cong(E, a) → (∀ s : Term, ∀ t : Term, a == op_eq_eq_eq(s, t) → op_bar_minus_minus_us_scong(E, op_eq_eq_eq(s, t)))) && (∀ a : Form, op_bar_minus_minus_minus(E, a) → (∀ s : Term, ∀ t : Term, a == op_eq_eq_eq(s, t) → op_bar_minus_minus_minus_minus(E, op_eq_eq_eq(s, t))))"), t309))
}

///|
/// SCPROVABLE_CPROVABLE
fn step_40() -> Unit raise {
  let t317 = @meson.meson_tac(@list.List([thm_store.get("cprovable_RULES")]))
  let t316 = @simp.rewrite_tac(@list.List([thm_store.get("cprovable_RULES")]))
  let t315 = @simp.simp_tac(@list.List([thm_store.get("EQUAL_INJ_ALT"), @theorems.thm("LEFT_FORALL_IMP_THM"), @theorems.thm("RIGHT_EXISTS_AND_THM"), @theorems.thm("LEFT_EXISTS_AND_THM"), @theorems.thm("EXISTS_REFL")]))
  let t314 = @tactics.match_mp_tac(thm_store.get("scprovable_INDUCT"))
  let t313 = @tactics.subgoal_then(@term_syntax.parse_term("(∀ a : Form, op_bar_minus_minus_us_sachain((E : (Form) -> Bool), a) → (∀ s : Term, ∀ t : Term, a == op_eq_eq_eq(s, t) → op_bar_minus_minus_us_achain(E, op_eq_eq_eq(s, t)))) && (∀ a : Form, op_bar_minus_minus_us_scchain(E, a) → (∀ s : Term, ∀ t : Term, a == op_eq_eq_eq(s, t) → op_bar_minus_minus_us_cchain(E, op_eq_eq_eq(s, t)))) && (∀ a : Form, op_bar_minus_minus_us_scong(E, a) → (∀ s : Term, ∀ t : Term, a == op_eq_eq_eq(s, t) → op_bar_minus_minus_us_cong(E, op_eq_eq_eq(s, t)))) && (∀ a : Form, op_bar_minus_minus_minus_minus(E, a) → (∀ s : Term, ∀ t : Term, a == op_eq_eq_eq(s, t) → op_bar_minus_minus_minus(E, op_eq_eq_eq(s, t))))"), fn(x311 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x311
    @meson.meson_tac(@list.List([th]))
  })
  let t310 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("SCPROVABLE_CPROVABLE_LEMMA")])), @tactics.all_tac])
  let t318 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.eq_tac), t310), t313), t314), t315), t316), t317)
  thm_store.set("SCPROVABLE_CPROVABLE", @tactics.prove(@term_syntax.parse_term("∀ E : (Form) -> Bool, ∀ s : Term, ∀ t : Term, op_bar_minus_minus_minus(E, op_eq_eq_eq(s, t)) == op_bar_minus_minus_minus_minus(E, op_eq_eq_eq(s, t))"), t318))
}

///|
/// SCPROVABLE_PROVABLE
fn step_41() -> Unit raise {
  let t319 = @meson.meson_tac(@list.List([thm_store.get("SCPROVABLE_CPROVABLE"), thm_store.get("CPROVABLE_PROVABLE")]))
  thm_store.set("SCPROVABLE_PROVABLE", @tactics.prove(@term_syntax.parse_term("∀ E : (Form) -> Bool, ∀ s : Term, ∀ t : Term, op_bar_minus_minus_minus(E, op_eq_eq_eq(s, t)) == op_bar_minus(E, op_eq_eq_eq(s, t))"), t319))
}

///|
/// Eqclause_Func
fn step_42() -> Unit raise {
  thm_store.set("Eqclause_Func", @pair.new_definition(@term_syntax.parse_term("(Eqclause_Func : ((Num, Num), Form) -> Bool)(((f : Num), (n : Num))) == set_of_list(CONS(op_eq_eq_eq(Fn(f, MAP(FST, Varpairs(n))), Fn(f, MAP(SND, Varpairs(n)))), MAP(GABS((f : ((Term, Term)) -> Form) => ∀ s : Term, ∀ t : Term, GEQ(f((s, t)), Not(op_eq_eq_eq(s, t)))), Varpairs(n))))")))
}

///|
/// Eqclause_Pred
fn step_43() -> Unit raise {
  thm_store.set("Eqclause_Pred", @pair.new_definition(@term_syntax.parse_term("(Eqclause_Pred : ((Num, Num), Form) -> Bool)(((p : Num), (n : Num))) == set_of_list(CONS(Atom(p, MAP(SND, Varpairs(n))), CONS(Not(Atom(p, MAP(FST, Varpairs(n)))), MAP(GABS((f : ((Term, Term)) -> Form) => ∀ s : Term, ∀ t : Term, GEQ(f((s, t)), Not(op_eq_eq_eq(s, t)))), Varpairs(n)))))")))
}

///|
/// Eqclauses_DEF
fn step_44() -> Unit raise {
  thm_store.set("Eqclauses_DEF", @pair.new_definition(@term_syntax.parse_term("(Eqclauses : ((((Num, Num)) -> Bool, ((Num, Num)) -> Bool), (Form) -> Bool) -> Bool)((L : (((Num, Num)) -> Bool, ((Num, Num)) -> Bool))) == INSERT({op_eq_eq_eq(V(0), V(0))}, INSERT({Not(op_eq_eq_eq(V(0), V(1))), Not(op_eq_eq_eq(V(2), V(1))), op_eq_eq_eq(V(0), V(2))}, UNION({Eqclause_Func((fa : (Num, Num))) | IN(fa, FST(L))}, {Eqclause_Pred((pa : (Num, Num))) | IN(pa, SND(L))})))")))
}

///|
/// EQCLAUSE_EQAXIOM_FUNC
fn step_45() -> Unit raise {
  let t348 = @simp.rewrite_tac(@list.List([@fol.thm("HOLDS")]))
  let t347 = @tactics.conv_tac(@equal.once_depth_conv(@pair.gen_beta_conv))
  let t346 = @simp.rewrite_tac(@list.List([@trivia.thm("o_THM")]))
  let t345 = @tactics.repeat_tac(@tactics.strip_tac)
  let t344 = @simp.gen_rewrite_tac(fn(x343 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x343
  }, @list.List([@pair.thm("FORALL_PAIR_THM")]))
  let t342 = @simp.simp_tac(@list.List([]))
  let t341 = @simp.rewrite_tac(@list.List([@lists.thm("ALL"), @lists.thm("ITLIST"), @fol.thm("HOLDS"), @lists.thm("MAP")]))
  let t340 = @tactics.match_mp_tac(@ind_types.thm("list_INDUCT"))
  let t339 = @simp.rewrite_tac(@list.List([@lists.thm("NOT_EX"), @lists.thm("ALL_MAP"), @trivia.thm("o_THM")]))
  let t338 = @simp.rewrite_tac(@list.List([@lists.thm("EX_MEM"), @sets.thm("IN_SET_OF_LIST")]))
  let t337 = @simp.once_rewrite_tac(@list.List([@theorems.thm("CONJ_SYM")]))
  let t335 = @term_syntax.parse_term("(l : List[(Term, Term)])")
  let t336 = @tactics.spec_tac(@term_syntax.parse_term("Varpairs((n : Num))"), t335)
  let t334 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("!(a : Bool) == (b : Bool) → ((c : Bool) || a) == (b → c)")))
  let t333 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool) == (c : Bool)) → (a → b) == (a → c)")))
  let t332 = @simp.rewrite_tac(@list.List([]))
  let t331 = @tactics.x_gen_tac(@term_syntax.parse_term("(v : (Num) -> A)"))
  let t330 = @simp.gen_rewrite_tac(fn(x329 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x329
  }, @list.List([@class.thm("FUN_EQ_THM")]))
  let t328 = @simp.rewrite_tac(@list.List([@theorems.thm("UNWIND_THM2")]))
  let t327 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) || (b : Bool)) && (c : Bool)) == (a && c || b && c)")), @theorems.thm("EXISTS_OR_THM")]))
  let t326 = @simp.rewrite_tac(@list.List([@sets.thm("set_of_list"), @sets.thm("IN_INSERT"), @fol.thm("HOLDS")]))
  let t325 = @simp.simp_tac(@list.List([@resolution.thm("HOLDS_INTERP"), @sets.thm("FINITE_SET_OF_LIST")]))
  let t324 = @simp.simp_tac(@list.List([@fole.thm("HOLDS_UCLOSE_ALL_EQ")]))
  let t323 = @simp.rewrite_tac(@list.List([@theorems.thm("EXISTS_REFL")]))
  let t322 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_FORALL_IMP_THM"), @theorems.thm("RIGHT_EXISTS_AND_THM")]))
  let t321 = @simp.simp_tac(@list.List([@fol.thm("satisfies"), @sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY")]))
  let t320 = @simp.rewrite_tac(@list.List([thm_store.get("Eqclause_Func"), @fole.thm("Eqaxiom_Func")]))
  let t349 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t320), t321), t322), t323), t324), t325), t326), t327), t328), @tactics.disch_tac), @tactics.ap_term_tac), t330), t331), t332), t333), @tactics.disch_tac), t334), t336), t337), t338), t339), t340), t341), t342), t344), t345), t346), t347), t348)
  thm_store.set("EQCLAUSE_EQAXIOM_FUNC", @tactics.prove(@term_syntax.parse_term("∀ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), ∀ f : Num, ∀ n : Num, !(Dom(M) == {}) → satisfies(M, {interp(Eqclause_Func((f, n)))}) == satisfies(M, {Eqaxiom_Func((f, n))})"), t349))
}

///|
/// Eqaxiom_Pred_imp
fn step_46() -> Unit raise {
  thm_store.set("Eqaxiom_Pred_imp", @pair.new_definition(@term_syntax.parse_term("(Eqaxiom_Pred_imp : ((Num, Num)) -> Form)(((p : Num), (n : Num))) == uclose(op_minus_minus_gt(ITLIST(op_amp_amp, MAP(GABS((f : ((Term, Term)) -> Form) => ∀ s : Term, ∀ t : Term, GEQ(f((s, t)), op_eq_eq_eq(s, t))), Varpairs(n)), True), op_minus_minus_gt(Atom(p, MAP(FST, Varpairs(n))), Atom(p, MAP(SND, Varpairs(n))))))")))
}

///|
/// lemma
fn step_47() -> Unit raise {
  let t350 = @sets.set_tac(@list.List([]))
  thm_store.set("lemma", @tactics.prove(@term_syntax.parse_term("INSERT((a : _), (s : (_) -> Bool)) == UNION({a}, s)"), t350))
}

///|
/// EQCLAUSES_EQAXIOMS
fn step_48() -> Unit raise {
  let t496 = @simp.rewrite_tac(@list.List([@arith.thm("ADD_SUB"), @trivia.thm("o_THM"), @fol.thm("termval"), @arith.thm("EVEN_ADD"), @arith.thm("EVEN_MULT"), @calc_num.thm("ARITH")]))
  let t495 = @simp.rewrite_tac(@list.List([@lists.thm("CONS_11")]))
  let t494 = @simp.asm_rewrite_tac(@list.List([@fole.thm("Varpairs_DEF"), @lists.thm("MAP")]))
  let t493 = @term_syntax.parse_term("(n : Num)")
  let t497 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.ap_term_tac, @tactics.spec_tac(@term_syntax.parse_term("(n : Num)"), t493)), @nums.induct_tac), t494), t495), t496)
  let t491 = @simp.rewrite_tac(@list.List([@arith.thm("ADD_SUB")]))
  let t490 = @simp.rewrite_tac(@list.List([@arith.thm("EVEN_ADD"), @arith.thm("EVEN_MULT"), @calc_num.thm("ARITH")]))
  let t489 = @simp.rewrite_tac(@list.List([@fol.thm("HOLDS"), @fole.thm("Equal_DEF"), @lists.thm("MAP"), @fol.thm("termval"), @calc_num.thm("ARITH_EQ")]))
  let t488 = @list.List([@simp.asm_simp_tac(@list.List([])), @tactics.all_tac])
  let t487 = @tactics.exists_tac(@term_syntax.parse_term("holds((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), (v : (Num) -> A), op_eq_eq_eq(V(2 * (n : Num) + 1), V(2 * n)))"))
  let t486 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t485 = @tactics.conv_tac(@equal.once_depth_conv(@pair.gen_beta_conv))
  let t484 = @simp.asm_rewrite_tac(@list.List([@fole.thm("Varpairs_DEF"), @lists.thm("MAP"), @lists.thm("ITLIST"), @fol.thm("HOLDS")]))
  let t483 = @term_syntax.parse_term("(n : Num)")
  let t492 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.spec_tac(@term_syntax.parse_term("(n : Num)"), t483), @nums.induct_tac), t484), @tactics.ap_thm_tac), @tactics.ap_term_tac), t485), t486), t487), @tactics.conj_tac), t488), t489), t490), t491), @tactics.all_tac])
  let t481 = @tactics.conv_tac(@class.taut)
  let t480 = @simp.asm_rewrite_tac(@list.List([@class.thm("COND_ID")]))
  let t479 = @simp.once_rewrite_tac(@list.List([@class.thm("COND_RATOR")]))
  let t478 = @simp.once_rewrite_tac(@list.List([@class.thm("COND_RAND")]))
  let t477 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@fol.thm("valuation")])))
  let t476 = @simp.rewrite_tac(@list.List([@fol.thm("HOLDS"), @fole.thm("Equal_DEF"), @lists.thm("MAP"), @fol.thm("termval"), @calc_num.thm("ARITH_EQ"), @fol.thm("valuation")]))
  let t475 = @tactics.disch_then(fn(x472 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x472
    let t474 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(n : Num) => if n == 2 { (w : (Num) -> A)((x : Num)) } else { w((y : Num)) }"), th_1))
    @tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(n : Num) => if n == 2 { (w : (Num) -> A)((y : Num)) } else { w((x : Num)) }"), th_1)), t474)
  })
  let t471 = @simp.rewrite_tac(@list.List([@theorems.thm("AND_FORALL_THM")]))
  let t470 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_IMP")]))
  let t469 = @simp.asm_rewrite_tac(@list.List([@fol.thm("HOLDS_UCLOSE")]))
  let t466 = @simp.gen_rewrite_rule(fn(x465 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x465
  }, @list.List([@fol.thm("SATISFIES_1")]))
  let t468 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x467 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x462 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s463 = @tactics.mp_tac(x462)
      fn(x464 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s463(x464)
      }
    })(t466(x467))
  }))
  let t461 = @tactics.repeat_tac(@tactics.strip_tac)
  let t482 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(w : (Num) -> A)")), t461), t468), t469), t470), t471), t475), t476), t477), t478), t479), t480), t481), @tactics.all_tac])
  let t460 = @tactics.subgoal_then(@term_syntax.parse_term("∀ v : (Num) -> A, ∀ x : Num, ∀ y : Num, valuation((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), v) → holds(M, v, op_eq_eq_eq(V(x), V(y))) == holds(M, v, op_eq_eq_eq(V(y), V(x)))"), fn(x457 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s458 = @tactics.assume_tac(x457)
    fn(x459 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s458(x459)
    }
  })
  let t455 = @meson.asm_meson_tac(@list.List([@fol.thm("valuation")]))
  let t456 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.thm("valuation")])), @tactics.gen_tac), @class.cond_cases_tac), t455), @tactics.all_tac])
  let t454 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(a : Bool) && (x : Bool) == (b : Bool) && (y : Bool) == (c : Bool) && (d : Bool) == (e : Bool) → x → y → (a → b → c → d) → e")))
  let t452 = @term_syntax.parse_term("holds((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), (v : (Num) -> A), ITLIST(op_amp_amp, MAP(GABS((f : ((Term, Term)) -> Form) => ∀ s : Term, ∀ t : Term, GEQ(f((s, t)), op_eq_eq_eq(s, t))), Varpairs((n : Num))), True))")
  let t453 = @tactics.map_every(fn(x449 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s450 = @tactics.undisch_tac(x449)
    fn(x451 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s450(x451)
    }
  }, @list.List([@term_syntax.parse_term("Pred((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), (p : Num), MAP(termval(M, (v : (Num) -> A)), MAP(SND, Varpairs((n : Num)))))"), t452]))
  let t448 = @simp.rewrite_tac(@list.List([@equal.gsym(@lists.thm("MAP_o"))]))
  let t444 = @term_syntax.parse_term("(x : Num) => if EVEN(x) { (v : (Num) -> A)(x + 1) } else { v(x - 1) }")
  let t447 = @tactics.first_x_assum(fn(x446 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x441 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s442 = @tactics.mp_tac(x441)
      fn(x443 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s442(x443)
      }
    })(((x445 : @kernel.Thm) => @bool.spec(t444, x445))(x446))
  })
  let t440 = @simp.asm_simp_tac(@list.List([]))
  let t439 = @tactics.x_gen_tac(@term_syntax.parse_term("(v : (Num) -> A)"))
  let t438 = @simp.simp_tac(@list.List([]))
  let t437 = @simp.asm_simp_tac(@list.List([@fole.thm("HOLDS_UCLOSE_ALL_EQ"), @fol.thm("HOLDS")]))
  let t436 = @simp.rewrite_tac(@list.List([thm_store.get("Eqaxiom_Pred_imp"), @fole.thm("Eqaxiom_Pred"), @fol.thm("HOLDS")]))
  let t434 = @simp.rewrite_tac(@list.List([@fol.thm("HOLDS")]))
  let t433 = @tactics.conv_tac(@equal.once_depth_conv(@pair.gen_beta_conv))
  let t432 = @simp.rewrite_tac(@list.List([@trivia.thm("o_THM")]))
  let t431 = @tactics.repeat_tac(@tactics.strip_tac)
  let t430 = @simp.gen_rewrite_tac(fn(x429 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x429
  }, @list.List([@pair.thm("FORALL_PAIR_THM")]))
  let t428 = @simp.simp_tac(@list.List([]))
  let t427 = @simp.rewrite_tac(@list.List([@lists.thm("ALL"), @lists.thm("ITLIST"), @fol.thm("HOLDS"), @lists.thm("MAP")]))
  let t426 = @tactics.match_mp_tac(@ind_types.thm("list_INDUCT"))
  let t425 = @simp.rewrite_tac(@list.List([@lists.thm("NOT_EX"), @lists.thm("ALL_MAP"), @trivia.thm("o_THM")]))
  let t424 = @simp.rewrite_tac(@list.List([@lists.thm("EX_MEM"), @sets.thm("IN_SET_OF_LIST")]))
  let t423 = @simp.once_rewrite_tac(@list.List([@theorems.thm("CONJ_SYM")]))
  let t421 = @term_syntax.parse_term("(l : List[(Term, Term)])")
  let t422 = @tactics.spec_tac(@term_syntax.parse_term("Varpairs((n : Num))"), t421)
  let t420 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("!(c : Bool) == (d : Bool) → ((a : Bool) || !(b : Bool) || c) == (d → b → a)")))
  let t419 = @simp.rewrite_tac(@list.List([@fol.thm("HOLDS")]))
  let t418 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool) == (c : Bool)) → (a → b) == (a → c)")))
  let t417 = @simp.rewrite_tac(@list.List([]))
  let t416 = @tactics.x_gen_tac(@term_syntax.parse_term("(v : (Num) -> A)"))
  let t415 = @simp.gen_rewrite_tac(fn(x414 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x414
  }, @list.List([@class.thm("FUN_EQ_THM")]))
  let t413 = @simp.rewrite_tac(@list.List([@theorems.thm("UNWIND_THM2")]))
  let t412 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) || (b : Bool)) && (c : Bool)) == (a && c || b && c)")), @theorems.thm("EXISTS_OR_THM")]))
  let t411 = @simp.rewrite_tac(@list.List([@sets.thm("set_of_list"), @sets.thm("IN_INSERT"), @fol.thm("HOLDS")]))
  let t410 = @simp.simp_tac(@list.List([@resolution.thm("HOLDS_INTERP"), @sets.thm("FINITE_SET_OF_LIST")]))
  let t409 = @simp.asm_simp_tac(@list.List([@fole.thm("HOLDS_UCLOSE_ALL_EQ")]))
  let t435 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("Eqclause_Pred"), thm_store.get("Eqaxiom_Pred_imp")])), t409), t410), t411), t412), t413), @tactics.ap_term_tac), t415), t416), t417), t418), @tactics.disch_tac), t419), t420), t422), t423), t424), t425), t426), t427), t428), t430), t431), t432), t433), t434), @tactics.all_tac])
  let t408 = @tactics.exists_tac(@term_syntax.parse_term("∀ v : (Num) -> A, valuation((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), v) → holds(M, v, Eqaxiom_Pred_imp(((p : Num), (n : Num))))"))
  let t407 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t406 = @tactics.subgoal_then(@term_syntax.parse_term("∀ p : Num, ∀ n : Num, (∀ v : (Num) -> A, valuation((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), v) → holds(M, v, interp(Eqclause_Pred((p, n))))) == (∀ v : (Num) -> A, valuation(M, v) → holds(M, v, Eqaxiom_Pred((p, n))))"), fn(x404 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x404
    @meson.meson_tac(@list.List([th]))
  })
  let t403 = @simp.once_rewrite_tac(@list.List([@pair.thm("EXISTS_PAIR_THM")]))
  let t402 = @simp.rewrite_tac(@list.List([@fol.thm("satisfies"), @sets.thm("IN_ELIM_THM")]))
  let t401 = @simp.rewrite_tac(@list.List([@prolog.thm("SATISFIES_IMAGE")]))
  let t399 = @meson.meson_tac(@list.List([]))
  let t398 = @simp.once_rewrite_tac(@list.List([@pair.thm("FORALL_PAIR_THM")]))
  let t397 = @simp.rewrite_tac(@list.List([@fol.thm("SATISFIES_1")]))
  let t394 = @drule.match_mp(thm_store.get("EQCLAUSE_EQAXIOM_FUNC"))
  let t396 = @tactics.first_assum(fn(x395 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x391 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s392 = @tactics.mp_tac(x391)
      fn(x393 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s392(x393)
      }
    })(t394(x395))
  })
  let t390 = @simp.simp_tac(@list.List([@theorems.thm("RIGHT_AND_EXISTS_THM"), @theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t389 = @simp.rewrite_tac(@list.List([@fol.thm("satisfies"), @sets.thm("IN_ELIM_THM")]))
  let t400 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@prolog.thm("SATISFIES_IMAGE")])), t389), t390), t396), t397), t398), t399), @tactics.all_tac])
  let t388 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(a' : Bool) == (a : Bool) && (a → (b' : Bool) == (b : Bool)) → (a' && b') == (a && b)")))
  let t386 = @tactics.conv_tac(@class.taut)
  let t385 = @simp.rewrite_tac(@list.List([@fol.thm("HOLDS")]))
  let t384 = @simp.rewrite_tac(@list.List([@theorems.thm("EXISTS_OR_THM"), @theorems.thm("UNWIND_THM2")]))
  let t383 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) || (b : Bool)) && (c : Bool)) == (a && c || b && c)"))]))
  let t382 = @simp.rewrite_tac(@list.List([@sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY"), @fol.thm("HOLDS")]))
  let t381 = @simp.simp_tac(@list.List([@resolution.thm("HOLDS_INTERP"), @sets.thm("FINITE_INSERT"), @sets.thm("FINITE_EMPTY")]))
  let t380 = @simp.asm_rewrite_tac(@list.List([@fol.thm("HOLDS_UCLOSE")]))
  let t387 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.thm("SATISFIES_1")])), t380), t381), t382), t383), t384), t385), @tactics.ap_term_tac), @tactics.abs_tac), t386), @tactics.all_tac])
  let t379 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(a' : Bool) == (a : Bool) && (a → (b' : Bool) == (b : Bool)) → (a' && b') == (a && b)")))
  let t377 = @meson.meson_tac(@list.List([]))
  let t376 = @simp.rewrite_tac(@list.List([@sets.thm("IN_SING")]))
  let t375 = @simp.simp_tac(@list.List([@resolution.thm("HOLDS_INTERP"), @sets.thm("FINITE_RULES")]))
  let t374 = @simp.asm_rewrite_tac(@list.List([@fol.thm("HOLDS_UCLOSE")]))
  let t378 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.thm("SATISFIES_1")])), t374), t375), t376), t377), @tactics.all_tac])
  let t373 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(a' : Bool) == (a : Bool) && (a → (b' : Bool) == (b : Bool)) → (a' && b') == (a && b)")))
  let t372 = @simp.rewrite_tac(@list.List([@fole.thm("SATISFIES_UNION")]))
  let t371 = @simp.gen_rewrite_tac(fn(x370 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x364 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s365 = @equal.land_conv(x364)
      fn(x366 : @kernel.Term) -> @kernel.Thm raise {
        s365(x366)
      }
    })((fn(x367 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s368 = @equal.rand_conv(x367)
      fn(x369 : @kernel.Term) -> @kernel.Thm raise {
        s368(x369)
      }
    })(x370))
  }, @list.List([thm_store.get("lemma")]))
  let t363 = @simp.gen_rewrite_tac(fn(x362 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x358 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x352 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s353 = @equal.land_conv(x352)
        fn(x354 : @kernel.Term) -> @kernel.Thm raise {
          s353(x354)
        }
      })((fn(x355 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s356 = @equal.rand_conv(x355)
        fn(x357 : @kernel.Term) -> @kernel.Thm raise {
          s356(x357)
        }
      })(x358))
    })((fn(x359 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s360 = @equal.rand_conv(x359)
      fn(x361 : @kernel.Term) -> @kernel.Thm raise {
        s360(x361)
      }
    })(x362))
  }, @list.List([thm_store.get("lemma")]))
  let t351 = @simp.rewrite_tac(@list.List([thm_store.get("Eqclauses_DEF"), @fole.thm("Eqaxioms_DEF"), @sets.thm("IMAGE_CLAUSES"), @sets.thm("IMAGE_UNION")]))
  let t498 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t351), t363), t371), t372), t373), @tactics.conj_tac), t378), @tactics.disch_tac), t379), @tactics.conj_tac), t387), @tactics.disch_tac), t388), @tactics.conj_tac), t400), @tactics.disch_tac), t401), t402), t403), t406), @tactics.gen_tac), @tactics.gen_tac), t407), t408), @tactics.conj_tac), t435), t436), t437), @tactics.eq_tac), t438), @tactics.disch_tac), t439), @tactics.disch_tac), @tactics.disch_tac), @tactics.eq_tac), t440), @tactics.disch_tac), t447), t448), t453), t454), @tactics.conj_tac), t456), t460), t482), @tactics.conj_tac), t492), @tactics.conj_tac), t497)
  thm_store.set("EQCLAUSES_EQAXIOMS", @tactics.prove(@term_syntax.parse_term("∀ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), ∀ L : (((Num, Num)) -> Bool, ((Num, Num)) -> Bool), !(Dom(M) == {}) → satisfies(M, IMAGE(interp, Eqclauses(L))) == satisfies(M, Eqaxioms(L))"), t498))
}

///|
/// FUNCTIONS_VAREQLIST
fn step_49() -> Unit raise {
  let t501 = @simp.rewrite_tac(@list.List([@fol.thm("LIST_UNION"), @sets.thm("UNION_EMPTY")]))
  let t500 = @simp.rewrite_tac(@list.List([@fole.thm("Equal_DEF"), @fol.thm("functions_form"), @fol.thm("Not_DEF"), @lists.thm("MAP"), @fol.thm("functions_term")]))
  let t499 = @tactics.conv_tac(@equal.once_depth_conv(@pair.gen_beta_conv))
  let t502 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@fole.thm("FUNCTIONS_INSERT"), @sets.thm("UNION_EMPTY")])), t499), t500), t501)
  let t503 = @list.List([@simp.rewrite_tac(@list.List([@fol.thm("functions"), @sets.thm("NOT_IN_EMPTY"), @sets.thm("IN_ELIM_THM"), @sets.thm("EXTENSION"), @sets.thm("IN_UNIONS")])), t502])
  let t504 = @tactics.thenl(@tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([@fole.thm("Varpairs_DEF"), @lists.thm("MAP"), @sets.thm("set_of_list")]))), t503)
  thm_store.set("FUNCTIONS_VAREQLIST", @tactics.prove(@term_syntax.parse_term("∀ n : Num, functions(set_of_list(MAP(GABS((f : ((Term, Term)) -> Form) => ∀ s : Term, ∀ t : Term, GEQ(f((s, t)), Not(op_eq_eq_eq(s, t)))), Varpairs(n)))) == {}"), t504))
}

///|
/// FUNCTIONS_TERM_FN_VARPAIRS
fn step_50() -> Unit raise {
  let t512 = @simp.asm_rewrite_tac(@list.List([@sets.thm("UNION_EMPTY")]))
  let t511 = @simp.rewrite_tac(@list.List([@fole.thm("Varpairs_DEF"), @lists.thm("MAP"), @fol.thm("LIST_UNION"), @fol.thm("functions_term")]))
  let t509 = @term_syntax.parse_term("(n : Num)")
  let t510 = @tactics.spec_tac(@term_syntax.parse_term("(n : Num)"), t509)
  let t508 = @tactics.subgoal_then(@term_syntax.parse_term("LIST_UNION(MAP(functions_term, MAP(FST, Varpairs((n : Num))))) == {} && LIST_UNION(MAP(functions_term, MAP(SND, Varpairs(n)))) == {}"), fn(x506 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x506
    @simp.rewrite_tac(@list.List([th]))
  })
  let t505 = @tactics.repeat_tac(@tactics.strip_tac)
  let t513 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.thm("functions_term"), @fole.thm("LENGTH_VARPAIRS"), @lists.thm("LENGTH_MAP")])), t505), t508), t510), @nums.induct_tac), t511), t512)
  thm_store.set("FUNCTIONS_TERM_FN_VARPAIRS", @tactics.prove(@term_syntax.parse_term("(∀ f : Num, ∀ n : Num, functions_term(Fn(f, MAP(FST, Varpairs(n)))) == {(f, n)}) && (∀ f : Num, ∀ n : Num, functions_term(Fn(f, MAP(SND, Varpairs(n)))) == {(f, n)})"), t513))
}

///|
/// FUNCTIONS_FORM_PRED_VARPAIRS
fn step_51() -> Unit raise {
  let t521 = @simp.asm_rewrite_tac(@list.List([@sets.thm("UNION_EMPTY")]))
  let t520 = @simp.rewrite_tac(@list.List([@fole.thm("Varpairs_DEF"), @lists.thm("MAP"), @fol.thm("LIST_UNION"), @fol.thm("functions_term")]))
  let t518 = @term_syntax.parse_term("(n : Num)")
  let t519 = @tactics.spec_tac(@term_syntax.parse_term("(n : Num)"), t518)
  let t517 = @tactics.subgoal_then(@term_syntax.parse_term("LIST_UNION(MAP(functions_term, MAP(FST, Varpairs((n : Num))))) == {} && LIST_UNION(MAP(functions_term, MAP(SND, Varpairs(n)))) == {}"), fn(x515 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x515
    @simp.rewrite_tac(@list.List([th]))
  })
  let t514 = @tactics.repeat_tac(@tactics.strip_tac)
  let t522 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.thm("functions_form"), @fole.thm("LENGTH_VARPAIRS"), @lists.thm("LENGTH_MAP")])), t514), t517), t519), @nums.induct_tac), t520), t521)
  thm_store.set("FUNCTIONS_FORM_PRED_VARPAIRS", @tactics.prove(@term_syntax.parse_term("(∀ p : Num, ∀ n : Num, functions_form(Atom(p, MAP(FST, Varpairs(n)))) == {}) && (∀ p : Num, ∀ n : Num, functions_form(Atom(p, MAP(SND, Varpairs(n)))) == {})"), t522))
}

///|
/// FUNCTIONS_FORM_EQCLAUSE_FUNC
fn step_52() -> Unit raise {
  let t531 = @simp.rewrite_tac(@list.List([@fol.thm("LIST_UNION"), @sets.thm("UNION_EMPTY"), @sets.thm("UNION_ACI")]))
  let t530 = @simp.rewrite_tac(@list.List([@equal.gsym(@fole.thm("Equal_DEF")), thm_store.get("FUNCTIONS_VAREQLIST")]))
  let t529 = @simp.rewrite_tac(@list.List([@fol.thm("functions_form"), @fole.thm("Equal_DEF"), @lists.thm("MAP"), thm_store.get("FUNCTIONS_TERM_FN_VARPAIRS")]))
  let t528 = @simp.rewrite_tac(@list.List([@sets.thm("set_of_list"), @fole.thm("FUNCTIONS_INSERT"), @fole.thm("FUNCTIONS_UNION")]))
  let t527 = @simp.simp_tac(@list.List([@positive.thm("FUNCTIONS_FORM_INTERP"), @sets.thm("FINITE_SET_OF_LIST")]))
  let t526 = @simp.rewrite_tac(@list.List([thm_store.get("Eqclause_Func")]))
  let t524 = @term_syntax.parse_term("(n : Num)")
  let t525 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(f : Num)"), t524]))
  let t532 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x523 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x523
  }, @list.List([@pair.thm("FORALL_PAIR_THM")])), t525), t526), t527), t528), t529), t530), t531)
  thm_store.set("FUNCTIONS_FORM_EQCLAUSE_FUNC", @tactics.prove(@term_syntax.parse_term("∀ fn_ : (Num, Num), functions_form(interp(Eqclause_Func(fn_))) == {fn_}"), t532))
}

///|
/// FUNCTIONS_FORM_EQCLAUSE_PRED
fn step_53() -> Unit raise {
  let t543 = @simp.rewrite_tac(@list.List([@fol.thm("functions_form"), @sets.thm("UNION_EMPTY")]))
  let t542 = @simp.rewrite_tac(@list.List([thm_store.get("FUNCTIONS_FORM_PRED_VARPAIRS")]))
  let t541 = @simp.once_rewrite_tac(@list.List([@fol.thm("functions_form")]))
  let t540 = @simp.rewrite_tac(@list.List([@fol.thm("Not_DEF"), thm_store.get("FUNCTIONS_FORM_PRED_VARPAIRS")]))
  let t539 = @simp.rewrite_tac(@list.List([thm_store.get("FUNCTIONS_VAREQLIST"), @sets.thm("UNION_EMPTY")]))
  let t538 = @simp.rewrite_tac(@list.List([@sets.thm("set_of_list"), @fole.thm("FUNCTIONS_INSERT"), @fole.thm("FUNCTIONS_UNION")]))
  let t537 = @simp.simp_tac(@list.List([@positive.thm("FUNCTIONS_FORM_INTERP"), @sets.thm("FINITE_SET_OF_LIST")]))
  let t536 = @simp.rewrite_tac(@list.List([thm_store.get("Eqclause_Pred")]))
  let t534 = @term_syntax.parse_term("(n : Num)")
  let t535 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(p : Num)"), t534]))
  let t544 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x533 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x533
  }, @list.List([@pair.thm("FORALL_PAIR_THM")])), t535), t536), t537), t538), t539), t540), t541), t542), t543)
  thm_store.set("FUNCTIONS_FORM_EQCLAUSE_PRED", @tactics.prove(@term_syntax.parse_term("∀ pn : (Num, Num), functions_form(interp(Eqclause_Pred(pn))) == {}"), t544))
}

///|
/// FUNCTIONS_EQCLAUSES
fn step_54() -> Unit raise {
  let t603 = @meson.meson_tac(@list.List([]))
  let t602 = @simp.rewrite_tac(@list.List([@pair.thm("PAIR_EQ"), @class.thm("NOT_IMP")]))
  let t601 = @simp.rewrite_tac(@list.List([@fol.thm("functions"), @sets.thm("IN_UNIONS"), @sets.thm("IN_ELIM_THM")]))
  let t600 = @simp.rewrite_tac(@list.List([@fol.thm("language")]))
  let t599 = @simp.simp_tac(@list.List([@sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY")]))
  let t598 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) && (c : Bool)) == (a && !(b → !c))"))]))
  let t597 = @simp.rewrite_tac(@list.List([thm_store.get("FUNCTIONS_FORM_EQCLAUSE_PRED"), thm_store.get("FUNCTIONS_FORM_EQCLAUSE_FUNC")]))
  let t595 = @equal.gsym(thm_store.get("Eqclause_Pred"))
  let t596 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("Eqclause_Func")), t595]))
  let t594 = @simp.rewrite_tac(@list.List([thm_store.get("Eqclause_Func"), thm_store.get("Eqclause_Pred"), @sets.thm("FINITE_SET_OF_LIST"), @positive.thm("FUNCTIONS_FORM_INTERP")]))
  let t593 = @simp.once_rewrite_tac(@list.List([@pair.thm("EXISTS_PAIR_THM")]))
  let t592 = @simp.rewrite_tac(@list.List([@theorems.thm("UNWIND_THM2")]))
  let t591 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) && (b : Bool)) && (c : Bool) && (d : Bool)) == (b && a && c && d)"))]))
  let t590 = @simp.gen_rewrite_tac(fn(x589 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x585 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x579 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s580 = @equal.land_conv(x579)
        fn(x581 : @kernel.Term) -> @kernel.Thm raise {
          s580(x581)
        }
      })((fn(x582 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s583 = @equal.binop_conv(x582)
        fn(x584 : @kernel.Term) -> @kernel.Thm raise {
          s583(x584)
        }
      })(x585))
    })((fn(x586 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s587 = @equal.binder_conv(x586)
      fn(x588 : @kernel.Term) -> @kernel.Thm raise {
        s587(x588)
      }
    })(x589))
  }, @list.List([@theorems.thm("SWAP_EXISTS_THM")]))
  let t578 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_AND_EXISTS_THM")]))
  let t577 = @simp.rewrite_tac(@list.List([@class.thm("NOT_IMP")]))
  let t576 = @simp.simp_tac(@list.List([]))
  let t575 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool)) == !(a → !b)"))]))
  let t574 = @simp.rewrite_tac(@list.List([@theorems.thm("UNWIND_THM2"), @sets.thm("NOT_IN_EMPTY")]))
  let t573 = @simp.rewrite_tac(@list.List([@fol.thm("LIST_UNION"), @sets.thm("UNION_EMPTY")]))
  let t572 = @simp.rewrite_tac(@list.List([@fol.thm("functions_form"), @fol.thm("Not_DEF"), @fole.thm("Equal_DEF"), @lists.thm("MAP"), @fol.thm("functions_term")]))
  let t571 = @simp.rewrite_tac(@list.List([@theorems.thm("EXISTS_OR_THM"), @theorems.thm("UNWIND_THM2")]))
  let t570 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) || (b : Bool)) && (c : Bool)) == (a && c || b && c)"))]))
  let t569 = @simp.rewrite_tac(@list.List([@theorems.thm("UNWIND_THM2")]))
  let t568 = @simp.rewrite_tac(@list.List([@fol.thm("functions"), @sets.thm("IN_UNIONS"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY")]))
  let t567 = @simp.simp_tac(@list.List([@positive.thm("FUNCTIONS_FORM_INTERP"), @sets.thm("FINITE_INSERT"), @sets.thm("FINITE_EMPTY")]))
  let t566 = @simp.rewrite_tac(@list.List([@theorems.thm("UNWIND_THM2")]))
  let t565 = @simp.rewrite_tac(@list.List([@theorems.thm("EXISTS_OR_THM")]))
  let t564 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) || (b : Bool)) && (c : Bool)) == (a && c || b && c)"))]))
  let t563 = @simp.rewrite_tac(@list.List([@sets.thm("IN_INSERT"), @sets.thm("IN_UNION"), @sets.thm("NOT_IN_EMPTY"), @sets.thm("IN_ELIM_THM")]))
  let t562 = @simp.rewrite_tac(@list.List([@theorems.thm("UNWIND_THM2")]))
  let t561 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.thm("CONJ_ASSOC"))]))
  let t560 = @simp.gen_rewrite_tac(fn(x559 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x553 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s554 = @equal.land_conv(x553)
      fn(x555 : @kernel.Term) -> @kernel.Thm raise {
        s554(x555)
      }
    })((fn(x556 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s557 = @equal.binder_conv(x556)
      fn(x558 : @kernel.Term) -> @kernel.Thm raise {
        s557(x558)
      }
    })(x559))
  }, @list.List([@theorems.thm("SWAP_EXISTS_THM")]))
  let t552 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_AND_EXISTS_THM")]))
  let t550 = @term_syntax.parse_term("(n : Num)")
  let t551 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(f : Num)"), t550]))
  let t549 = @simp.gen_rewrite_tac(fn(x548 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x548
  }, @list.List([@pair.thm("FORALL_PAIR_THM")]))
  let t547 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @sets.thm("IN_IMAGE"), @sets.thm("IN_UNIONS")]))
  let t546 = @simp.gen_rewrite_tac(fn(x545 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x545
  }, @list.List([@sets.thm("EXTENSION")]))
  let t604 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.thm("functions"), thm_store.get("Eqclauses_DEF")])), t546), t547), t549), t551), t552), t560), t561), t562), t563), t564), t565), t566), t567), t568), t569), t570), t571), t572), t573), t574), t575), t576), t577), t578), t590), t591), t592), t593), t594), t596), t597), t598), t599), t600), t601), t602), t603)
  thm_store.set("FUNCTIONS_EQCLAUSES", @tactics.prove(@term_syntax.parse_term("functions(IMAGE(interp, Eqclauses(language((s : (Form) -> Bool))))) == functions(s)"), t604))
}

///|
/// FUNCTIONS_FORM_NOT_UCLOSE
fn step_55() -> Unit raise {
  let t605 = @simp.rewrite_tac(@list.List([@fol.thm("Not_DEF"), @fol.thm("functions_form"), @fole.thm("FUNCTIONS_FORM_UCLOSE"), @sets.thm("UNION_EMPTY")]))
  thm_store.set("FUNCTIONS_FORM_NOT_UCLOSE", @tactics.prove(@term_syntax.parse_term("functions_form(Not(uclose((p : Form)))) == functions_form(p)"), t605))
}

///|
/// PREDICATES_FORM_NOT_UCLOSE
fn step_56() -> Unit raise {
  let t606 = @simp.rewrite_tac(@list.List([@fol.thm("Not_DEF"), @fol.thm("predicates_form"), @fole.thm("PREDICATES_FORM_UCLOSE"), @sets.thm("UNION_EMPTY")]))
  thm_store.set("PREDICATES_FORM_NOT_UCLOSE", @tactics.prove(@term_syntax.parse_term("predicates_form(Not(uclose((p : Form)))) == predicates_form(p)"), t606))
}

///|
/// FUNCTIONS_INSERT_NOT_UCLOSE
fn step_57() -> Unit raise {
  let t609 = @meson.meson_tac(@list.List([thm_store.get("FUNCTIONS_FORM_NOT_UCLOSE")]))
  let t608 = @simp.rewrite_tac(@list.List([@sets.thm("IN_INSERT")]))
  let t607 = @simp.rewrite_tac(@list.List([@fol.thm("functions"), @sets.thm("IN_UNIONS"), @sets.thm("IN_ELIM_THM")]))
  let t610 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@sets.thm("EXTENSION")])), t607), t608), t609)
  thm_store.set("FUNCTIONS_INSERT_NOT_UCLOSE", @tactics.prove(@term_syntax.parse_term("functions(INSERT((p : Form), (s : (Form) -> Bool))) == functions(INSERT(Not(uclose(p)), s))"), t610))
}

///|
/// PREDICATES_INSERT_NOT_UCLOSE
fn step_58() -> Unit raise {
  let t613 = @meson.meson_tac(@list.List([thm_store.get("PREDICATES_FORM_NOT_UCLOSE")]))
  let t612 = @simp.rewrite_tac(@list.List([@sets.thm("IN_INSERT")]))
  let t611 = @simp.rewrite_tac(@list.List([@fol.thm("predicates"), @sets.thm("IN_UNIONS"), @sets.thm("IN_ELIM_THM")]))
  let t614 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@sets.thm("EXTENSION")])), t611), t612), t613)
  thm_store.set("PREDICATES_INSERT_NOT_UCLOSE", @tactics.prove(@term_syntax.parse_term("predicates(INSERT((p : Form), (s : (Form) -> Bool))) == predicates(INSERT(Not(uclose(p)), s))"), t614))
}

///|
/// LANGUAGE_INSERT_NOT_UCLOSE
fn step_59() -> Unit raise {
  let t615 = @equal.gsym(thm_store.get("PREDICATES_INSERT_NOT_UCLOSE"))
  let t616 = @simp.rewrite_tac(@list.List([@fol.thm("language"), @equal.gsym(thm_store.get("FUNCTIONS_INSERT_NOT_UCLOSE")), t615]))
  thm_store.set("LANGUAGE_INSERT_NOT_UCLOSE", @tactics.prove(@term_syntax.parse_term("language(INSERT((p : Form), (s : (Form) -> Bool))) == language(INSERT(Not(uclose(p)), s))"), t616))
}

///|
/// lemma1
fn step_60() -> Unit raise {
  let t617 = @meson.meson_tac(@list.List([]))
  thm_store.set("lemma1", @tactics.prove(@term_syntax.parse_term("(∀ m : _, (p : (_) -> Bool)(m) && (q : (_) -> Bool)(m) && (r : (_) -> Bool)(m) && (s : (_) -> Bool)(m) → (t : (_) -> Bool)(m)) == !(∃ m : _, p(m) && q(m) && r(m) && s(m) && !t(m))"), t617))
}

///|
/// lemma2
fn step_61() -> Unit raise {
  let t618 = @sets.set_tac(@list.List([]))
  thm_store.set("lemma2", @tactics.prove(@term_syntax.parse_term("UNION(INSERT((x : _), (s : (_) -> Bool)), (t : (_) -> Bool)) == INSERT(x, UNION(s, t))"), t618))
}

///|
/// EQCLAUSES_DEFINITE
fn step_62() -> Unit raise {
  let t711 = @simp.asm_rewrite_tac(@list.List([@resolution.thm("LITERAL"), @fole.thm("Equal_DEF")]))
  let t710 = @tactics.conv_tac(@equal.once_depth_conv(@pair.gen_beta_conv))
  let t709 = @simp.asm_rewrite_tac(@list.List([]))
  let t708 = @tactics.repeat_tac(@tactics.strip_tac)
  let t707 = @simp.rewrite_tac(@list.List([@sets.thm("IN_INSERT"), @sets.thm("IN_SET_OF_LIST"), @lists.thm("MEM_MAP"), @pair.thm("EXISTS_PAIR_THM")]))
  let t706 = @simp.simp_tac(@list.List([@resolution.thm("clause"), @sets.thm("CARD_CLAUSES"), @sets.thm("FINITE_INSERT"), @sets.thm("FINITE_EMPTY"), @sets.thm("NOT_IN_EMPTY"), @calc_num.thm("ARITH"), @sets.thm("FINITE_SET_OF_LIST")]))
  let t704 = @meson.meson_tac(@list.List([]))
  let t703 = @simp.rewrite_tac(@list.List([@resolution.thm("positive"), @resolution.thm("negative")]))
  let t702 = @tactics.conv_tac(@equal.once_depth_conv(@pair.gen_beta_conv))
  let t701 = @simp.asm_rewrite_tac(@list.List([]))
  let t700 = @simp.rewrite_tac(@list.List([@sets.thm("IN_SET_OF_LIST"), @lists.thm("MEM_MAP"), @pair.thm("EXISTS_PAIR_THM")]))
  let t699 = @list.List([@meson.meson_tac(@list.List([@resolution.thm("positive"), @resolution.thm("negative")])), @tactics.all_tac])
  let t697 = @simp.rewrite_tac(@list.List([@resolution.thm("positive"), @resolution.thm("negative"), @fole.thm("Equal_DEF"), @fol.thm("Not_DEF"), @fol.thm("form_DISTINCT")]))
  let t698 = @list.List([@tactics.then_tac(@tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    @tactics.all_tac
  }), t697), @tactics.all_tac])
  let t695 = @simp.simp_tac(@list.List([]))
  let t694 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) → (c : Bool)) && ((b : Bool) → !c) && ((d : Bool) → !c) → ((a || b || d) && c) == a")))
  let t693 = @simp.rewrite_tac(@list.List([@sets.thm("NOT_IN_EMPTY")]))
  let t705 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_INSERT")])), @tactics.gen_tac), t693), t694), @tactics.conj_tac), t695), t698), @tactics.conj_tac), t699), t700), @tactics.strip_tac), t701), t702), t703), t704), @tactics.all_tac])
  let t692 = @tactics.subgoal_then(@term_syntax.parse_term("{(p : Form) | IN(p, INSERT(Atom((f : Num), MAP(SND, Varpairs((n : Num)))), INSERT(Not(Atom(f, MAP(FST, Varpairs(n)))), set_of_list(MAP(GABS((f : ((Term, Term)) -> Form) => ∀ s : Term, ∀ t : Term, GEQ(f((s, t)), Not(op_eq_eq_eq(s, t)))), Varpairs(n)))))) && positive(p)} == {Atom(f, MAP(SND, Varpairs(n)))}"), fn(x689 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s690 = @tactics.subst1_tac(x689)
    fn(x691 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s690(x691)
    }
  })
  let t687 = @simp.asm_rewrite_tac(@list.List([@resolution.thm("LITERAL"), @fole.thm("Equal_DEF")]))
  let t686 = @tactics.conv_tac(@equal.once_depth_conv(@pair.gen_beta_conv))
  let t685 = @simp.asm_rewrite_tac(@list.List([]))
  let t684 = @tactics.repeat_tac(@tactics.strip_tac)
  let t683 = @simp.rewrite_tac(@list.List([@sets.thm("IN_INSERT"), @sets.thm("IN_SET_OF_LIST"), @lists.thm("MEM_MAP"), @pair.thm("EXISTS_PAIR_THM")]))
  let t682 = @simp.simp_tac(@list.List([@resolution.thm("clause"), @sets.thm("CARD_CLAUSES"), @sets.thm("FINITE_INSERT"), @sets.thm("FINITE_EMPTY"), @sets.thm("NOT_IN_EMPTY"), @calc_num.thm("ARITH"), @sets.thm("FINITE_SET_OF_LIST")]))
  let t680 = @meson.meson_tac(@list.List([]))
  let t679 = @simp.rewrite_tac(@list.List([@resolution.thm("positive"), @resolution.thm("negative")]))
  let t678 = @tactics.conv_tac(@equal.once_depth_conv(@pair.gen_beta_conv))
  let t677 = @simp.asm_rewrite_tac(@list.List([]))
  let t676 = @simp.rewrite_tac(@list.List([@sets.thm("IN_SET_OF_LIST"), @lists.thm("MEM_MAP"), @pair.thm("EXISTS_PAIR_THM")]))
  let t674 = @simp.rewrite_tac(@list.List([@resolution.thm("positive"), @resolution.thm("negative"), @fole.thm("Equal_DEF"), @fol.thm("Not_DEF"), @fol.thm("form_DISTINCT")]))
  let t675 = @list.List([@tactics.then_tac(@tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    @tactics.all_tac
  }), t674), @tactics.all_tac])
  let t672 = @simp.simp_tac(@list.List([]))
  let t671 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) → (c : Bool)) && ((b : Bool) → !c) → ((a || b) && c) == a")))
  let t670 = @simp.rewrite_tac(@list.List([@sets.thm("NOT_IN_EMPTY")]))
  let t681 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_INSERT")])), @tactics.gen_tac), t670), t671), @tactics.conj_tac), t672), t675), t676), @tactics.strip_tac), t677), t678), t679), t680), @tactics.all_tac])
  let t688 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("{(p : Form) | IN(p, INSERT(op_eq_eq_eq(Fn((f : Num), MAP(FST, Varpairs((n : Num)))), Fn(f, MAP(SND, Varpairs(n)))), set_of_list(MAP(GABS((f : ((Term, Term)) -> Form) => ∀ s : Term, ∀ t : Term, GEQ(f((s, t)), Not(op_eq_eq_eq(s, t)))), Varpairs(n))))) && positive(p)} == {op_eq_eq_eq(Fn(f, MAP(FST, Varpairs(n))), Fn(f, MAP(SND, Varpairs(n))))}"), fn(x667 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s668 = @tactics.subst1_tac(x667)
    fn(x669 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s668(x669)
    }
  }), t681), t682), t683), t684), t685), t686), t687), @tactics.all_tac])
  let t666 = @simp.asm_rewrite_tac(@list.List([thm_store.get("Eqclause_Pred"), thm_store.get("Eqclause_Func"), @prolog.thm("definite"), @sets.thm("set_of_list")]))
  let t664 = @term_syntax.parse_term("(n : Num)")
  let t665 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(f : Num)"), t664]))
  let t663 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t662 = @tactics.disch_then(@tactics.disj_cases_then(fn(x659 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s660 = @tactics.mp_tac(x659)
    fn(x661 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s660(x661)
    }
  }))
  let t657 = @meson.meson_tac(@list.List([@resolution.thm("LITERAL")]))
  let t656 = @simp.simp_tac(@list.List([@fole.thm("Equal_DEF")]))
  let t655 = @simp.rewrite_tac(@list.List([@sets.thm("NOT_IN_EMPTY"), @calc_num.thm("ARITH"), @sets.thm("IN_INSERT")]))
  let t654 = @simp.simp_tac(@list.List([@resolution.thm("clause"), @sets.thm("FINITE_INSERT"), @sets.thm("CARD_CLAUSES"), @sets.thm("FINITE_EMPTY")]))
  let t652 = @meson.meson_tac(@list.List([@fol.thm("Not_DEF"), @fol.thm("form_DISTINCT")]))
  let t651 = @simp.rewrite_tac(@list.List([@fole.thm("Equal_DEF"), @resolution.thm("positive"), @resolution.thm("negative")]))
  let t653 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY")])), t651), t652), @tactics.all_tac])
  let t650 = @tactics.subgoal_then(@term_syntax.parse_term("{(p : Form) | IN(p, {Not(op_eq_eq_eq(V(0), V(1))), Not(op_eq_eq_eq(V(2), V(1))), op_eq_eq_eq(V(0), V(2))}) && positive(p)} == {op_eq_eq_eq(V(0), V(2))}"), fn(x647 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s648 = @tactics.subst1_tac(x647)
    fn(x649 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s648(x649)
    }
  })
  let t658 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@prolog.thm("definite"), @sets.thm("IN_SING")])), t650), t653), t654), t655), t656), t657), @tactics.all_tac])
  let t646 = @tactics.disch_then(@tactics.disj_cases_then2(fn(x640 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s641 = @tactics.subst1_tac(x640)
    fn(x642 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s641(x642)
    }
  }, fn(x643 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s644 = @tactics.mp_tac(x643)
    fn(x645 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s644(x645)
    }
  }))
  let t638 = @meson.meson_tac(@list.List([@resolution.thm("LITERAL")]))
  let t637 = @simp.simp_tac(@list.List([@fole.thm("Equal_DEF")]))
  let t636 = @simp.rewrite_tac(@list.List([@sets.thm("NOT_IN_EMPTY"), @calc_num.thm("ARITH"), @sets.thm("IN_SING")]))
  let t635 = @simp.simp_tac(@list.List([@resolution.thm("clause"), @sets.thm("FINITE_INSERT"), @sets.thm("CARD_CLAUSES"), @sets.thm("FINITE_EMPTY")]))
  let t633 = @meson.meson_tac(@list.List([@fol.thm("form_DISTINCT")]))
  let t634 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_SING"), @resolution.thm("positive"), @resolution.thm("negative"), @fole.thm("Equal_DEF"), @fol.thm("Not_DEF")])), t633), @tactics.all_tac])
  let t632 = @tactics.subgoal_then(@term_syntax.parse_term("{(p : Form) | p == op_eq_eq_eq(V(0), V(0)) && positive(p)} == {op_eq_eq_eq(V(0), V(0))}"), fn(x629 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s630 = @tactics.subst1_tac(x629)
    fn(x631 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s630(x631)
    }
  })
  let t639 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@prolog.thm("definite"), @sets.thm("IN_SING")])), t632), t634), t635), t636), t637), t638), @tactics.all_tac])
  let t628 = @tactics.disch_then(@tactics.disj_cases_then2(fn(x622 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s623 = @tactics.subst1_tac(x622)
    fn(x624 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s623(x624)
    }
  }, fn(x625 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s626 = @tactics.mp_tac(x625)
    fn(x627 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s626(x627)
    }
  }))
  let t621 = @simp.once_rewrite_tac(@list.List([@pair.thm("EXISTS_PAIR_THM")]))
  let t620 = @simp.rewrite_tac(@list.List([@sets.thm("IN_INSERT"), @sets.thm("IN_UNION"), @sets.thm("IN_ELIM_THM")]))
  let t619 = @simp.rewrite_tac(@list.List([thm_store.get("Eqclauses_DEF")]))
  let t712 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t619), t620), t621), t628), t639), t646), t658), t662), t663), t665), @tactics.strip_tac), t666), t688), t692), t705), t706), t707), t708), t709), t710), t711)
  thm_store.set("EQCLAUSES_DEFINITE", @tactics.prove(@term_syntax.parse_term("∀ L : (((Num, Num)) -> Bool, ((Num, Num)) -> Bool), ∀ cl : (Form) -> Bool, IN(cl, Eqclauses(L)) → definite(cl)"), t712))
}

///|
/// EQLOGIC_COMPLETE
fn step_63() -> Unit raise {
  let t1191 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@lists.thm("ALL_MEM")), @pair.thm("FORALL_PAIR_THM"), @trivia.thm("o_THM")]))
  let t1190 = @simp.rewrite_tac(@list.List([@lists.thm("ALL2_ALL")]))
  let t1189 = @simp.rewrite_tac(@list.List([@lists.thm("ALL2_MAP2")]))
  let t1188 = @tactics.match_mp_tac(@lib.el(4, @bool.conjuncts_rule(@bool.spec_all(thm_store.get("provable_RULES")))))
  let t1187 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_FORALL_IMP_THM"), @theorems.thm("EXISTS_REFL")]))
  let t1186 = @simp.gen_rewrite_tac(fn(x1185 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x1179 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1180 = @equal.land_conv(x1179)
      fn(x1181 : @kernel.Term) -> @kernel.Thm raise {
        s1180(x1181)
      }
    })((fn(x1182 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1183 = @equal.binder_conv(x1182)
      fn(x1184 : @kernel.Term) -> @kernel.Thm raise {
        s1183(x1184)
      }
    })(x1185))
  }, @list.List([@theorems.thm("SWAP_FORALL_THM")]))
  let t1178 = @simp.gen_rewrite_tac(fn(x1175 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s1176 = @equal.land_conv(x1175)
    fn(x1177 : @kernel.Term) -> @kernel.Thm raise {
      s1176(x1177)
    }
  }, @list.List([@theorems.thm("SWAP_FORALL_THM")]))
  let t1174 = @simp.once_rewrite_tac(@list.List([@theorems.thm("IMP_CONJ_ALT")]))
  let t1173 = @simp.once_rewrite_tac(@list.List([@theorems.thm("EQ_SYM_EQ")]))
  let t1172 = @simp.rewrite_tac(@list.List([@fol.thm("termsubst"), @equal.gsym(@lists.thm("MAP_o"))]))
  let t1171 = @simp.rewrite_tac(@list.List([@theorems.thm("EXISTS_REFL")]))
  let t1170 = @simp.simp_tac(@list.List([@theorems.thm("LEFT_FORALL_IMP_THM"), @theorems.thm("LEFT_EXISTS_AND_THM"), @theorems.thm("RIGHT_EXISTS_AND_THM")]))
  let t1169 = @simp.once_rewrite_tac(@list.List([@theorems.thm("EQ_SYM_EQ")]))
  let t1168 = @simp.rewrite_tac(@list.List([@equal.gsym(@fole.thm("Equal_DEF"))]))
  let t1167 = @simp.rewrite_tac(@list.List([@fole.thm("Equal_DEF"), @fol.thm("form_INJ"), @lists.thm("CONS_11")]))
  let t1166 = @simp.rewrite_tac(@list.List([@trivia.thm("o_THM"), thm_store.get("FORMSUBST_EQ")]))
  let t1165 = @simp.simp_tac(@list.List([@sets.thm("IN_ELIM_THM"), @theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t1163 = @meson.meson_tac(@list.List([@resolution.thm("NEGATE_NEG"), @resolution.thm("NEGATE_ATOM"), @resolution.thm("atom"), @resolution.thm("NEGATE_NEGATE"), @resolution.thm("literal"), @fol.thm("Not_DEF"), @fol.thm("form_DISTINCT")]))
  let t1162 = @simp.rewrite_tac(@list.List([@fole.thm("Equal_DEF")]))
  let t1161 = @tactics.conv_tac(@equal.once_depth_conv(@pair.gen_beta_conv))
  let t1160 = @simp.rewrite_tac(@list.List([@lists.thm("MEM_MAP"), @pair.thm("EXISTS_PAIR_THM")]))
  let t1159 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("!((p : Bool) && !p)")), @sets.thm("IN_ELIM_THM")]))
  let t1158 = @simp.rewrite_tac(@list.List([@lists.thm("MEM"), @class.taut(@term_syntax.parse_term("(((a : Bool) || (b : Bool)) && (c : Bool)) == (a && c || b && c)"))]))
  let t1157 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("set_of_list"), @sets.thm("IN_SET_OF_LIST"), @lists.thm("MAP"), @lists.thm("MEM_MAP"), @sets.thm("IN_IMAGE"), @sets.thm("IN_DELETE"), @sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY")]))
  let t1164 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@fol.expand_tac("cl"), t1157), t1158), t1159), t1160), t1161), t1162), t1163), @tactics.all_tac])
  let t1156 = @tactics.subgoal_then(@term_syntax.parse_term("IMAGE(op_tilde_tilde, DELETE((cl : (Form) -> Bool), op_eq_eq_eq(Fn((f : Num), MAP(FST, Varpairs((n : Num)))), Fn(f, MAP(SND, Varpairs(n)))))) == {op_eq_eq_eq((s : Term), (t : Term)) | MEM((s, t), Varpairs(n))}"), fn(x1153 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1154 = @tactics.subst1_tac(x1153)
    fn(x1155 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1154(x1155)
    }
  })
  let t1152 = @simp.asm_simp_tac(@list.List([@prolog.thm("HYPOTHESES_CONCLUSION")]))
  let t1151 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.thm("IN_SET_OF_LIST"))]))
  let t1150 = @simp.rewrite_tac(@list.List([@equal.gsym(@lists.thm("ALL_MEM"))]))
  let t1149 = @simp.rewrite_tac(@list.List([@lists.thm("ALL_MAP")]))
  let t1148 = @tactics.disch_then(fn(x1147 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1144 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1145 = @tactics.mp_tac(x1144)
      fn(x1146 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1145(x1146)
      }
    })(@bool.conjunct2(x1147))
  })
  let t1141 = @simp.gen_rewrite_rule(fn(x1140 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1140
  }, @list.List([@prolog.thm("ALL2_TRIV")]))
  let t1143 = @tactics.first_x_assum(fn(x1142 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1137 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1138 = @tactics.mp_tac(x1137)
      fn(x1139 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1138(x1139)
      }
    })(t1141(x1142))
  })
  let t1136 = @tactics.first_x_assum(fn(x1131 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_10 = x1131
    @simp.gen_rewrite_tac(fn(x1133 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1134 = @equal.rand_conv(x1133)
      fn(x1135 : @kernel.Term) -> @kernel.Thm raise {
        s1134(x1135)
      }
    }, @list.List([@equal.gsym(th_10)]))
  })
  let t1129 = @simp.rewrite_tac(@list.List([@fole.thm("Equal_DEF"), @fol.thm("form_DISTINCT")]))
  let t1128 = @simp.rewrite_tac(@list.List([@sets.thm("IN_SET_OF_LIST"), @lists.thm("MEM")]))
  let t1127 = @fol.expand_tac("cl")
  let t1126 = @simp.rewrite_tac(@list.List([@resolution.thm("positive"), @resolution.thm("negative"), @fol.thm("form_DISTINCT"), @fol.thm("Not_DEF")]))
  let t1125 = @simp.asm_rewrite_tac(@list.List([]))
  let t1130 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@prolog.thm("CONCLUSION_DEFINITE")), t1125), t1126), t1127), t1128), t1129), @tactics.all_tac])
  let t1124 = @tactics.subgoal_then(@term_syntax.parse_term("conclusion((cl : (Form) -> Bool)) == op_eq_eq_eq(Fn((f : Num), MAP(FST, Varpairs((n : Num)))), Fn(f, MAP(SND, Varpairs(n))))"), fn(x1121 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let th_9 = x1121
    let t1123 = @tactics.assume_tac(th_9)
    @tactics.then_tac(@tactics.subst_all_tac(th_9), t1123)
  })
  let t1120 = @tactics.disch_then(fn(x1119 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.strip_assume_tac(@equal.gsym(x1119))
  })
  let t1117 = @term_syntax.parse_term("(n : Num)")
  let t1118 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(f : Num)"), t1117]))
  let t1116 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t1115 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @pair.thm("EXISTS_PAIR_THM"), thm_store.get("Eqclause_Func")]))
  let t1113 = @meson.asm_meson_tac(@list.List([thm_store.get("provable_RULES"), thm_store.get("FORMSUBST_EQ")]))
  let t1112 = @simp.simp_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t1111 = @simp.once_rewrite_tac(@list.List([@theorems.thm("EQ_SYM_EQ")]))
  let t1110 = @simp.rewrite_tac(@list.List([thm_store.get("FORMSUBST_EQ")]))
  let t1109 = @simp.rewrite_tac(@list.List([@equal.gsym(@fole.thm("Equal_DEF"))]))
  let t1108 = @simp.rewrite_tac(@list.List([@theorems.thm("FORALL_AND_THM"), @theorems.thm("LEFT_FORALL_IMP_THM"), @theorems.thm("EXISTS_REFL")]))
  let t1107 = @simp.simp_tac(@list.List([@trivia.thm("o_THM")]))
  let t1106 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) || (b : Bool) → (c : Bool)) == ((a → c) && (b → c))"))]))
  let t1105 = @simp.rewrite_tac(@list.List([@sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY")]))
  let t1103 = @meson.meson_tac(@list.List([@resolution.thm("NEGATE_NEG"), @resolution.thm("NEGATE_ATOM"), @resolution.thm("atom"), @resolution.thm("NEGATE_NEGATE"), @resolution.thm("literal"), @fol.thm("Not_DEF"), @fol.thm("form_DISTINCT")]))
  let t1102 = @simp.rewrite_tac(@list.List([@fole.thm("Equal_DEF")]))
  let t1101 = @simp.rewrite_tac(@list.List([@theorems.thm("EXISTS_OR_THM"), @theorems.thm("UNWIND_THM2"), @class.taut(@term_syntax.parse_term("!((p : Bool) && !p)"))]))
  let t1100 = @simp.once_rewrite_tac(@list.List([@theorems.thm("SWAP_EXISTS_THM")]))
  let t1099 = @simp.rewrite_tac(@list.List([@pair.thm("PAIR_EQ"), @equal.gsym(@theorems.thm("CONJ_ASSOC"))]))
  let t1098 = @tactics.conv_tac(@equal.once_depth_conv(@pair.gen_beta_conv))
  let t1097 = @simp.rewrite_tac(@list.List([@pair.thm("EXISTS_PAIR_THM")]))
  let t1096 = @simp.rewrite_tac(@list.List([@lists.thm("MEM"), @class.taut(@term_syntax.parse_term("(((a : Bool) || (b : Bool)) && (c : Bool)) == (a && c || b && c)"))]))
  let t1095 = @simp.rewrite_tac(@list.List([@lists.thm("MAP"), @equal.gsym(@fole.thm("Equal_DEF"))]))
  let t1094 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t1092 = @calc_num.num_conv(@term_syntax.parse_term("1"))
  let t1093 = @simp.rewrite_tac(@list.List([@calc_num.num_conv(@term_syntax.parse_term("2")), t1092, @fole.thm("Varpairs_DEF")]))
  let t1091 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("set_of_list"), @sets.thm("IN_SET_OF_LIST"), @lists.thm("MAP"), @lists.thm("MEM_MAP"), @sets.thm("IN_IMAGE"), @sets.thm("IN_DELETE"), @sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY")]))
  let t1104 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@fol.expand_tac("cl"), t1091), t1093), t1094), t1095), t1096), t1097), t1098), t1099), t1100), t1101), t1102), t1103), @tactics.all_tac])
  let t1090 = @tactics.subgoal_then(@term_syntax.parse_term("IMAGE(op_tilde_tilde, DELETE((cl : (Form) -> Bool), Atom(0, MAP(SND, Varpairs(2))))) == {op_eq_eq_eq(V(2), V(0)), op_eq_eq_eq(V(2), V(3)), op_eq_eq_eq(V(0), V(1))}"), fn(x1087 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1088 = @tactics.subst1_tac(x1087)
    fn(x1089 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1088(x1089)
    }
  })
  let t1086 = @simp.asm_simp_tac(@list.List([@prolog.thm("HYPOTHESES_CONCLUSION")]))
  let t1085 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.thm("IN_SET_OF_LIST"))]))
  let t1084 = @simp.rewrite_tac(@list.List([@equal.gsym(@lists.thm("ALL_MEM"))]))
  let t1083 = @simp.rewrite_tac(@list.List([@lists.thm("ALL_MAP")]))
  let t1082 = @tactics.disch_then(fn(x1081 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1078 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1079 = @tactics.mp_tac(x1078)
      fn(x1080 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1079(x1080)
      }
    })(@bool.conjunct2(x1081))
  })
  let t1075 = @simp.gen_rewrite_rule(fn(x1074 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1074
  }, @list.List([@prolog.thm("ALL2_TRIV")]))
  let t1077 = @tactics.first_x_assum(fn(x1076 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1071 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1072 = @tactics.mp_tac(x1071)
      fn(x1073 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1072(x1073)
      }
    })(t1075(x1076))
  })
  let t1070 = @tactics.disch_then(@tactics.conjuncts_then(fn(x1069 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1066 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1067 = @tactics.subst_all_tac(x1066)
      fn(x1068 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1067(x1068)
      }
    })(@equal.sym(x1069))
  }))
  let t1065 = @simp.rewrite_tac(@list.List([@calc_num.thm("ARITH"), @lists.thm("MAP"), @lists.thm("CONS_11")]))
  let t1063 = @calc_num.num_conv(@term_syntax.parse_term("1"))
  let t1064 = @simp.asm_rewrite_tac(@list.List([@fole.thm("Varpairs_DEF"), @calc_num.num_conv(@term_syntax.parse_term("2")), t1063]))
  let t1062 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x1056 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1057 = @tactics.subst_all_tac(x1056)
    fn(x1058 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1057(x1058)
    }
  }, fn(x1059 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1060 = @tactics.mp_tac(x1059)
    fn(x1061 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1060(x1061)
    }
  }))
  let t1055 = @tactics.undisch_then(@term_syntax.parse_term("(n : Num) == 2"), fn(x1052 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1053 = @tactics.subst_all_tac(x1052)
    fn(x1054 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1053(x1054)
    }
  })
  let t1050 = @simp.asm_rewrite_tac(@list.List([@lists.thm("LENGTH"), @lists.thm("LENGTH_MAP"), @fole.thm("LENGTH_VARPAIRS"), @calc_num.thm("ARITH")]))
  let t1046 = @term_syntax.parse_term("(LENGTH : (List[Term]) -> Num)")
  let t1051 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.disch_then(fn(x1049 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1048 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1043 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s1044 = @tactics.mp_tac(x1043)
        fn(x1045 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1044(x1045)
        }
      })(((x1047 : @kernel.Thm) => @equal.ap_term(t1046, x1047))(x1048))
    })(@bool.conjunct2(x1049))
  }), t1050)])
  let t1042 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 2"))
  let t1041 = @simp.rewrite_tac(@list.List([@fole.thm("Equal_DEF"), @fol.thm("formsubst"), @fol.thm("form_INJ")]))
  let t1040 = @tactics.mp_tac(@kernel.assume_rule(@term_syntax.parse_term("formsubst((i : (Num) -> Term), Atom((p : Num), MAP(SND, Varpairs((n : Num))))) == op_eq_eq_eq((si : Term), (ti : Term))")))
  let t1038 = @simp.rewrite_tac(@list.List([@sets.thm("IN_SET_OF_LIST"), @lists.thm("MEM")]))
  let t1037 = @fol.expand_tac("cl")
  let t1036 = @simp.rewrite_tac(@list.List([@resolution.thm("positive"), @resolution.thm("negative"), @fol.thm("form_DISTINCT"), @fol.thm("Not_DEF")]))
  let t1035 = @simp.asm_rewrite_tac(@list.List([]))
  let t1039 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@prolog.thm("CONCLUSION_DEFINITE")), t1035), t1036), t1037), t1038), @tactics.all_tac])
  let t1034 = @tactics.subgoal_then(@term_syntax.parse_term("conclusion((cl : (Form) -> Bool)) == Atom((p : Num), MAP(SND, Varpairs((n : Num))))"), fn(x1031 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let th_8 = x1031
    let t1033 = @tactics.assume_tac(th_8)
    @tactics.then_tac(@tactics.subst_all_tac(th_8), t1033)
  })
  let t1030 = @tactics.disch_then(fn(x1029 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.strip_assume_tac(@equal.gsym(x1029))
  })
  let t1027 = @term_syntax.parse_term("(n : Num)")
  let t1028 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(p : Num)"), t1027]))
  let t1026 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t1114 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @pair.thm("EXISTS_PAIR_THM"), thm_store.get("Eqclause_Pred")])), t1026), t1028), t1030), t1034), t1039), t1040), t1041), t1042), t1051), t1055), t1062), t1064), t1065), t1070), t1077), t1082), t1083), t1084), t1085), t1086), t1090), t1104), t1105), t1106), t1107), t1108), t1109), t1110), t1111), t1112), t1113)])
  let t1025 = @tactics.disch_then(@tactics.disj_cases_then(fn(x1022 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1023 = @tactics.mp_tac(x1022)
    fn(x1024 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1023(x1024)
    }
  }))
  let t1020 = @meson.asm_meson_tac(@list.List([thm_store.get("provable_RULES"), thm_store.get("FORMSUBST_EQ")]))
  let t1019 = @simp.rewrite_tac(@list.List([@theorems.thm("FORALL_AND_THM"), @theorems.thm("LEFT_FORALL_IMP_THM"), @theorems.thm("EXISTS_REFL")]))
  let t1018 = @simp.simp_tac(@list.List([@trivia.thm("o_THM")]))
  let t1017 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) || (b : Bool) → (c : Bool)) == ((a → c) && (b → c))"))]))
  let t1016 = @simp.rewrite_tac(@list.List([@sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY")]))
  let t1014 = @meson.meson_tac(@list.List([@resolution.thm("NEGATE_NEG"), @resolution.thm("NEGATE_ATOM"), @resolution.thm("atom"), @resolution.thm("NEGATE_NEGATE"), @resolution.thm("literal"), @fol.thm("Not_DEF"), @fol.thm("form_DISTINCT")]))
  let t1013 = @simp.rewrite_tac(@list.List([@fole.thm("Equal_DEF")]))
  let t1015 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_IMAGE"), @sets.thm("IN_DELETE"), @sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY")])), t1013), t1014), @tactics.all_tac])
  let t1012 = @tactics.subgoal_then(@term_syntax.parse_term("IMAGE(op_tilde_tilde, DELETE({Not(op_eq_eq_eq(V(0), V(1))), Not(op_eq_eq_eq(V(2), V(1))), op_eq_eq_eq(V(0), V(2))}, op_eq_eq_eq(V(0), V(2)))) == {op_eq_eq_eq(V(0), V(1)), op_eq_eq_eq(V(2), V(1))}"), fn(x1009 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1010 = @tactics.subst1_tac(x1009)
    fn(x1011 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1010(x1011)
    }
  })
  let t1008 = @simp.asm_simp_tac(@list.List([@prolog.thm("HYPOTHESES_CONCLUSION")]))
  let t1007 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.thm("IN_SET_OF_LIST"))]))
  let t1006 = @simp.rewrite_tac(@list.List([@equal.gsym(@lists.thm("ALL_MEM"))]))
  let t1005 = @simp.rewrite_tac(@list.List([@lists.thm("ALL_MAP")]))
  let t1004 = @tactics.disch_then(fn(x1003 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1000 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1001 = @tactics.mp_tac(x1000)
      fn(x1002 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1001(x1002)
      }
    })(@bool.conjunct2(x1003))
  })
  let t997 = @simp.gen_rewrite_rule(fn(x996 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x996
  }, @list.List([@prolog.thm("ALL2_TRIV")]))
  let t999 = @tactics.first_x_assum(fn(x998 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x993 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s994 = @tactics.mp_tac(x993)
      fn(x995 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s994(x995)
      }
    })(t997(x998))
  })
  let t992 = @tactics.first_x_assum(fn(x987 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_7 = x987
    @simp.gen_rewrite_tac(fn(x989 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s990 = @equal.rand_conv(x989)
      fn(x991 : @kernel.Term) -> @kernel.Thm raise {
        s990(x991)
      }
    }, @list.List([@equal.sym(th_7)]))
  })
  let t985 = @meson.meson_tac(@list.List([@fol.thm("Not_DEF"), @fol.thm("form_DISTINCT")]))
  let t984 = @simp.rewrite_tac(@list.List([@resolution.thm("positive"), @resolution.thm("negative")]))
  let t983 = @simp.simp_tac(@list.List([@fole.thm("Equal_DEF"), @resolution.thm("LITERAL")]))
  let t982 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) || (b : Bool) → (c : Bool)) == ((a → c) && (b → c))"))]))
  let t981 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) || (b : Bool)) && (c : Bool)) == (a && c || b && c)"))]))
  let t980 = @simp.simp_tac(@list.List([@sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY")]))
  let t979 = @simp.rewrite_tac(@list.List([@resolution.thm("clause"), @sets.thm("FINITE_INSERT"), @sets.thm("FINITE_RULES")]))
  let t978 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY")]))
  let t986 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@prolog.thm("CONCLUSION_DEFINITE_ALT")), t978), t979), t980), t981), t982), t983), t984), t985), @tactics.all_tac])
  let t1021 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("conclusion({Not(op_eq_eq_eq(V(0), V(1))), Not(op_eq_eq_eq(V(2), V(1))), op_eq_eq_eq(V(0), V(2))}) == op_eq_eq_eq(V(0), V(2))"), fn(x975 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let th_6 = x975
    let t977 = @tactics.assume_tac(th_6)
    @tactics.then_tac(@tactics.subst_all_tac(th_6), t977)
  }), t986), t992), t999), t1004), t1005), t1006), t1007), t1008), t1012), t1015), t1016), t1017), t1018), t1019), t1020), @tactics.all_tac])
  let t974 = @tactics.disch_then(@tactics.disj_cases_then2(fn(x968 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s969 = @tactics.subst_all_tac(x968)
    fn(x970 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s969(x970)
    }
  }, fn(x971 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s972 = @tactics.mp_tac(x971)
    fn(x973 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s972(x973)
    }
  }))
  let t966 = @meson.asm_meson_tac(@list.List([thm_store.get("provable_RULES")]))
  let t965 = @tactics.first_x_assum(fn(x960 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_5 = x960
    @simp.gen_rewrite_tac(fn(x962 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s963 = @equal.rand_conv(x962)
      fn(x964 : @kernel.Term) -> @kernel.Thm raise {
        s963(x964)
      }
    }, @list.List([@equal.sym(th_5)]))
  })
  let t958 = @simp.rewrite_tac(@list.List([@resolution.thm("positive"), @fole.thm("Equal_DEF"), @resolution.thm("negative"), @fol.thm("Not_DEF"), @fol.thm("form_DISTINCT")]))
  let t957 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_SING")]))
  let t959 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@prolog.thm("CONCLUSION_DEFINITE")), t957), t958), @tactics.all_tac])
  let t967 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("conclusion({op_eq_eq_eq(V(0), V(0))}) == op_eq_eq_eq(V(0), V(0))"), fn(x954 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s955 = @tactics.subst_all_tac(x954)
    fn(x956 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s955(x956)
    }
  }), t959), t965), t966), @tactics.all_tac])
  let t953 = @tactics.disch_then(@tactics.disj_cases_then2(fn(x947 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s948 = @tactics.subst_all_tac(x947)
    fn(x949 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s948(x949)
    }
  }, fn(x950 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s951 = @tactics.mp_tac(x950)
    fn(x952 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s951(x952)
    }
  }))
  let t946 = @simp.rewrite_tac(@list.List([thm_store.get("Eqclauses_DEF"), @sets.thm("IN_UNION"), @sets.thm("IN_INSERT"), @equal.gsym(@theorems.thm("DISJ_ASSOC"))]))
  let t945 = @tactics.disch_then(fn(x942 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_4 = x942
    let t944 = @tactics.mp_tac(th_4)
    @tactics.then_tac(@tactics.assume_tac(@drule.match_mp(thm_store.get("EQCLAUSES_DEFINITE"))(th_4)), t944)
  })
  let t940 = @meson.asm_meson_tac(@list.List([thm_store.get("provable_RULES")]))
  let t939 = @tactics.disch_then(fn(x938 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x935 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s936 = @tactics.subst_all_tac(x935)
      fn(x937 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s936(x937)
      }
    })(@equal.sym(x938))
  })
  let t933 = @simp.rewrite_tac(@list.List([@fole.thm("Equal_DEF"), @sets.thm("NOT_IN_EMPTY"), @calc_num.thm("ARITH"), @resolution.thm("LITERAL")]))
  let t932 = @simp.simp_tac(@list.List([@sets.thm("CARD_CLAUSES"), @sets.thm("FINITE_INSERT"), @sets.thm("FINITE_EMPTY")]))
  let t930 = @meson.asm_meson_tac(@list.List([]))
  let t931 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_SING")])), t930), @tactics.all_tac])
  let t929 = @tactics.subgoal_then(@term_syntax.parse_term("{(p : Form) | p == op_eq_eq_eq((s0 : Term), (t0 : Term)) && positive(p)} == {op_eq_eq_eq(s0, t0)}"), fn(x926 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s927 = @tactics.subst1_tac(x926)
    fn(x928 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s927(x928)
    }
  })
  let t925 = @simp.simp_tac(@list.List([@sets.thm("FINITE_INSERT"), @sets.thm("FINITE_EMPTY"), @sets.thm("IN_SING")]))
  let t924 = @simp.rewrite_tac(@list.List([@resolution.thm("clause")]))
  let t922 = @meson.meson_tac(@list.List([@fol.thm("form_DISTINCT")]))
  let t923 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@resolution.thm("positive"), @resolution.thm("negative"), @fole.thm("Equal_DEF"), @fol.thm("Not_DEF")])), t922), @tactics.all_tac])
  let t921 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(b : Bool) && (b → (a : Bool)) → a && b")))
  let t920 = @simp.rewrite_tac(@list.List([@prolog.thm("definite"), @sets.thm("IN_SING")]))
  let t934 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@prolog.thm("CONCLUSION_DEFINITE")), t920), t921), @tactics.conj_tac), t923), @tactics.disch_tac), t924), t925), t929), t931), t932), t933), @tactics.all_tac])
  let t919 = @tactics.subgoal_then(@term_syntax.parse_term("conclusion({op_eq_eq_eq((s0 : Term), (t0 : Term))}) == op_eq_eq_eq(s0, t0)"), fn(x916 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s917 = @tactics.subst1_tac(x916)
    fn(x918 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s917(x918)
    }
  })
  let t915 = @tactics.disch_then(fn(x912 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s913 = @tactics.subst_all_tac(x912)
    fn(x914 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s913(x914)
    }
  })
  let t910 = @term_syntax.parse_term("(t0 : Term)")
  let t911 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(s0 : Term)"), t910]))
  let t909 = @simp.asm_rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t905 = @term_syntax.parse_term("(e : Form)")
  let t908 = @tactics.first_x_assum(fn(x907 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x902 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s903 = @tactics.mp_tac(x902)
      fn(x904 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s903(x904)
      }
    })(((x906 : @kernel.Thm) => @bool.spec(t905, x906))(x907))
  })
  let t901 = @tactics.undisch_tac(@term_syntax.parse_term("formsubst((i : (Num) -> Term), conclusion((cl : (Form) -> Bool))) == op_eq_eq_eq((si : Term), (ti : Term))"))
  let t900 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Form)"))
  let t941 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@sets.thm("IN_ELIM_THM"), @theorems.thm("LEFT_IMP_EXISTS_THM")])), t900), @tactics.strip_tac), t901), t908), t909), t911), t915), t919), t934), t939), t940), @tactics.all_tac])
  let t899 = @tactics.disch_then(@tactics.disj_cases_then(fn(x896 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s897 = @tactics.mp_tac(x896)
    fn(x898 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s897(x898)
    }
  }))
  let t895 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNION"), @sets.thm("IN_INSERT"), @equal.gsym(@theorems.thm("DISJ_ASSOC"))]))
  let t894 = @tactics.undisch_tac(@term_syntax.parse_term("IN((cl : (Form) -> Bool), UNION({{(e : Form)} | IN(e, (E : (Form) -> Bool))}, Eqclauses(language(INSERT(op_eq_eq_eq((s : Term), (t : Term)), E)))))"))
  let t892 = @term_syntax.parse_term("(ti : Term)")
  let t893 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(si : Term)"), t892]))
  let t891 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) && (c : Bool) → (d : Bool)) → a && (b : Bool) && c → d")))
  let t888 = @term_syntax.parse_term("(ns : List[Num])")
  let t889 = @term_syntax.parse_term("(i : (Num) -> Term)")
  let t890 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(cl : (Form) -> Bool)"), t889, t888]))
  let t887 = @tactics.match_mp_tac(@prolog.thm("ibackchain_INDUCT"))
  let t885 = @meson.meson_tac(@list.List([]))
  let t884 = @simp.asm_rewrite_tac(@list.List([]))
  let t883 = @tactics.disch_then(fn(x881 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let th_3 = x881
    @tactics.then_tac(@tactics.disch_tac, @tactics.mp_tac(th_3))
  })
  let t877 = @term_syntax.parse_term("op_eq_eq_eq((s : Term), (t : Term))")
  let t880 = @tactics.disch_then(fn(x879 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x874 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s875 = @tactics.mp_tac(x874)
      fn(x876 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s875(x876)
      }
    })(((x878 : @kernel.Thm) => @bool.spec(t877, x878))(x879))
  })
  let t873 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t886 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")])), t873), @tactics.gen_tac), t880), t883), t884), t885)])
  let t872 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, ∀ p : Form, ibackchain(UNION({{(e : Form)} | IN(e, (E : (Form) -> Bool))}, Eqclauses(language(INSERT(op_eq_eq_eq((s : Term), (t : Term)), E)))), n, p) → (∀ s : Term, ∀ t : Term, p == op_eq_eq_eq(s, t) → op_bar_minus(E, op_eq_eq_eq(s, t)))"), fn(x869 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s870 = @tactics.mp_tac(x869)
    fn(x871 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s870(x871)
    }
  })
  let t867 = @simp.simp_tac(@list.List([@sets.thm("CARD_CLAUSES"), @sets.thm("FINITE_RULES"), @calc_num.thm("ARITH"), @sets.thm("NOT_IN_EMPTY")]))
  let t865 = @meson.meson_tac(@list.List([@fole.thm("Equal_DEF"), @resolution.thm("positive"), @resolution.thm("negative"), @fol.thm("Not_DEF"), @fol.thm("form_DISTINCT")]))
  let t866 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_SING")])), t865), @tactics.all_tac])
  let t864 = @tactics.subgoal_then(@term_syntax.parse_term("{(p : Form) | p == op_eq_eq_eq((u : Term), (v : Term)) && positive(p)} == {op_eq_eq_eq(u, v)}"), fn(x861 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s862 = @tactics.subst1_tac(x861)
    fn(x863 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s862(x863)
    }
  })
  let t860 = @simp.rewrite_tac(@list.List([@equal.gsym(@fole.thm("Equal_DEF"))]))
  let t859 = @simp.simp_tac(@list.List([@sets.thm("FINITE_RULES"), @prolog.thm("definite"), @resolution.thm("clause"), @sets.thm("IN_SING"), @resolution.thm("LITERAL"), @fole.thm("Equal_DEF")]))
  let t858 = @tactics.disch_then(fn(x855 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s856 = @tactics.subst1_tac(x855)
    fn(x857 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s856(x857)
    }
  })
  let t853 = @term_syntax.parse_term("(v : Term)")
  let t854 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(u : Term)"), t853]))
  let t852 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t851 = @tactics.disch_then(fn(x843 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x843
    let t848 = @bool.conjunct1(th_2)
    @tactics.first_assum(fn(x850 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x845 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s846 = @tactics.mp_tac(x845)
        fn(x847 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s846(x847)
        }
      })((fn(x849 : @kernel.Thm) -> @kernel.Thm raise {
        @drule.match_mp(x849)(t848)
      })(x850))
    })
  })
  let t842 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Form)"))
  let t841 = @simp.simp_tac(@list.List([@sets.thm("IN_ELIM_THM"), @theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t840 = @simp.rewrite_tac(@list.List([thm_store.get("EQCLAUSES_DEFINITE")]))
  let t839 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNION"), @class.taut(@term_syntax.parse_term("((a : Bool) || (b : Bool) → (c : Bool)) == ((a → c) && (b → c))"))]))
  let t837 = @meson.asm_meson_tac(@list.List([]))
  let t836 = @simp.simp_tac(@list.List([@fol.thm("satisfies"), @fol.thm("valuation"), @sets.thm("IN_SING")]))
  let t834 = @meson.meson_tac(@list.List([]))
  let t833 = @simp.rewrite_tac(@list.List([@sets.thm("IN_SING"), @theorems.thm("UNWIND_THM2")]))
  let t832 = @simp.simp_tac(@list.List([@resolution.thm("HOLDS_INTERP"), @sets.thm("FINITE_RULES")]))
  let t831 = @simp.simp_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM"), @theorems.thm("LEFT_AND_EXISTS_THM"), @theorems.thm("RIGHT_AND_EXISTS_THM")]))
  let t830 = @simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_SING")]))
  let t829 = @tactics.disch_then(fn(x828 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x825 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s826 = @tactics.mp_tac(x825)
      fn(x827 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s826(x827)
      }
    })(@bool.conjunct1(x828))
  })
  let t824 = @simp.simp_tac(@list.List([]))
  let t823 = @simp.rewrite_tac(@list.List([@theorems.thm("FORALL_AND_THM")]))
  let t822 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) || (b : Bool) → (c : Bool)) == ((a → c) && (b → c))"))]))
  let t821 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNION"), @class.taut(@term_syntax.parse_term("(((a : Bool) || (b : Bool)) && (c : Bool)) == (a && c || b && c)"))]))
  let t820 = @simp.asm_rewrite_tac(@list.List([@fol.thm("satisfies"), @fol.thm("valuation")]))
  let t835 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @simp.simp_tac(@list.List([@sets.thm("IMAGE_UNION"), @equal.gsym(thm_store.get("EQCLAUSES_EQAXIOMS"))]))), @tactics.disch_tac), t820), t821), t822), t823), t824), t829), t830), t831), t832), t833), t834), @tactics.all_tac])
  let t818 = @simp.rewrite_tac(@list.List([@sets.thm("IN"), @logic_canon.thm("terms_RULES")]))
  let t817 = @tactics.exists_tac(@term_syntax.parse_term("V(0)"))
  let t816 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("NOT_IN_EMPTY"), @class.thm("NOT_FORALL_THM")]))
  let t819 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x813 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s814 = @tactics.subst1_tac(x813)
    fn(x815 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s814(x815)
    }
  }), t816), t817), t818), @tactics.all_tac])
  let t811 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_UNION")]))
  let t810 = @simp.rewrite_tac(@list.List([@fole.thm("FUNCTIONS_UNION"), @fole.thm("FUNCTIONS_EQAXIOM")]))
  let t809 = @simp.rewrite_tac(@list.List([@equal.gsym(@fol.thm("language"))]))
  let t808 = @simp.asm_rewrite_tac(@list.List([]))
  let t807 = @tactics.match_mp_tac(@bool.conjunct2(@bool.spec_all(@logic_canon.thm("terms_RULES"))))
  let t806 = @tactics.conv_tac(@equal.once_depth_conv(@class.eta_conv))
  let t805 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t804 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x798 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s799 = @tactics.assume_tac(x798)
    fn(x800 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s799(x800)
    }
  }, fn(x801 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s802 = @tactics.mp_tac(x801)
    fn(x803 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s802(x803)
    }
  }))
  let t797 = @tactics.repeat_tac(@tactics.gen_tac)
  let t796 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    @tactics.all_tac
  })
  let t812 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@fol.thm("interpretation"), @fol.thm("language"), @fol.thm("Dom_DEF")])), t796), t797), t804), t805), t806), @tactics.strip_tac), t807), t808), t809), t810), t811), @tactics.all_tac])
  let t794 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((w : Bool) && (x : Bool) → (a1 : Bool)) && (w → (b1 : Bool)) && (w → b1 → (y : Bool) → (c1 : Bool) && (d1 : Bool)) && (w → (e1 : Bool) → (z : Bool)) → (a1 && b1 && c1 && d1 → e1) → w && x && y → z")))
  let t793 = @simp.asm_rewrite_tac(@list.List([]))
  let t792 = @tactics.x_gen_tac(@term_syntax.parse_term("(C : ((Term) -> Bool, (Num, List[Term]) -> Term, (Num, List[Term]) -> Bool))"))
  let t791 = @tactics.first_x_assum(fn(x788 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x788
    let t790 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
    @tactics.then_tac(@tactics.mp_tac(th_1), t790)
  })
  let t787 = @tactics.disch_then(fn(x785 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x785
    @simp.once_rewrite_tac(@list.List([@drule.match_mp(@prolog.thm("IMINMODEL_MINIMAL"))(th)]))
  })
  let t784 = @list.List([@simp.rewrite_tac(@list.List([@resolution.thm("atom"), @fole.thm("Equal_DEF")])), @tactics.all_tac])
  let t783 = @tactics.subgoal_then(@term_syntax.parse_term("atom(op_eq_eq_eq((s : Term), (t : Term)))"), fn(x780 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s781 = @tactics.mp_tac(x780)
    fn(x782 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s781(x782)
    }
  })
  let t838 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(v : (Num) -> Term)")), @tactics.disch_tac), t783), t784), t787), t791), t792), t793), t794), @tactics.conj_tac), t812), @tactics.conj_tac), t819), @tactics.conj_tac), t835), t836), t837), @tactics.all_tac])
  let t779 = @simp.asm_rewrite_tac(@list.List([]))
  let t777 = @simp.asm_rewrite_tac(@list.List([@fole.thm("FUNCTIONS_INSERT"), @sets.thm("UNION_ACI")]))
  let t776 = @simp.rewrite_tac(@list.List([@fole.thm("FUNCTIONS_INSERT")]))
  let t778 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IMAGE_UNION"), @fole.thm("FUNCTIONS_UNION"), thm_store.get("FUNCTIONS_EQCLAUSES")])), t776), t777), @tactics.all_tac])
  let t775 = @tactics.subgoal_then(@term_syntax.parse_term("functions(IMAGE(interp, UNION({{(e : Form)} | IN(e, (E : (Form) -> Bool))}, Eqclauses(language(INSERT(op_eq_eq_eq((s : Term), (t : Term)), E)))))) == functions(INSERT(op_eq_eq_eq(s, t), E))"), fn(x772 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s773 = @tactics.assume_tac(x772)
    fn(x774 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s773(x774)
    }
  })
  let t770 = @meson.meson_tac(@list.List([]))
  let t769 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNIONS"), @sets.thm("IN_SING"), @sets.thm("IN_ELIM_THM")]))
  let t768 = @simp.rewrite_tac(@list.List([@theorems.thm("UNWIND_THM2")]))
  let t767 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) && (b : Bool)) && (c : Bool)) == (b && a && c)"))]))
  let t766 = @simp.gen_rewrite_tac(fn(x763 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s764 = @equal.land_conv(x763)
    fn(x765 : @kernel.Term) -> @kernel.Thm raise {
      s764(x765)
    }
  }, @list.List([@theorems.thm("SWAP_EXISTS_THM")]))
  let t762 = @simp.once_rewrite_tac(@list.List([@theorems.thm("LEFT_AND_EXISTS_THM")]))
  let t761 = @simp.rewrite_tac(@list.List([@theorems.thm("UNWIND_THM2")]))
  let t760 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) && (b : Bool)) && (c : Bool)) == (b && a && c)"))]))
  let t759 = @simp.gen_rewrite_tac(fn(x756 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s757 = @equal.land_conv(x756)
    fn(x758 : @kernel.Term) -> @kernel.Thm raise {
      s757(x758)
    }
  }, @list.List([@theorems.thm("SWAP_EXISTS_THM")]))
  let t755 = @simp.once_rewrite_tac(@list.List([@theorems.thm("LEFT_AND_EXISTS_THM")]))
  let t754 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNIONS"), @fol.thm("functions"), @sets.thm("IN_ELIM_THM")]))
  let t753 = @simp.gen_rewrite_tac(fn(x752 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x752
  }, @list.List([@sets.thm("EXTENSION")]))
  let t751 = @simp.gen_rewrite_tac(fn(x748 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s749 = @equal.rand_conv(x748)
    fn(x750 : @kernel.Term) -> @kernel.Thm raise {
      s749(x750)
    }
  }, @list.List([@fol.thm("functions")]))
  let t746 = @simp.simp_tac(@list.List([@sets.thm("IN_ELIM_THM"), @theorems.thm("LEFT_IMP_EXISTS_THM"), @sets.thm("FINITE_RULES")]))
  let t747 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@positive.thm("FUNCTIONS_IMAGE_INTERP")), t746), @tactics.all_tac])
  let t745 = @tactics.exists_tac(@term_syntax.parse_term("UNIONS({functions((p : (Form) -> Bool)) | IN(p, {{(e : Form)} | IN(e, (E : (Form) -> Bool))})})"))
  let t771 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("EQ_TRANS")), t745), @tactics.conj_tac), t747), t751), t753), t754), @tactics.gen_tac), t755), t759), t760), t761), t762), t766), t767), t768), t769), t770), @tactics.all_tac])
  let t744 = @tactics.subgoal_then(@term_syntax.parse_term("functions(IMAGE(interp, {{(e : Form)} | IN(e, (E : (Form) -> Bool))})) == functions(E)"), fn(x741 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s742 = @tactics.assume_tac(x741)
    fn(x743 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s742(x743)
    }
  })
  let t740 = @list.List([@simp.rewrite_tac(@list.List([@fole.thm("Equal_DEF"), @resolution.thm("atom")])), @tactics.all_tac])
  let t739 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(b : Bool) && (c : Bool) && (a : Bool) → (a && b → c == (d : Bool)) → d")))
  let t738 = @term_syntax.parse_term("op_eq_eq_eq((s : Term), (t : Term))")
  let t868 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("UNION({{(e : Form)} | IN(e, (E : (Form) -> Bool))}, Eqclauses(language(INSERT(op_eq_eq_eq((s : Term), (t : Term)), E))))"), t738]), @prolog.thm("IBACKCHAIN_MINIMAL"))), t739), @tactics.conj_tac), t740), t744), t771), t775), t778), t779), @tactics.conj_tac), t838), t839), t840), t841), @tactics.gen_tac), t842), t851), t852), t854), t858), t859), t860), t864), t866), t867), @tactics.all_tac])
  let t737 = @tactics.subgoal_then(@term_syntax.parse_term("∃ n : Num, ibackchain(UNION({{(e : Form)} | IN(e, (E : (Form) -> Bool))}, Eqclauses(language(INSERT(op_eq_eq_eq((s : Term), (t : Term)), E)))), n, op_eq_eq_eq(s, t))"), fn(x734 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s735 = @tactics.mp_tac(x734)
    fn(x736 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s735(x736)
    }
  })
  let t732 = @equal.gsym(thm_store.get("LANGUAGE_INSERT_NOT_UCLOSE"))
  let t733 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("FUNCTIONS_INSERT_NOT_UCLOSE")), t732]))
  let t730 = @equal.gsym(thm_store.get("lemma1"))
  let t731 = @simp.rewrite_tac(@list.List([@fole.thm("SATISFIES_UNION"), @equal.gsym(@theorems.thm("CONJ_ASSOC")), t730]))
  let t729 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) && (b → (c : Bool))) == (a && b && c)"))]))
  let t728 = @simp.simp_tac(@list.List([@equal.gsym(@fole.thm("SATISFIES_NOT"))]))
  let t727 = @simp.rewrite_tac(@list.List([thm_store.get("lemma2")]))
  let t726 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) && (c : Bool)) == (a && b && (b → c))"))]))
  let t725 = @simp.rewrite_tac(@list.List([@fole.thm("NORMAL_THM")]))
  let t724 = @simp.once_rewrite_tac(@list.List([thm_store.get("FUNCTIONS_INSERT_NOT_UCLOSE"), thm_store.get("LANGUAGE_INSERT_NOT_UCLOSE")]))
  let t723 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) && (c : Bool) && (b → (d : Bool))) == (a && b && c && d)"))]))
  let t722 = @simp.simp_tac(@list.List([@fole.thm("SATISFIES_NOT")]))
  let t721 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) && (c : Bool) && (d : Bool)) == (a && b && c && (b → d))"))]))
  let t720 = @simp.once_rewrite_tac(@list.List([thm_store.get("lemma1")]))
  let t719 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x713 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s714 = @tactics.assume_tac(x713)
    fn(x715 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s714(x715)
    }
  }, fn(x716 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s717 = @tactics.mp_tac(x716)
    fn(x718 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s717(x718)
    }
  }))
  let t1192 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t719), t720), t721), t722), t723), t724), t725), t726), t727), t728), t729), t731), t733), @tactics.disch_tac), t737), t868), t872), t886), t887), t890), t891), @tactics.strip_tac), t893), @tactics.disch_tac), t894), t895), t899), t941), t945), t946), t953), t967), t974), t1021), t1025), t1114), t1115), t1116), t1118), t1120), t1124), t1130), t1136), t1143), t1148), t1149), t1150), t1151), t1152), t1156), t1164), t1165), t1166), t1167), t1168), t1169), t1170), t1171), t1172), t1173), t1174), t1178), t1186), t1187), @tactics.disch_tac), t1188), t1189), t1190), t1191)
  thm_store.set("EQLOGIC_COMPLETE", @tactics.prove(@term_syntax.parse_term("∀ E : (Form) -> Bool, ∀ s : Term, ∀ t : Term, (∀ e : Form, IN(e, E) → (∃ s : Term, ∃ t : Term, e == op_eq_eq_eq(s, t))) && (∀ M : ((Term) -> Bool, (Num, List[Term]) -> Term, (Num, List[Term]) -> Bool), interpretation(language(INSERT(op_eq_eq_eq(s, t), E)), M) && !(Dom(M) == {}) && normal(functions(INSERT(op_eq_eq_eq(s, t), E)), M) && satisfies(M, E) → satisfies(M, {op_eq_eq_eq(s, t)})) → op_bar_minus(E, op_eq_eq_eq(s, t))"), t1192))
}

///|
/// EQLOGIC_SOUND
fn step_64() -> Unit raise {
  let t1227 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET_UNIV")]))
  let t1226 = @tactics.first_assum(fn(x1223 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x1223
    let t1225 = @tactics.match_mp_tac(@fol.thm("INTERPRETATION_SUBLANGUAGE"))
    @tactics.then_tac(@tactics.mp_tac(th_1), t1225)
  })
  let t1222 = @simp.asm_rewrite_tac(@list.List([]))
  let t1221 = @tactics.exists_tac(@term_syntax.parse_term("(UNIV : ((Num, Num)) -> Bool)"))
  let t1220 = @tactics.match_mp_tac(@fol.thm("INTERPRETATION_TERMVAL"))
  let t1219 = @simp.rewrite_tac(@list.List([@trivia.thm("o_THM"), @fol.thm("valuation")]))
  let t1218 = @tactics.first_assum(@tactics.match_mp_tac)
  let t1217 = @tactics.repeat_tac(@tactics.gen_tac)
  let t1216 = @simp.rewrite_tac(@list.List([@fol.thm("TERMVAL_TERMSUBST")]))
  let t1215 = @tactics.disch_then(@tactics.conjuncts_then(fn(x1214 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1211 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1212 = @tactics.subst_all_tac(x1211)
      fn(x1213 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1212(x1213)
      }
    })(@equal.sym(x1214))
  }))
  let t1210 = @tactics.repeat_tac(@tactics.gen_tac)
  let t1209 = @simp.rewrite_tac(@list.List([@fole.thm("Equal_DEF"), @fol.thm("form_INJ"), @lists.thm("CONS_11")]))
  let t1208 = @simp.rewrite_tac(@list.List([thm_store.get("FORMSUBST_EQ")]))
  let t1228 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t1208), t1209), t1210), t1215), t1216), t1217), @tactics.disch_tac), t1218), t1219), @tactics.gen_tac), t1220), t1221), t1222), t1226), t1227)
  let t1207 = @simp.asm_simp_tac(@list.List([]))
  let t1206 = @tactics.match_mp_tac(@lists.thm("MONO_ALL2"))
  let t1205 = @tactics.undisch_tac(@term_syntax.parse_term("ALL2((l : Term) => (r : Term) => ∀ v : (Num) -> A, valuation((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), v) → termval(M, v, l) == termval(M, v, r), (a : List[Term]), (b : List[Term]))"))
  let t1204 = @tactics.match_mp_tac(thm_store.get("MAP_EQ_ALL2"))
  let t1203 = @simp.rewrite_tac(@list.List([@fol.thm("termval")]))
  let t1229 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1203), @tactics.ap_term_tac), t1204), t1205), t1206), t1207)
  let t1230 = @list.List([@meson.asm_meson_tac(@list.List([])), t1229, t1228])
  let t1202 = @tactics.repeat_tac(@tactics.conj_tac)
  let t1201 = @simp.asm_simp_tac(@list.List([]))
  let t1200 = @simp.simp_tac(@list.List([thm_store.get("EQUAL_INJ_ALT"), @theorems.thm("LEFT_FORALL_IMP_THM"), @theorems.thm("RIGHT_EXISTS_AND_THM"), @theorems.thm("LEFT_EXISTS_AND_THM"), @theorems.thm("EXISTS_REFL")]))
  let t1199 = @tactics.match_mp_tac(thm_store.get("provable_INDUCT"))
  let t1198 = @simp.rewrite_tac(@list.List([@fole.thm("normal"), @fol.thm("satisfies"), thm_store.get("TERMS_UNIV"), @sets.thm("IN_UNIV")]))
  let t1197 = @tactics.subgoal_then(@term_syntax.parse_term("∀ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), normal(UNIV, M) && interpretation((UNIV, UNIV), M) && (∀ v : (Num) -> A, ∀ p : Form, valuation(M, v) && IN(p, (E : (Form) -> Bool)) → holds(M, v, p)) → (∀ a : Form, op_bar_minus(E, a) → (∀ s : Term, ∀ t : Term, a == op_eq_eq_eq(s, t) → (∀ v : (Num) -> A, valuation(M, v) → holds(M, v, op_eq_eq_eq(s, t)))))"), fn(x1195 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1195
    @meson.meson_tac(@list.List([th]))
  })
  let t1194 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_FORALL_IMP_THM"), @theorems.thm("RIGHT_EXISTS_AND_THM"), @theorems.thm("EXISTS_REFL")]))
  let t1193 = @simp.simp_tac(@list.List([@sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY")]))
  let t1231 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@fol.thm("satisfies")]))), t1193), t1194), t1197), @tactics.gen_tac), t1198), @tactics.strip_tac), t1199), t1200), t1201), t1202), t1230)
  thm_store.set("EQLOGIC_SOUND", @tactics.prove(@term_syntax.parse_term("∀ E : (Form) -> Bool, ∀ s : Term, ∀ t : Term, op_bar_minus(E, op_eq_eq_eq(s, t)) → (∀ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), normal(UNIV, M) && interpretation((UNIV, UNIV), M) && satisfies(M, E) → satisfies(M, {op_eq_eq_eq(s, t)}))"), t1231))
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
}
