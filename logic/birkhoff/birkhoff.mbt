// Translated from upstream Logic/birkhoff.ml; edit this file directly.

///|
/// ALL2_SYM
fn step_1() -> Unit raise {
  let t1 = @simp.asm_rewrite_tac(@list.List([@lists.all2()]))
  let t2 = @tactics.then_tac(@tactics.then_tac(@lists.list_induct_tac, @lists.list_induct_tac), t1)
  all2_sym_c.set(@tactics.prove(@term_syntax.parse_term("∀ l1 : List[_], ∀ l2 : List[_], ALL2((P : (_, _) -> Bool), l1, l2) == ALL2((x : _) => (y : _) => P(y, x), l2, l1)"), t2))
}

///|
let all2_sym_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ALL2_SYM")

///|
/// `ALL2_SYM`
pub fn all2_sym() -> @kernel.Thm {
  all2_sym_c.get()
}

///|
/// MAP_EQ_ALL2
fn step_2() -> Unit raise {
  let t5 = @simp.asm_rewrite_tac(@list.List([]))
  let t4 = @tactics.first_assum(@tactics.match_mp_tac)
  let t3 = @simp.asm_simp_tac(@list.List([@lists.all2(), @lists.map(), @lists.cons_11()]))
  let t6 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @lists.list_induct_tac), @lists.list_induct_tac), t3), @tactics.strip_tac), t4), t5)
  map_eq_all2_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (_) -> _, ∀ l1 : List[_], ∀ l2 : List[_], ALL2((x : _) => (y : _) => f(x) == f(y), l1, l2) → MAP(f, l1) == MAP(f, l2)"), t6))
}

///|
let map_eq_all2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MAP_EQ_ALL2")

///|
/// `MAP_EQ_ALL2`
pub fn map_eq_all2() -> @kernel.Thm {
  map_eq_all2_c.get()
}

///|
/// FORMSUBST_EQ
fn step_3() -> Unit raise {
  let t7 = @simp.rewrite_tac(@list.List([@fole.equal_def(), @fol.formsubst(), @lists.map()]))
  formsubst_eq_c.set(@tactics.prove(@term_syntax.parse_term("∀ i : (Num) -> Term, ∀ s : Term, ∀ t : Term, formsubst(i, op_eq_eq_eq(s, t)) == op_eq_eq_eq(termsubst(i, s), termsubst(i, t))"), t7))
}

///|
let formsubst_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FORMSUBST_EQ")

///|
/// `FORMSUBST_EQ`
pub fn formsubst_eq() -> @kernel.Thm {
  formsubst_eq_c.get()
}

///|
/// TERMS_UNIV
fn step_4() -> Unit raise {
  let t14 = @simp.asm_rewrite_tac(@list.List([@sets.in_univ()]))
  let t13 = @tactics.match_mp_tac(@bool.conjunct2(@bool.spec_all(@logic_canon.terms_rules())))
  let t12 = @tactics.repeat_tac(@tactics.strip_tac)
  let t11 = @tactics.conv_tac(@equal.once_depth_conv(@class.eta_conv))
  let t10 = @simp.rewrite_tac(@list.List([@logic_canon.terms_rules()]))
  let t9 = @tactics.match_mp_tac(@fol.term_induct())
  let t8 = @simp.rewrite_tac(@list.List([@sets.in_()]))
  let t15 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_univ(), @sets.extension()])), t8), t9), t10), t11), t12), t13), t14)
  terms_univ_c.set(@tactics.prove(@term_syntax.parse_term("terms(UNIV) == UNIV"), t15))
}

///|
let terms_univ_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TERMS_UNIV")

///|
/// `TERMS_UNIV`
pub fn terms_univ() -> @kernel.Thm {
  terms_univ_c.get()
}

///|
/// FUNCTIONS_UNIV
fn step_5() -> Unit raise {
  let t25 = @simp.rewrite_tac(@list.List([@fol.functions_term(), @sets.in_insert(), @lists.length_replicate()]))
  let t24 = @simp.rewrite_tac(@list.List([@fol.functions_form(), @lists.map(), @fol.list_union(), @sets.union_empty()]))
  let t23 = @tactics.exists_tac(@term_syntax.parse_term("Atom((p : Num), [Fn((f : Num), REPLICATE((n : Num), V((x : Num))))])"))
  let t22 = @simp.rewrite_tac(@list.List([@fol.functions_term(), @sets.in_insert(), @lists.length_replicate()]))
  let t21 = @simp.rewrite_tac(@list.List([@fol.functions_form(), @lists.map(), @fol.list_union(), @sets.union_empty()]))
  let t20 = @tactics.exists_tac(@term_syntax.parse_term("functions_form(Atom((p : Num), [Fn((f : Num), REPLICATE((n : Num), V((x : Num))))]))"))
  let t18 = @term_syntax.parse_term("(n : Num)")
  let t19 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(f : Num)"), t18]))
  let t17 = @simp.once_rewrite_tac(@list.List([@pair.forall_pair_thm()]))
  let t16 = @simp.rewrite_tac(@list.List([@fol.functions(), @sets.in_unions(), @sets.in_elim_thm(), @sets.in_univ()]))
  let t26 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_univ(), @sets.extension()])), t16), t17), t19), t20), t21), t22), t23), t24), t25)
  functions_univ_c.set(@tactics.prove(@term_syntax.parse_term("functions(UNIV) == UNIV"), t26))
}

///|
let functions_univ_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FUNCTIONS_UNIV")

///|
/// `FUNCTIONS_UNIV`
pub fn functions_univ() -> @kernel.Thm {
  functions_univ_c.get()
}

///|
/// PREDICATES_UNIV
fn step_6() -> Unit raise {
  let t34 = @simp.rewrite_tac(@list.List([@fol.predicates_form(), @lists.length_replicate(), @sets.in_insert()]))
  let t33 = @tactics.exists_tac(@term_syntax.parse_term("Atom((p : Num), REPLICATE((n : Num), V((x : Num))))"))
  let t32 = @simp.rewrite_tac(@list.List([@fol.predicates_form(), @lists.length_replicate(), @sets.in_insert()]))
  let t31 = @tactics.exists_tac(@term_syntax.parse_term("predicates_form(Atom((p : Num), REPLICATE((n : Num), V((x : Num)))))"))
  let t29 = @term_syntax.parse_term("(n : Num)")
  let t30 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(p : Num)"), t29]))
  let t28 = @simp.once_rewrite_tac(@list.List([@pair.forall_pair_thm()]))
  let t27 = @simp.rewrite_tac(@list.List([@fol.predicates(), @sets.in_unions(), @sets.in_elim_thm(), @sets.in_univ()]))
  let t35 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_univ(), @sets.extension()])), t27), t28), t30), t31), t32), t33), t34)
  predicates_univ_c.set(@tactics.prove(@term_syntax.parse_term("predicates(UNIV) == UNIV"), t35))
}

///|
let predicates_univ_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PREDICATES_UNIV")

///|
/// `PREDICATES_UNIV`
pub fn predicates_univ() -> @kernel.Thm {
  predicates_univ_c.get()
}

///|
/// LANGUAGE_UNIV
fn step_7() -> Unit raise {
  let t36 = @simp.rewrite_tac(@list.List([@fol.language(), functions_univ(), predicates_univ()]))
  language_univ_c.set(@tactics.prove(@term_syntax.parse_term("language(UNIV) == (UNIV, UNIV)"), t36))
}

///|
let language_univ_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LANGUAGE_UNIV")

///|
/// `LANGUAGE_UNIV`
pub fn language_univ() -> @kernel.Thm {
  language_univ_c.get()
}

///|
/// EQUAL_INJ
fn step_8() -> Unit raise {
  let t37 = @simp.rewrite_tac(@list.List([@fole.equal_def(), @fol.form_inj(), @lists.cons_11()]))
  equal_inj_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, ∀ u : Term, ∀ v : Term, (op_eq_eq_eq(s, t) == op_eq_eq_eq(u, v)) == (s == u && t == v)"), t37))
}

///|
let equal_inj_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EQUAL_INJ")

///|
/// `EQUAL_INJ`
pub fn equal_inj() -> @kernel.Thm {
  equal_inj_c.get()
}

///|
/// EQUAL_INJ_ALT
fn step_9() -> Unit raise {
  let t38 = @simp.rewrite_tac(@list.List([equal_inj(), @theorems.eq_sym_eq()]))
  equal_inj_alt_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, ∀ u : Term, ∀ v : Term, (op_eq_eq_eq(s, t) == op_eq_eq_eq(u, v)) == (u == s && v == t)"), t38))
}

///|
let equal_inj_alt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EQUAL_INJ_ALT")

///|
/// `EQUAL_INJ_ALT`
pub fn equal_inj_alt() -> @kernel.Thm {
  equal_inj_alt_c.get()
}

///|
/// Logic/birkhoff.ml:75
fn step_10() -> Unit raise {
  @printer.parse_as_infix("|-", (11L, "right"))
}

///|
let provable_rules_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("provable_RULES")

///|
/// `provable_RULES`
pub fn provable_rules() -> @kernel.Thm {
  provable_rules_c.get()
}

///|
let provable_induct_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("provable_INDUCT")

///|
/// `provable_INDUCT`
pub fn provable_induct() -> @kernel.Thm {
  provable_induct_c.get()
}

///|
let provable_cases_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("provable_CASES")

///|
/// `provable_CASES`
pub fn provable_cases() -> @kernel.Thm {
  provable_cases_c.get()
}

///|
/// provable_RULES, provable_INDUCT, provable_CASES
fn step_11() -> Unit raise {
  let (provable_rules, provable_induct, provable_cases) = @ind_defs.new_inductive_definition(@term_syntax.parse_term("(∀ s : Term, ∀ t : Term, IN(op_eq_eq_eq(s, t), (E : (Form) -> Bool)) → (op_bar_minus : ((Form) -> Bool, Form) -> Bool)(E, op_eq_eq_eq(s, t))) && (∀ t : Term, op_bar_minus(E, op_eq_eq_eq(t, t))) && (∀ s : Term, ∀ t : Term, op_bar_minus(E, op_eq_eq_eq(s, t)) → op_bar_minus(E, op_eq_eq_eq(t, s))) && (∀ s : Term, ∀ t : Term, ∀ u : Term, op_bar_minus(E, op_eq_eq_eq(s, t)) && op_bar_minus(E, op_eq_eq_eq(t, u)) → op_bar_minus(E, op_eq_eq_eq(s, u))) && (∀ f : Num, ∀ a : List[Term], ∀ b : List[Term], ALL2((l : Term) => (r : Term) => op_bar_minus(E, op_eq_eq_eq(l, r)), a, b) → op_bar_minus(E, op_eq_eq_eq(Fn(f, a), Fn(f, b)))) && (∀ s : Term, ∀ t : Term, ∀ i : (Num) -> Term, op_bar_minus(E, op_eq_eq_eq(s, t)) → op_bar_minus(E, formsubst(i, op_eq_eq_eq(s, t))))"))
  provable_rules_c.set(provable_rules)
  provable_induct_c.set(provable_induct)
  provable_cases_c.set(provable_cases)
}

///|
/// Logic/birkhoff.ml:89
fn step_12() -> Unit raise {
  @printer.parse_as_infix("|--", (11L, "right"))
}

///|
let wcprovable_rules_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("wcprovable_RULES")

///|
/// `wcprovable_RULES`
pub fn wcprovable_rules() -> @kernel.Thm {
  wcprovable_rules_c.get()
}

///|
let wcprovable_induct_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("wcprovable_INDUCT")

///|
/// `wcprovable_INDUCT`
pub fn wcprovable_induct() -> @kernel.Thm {
  wcprovable_induct_c.get()
}

///|
let wcprovable_cases_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("wcprovable_CASES")

///|
/// `wcprovable_CASES`
pub fn wcprovable_cases() -> @kernel.Thm {
  wcprovable_cases_c.get()
}

///|
/// wcprovable_RULES, wcprovable_INDUCT, wcprovable_CASES
fn step_13() -> Unit raise {
  let (wcprovable_rules, wcprovable_induct, wcprovable_cases) = @ind_defs.new_inductive_definition(@term_syntax.parse_term("(∀ s : Term, ∀ t : Term, ∀ i : (Num) -> Term, IN(op_eq_eq_eq(s, t), (E : (Form) -> Bool)) → (op_bar_minus_minus : ((Form) -> Bool, Form) -> Bool)(E, formsubst(i, op_eq_eq_eq(s, t)))) && (∀ s : Term, ∀ t : Term, ∀ i : (Num) -> Term, IN(op_eq_eq_eq(s, t), E) → op_bar_minus_minus(E, formsubst(i, op_eq_eq_eq(t, s)))) && (∀ t : Term, op_bar_minus_minus(E, op_eq_eq_eq(t, t))) && (∀ s : Term, ∀ t : Term, ∀ u : Term, op_bar_minus_minus(E, op_eq_eq_eq(s, t)) && op_bar_minus_minus(E, op_eq_eq_eq(t, u)) → op_bar_minus_minus(E, op_eq_eq_eq(s, u))) && (∀ f : Num, ∀ a : List[Term], ∀ b : List[Term], ALL2((l : Term) => (r : Term) => op_bar_minus_minus(E, op_eq_eq_eq(l, r)), a, b) → op_bar_minus_minus(E, op_eq_eq_eq(Fn(f, a), Fn(f, b))))"))
  wcprovable_rules_c.set(wcprovable_rules)
  wcprovable_induct_c.set(wcprovable_induct)
  wcprovable_cases_c.set(wcprovable_cases)
}

///|
/// WCPROVABLE_SYM
fn step_14() -> Unit raise {
  let t48 = @simp.rewrite_tac(@list.List([wcprovable_rules()]))
  let t47 = @simp.rewrite_tac(@list.List([@equal.gsym(formsubst_eq())]))
  let t46 = @simp.simp_tac(@list.List([equal_inj_alt(), @theorems.left_forall_imp_thm(), @theorems.right_exists_and_thm(), @theorems.left_exists_and_thm(), @theorems.exists_refl()]))
  let t45 = @simp.rewrite_tac(@list.List([formsubst_eq()]))
  let t42 = @simp.rewrite_tac(@list.List([wcprovable_rules()]))
  let t43 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(all2_sym())])), t42)
  let t44 = @list.List([@tactics.all_tac, @tactics.all_tac, @meson.meson_tac(@list.List([wcprovable_rules()])), t43])
  let t41 = @tactics.repeat_tac(@tactics.conj_tac)
  let t40 = @simp.rewrite_tac(@list.List([wcprovable_rules()]))
  let t39 = @simp.simp_tac(@list.List([equal_inj_alt(), @theorems.left_forall_imp_thm(), @theorems.right_exists_and_thm(), @theorems.left_exists_and_thm(), @theorems.exists_refl()]))
  let t49 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(wcprovable_induct())), t39), t40), t41), t44), t45), t46), t47), t48)
  wcprovable_sym_c.set(@tactics.prove(@term_syntax.parse_term("∀ E : (Form) -> Bool, ∀ a : Form, op_bar_minus_minus(E, a) → (∀ s : Term, ∀ t : Term, a == op_eq_eq_eq(s, t) → op_bar_minus_minus(E, op_eq_eq_eq(t, s)))"), t49))
}

///|
let wcprovable_sym_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WCPROVABLE_SYM")

///|
/// `WCPROVABLE_SYM`
pub fn wcprovable_sym() -> @kernel.Thm {
  wcprovable_sym_c.get()
}

///|
/// WCPROVABLE_INST
fn step_15() -> Unit raise {
  let t66 = @simp.simp_tac(@list.List([]))
  let t65 = @tactics.match_mp_tac(@lists.mono_all2())
  let t64 = @tactics.pop_assum(fn(x61 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s62 = @tactics.mp_tac(x61)
    fn(x63 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s62(x63)
    }
  })
  let t60 = @simp.rewrite_tac(@list.List([@lists.all2_map2()]))
  let t59 = @tactics.match_mp_tac(@lib.last(@bool.conjuncts_rule(@bool.spec_all(wcprovable_rules()))))
  let t58 = @simp.rewrite_tac(@list.List([@fol.termsubst()]))
  let t57 = @tactics.repeat_tac(@tactics.strip_tac)
  let t53 = @meson.meson_tac(@list.List([wcprovable_rules()]))
  let t54 = @simp.rewrite_tac(@list.List([wcprovable_rules()]))
  let t55 = @simp.simp_tac(@list.List([@equal.gsym(formsubst_eq()), wcprovable_rules()]))
  let t56 = @list.List([@simp.simp_tac(@list.List([@equal.gsym(formsubst_eq()), wcprovable_rules()])), t55, t54, t53, @tactics.all_tac])
  let t52 = @tactics.repeat_tac(@tactics.conj_tac)
  let t51 = @simp.rewrite_tac(@list.List([@fol.termsubst_termsubst()]))
  let t50 = @simp.simp_tac(@list.List([equal_inj_alt(), @theorems.left_forall_imp_thm(), formsubst_eq(), @theorems.right_exists_and_thm(), @theorems.left_exists_and_thm(), @theorems.exists_refl()]))
  let t67 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(wcprovable_induct())), t50), t51), t52), t56), t57), t58), t59), t60), t64), t65), t66)
  wcprovable_inst_c.set(@tactics.prove(@term_syntax.parse_term("∀ E : (Form) -> Bool, ∀ a : Form, op_bar_minus_minus(E, a) → (∀ i : (Num) -> Term, ∀ s : Term, ∀ t : Term, a == op_eq_eq_eq(s, t) → op_bar_minus_minus(E, formsubst(i, op_eq_eq_eq(s, t))))"), t67))
}

///|
let wcprovable_inst_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WCPROVABLE_INST")

///|
/// `WCPROVABLE_INST`
pub fn wcprovable_inst() -> @kernel.Thm {
  wcprovable_inst_c.get()
}

///|
/// WCPROVABLE_PROVABLE
fn step_16() -> Unit raise {
  let t74 = @meson.meson_tac(@list.List([@fol.formsubst_triv(), provable_rules(), @fole.equal_def()]))
  let t75 = @list.List([@meson.meson_tac(@list.List([@fol.formsubst_triv(), wcprovable_rules(), @fole.equal_def(), wcprovable_sym(), wcprovable_inst()])), t74])
  let t73 = @simp.rewrite_tac(@list.List([provable_rules(), wcprovable_rules()]))
  let t72 = @simp.simp_tac(@list.List([equal_inj_alt(), @theorems.left_forall_imp_thm(), @theorems.right_exists_and_thm(), @theorems.left_exists_and_thm(), @theorems.exists_refl()]))
  let t70 = @tactics.match_mp_tac(wcprovable_induct())
  let t71 = @list.List([@tactics.match_mp_tac(provable_induct()), t70])
  let t76 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.subgoal_then(@term_syntax.parse_term("(∀ a : Form, op_bar_minus((E : (Form) -> Bool), a) → (∀ s : Term, ∀ t : Term, a == op_eq_eq_eq(s, t) → op_bar_minus_minus(E, op_eq_eq_eq(s, t)))) && (∀ a : Form, op_bar_minus_minus(E, a) → (∀ s : Term, ∀ t : Term, a == op_eq_eq_eq(s, t) → op_bar_minus(E, op_eq_eq_eq(s, t))))"), fn(x68 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x68
    @meson.meson_tac(@list.List([th]))
  })), @tactics.conj_tac), t71), t72), t73), t75)
  wcprovable_provable_c.set(@tactics.prove(@term_syntax.parse_term("∀ E : (Form) -> Bool, ∀ s : Term, ∀ t : Term, op_bar_minus_minus(E, op_eq_eq_eq(s, t)) == op_bar_minus(E, op_eq_eq_eq(s, t))"), t76))
}

///|
let wcprovable_provable_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WCPROVABLE_PROVABLE")

///|
/// `WCPROVABLE_PROVABLE`
pub fn wcprovable_provable() -> @kernel.Thm {
  wcprovable_provable_c.get()
}

///|
/// Logic/birkhoff.ml:156
fn step_17() -> Unit raise {
  @printer.parse_as_infix("|---", (11L, "right"))
}

///|
/// Logic/birkhoff.ml:157
fn step_18() -> Unit raise {
  @printer.parse_as_infix("|--_axiom", (11L, "right"))
}

///|
/// Logic/birkhoff.ml:158
fn step_19() -> Unit raise {
  @printer.parse_as_infix("|--_cong", (11L, "right"))
}

///|
/// Logic/birkhoff.ml:159
fn step_20() -> Unit raise {
  @printer.parse_as_infix("|--_achain", (11L, "right"))
}

///|
/// Logic/birkhoff.ml:160
fn step_21() -> Unit raise {
  @printer.parse_as_infix("|--_cchain", (11L, "right"))
}

///|
let aprovable_rules_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("aprovable_RULES")

///|
/// `aprovable_RULES`
pub fn aprovable_rules() -> @kernel.Thm {
  aprovable_rules_c.get()
}

///|
let aprovable_induct_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("aprovable_INDUCT")

///|
/// `aprovable_INDUCT`
pub fn aprovable_induct() -> @kernel.Thm {
  aprovable_induct_c.get()
}

///|
let aprovable_cases_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("aprovable_CASES")

///|
/// `aprovable_CASES`
pub fn aprovable_cases() -> @kernel.Thm {
  aprovable_cases_c.get()
}

///|
/// aprovable_RULES, aprovable_INDUCT, aprovable_CASES
fn step_22() -> Unit raise {
  let (aprovable_rules, aprovable_induct, aprovable_cases) = @ind_defs.new_inductive_definition(@term_syntax.parse_term("(∀ s : Term, ∀ t : Term, ∀ i : (Num) -> Term, IN(op_eq_eq_eq(s, t), (E : (Form) -> Bool)) → (op_bar_minus_minus_us_axiom : ((Form) -> Bool, Form) -> Bool)(E, formsubst(i, op_eq_eq_eq(s, t)))) && (∀ s : Term, ∀ t : Term, ∀ i : (Num) -> Term, IN(op_eq_eq_eq(s, t), E) → op_bar_minus_minus_us_axiom(E, formsubst(i, op_eq_eq_eq(t, s))))"))
  aprovable_rules_c.set(aprovable_rules)
  aprovable_induct_c.set(aprovable_induct)
  aprovable_cases_c.set(aprovable_cases)
}

///|
let cprovable_rules_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cprovable_RULES")

///|
/// `cprovable_RULES`
pub fn cprovable_rules() -> @kernel.Thm {
  cprovable_rules_c.get()
}

///|
let cprovable_induct_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cprovable_INDUCT")

///|
/// `cprovable_INDUCT`
pub fn cprovable_induct() -> @kernel.Thm {
  cprovable_induct_c.get()
}

///|
let cprovable_cases_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cprovable_CASES")

///|
/// `cprovable_CASES`
pub fn cprovable_cases() -> @kernel.Thm {
  cprovable_cases_c.get()
}

///|
/// cprovable_RULES, cprovable_INDUCT, cprovable_CASES
fn step_23() -> Unit raise {
  let (cprovable_rules, cprovable_induct, cprovable_cases) = @ind_defs.new_inductive_definition(@term_syntax.parse_term("(∀ s : Term, ∀ t : Term, op_bar_minus_minus_us_axiom((E : (Form) -> Bool), op_eq_eq_eq(s, t)) → (op_bar_minus_minus_us_achain : ((Form) -> Bool, Form) -> Bool)(E, op_eq_eq_eq(s, t))) && (∀ s : Term, ∀ t : Term, (op_bar_minus_minus_us_cong : ((Form) -> Bool, Form) -> Bool)(E, op_eq_eq_eq(s, t)) → (op_bar_minus_minus_us_cchain : ((Form) -> Bool, Form) -> Bool)(E, op_eq_eq_eq(s, t))) && (∀ s : Term, ∀ t : Term, ∀ u : Term, op_bar_minus_minus_us_axiom(E, op_eq_eq_eq(s, t)) && (op_bar_minus_minus_minus : ((Form) -> Bool, Form) -> Bool)(E, op_eq_eq_eq(t, u)) → op_bar_minus_minus_us_achain(E, op_eq_eq_eq(s, u))) && (∀ s : Term, ∀ t : Term, ∀ u : Term, op_bar_minus_minus_us_cong(E, op_eq_eq_eq(s, t)) && op_bar_minus_minus_us_achain(E, op_eq_eq_eq(t, u)) → op_bar_minus_minus_us_cchain(E, op_eq_eq_eq(s, u))) && (∀ f : Num, ∀ a : List[Term], ∀ b : List[Term], ALL2((l : Term) => (r : Term) => op_bar_minus_minus_minus(E, op_eq_eq_eq(l, r)), a, b) → op_bar_minus_minus_us_cong(E, op_eq_eq_eq(Fn(f, a), Fn(f, b)))) && (∀ s : Term, ∀ t : Term, s == t || op_bar_minus_minus_us_achain(E, op_eq_eq_eq(s, t)) || op_bar_minus_minus_us_cchain(E, op_eq_eq_eq(s, t)) → op_bar_minus_minus_minus(E, op_eq_eq_eq(s, t)))"))
  cprovable_rules_c.set(cprovable_rules)
  cprovable_induct_c.set(cprovable_induct)
  cprovable_cases_c.set(cprovable_cases)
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
  let t214 = @simp.rewrite_tac(@list.List([@lists.all2()]))
  let t211 = @term_syntax.parse_term("(a : List[Term])")
  let t212 = @term_syntax.parse_term("(b : List[Term])")
  let t213 = @tactics.map_every(fn(x209 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let t_1 = x209
    @tactics.spec_tac(t_1, t_1)
  }, @list.List([@term_syntax.parse_term("(c : List[Term])"), t212, t211]))
  let t208 = @simp.rewrite_tac(@list.List([@theorems.imp_imp()]))
  let t206 = @term_syntax.parse_term("ALL2((l : Term) => (r : Term) => op_bar_minus_minus_minus((E : (Form) -> Bool), op_eq_eq_eq(l, r)), (b : List[Term]), (c : List[Term]))")
  let t207 = @tactics.map_every(fn(x203 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s204 = @tactics.undisch_tac(x203)
    fn(x205 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s204(x205)
    }
  }, @list.List([@term_syntax.parse_term("ALL2((l : Term) => (r : Term) => ∀ u : Term, op_bar_minus_minus_minus((E : (Form) -> Bool), op_eq_eq_eq(r, u)) → op_bar_minus_minus_minus(E, op_eq_eq_eq(l, u)), (a : List[Term]), (b : List[Term]))"), t206]))
  let t202 = @tactics.match_mp_tac(@lib.el(4, @bool.conjuncts_rule(@bool.spec_all(cprovable_rules()))))
  let t201 = @simp.asm_rewrite_tac(@list.List([]))
  let t200 = @tactics.exists_tac(@term_syntax.parse_term("Fn((f : Num), (c : List[Term]))"))
  let t199 = @tactics.match_mp_tac(@lib.el(3, @bool.conjuncts_rule(@bool.spec_all(cprovable_rules()))))
  let t198 = @tactics.match_mp_tac(@lib.el(5, @bool.conjuncts_rule(@bool.spec_all(cprovable_rules()))))
  let t197 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x193 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x190 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s191 = @tactics.subst_all_tac(x190)
      fn(x192 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s191(x192)
      }
    })(@equal.sym(x193))
  }, fn(x194 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s195 = @tactics.assume_tac(x194)
    fn(x196 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s195(x196)
    }
  }))
  let t189 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t187 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t185 = @simp.simp_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) && (c : Bool) → (d : Bool)) == (a → b → c → d)"))]))
  let t184 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.conj_assoc())]))
  let t183 = @tactics.x_gen_tac(@term_syntax.parse_term("(c : List[Term])"))
  let t182 = @simp.rewrite_tac(@list.List([equal_inj_alt(), @fol.term_inj(), @theorems.left_imp_exists_thm()]))
  let t181 = @simp.gen_rewrite_tac(fn(x178 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s179 = @equal.land_conv(x178)
    fn(x180 : @kernel.Term) -> @kernel.Thm raise {
      s179(x180)
    }
  }, @list.List([cprovable_cases()]))
  let t176 = @tactics.conjuncts_then2(fn(x170 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s171 = @tactics.mp_tac(x170)
    fn(x172 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s171(x172)
    }
  }, fn(x173 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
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
  let t161 = @simp.rewrite_tac(@list.List([@lists.all2()]))
  let t158 = @term_syntax.parse_term("(a : List[Term])")
  let t159 = @term_syntax.parse_term("(b : List[Term])")
  let t160 = @tactics.map_every(fn(x156 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let t = x156
    @tactics.spec_tac(t, t)
  }, @list.List([@term_syntax.parse_term("(c : List[Term])"), t159, t158]))
  let t155 = @simp.rewrite_tac(@list.List([@theorems.imp_imp()]))
  let t153 = @term_syntax.parse_term("ALL2((l : Term) => (r : Term) => op_bar_minus_minus_minus((E : (Form) -> Bool), op_eq_eq_eq(l, r)), (b : List[Term]), (c : List[Term]))")
  let t154 = @tactics.map_every(fn(x150 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s151 = @tactics.undisch_tac(x150)
    fn(x152 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s151(x152)
    }
  }, @list.List([@term_syntax.parse_term("ALL2((l : Term) => (r : Term) => ∀ u : Term, op_bar_minus_minus_minus((E : (Form) -> Bool), op_eq_eq_eq(r, u)) → op_bar_minus_minus_minus(E, op_eq_eq_eq(l, u)), (a : List[Term]), (b : List[Term]))"), t153]))
  let t149 = @tactics.match_mp_tac(@lib.el(4, @bool.conjuncts_rule(@bool.spec_all(cprovable_rules()))))
  let t148 = @tactics.match_mp_tac(@lib.el(1, @bool.conjuncts_rule(@bool.spec_all(cprovable_rules()))))
  let t147 = @tactics.match_mp_tac(@lib.el(5, @bool.conjuncts_rule(@bool.spec_all(cprovable_rules()))))
  let t146 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x142 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x139 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s140 = @tactics.subst1_tac(x139)
      fn(x141 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s140(x141)
      }
    })(@equal.sym(x142))
  }, fn(x143 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s144 = @tactics.assume_tac(x143)
    fn(x145 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s144(x145)
    }
  }))
  let t138 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t136 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t134 = @simp.simp_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) && (c : Bool) → (d : Bool)) == (a → b → c → d)"))]))
  let t133 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.conj_assoc())]))
  let t132 = @tactics.x_gen_tac(@term_syntax.parse_term("(c : List[Term])"))
  let t131 = @simp.rewrite_tac(@list.List([equal_inj_alt(), @fol.term_inj(), @theorems.left_imp_exists_thm()]))
  let t169 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x128 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s129 = @equal.land_conv(x128)
    fn(x130 : @kernel.Term) -> @kernel.Thm raise {
      s129(x130)
    }
  }, @list.List([cprovable_cases()])), t131), @tactics.gen_tac), @tactics.gen_tac), t132), t133), t134), t136), t138), t146), t147), @tactics.disj2_tac), @tactics.disj2_tac), t148), t149), t154), t155), t160), @lists.list_induct_tac), @lists.list_induct_tac), @lists.list_induct_tac), t161), t162), t163), t164), t168), @tactics.all_tac])
  let t127 = @tactics.disch_then(@tactics.disj_cases_then(fn(x124 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s125 = @tactics.mp_tac(x124)
    fn(x126 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s125(x126)
    }
  }))
  let t123 = @simp.rewrite_tac(@list.List([@theorems.left_exists_and_thm(), @theorems.right_exists_and_thm(), @theorems.exists_refl()]))
  let t122 = @simp.rewrite_tac(@list.List([@class.not_imp(), @theorems.left_exists_and_thm()]))
  let t121 = @simp.simp_tac(@list.List([]))
  let t120 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool)) == !(a → !b)"))]))
  let t119 = @simp.rewrite_tac(@list.List([equal_inj_alt()]))
  let t116 = @simp.gen_rewrite_rule(fn(x115 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x115
  }, @list.List([cprovable_cases()]))
  let t118 = @tactics.first_x_assum(fn(x117 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x112 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s113 = @tactics.mp_tac(x112)
      fn(x114 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s113(x114)
      }
    })(t116(x117))
  })
  let t110 = @simp.asm_simp_tac(@list.List([cprovable_rules()]))
  let t109 = @tactics.exists_tac(@term_syntax.parse_term("Fn((f : Num), (b : List[Term]))"))
  let t108 = @tactics.match_mp_tac(@lib.el(3, @bool.conjuncts_rule(@bool.spec_all(cprovable_rules()))))
  let t111 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@lib.el(5, @bool.conjuncts_rule(@bool.spec_all(cprovable_rules())))), @tactics.disj2_tac), @tactics.disj2_tac), t108), t109), t110), @tactics.all_tac])
  let t107 = @tactics.disch_then(@tactics.disj_cases_tac)
  let t105 = @simp.asm_rewrite_tac(@list.List([]))
  let t104 = @tactics.match_mp_tac(@lib.el(4, @bool.conjuncts_rule(@bool.spec_all(cprovable_rules()))))
  let t103 = @tactics.match_mp_tac(@lib.el(1, @bool.conjuncts_rule(@bool.spec_all(cprovable_rules()))))
  let t102 = @tactics.match_mp_tac(@lib.el(5, @bool.conjuncts_rule(@bool.spec_all(cprovable_rules()))))
  let t106 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x101 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x98 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s99 = @tactics.subst1_tac(x98)
      fn(x100 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s99(x100)
      }
    })(@equal.sym(x101))
  }), t102), @tactics.disj2_tac), @tactics.disj2_tac), t103), t104), t105), @tactics.all_tac])
  let t97 = @tactics.disch_then(@tactics.disj_cases_then(fn(x94 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s95 = @tactics.mp_tac(x94)
    fn(x96 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s95(x96)
    }
  }))
  let t93 = @simp.rewrite_tac(@list.List([@theorems.left_exists_and_thm(), @theorems.right_exists_and_thm(), @theorems.exists_refl()]))
  let t92 = @simp.rewrite_tac(@list.List([@class.not_imp(), @theorems.left_exists_and_thm()]))
  let t91 = @simp.simp_tac(@list.List([]))
  let t90 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool)) == !(a → !b)"))]))
  let t89 = @simp.rewrite_tac(@list.List([equal_inj_alt()]))
  let t88 = @simp.gen_rewrite_tac(fn(x85 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s86 = @equal.land_conv(x85)
    fn(x87 : @kernel.Term) -> @kernel.Thm raise {
      s86(x87)
    }
  }, @list.List([cprovable_cases()]))
  let t84 = @tactics.x_gen_tac(@term_syntax.parse_term("(u : Term)"))
  let t83 = @simp.asm_simp_tac(@list.List([cprovable_rules()]))
  let t82 = @tactics.repeat_tac(@tactics.gen_tac)
  let t81 = @simp.simp_tac(@list.List([wcprovable_rules()]))
  let t80 = @simp.rewrite_tac(@list.List([@equal.gsym(@lists.and_all2())]))
  let t79 = @tactics.repeat_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@meson.meson_tac(@list.List([formsubst_eq(), wcprovable_rules(), cprovable_rules(), aprovable_rules()])), @tactics.all_tac])))
  let t78 = @simp.rewrite_tac(@list.List([wcprovable_rules()]))
  let t77 = @simp.simp_tac(@list.List([equal_inj_alt(), @theorems.left_forall_imp_thm(), @theorems.right_exists_and_thm(), @theorems.left_exists_and_thm(), @theorems.exists_refl()]))
  let t222 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(wcprovable_induct())), t77), t78), t79), t80), t81), t82), @tactics.strip_tac), t83), t84), t88), t89), t90), t91), t92), t93), t97), t106), t107), t111), t118), t119), t120), t121), t122), t123), t127), t169), t177), t181), t182), @tactics.gen_tac), @tactics.gen_tac), t183), t184), t185), t187), t189), t197), t198), @tactics.disj2_tac), @tactics.disj2_tac), t199), t200), t201), t202), t207), t208), t213), @lists.list_induct_tac), @lists.list_induct_tac), @lists.list_induct_tac), t214), t215), t216), t217), t221)
  cprovable_provable_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ E : (Form) -> Bool, ∀ a : Form, op_bar_minus_minus(E, a) → op_bar_minus_minus(E, a) && op_bar_minus_minus_minus(E, a) && (∀ u : Term, ∀ s : Term, ∀ t : Term, a == op_eq_eq_eq(s, t) → op_bar_minus_minus_minus(E, op_eq_eq_eq(t, u)) → op_bar_minus_minus_minus(E, op_eq_eq_eq(s, u)))"), t222))
}

///|
let cprovable_provable_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CPROVABLE_PROVABLE_LEMMA")

///|
/// `CPROVABLE_PROVABLE_LEMMA`
pub fn cprovable_provable_lemma() -> @kernel.Thm {
  cprovable_provable_lemma_c.get()
}

///|
/// CPROVABLE_PROVABLE
fn step_25() -> Unit raise {
  let t236 = @meson.meson_tac(@list.List([provable_rules(), formsubst_eq()]))
  let t235 = @simp.simp_tac(@list.List([]))
  let t234 = @simp.rewrite_tac(@list.List([formsubst_eq(), equal_inj_alt()]))
  let t233 = @tactics.match_mp_tac(aprovable_induct())
  let t232 = @tactics.subgoal_then(@term_syntax.parse_term("∀ a : Form, op_bar_minus_minus_us_axiom((E : (Form) -> Bool), a) → (∀ s : Term, ∀ t : Term, a == op_eq_eq_eq(s, t) → op_bar_minus(E, op_eq_eq_eq(s, t)))"), fn(x230 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x230
    @meson.meson_tac(@list.List([th_1, provable_rules()]))
  })
  let t229 = @simp.rewrite_tac(@list.List([provable_rules()]))
  let t228 = @simp.simp_tac(@list.List([equal_inj_alt(), @theorems.left_forall_imp_thm(), @theorems.right_exists_and_thm(), @theorems.left_exists_and_thm(), @theorems.exists_refl()]))
  let t227 = @tactics.match_mp_tac(cprovable_induct())
  let t226 = @tactics.subgoal_then(@term_syntax.parse_term("(∀ a : Form, op_bar_minus_minus_us_achain((E : (Form) -> Bool), a) → (∀ s : Term, ∀ t : Term, a == op_eq_eq_eq(s, t) → op_bar_minus(E, op_eq_eq_eq(s, t)))) && (∀ a : Form, op_bar_minus_minus_us_cchain(E, a) → (∀ s : Term, ∀ t : Term, a == op_eq_eq_eq(s, t) → op_bar_minus(E, op_eq_eq_eq(s, t)))) && (∀ a : Form, op_bar_minus_minus_us_cong(E, a) → (∀ s : Term, ∀ t : Term, a == op_eq_eq_eq(s, t) → op_bar_minus(E, op_eq_eq_eq(s, t)))) && (∀ a : Form, op_bar_minus_minus_minus(E, a) → (∀ s : Term, ∀ t : Term, a == op_eq_eq_eq(s, t) → op_bar_minus(E, op_eq_eq_eq(s, t))))"), fn(x224 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x224
    @meson.meson_tac(@list.List([th]))
  })
  let t223 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([cprovable_provable_lemma(), wcprovable_provable()]))])
  let t237 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.eq_tac), t223), t226), t227), t228), t229), t232), t233), t234), t235), t236)
  cprovable_provable_c.set(@tactics.prove(@term_syntax.parse_term("∀ E : (Form) -> Bool, ∀ s : Term, ∀ t : Term, op_bar_minus_minus_minus(E, op_eq_eq_eq(s, t)) == op_bar_minus(E, op_eq_eq_eq(s, t))"), t237))
}

///|
let cprovable_provable_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CPROVABLE_PROVABLE")

///|
/// `CPROVABLE_PROVABLE`
pub fn cprovable_provable() -> @kernel.Thm {
  cprovable_provable_c.get()
}

///|
/// subterms
fn step_26() -> Unit raise {
  let t238 = @term_syntax.parse_term("(subterms : (Term, Term) -> Bool)(V((x : Num))) == {V(x)} && subterms(Fn((f : Num), (args : List[Term]))) == INSERT(Fn(f, args), LIST_UNION(MAP(subterms, args)))")
  subterms_c.set(@recursion.new_recursive_definition(@fol.term_recursion())(t238))
}

///|
let subterms_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("subterms")

///|
/// `subterms`
pub fn subterms() -> @kernel.Thm {
  subterms_c.get()
}

///|
/// subtermsa
fn step_27() -> Unit raise {
  let t239 = @term_syntax.parse_term("(subtermsa : (Form, Term) -> Bool)(Atom((P : Num), (args : List[Term]))) == LIST_UNION(MAP(subterms, args))")
  subtermsa_c.set(@recursion.new_recursive_definition(@fol.form_recursion())(t239))
}

///|
let subtermsa_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("subtermsa")

///|
/// `subtermsa`
pub fn subtermsa() -> @kernel.Thm {
  subtermsa_c.get()
}

///|
/// subtermss
fn step_28() -> Unit raise {
  subtermss_c.set(@pair.new_definition(@term_syntax.parse_term("(subtermss : ((Form) -> Bool, Term) -> Bool)((E : (Form) -> Bool)) == UNIONS({subtermsa((p : Form)) | IN(p, E)})")))
}

///|
let subtermss_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("subtermss")

///|
/// `subtermss`
pub fn subtermss() -> @kernel.Thm {
  subtermss_c.get()
}

///|
/// SUBTERMS_REFL
fn step_29() -> Unit raise {
  let t240 = @simp.rewrite_tac(@list.List([subterms(), @sets.in_insert()]))
  let t241 = @tactics.then_tac(@tactics.match_mp_tac(@fol.term_induct()), t240)
  subterms_refl_c.set(@tactics.prove(@term_syntax.parse_term("∀ t : Term, IN(t, subterms(t))"), t241))
}

///|
let subterms_refl_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SUBTERMS_REFL")

///|
/// `SUBTERMS_REFL`
pub fn subterms_refl() -> @kernel.Thm {
  subterms_refl_c.get()
}

///|
/// esubterms
fn step_30() -> Unit raise {
  esubterms_c.set(@pair.new_definition(@term_syntax.parse_term("(esubterms : ((Form) -> Bool, Term, Term, Term) -> Bool)((E : (Form) -> Bool), (s : Term), (t : Term)) == subtermss(INSERT(op_eq_eq_eq(s, t), {formsubst(i, p) | i : (Num) -> Term, p : Form | IN(p, E)}))")))
}

///|
let esubterms_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("esubterms")

///|
/// `esubterms`
pub fn esubterms() -> @kernel.Thm {
  esubterms_c.get()
}

///|
/// Logic/birkhoff.ml:312
fn step_31() -> Unit raise {
  @printer.parse_as_infix("|----", (11L, "right"))
}

///|
/// Logic/birkhoff.ml:313
fn step_32() -> Unit raise {
  @printer.parse_as_infix("|--_scong", (11L, "right"))
}

///|
/// Logic/birkhoff.ml:314
fn step_33() -> Unit raise {
  @printer.parse_as_infix("|--_sachain", (11L, "right"))
}

///|
/// Logic/birkhoff.ml:315
fn step_34() -> Unit raise {
  @printer.parse_as_infix("|--_scchain", (11L, "right"))
}

///|
let scprovable_rules_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("scprovable_RULES")

///|
/// `scprovable_RULES`
pub fn scprovable_rules() -> @kernel.Thm {
  scprovable_rules_c.get()
}

///|
let scprovable_induct_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("scprovable_INDUCT")

///|
/// `scprovable_INDUCT`
pub fn scprovable_induct() -> @kernel.Thm {
  scprovable_induct_c.get()
}

///|
let scprovable_cases_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("scprovable_CASES")

///|
/// `scprovable_CASES`
pub fn scprovable_cases() -> @kernel.Thm {
  scprovable_cases_c.get()
}

///|
/// scprovable_RULES, scprovable_INDUCT, scprovable_CASES
fn step_35() -> Unit raise {
  let (scprovable_rules, scprovable_induct, scprovable_cases) = @ind_defs.new_inductive_definition(@term_syntax.parse_term("(∀ s : Term, ∀ t : Term, op_bar_minus_minus_us_axiom((E : (Form) -> Bool), op_eq_eq_eq(s, t)) → (op_bar_minus_minus_us_sachain : ((Form) -> Bool, Form) -> Bool)(E, op_eq_eq_eq(s, t))) && (∀ s : Term, ∀ t : Term, (op_bar_minus_minus_us_scong : ((Form) -> Bool, Form) -> Bool)(E, op_eq_eq_eq(s, t)) → (op_bar_minus_minus_us_scchain : ((Form) -> Bool, Form) -> Bool)(E, op_eq_eq_eq(s, t))) && (∀ s : Term, ∀ t : Term, ∀ u : Term, op_bar_minus_minus_us_axiom(E, op_eq_eq_eq(s, t)) && (op_bar_minus_minus_minus_minus : ((Form) -> Bool, Form) -> Bool)(E, op_eq_eq_eq(t, u)) && IN(t, esubterms(E, s, u)) → op_bar_minus_minus_us_sachain(E, op_eq_eq_eq(s, u))) && (∀ s : Term, ∀ t : Term, ∀ u : Term, op_bar_minus_minus_us_scong(E, op_eq_eq_eq(s, t)) && op_bar_minus_minus_us_sachain(E, op_eq_eq_eq(t, u)) && IN(t, esubterms(E, s, u)) → op_bar_minus_minus_us_scchain(E, op_eq_eq_eq(s, u))) && (∀ f : Num, ∀ a : List[Term], ∀ b : List[Term], ALL2((l : Term) => (r : Term) => op_bar_minus_minus_minus_minus(E, op_eq_eq_eq(l, r)), a, b) → op_bar_minus_minus_us_scong(E, op_eq_eq_eq(Fn(f, a), Fn(f, b)))) && (∀ s : Term, ∀ t : Term, s == t || op_bar_minus_minus_us_sachain(E, op_eq_eq_eq(s, t)) || op_bar_minus_minus_us_scchain(E, op_eq_eq_eq(s, t)) → op_bar_minus_minus_minus_minus(E, op_eq_eq_eq(s, t)))"))
  scprovable_rules_c.set(scprovable_rules)
  scprovable_induct_c.set(scprovable_induct)
  scprovable_cases_c.set(scprovable_cases)
}

///|
/// ESUBTERMS_TRIVIAL_L
fn step_36() -> Unit raise {
  let t247 = @simp.rewrite_tac(@list.List([@sets.union_empty()]))
  let t246 = @simp.rewrite_tac(@list.List([subtermsa(), @fole.equal_def(), @lists.map(), @fol.list_union()]))
  let t245 = @tactics.exists_tac(@term_syntax.parse_term("op_eq_eq_eq((s : Term), (t : Term))"))
  let t244 = @simp.asm_rewrite_tac(@list.List([@sets.in_union()]))
  let t243 = @tactics.exists_tac(@term_syntax.parse_term("UNION(subterms((s : Term)), subterms((t : Term)))"))
  let t242 = @tactics.repeat_tac(@tactics.strip_tac)
  let t248 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([esubterms(), subtermss(), @sets.in_unions(), @sets.in_insert(), @sets.in_elim_thm()])), t242), t243), t244), t245), t246), t247)
  esubterms_trivial_l_c.set(@tactics.prove(@term_syntax.parse_term("∀ u : Term, IN(u, subterms((s : Term))) → IN(u, esubterms((E : (Form) -> Bool), s, (t : Term)))"), t248))
}

///|
let esubterms_trivial_l_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ESUBTERMS_TRIVIAL_L")

///|
/// `ESUBTERMS_TRIVIAL_L`
pub fn esubterms_trivial_l() -> @kernel.Thm {
  esubterms_trivial_l_c.get()
}

///|
/// ESUBTERMS_TRIVIAL_R
fn step_37() -> Unit raise {
  let t254 = @simp.rewrite_tac(@list.List([@sets.union_empty()]))
  let t253 = @simp.rewrite_tac(@list.List([subtermsa(), @fole.equal_def(), @lists.map(), @fol.list_union()]))
  let t252 = @tactics.exists_tac(@term_syntax.parse_term("op_eq_eq_eq((s : Term), (t : Term))"))
  let t251 = @simp.asm_rewrite_tac(@list.List([@sets.in_union()]))
  let t250 = @tactics.exists_tac(@term_syntax.parse_term("UNION(subterms((s : Term)), subterms((t : Term)))"))
  let t249 = @tactics.repeat_tac(@tactics.strip_tac)
  let t255 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([esubterms(), subtermss(), @sets.in_unions(), @sets.in_insert(), @sets.in_elim_thm()])), t249), t250), t251), t252), t253), t254)
  esubterms_trivial_r_c.set(@tactics.prove(@term_syntax.parse_term("∀ u : Term, IN(u, subterms((t : Term))) → IN(u, esubterms((E : (Form) -> Bool), (s : Term), t))"), t255))
}

///|
let esubterms_trivial_r_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ESUBTERMS_TRIVIAL_R")

///|
/// `ESUBTERMS_TRIVIAL_R`
pub fn esubterms_trivial_r() -> @kernel.Thm {
  esubterms_trivial_r_c.get()
}

///|
/// SCPROVABLE_SUBTERMS
fn step_38() -> Unit raise {
  let t271 = @meson.meson_tac(@list.List([@sets.in_union(), subterms_refl()]))
  let t270 = @simp.rewrite_tac(@list.List([subtermsa(), @fole.equal_def(), @lists.map(), @fol.list_union(), @sets.union_empty()]))
  let t269 = @simp.rewrite_tac(@list.List([subtermsa(), formsubst_eq()]))
  let t268 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t267 = @tactics.exists_tac(@term_syntax.parse_term("subtermsa(formsubst((i : (Num) -> Term), op_eq_eq_eq((s : Term), (t : Term))))"))
  let t272 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([esubterms(), subtermss(), @sets.in_unions(), @sets.in_elim_thm(), @sets.in_insert()])), t267), @tactics.conj_tac), t268), t269), t270), t271)
  let t266 = @simp.asm_rewrite_tac(@list.List([]))
  let t265 = @tactics.repeat_tac(@tactics.strip_tac)
  let t264 = @simp.asm_rewrite_tac(@list.List([formsubst_eq(), equal_inj_alt()]))
  let t263 = @simp.once_rewrite_tac(@list.List([aprovable_cases()]))
  let t262 = @tactics.subgoal_then(@term_syntax.parse_term("∀ a : Form, op_bar_minus_minus_us_axiom((E : (Form) -> Bool), a) → (∀ s : Term, ∀ t : Term, a == op_eq_eq_eq(s, t) → (∀ u : Term, ∀ v : Term, IN(s, esubterms(E, u, v))))"), fn(x259 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x259
    let t261 = @meson.asm_meson_tac(@list.List([th]))
    @tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @simp.asm_rewrite_tac(@list.List([equal_inj_alt()]))), t261)
  })
  let t273 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.gen_rewrite_tac(fn(x256 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s257 = @equal.land_conv(x256)
    fn(x258 : @kernel.Term) -> @kernel.Thm raise {
      s257(x258)
    }
  }, @list.List([scprovable_cases()]))), t262), @tactics.gen_tac), t263), @tactics.strip_tac), t264), t265), t266), t272)
  scprovable_subterms_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Form, op_bar_minus_minus_us_sachain((E : (Form) -> Bool), a) → (∀ s : Term, ∀ t : Term, a == op_eq_eq_eq(s, t) → (∀ u : Term, ∀ v : Term, IN(s, esubterms(E, u, v))))"), t273))
}

///|
let scprovable_subterms_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SCPROVABLE_SUBTERMS")

///|
/// `SCPROVABLE_SUBTERMS`
pub fn scprovable_subterms() -> @kernel.Thm {
  scprovable_subterms_c.get()
}

///|
/// SCPROVABLE_CPROVABLE_LEMMA
fn step_39() -> Unit raise {
  let t308 = @meson.asm_meson_tac(@list.List([scprovable_subterms()]))
  let t307 = @simp.asm_rewrite_tac(@list.List([]))
  let t306 = @tactics.exists_tac(@term_syntax.parse_term("(t : Term)"))
  let t305 = @tactics.match_mp_tac(@lib.el(3, @bool.conjuncts_rule(@bool.spec_all(scprovable_rules()))))
  let t302 = @meson.meson_tac(@list.List([@sets.in_union(), subterms_refl()]))
  let t301 = @simp.rewrite_tac(@list.List([subtermsa(), @fole.equal_def(), @lists.map(), @fol.list_union(), @sets.union_empty()]))
  let t300 = @simp.rewrite_tac(@list.List([subtermsa(), formsubst_eq()]))
  let t299 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t298 = @tactics.exists_tac(@term_syntax.parse_term("subtermsa(formsubst((i : (Num) -> Term), op_eq_eq_eq((v : Term), (w : Term))))"))
  let t297 = @simp.rewrite_tac(@list.List([esubterms(), subtermss(), @sets.in_unions(), @sets.in_elim_thm(), @sets.in_insert()]))
  let t296 = @simp.asm_rewrite_tac(@list.List([]))
  let t295 = @tactics.disch_then(fn(x294 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.strip_assume_tac(@equal.gsym(x294))
  })
  let t291 = @term_syntax.parse_term("(i : (Num) -> Term)")
  let t292 = @term_syntax.parse_term("(w : Term)")
  let t293 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(v : Term)"), t292, t291]))
  let t303 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.left_imp_exists_thm()])), t293), t295), t296), t297), t298), @tactics.conj_tac), t299), t300), t301), t302)
  let t290 = @tactics.disch_then(@tactics.repeat_tcl(@tactics.disj_cases_then)(fn(x287 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s288 = @tactics.mp_tac(x287)
    fn(x289 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s288(x289)
    }
  }))
  let t286 = @simp.rewrite_tac(@list.List([formsubst_eq(), equal_inj_alt()]))
  let t283 = @simp.gen_rewrite_rule(fn(x282 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x282
  }, @list.List([aprovable_cases()]))
  let t285 = @tactics.first_x_assum(fn(x284 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x279 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s280 = @tactics.mp_tac(x279)
      fn(x281 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s280(x281)
      }
    })(t283(x284))
  })
  let t278 = @simp.asm_rewrite_tac(@list.List([]))
  let t277 = @tactics.exists_tac(@term_syntax.parse_term("(t : Term)"))
  let t304 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@lib.el(2, @bool.conjuncts_rule(@bool.spec_all(scprovable_rules())))), t277), t278), t285), t286), t290), t303), @tactics.all_tac])
  let t276 = @tactics.repeat_tac(@tactics.strip_tac)
  let t275 = @simp.rewrite_tac(@list.List([scprovable_rules()]))
  let t274 = @simp.simp_tac(@list.List([equal_inj_alt(), @theorems.left_forall_imp_thm(), @theorems.right_exists_and_thm(), @theorems.left_exists_and_thm(), @theorems.exists_refl()]))
  let t309 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(cprovable_induct()), t274), t275), t276), t304), t305), t306), t307), t308)
  scprovable_cprovable_lemma_c.set(@tactics.prove(@term_syntax.parse_term("(∀ a : Form, op_bar_minus_minus_us_achain((E : (Form) -> Bool), a) → (∀ s : Term, ∀ t : Term, a == op_eq_eq_eq(s, t) → op_bar_minus_minus_us_sachain(E, op_eq_eq_eq(s, t)))) && (∀ a : Form, op_bar_minus_minus_us_cchain(E, a) → (∀ s : Term, ∀ t : Term, a == op_eq_eq_eq(s, t) → op_bar_minus_minus_us_scchain(E, op_eq_eq_eq(s, t)))) && (∀ a : Form, op_bar_minus_minus_us_cong(E, a) → (∀ s : Term, ∀ t : Term, a == op_eq_eq_eq(s, t) → op_bar_minus_minus_us_scong(E, op_eq_eq_eq(s, t)))) && (∀ a : Form, op_bar_minus_minus_minus(E, a) → (∀ s : Term, ∀ t : Term, a == op_eq_eq_eq(s, t) → op_bar_minus_minus_minus_minus(E, op_eq_eq_eq(s, t))))"), t309))
}

///|
let scprovable_cprovable_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SCPROVABLE_CPROVABLE_LEMMA")

///|
/// `SCPROVABLE_CPROVABLE_LEMMA`
pub fn scprovable_cprovable_lemma() -> @kernel.Thm {
  scprovable_cprovable_lemma_c.get()
}

///|
/// SCPROVABLE_CPROVABLE
fn step_40() -> Unit raise {
  let t317 = @meson.meson_tac(@list.List([cprovable_rules()]))
  let t316 = @simp.rewrite_tac(@list.List([cprovable_rules()]))
  let t315 = @simp.simp_tac(@list.List([equal_inj_alt(), @theorems.left_forall_imp_thm(), @theorems.right_exists_and_thm(), @theorems.left_exists_and_thm(), @theorems.exists_refl()]))
  let t314 = @tactics.match_mp_tac(scprovable_induct())
  let t313 = @tactics.subgoal_then(@term_syntax.parse_term("(∀ a : Form, op_bar_minus_minus_us_sachain((E : (Form) -> Bool), a) → (∀ s : Term, ∀ t : Term, a == op_eq_eq_eq(s, t) → op_bar_minus_minus_us_achain(E, op_eq_eq_eq(s, t)))) && (∀ a : Form, op_bar_minus_minus_us_scchain(E, a) → (∀ s : Term, ∀ t : Term, a == op_eq_eq_eq(s, t) → op_bar_minus_minus_us_cchain(E, op_eq_eq_eq(s, t)))) && (∀ a : Form, op_bar_minus_minus_us_scong(E, a) → (∀ s : Term, ∀ t : Term, a == op_eq_eq_eq(s, t) → op_bar_minus_minus_us_cong(E, op_eq_eq_eq(s, t)))) && (∀ a : Form, op_bar_minus_minus_minus_minus(E, a) → (∀ s : Term, ∀ t : Term, a == op_eq_eq_eq(s, t) → op_bar_minus_minus_minus(E, op_eq_eq_eq(s, t))))"), fn(x311 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x311
    @meson.meson_tac(@list.List([th]))
  })
  let t310 = @list.List([@meson.asm_meson_tac(@list.List([scprovable_cprovable_lemma()])), @tactics.all_tac])
  let t318 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.eq_tac), t310), t313), t314), t315), t316), t317)
  scprovable_cprovable_c.set(@tactics.prove(@term_syntax.parse_term("∀ E : (Form) -> Bool, ∀ s : Term, ∀ t : Term, op_bar_minus_minus_minus(E, op_eq_eq_eq(s, t)) == op_bar_minus_minus_minus_minus(E, op_eq_eq_eq(s, t))"), t318))
}

///|
let scprovable_cprovable_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SCPROVABLE_CPROVABLE")

///|
/// `SCPROVABLE_CPROVABLE`
pub fn scprovable_cprovable() -> @kernel.Thm {
  scprovable_cprovable_c.get()
}

///|
/// SCPROVABLE_PROVABLE
fn step_41() -> Unit raise {
  let t319 = @meson.meson_tac(@list.List([scprovable_cprovable(), cprovable_provable()]))
  scprovable_provable_c.set(@tactics.prove(@term_syntax.parse_term("∀ E : (Form) -> Bool, ∀ s : Term, ∀ t : Term, op_bar_minus_minus_minus(E, op_eq_eq_eq(s, t)) == op_bar_minus(E, op_eq_eq_eq(s, t))"), t319))
}

///|
let scprovable_provable_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SCPROVABLE_PROVABLE")

///|
/// `SCPROVABLE_PROVABLE`
pub fn scprovable_provable() -> @kernel.Thm {
  scprovable_provable_c.get()
}

///|
/// Eqclause_Func
fn step_42() -> Unit raise {
  eqclause_func_c.set(@pair.new_definition(@term_syntax.parse_term("(Eqclause_Func : ((Num, Num), Form) -> Bool)(((f : Num), (n : Num))) == set_of_list(CONS(op_eq_eq_eq(Fn(f, MAP(FST, Varpairs(n))), Fn(f, MAP(SND, Varpairs(n)))), MAP(GABS((f : ((Term, Term)) -> Form) => ∀ s : Term, ∀ t : Term, GEQ(f((s, t)), Not(op_eq_eq_eq(s, t)))), Varpairs(n))))")))
}

///|
let eqclause_func_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("Eqclause_Func")

///|
/// `Eqclause_Func`
pub fn eqclause_func() -> @kernel.Thm {
  eqclause_func_c.get()
}

///|
/// Eqclause_Pred
fn step_43() -> Unit raise {
  eqclause_pred_c.set(@pair.new_definition(@term_syntax.parse_term("(Eqclause_Pred : ((Num, Num), Form) -> Bool)(((p : Num), (n : Num))) == set_of_list(CONS(Atom(p, MAP(SND, Varpairs(n))), CONS(Not(Atom(p, MAP(FST, Varpairs(n)))), MAP(GABS((f : ((Term, Term)) -> Form) => ∀ s : Term, ∀ t : Term, GEQ(f((s, t)), Not(op_eq_eq_eq(s, t)))), Varpairs(n)))))")))
}

///|
let eqclause_pred_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("Eqclause_Pred")

///|
/// `Eqclause_Pred`
pub fn eqclause_pred() -> @kernel.Thm {
  eqclause_pred_c.get()
}

///|
/// Eqclauses_DEF
fn step_44() -> Unit raise {
  eqclauses_def_c.set(@pair.new_definition(@term_syntax.parse_term("(Eqclauses : ((((Num, Num)) -> Bool, ((Num, Num)) -> Bool), (Form) -> Bool) -> Bool)((L : (((Num, Num)) -> Bool, ((Num, Num)) -> Bool))) == INSERT({op_eq_eq_eq(V(0), V(0))}, INSERT({Not(op_eq_eq_eq(V(0), V(1))), Not(op_eq_eq_eq(V(2), V(1))), op_eq_eq_eq(V(0), V(2))}, UNION({Eqclause_Func((fa : (Num, Num))) | IN(fa, FST(L))}, {Eqclause_Pred((pa : (Num, Num))) | IN(pa, SND(L))})))")))
}

///|
let eqclauses_def_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("Eqclauses_DEF")

///|
/// `Eqclauses_DEF`
pub fn eqclauses_def() -> @kernel.Thm {
  eqclauses_def_c.get()
}

///|
/// EQCLAUSE_EQAXIOM_FUNC
fn step_45() -> Unit raise {
  let t348 = @simp.rewrite_tac(@list.List([@fol.holds_v1()]))
  let t347 = @tactics.conv_tac(@equal.once_depth_conv(@pair.gen_beta_conv))
  let t346 = @simp.rewrite_tac(@list.List([@trivia.o_thm()]))
  let t345 = @tactics.repeat_tac(@tactics.strip_tac)
  let t344 = @simp.gen_rewrite_tac(fn(x343 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x343
  }, @list.List([@pair.forall_pair_thm()]))
  let t342 = @simp.simp_tac(@list.List([]))
  let t341 = @simp.rewrite_tac(@list.List([@lists.all(), @lists.itlist(), @fol.holds_v1(), @lists.map()]))
  let t340 = @tactics.match_mp_tac(@ind_types.list_induct())
  let t339 = @simp.rewrite_tac(@list.List([@lists.not_ex(), @lists.all_map(), @trivia.o_thm()]))
  let t338 = @simp.rewrite_tac(@list.List([@lists.ex_mem(), @sets.in_set_of_list()]))
  let t337 = @simp.once_rewrite_tac(@list.List([@theorems.conj_sym()]))
  let t335 = @term_syntax.parse_term("(l : List[(Term, Term)])")
  let t336 = @tactics.spec_tac(@term_syntax.parse_term("Varpairs((n : Num))"), t335)
  let t334 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("!(a : Bool) == (b : Bool) → ((c : Bool) || a) == (b → c)")))
  let t333 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool) == (c : Bool)) → (a → b) == (a → c)")))
  let t332 = @simp.rewrite_tac(@list.List([]))
  let t331 = @tactics.x_gen_tac(@term_syntax.parse_term("(v : (Num) -> A)"))
  let t330 = @simp.gen_rewrite_tac(fn(x329 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x329
  }, @list.List([@class.fun_eq_thm()]))
  let t328 = @simp.rewrite_tac(@list.List([@theorems.unwind_thm2()]))
  let t327 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) || (b : Bool)) && (c : Bool)) == (a && c || b && c)")), @theorems.exists_or_thm()]))
  let t326 = @simp.rewrite_tac(@list.List([@sets.set_of_list(), @sets.in_insert(), @fol.holds_v1()]))
  let t325 = @simp.simp_tac(@list.List([@resolution.holds_interp(), @sets.finite_set_of_list()]))
  let t324 = @simp.simp_tac(@list.List([@fole.holds_uclose_all_eq()]))
  let t323 = @simp.rewrite_tac(@list.List([@theorems.exists_refl()]))
  let t322 = @simp.rewrite_tac(@list.List([@theorems.left_forall_imp_thm(), @theorems.right_exists_and_thm()]))
  let t321 = @simp.simp_tac(@list.List([@fol.satisfies(), @sets.in_insert(), @sets.not_in_empty()]))
  let t320 = @simp.rewrite_tac(@list.List([eqclause_func(), @fole.eqaxiom_func()]))
  let t349 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t320), t321), t322), t323), t324), t325), t326), t327), t328), @tactics.disch_tac), @tactics.ap_term_tac), t330), t331), t332), t333), @tactics.disch_tac), t334), t336), t337), t338), t339), t340), t341), t342), t344), t345), t346), t347), t348)
  eqclause_eqaxiom_func_c.set(@tactics.prove(@term_syntax.parse_term("∀ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), ∀ f : Num, ∀ n : Num, !(Dom(M) == {}) → satisfies(M, {interp(Eqclause_Func((f, n)))}) == satisfies(M, {Eqaxiom_Func((f, n))})"), t349))
}

///|
let eqclause_eqaxiom_func_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EQCLAUSE_EQAXIOM_FUNC")

///|
/// `EQCLAUSE_EQAXIOM_FUNC`
pub fn eqclause_eqaxiom_func() -> @kernel.Thm {
  eqclause_eqaxiom_func_c.get()
}

///|
/// Eqaxiom_Pred_imp
fn step_46() -> Unit raise {
  eqaxiom_pred_imp_c.set(@pair.new_definition(@term_syntax.parse_term("(Eqaxiom_Pred_imp : ((Num, Num)) -> Form)(((p : Num), (n : Num))) == uclose(op_minus_minus_gt(ITLIST(op_amp_amp, MAP(GABS((f : ((Term, Term)) -> Form) => ∀ s : Term, ∀ t : Term, GEQ(f((s, t)), op_eq_eq_eq(s, t))), Varpairs(n)), True), op_minus_minus_gt(Atom(p, MAP(FST, Varpairs(n))), Atom(p, MAP(SND, Varpairs(n))))))")))
}

///|
let eqaxiom_pred_imp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("Eqaxiom_Pred_imp")

///|
/// `Eqaxiom_Pred_imp`
pub fn eqaxiom_pred_imp() -> @kernel.Thm {
  eqaxiom_pred_imp_c.get()
}

///|
/// lemma
fn step_47() -> Unit raise {
  let t350 = @sets.set_tac(@list.List([]))
  lemma_c.set(@tactics.prove(@term_syntax.parse_term("INSERT((a : _), (s : (_) -> Bool)) == UNION({a}, s)"), t350))
}

///|
let lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("lemma")

///|
/// `lemma`
pub fn lemma() -> @kernel.Thm {
  lemma_c.get()
}

///|
/// EQCLAUSES_EQAXIOMS
fn step_48() -> Unit raise {
  let t496 = @simp.rewrite_tac(@list.List([@arith.add_sub(), @trivia.o_thm(), @fol.termval(), @arith.even_add(), @arith.even_mult(), @calc_num.arith()]))
  let t495 = @simp.rewrite_tac(@list.List([@lists.cons_11()]))
  let t494 = @simp.asm_rewrite_tac(@list.List([@fole.varpairs_def(), @lists.map()]))
  let t493 = @term_syntax.parse_term("(n : Num)")
  let t497 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.ap_term_tac, @tactics.spec_tac(@term_syntax.parse_term("(n : Num)"), t493)), @nums.induct_tac), t494), t495), t496)
  let t491 = @simp.rewrite_tac(@list.List([@arith.add_sub()]))
  let t490 = @simp.rewrite_tac(@list.List([@arith.even_add(), @arith.even_mult(), @calc_num.arith()]))
  let t489 = @simp.rewrite_tac(@list.List([@fol.holds_v1(), @fole.equal_def(), @lists.map(), @fol.termval(), @calc_num.arith_eq()]))
  let t488 = @list.List([@simp.asm_simp_tac(@list.List([])), @tactics.all_tac])
  let t487 = @tactics.exists_tac(@term_syntax.parse_term("holds((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), (v : (Num) -> A), op_eq_eq_eq(V(2 * (n : Num) + 1), V(2 * n)))"))
  let t486 = @tactics.match_mp_tac(@theorems.eq_trans())
  let t485 = @tactics.conv_tac(@equal.once_depth_conv(@pair.gen_beta_conv))
  let t484 = @simp.asm_rewrite_tac(@list.List([@fole.varpairs_def(), @lists.map(), @lists.itlist(), @fol.holds_v1()]))
  let t483 = @term_syntax.parse_term("(n : Num)")
  let t492 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.spec_tac(@term_syntax.parse_term("(n : Num)"), t483), @nums.induct_tac), t484), @tactics.ap_thm_tac), @tactics.ap_term_tac), t485), t486), t487), @tactics.conj_tac), t488), t489), t490), t491), @tactics.all_tac])
  let t481 = @tactics.conv_tac(@class.taut)
  let t480 = @simp.asm_rewrite_tac(@list.List([@class.cond_id()]))
  let t479 = @simp.once_rewrite_tac(@list.List([@class.cond_rator()]))
  let t478 = @simp.once_rewrite_tac(@list.List([@class.cond_rand()]))
  let t477 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@fol.valuation()])))
  let t476 = @simp.rewrite_tac(@list.List([@fol.holds_v1(), @fole.equal_def(), @lists.map(), @fol.termval(), @calc_num.arith_eq(), @fol.valuation()]))
  let t475 = @tactics.disch_then(fn(x472 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x472
    let t474 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(n : Num) => if n == 2 { (w : (Num) -> A)((x : Num)) } else { w((y : Num)) }"), th_1))
    @tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(n : Num) => if n == 2 { (w : (Num) -> A)((y : Num)) } else { w((x : Num)) }"), th_1)), t474)
  })
  let t471 = @simp.rewrite_tac(@list.List([@theorems.and_forall_thm()]))
  let t470 = @simp.rewrite_tac(@list.List([@theorems.imp_imp()]))
  let t469 = @simp.asm_rewrite_tac(@list.List([@fol.holds_uclose()]))
  let t466 = @simp.gen_rewrite_rule(fn(x465 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x465
  }, @list.List([@fol.satisfies_1()]))
  let t468 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x467 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x462 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s463 = @tactics.mp_tac(x462)
      fn(x464 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s463(x464)
      }
    })(t466(x467))
  }))
  let t461 = @tactics.repeat_tac(@tactics.strip_tac)
  let t482 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(w : (Num) -> A)")), t461), t468), t469), t470), t471), t475), t476), t477), t478), t479), t480), t481), @tactics.all_tac])
  let t460 = @tactics.subgoal_then(@term_syntax.parse_term("∀ v : (Num) -> A, ∀ x : Num, ∀ y : Num, valuation((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), v) → holds(M, v, op_eq_eq_eq(V(x), V(y))) == holds(M, v, op_eq_eq_eq(V(y), V(x)))"), fn(x457 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s458 = @tactics.assume_tac(x457)
    fn(x459 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s458(x459)
    }
  })
  let t455 = @meson.asm_meson_tac(@list.List([@fol.valuation()]))
  let t456 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.valuation()])), @tactics.gen_tac), @class.cond_cases_tac), t455), @tactics.all_tac])
  let t454 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(a : Bool) && (x : Bool) == (b : Bool) && (y : Bool) == (c : Bool) && (d : Bool) == (e : Bool) → x → y → (a → b → c → d) → e")))
  let t452 = @term_syntax.parse_term("holds((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), (v : (Num) -> A), ITLIST(op_amp_amp, MAP(GABS((f : ((Term, Term)) -> Form) => ∀ s : Term, ∀ t : Term, GEQ(f((s, t)), op_eq_eq_eq(s, t))), Varpairs((n : Num))), True))")
  let t453 = @tactics.map_every(fn(x449 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s450 = @tactics.undisch_tac(x449)
    fn(x451 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s450(x451)
    }
  }, @list.List([@term_syntax.parse_term("Pred((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), (p : Num), MAP(termval(M, (v : (Num) -> A)), MAP(SND, Varpairs((n : Num)))))"), t452]))
  let t448 = @simp.rewrite_tac(@list.List([@equal.gsym(@lists.map_o())]))
  let t444 = @term_syntax.parse_term("(x : Num) => if EVEN(x) { (v : (Num) -> A)(x + 1) } else { v(x - 1) }")
  let t447 = @tactics.first_x_assum(fn(x446 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x441 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s442 = @tactics.mp_tac(x441)
      fn(x443 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s442(x443)
      }
    })(((x445 : @kernel.Thm) => @bool.spec(t444, x445))(x446))
  })
  let t440 = @simp.asm_simp_tac(@list.List([]))
  let t439 = @tactics.x_gen_tac(@term_syntax.parse_term("(v : (Num) -> A)"))
  let t438 = @simp.simp_tac(@list.List([]))
  let t437 = @simp.asm_simp_tac(@list.List([@fole.holds_uclose_all_eq(), @fol.holds_v1()]))
  let t436 = @simp.rewrite_tac(@list.List([eqaxiom_pred_imp(), @fole.eqaxiom_pred(), @fol.holds_v1()]))
  let t434 = @simp.rewrite_tac(@list.List([@fol.holds_v1()]))
  let t433 = @tactics.conv_tac(@equal.once_depth_conv(@pair.gen_beta_conv))
  let t432 = @simp.rewrite_tac(@list.List([@trivia.o_thm()]))
  let t431 = @tactics.repeat_tac(@tactics.strip_tac)
  let t430 = @simp.gen_rewrite_tac(fn(x429 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x429
  }, @list.List([@pair.forall_pair_thm()]))
  let t428 = @simp.simp_tac(@list.List([]))
  let t427 = @simp.rewrite_tac(@list.List([@lists.all(), @lists.itlist(), @fol.holds_v1(), @lists.map()]))
  let t426 = @tactics.match_mp_tac(@ind_types.list_induct())
  let t425 = @simp.rewrite_tac(@list.List([@lists.not_ex(), @lists.all_map(), @trivia.o_thm()]))
  let t424 = @simp.rewrite_tac(@list.List([@lists.ex_mem(), @sets.in_set_of_list()]))
  let t423 = @simp.once_rewrite_tac(@list.List([@theorems.conj_sym()]))
  let t421 = @term_syntax.parse_term("(l : List[(Term, Term)])")
  let t422 = @tactics.spec_tac(@term_syntax.parse_term("Varpairs((n : Num))"), t421)
  let t420 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("!(c : Bool) == (d : Bool) → ((a : Bool) || !(b : Bool) || c) == (d → b → a)")))
  let t419 = @simp.rewrite_tac(@list.List([@fol.holds_v1()]))
  let t418 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool) == (c : Bool)) → (a → b) == (a → c)")))
  let t417 = @simp.rewrite_tac(@list.List([]))
  let t416 = @tactics.x_gen_tac(@term_syntax.parse_term("(v : (Num) -> A)"))
  let t415 = @simp.gen_rewrite_tac(fn(x414 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x414
  }, @list.List([@class.fun_eq_thm()]))
  let t413 = @simp.rewrite_tac(@list.List([@theorems.unwind_thm2()]))
  let t412 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) || (b : Bool)) && (c : Bool)) == (a && c || b && c)")), @theorems.exists_or_thm()]))
  let t411 = @simp.rewrite_tac(@list.List([@sets.set_of_list(), @sets.in_insert(), @fol.holds_v1()]))
  let t410 = @simp.simp_tac(@list.List([@resolution.holds_interp(), @sets.finite_set_of_list()]))
  let t409 = @simp.asm_simp_tac(@list.List([@fole.holds_uclose_all_eq()]))
  let t435 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([eqclause_pred(), eqaxiom_pred_imp()])), t409), t410), t411), t412), t413), @tactics.ap_term_tac), t415), t416), t417), t418), @tactics.disch_tac), t419), t420), t422), t423), t424), t425), t426), t427), t428), t430), t431), t432), t433), t434), @tactics.all_tac])
  let t408 = @tactics.exists_tac(@term_syntax.parse_term("∀ v : (Num) -> A, valuation((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), v) → holds(M, v, Eqaxiom_Pred_imp(((p : Num), (n : Num))))"))
  let t407 = @tactics.match_mp_tac(@theorems.eq_trans())
  let t406 = @tactics.subgoal_then(@term_syntax.parse_term("∀ p : Num, ∀ n : Num, (∀ v : (Num) -> A, valuation((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), v) → holds(M, v, interp(Eqclause_Pred((p, n))))) == (∀ v : (Num) -> A, valuation(M, v) → holds(M, v, Eqaxiom_Pred((p, n))))"), fn(x404 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x404
    @meson.meson_tac(@list.List([th]))
  })
  let t403 = @simp.once_rewrite_tac(@list.List([@pair.exists_pair_thm()]))
  let t402 = @simp.rewrite_tac(@list.List([@fol.satisfies(), @sets.in_elim_thm()]))
  let t401 = @simp.rewrite_tac(@list.List([@prolog.satisfies_image()]))
  let t399 = @meson.meson_tac(@list.List([]))
  let t398 = @simp.once_rewrite_tac(@list.List([@pair.forall_pair_thm()]))
  let t397 = @simp.rewrite_tac(@list.List([@fol.satisfies_1()]))
  let t394 = @drule.match_mp(eqclause_eqaxiom_func())
  let t396 = @tactics.first_assum(fn(x395 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x391 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s392 = @tactics.mp_tac(x391)
      fn(x393 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s392(x393)
      }
    })(t394(x395))
  })
  let t390 = @simp.simp_tac(@list.List([@theorems.right_and_exists_thm(), @theorems.left_imp_exists_thm()]))
  let t389 = @simp.rewrite_tac(@list.List([@fol.satisfies(), @sets.in_elim_thm()]))
  let t400 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@prolog.satisfies_image()])), t389), t390), t396), t397), t398), t399), @tactics.all_tac])
  let t388 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(a' : Bool) == (a : Bool) && (a → (b' : Bool) == (b : Bool)) → (a' && b') == (a && b)")))
  let t386 = @tactics.conv_tac(@class.taut)
  let t385 = @simp.rewrite_tac(@list.List([@fol.holds_v1()]))
  let t384 = @simp.rewrite_tac(@list.List([@theorems.exists_or_thm(), @theorems.unwind_thm2()]))
  let t383 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) || (b : Bool)) && (c : Bool)) == (a && c || b && c)"))]))
  let t382 = @simp.rewrite_tac(@list.List([@sets.in_insert(), @sets.not_in_empty(), @fol.holds_v1()]))
  let t381 = @simp.simp_tac(@list.List([@resolution.holds_interp(), @sets.finite_insert(), @sets.finite_empty()]))
  let t380 = @simp.asm_rewrite_tac(@list.List([@fol.holds_uclose()]))
  let t387 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.satisfies_1()])), t380), t381), t382), t383), t384), t385), @tactics.ap_term_tac), @tactics.abs_tac), t386), @tactics.all_tac])
  let t379 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(a' : Bool) == (a : Bool) && (a → (b' : Bool) == (b : Bool)) → (a' && b') == (a && b)")))
  let t377 = @meson.meson_tac(@list.List([]))
  let t376 = @simp.rewrite_tac(@list.List([@sets.in_sing()]))
  let t375 = @simp.simp_tac(@list.List([@resolution.holds_interp(), @sets.finite_rules()]))
  let t374 = @simp.asm_rewrite_tac(@list.List([@fol.holds_uclose()]))
  let t378 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.satisfies_1()])), t374), t375), t376), t377), @tactics.all_tac])
  let t373 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(a' : Bool) == (a : Bool) && (a → (b' : Bool) == (b : Bool)) → (a' && b') == (a && b)")))
  let t372 = @simp.rewrite_tac(@list.List([@fole.satisfies_union()]))
  let t371 = @simp.gen_rewrite_tac(fn(x370 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x364 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s365 = @equal.land_conv(x364)
      fn(x366 : @kernel.Term) -> @kernel.Thm raise {
        s365(x366)
      }
    })((fn(x367 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s368 = @equal.rand_conv(x367)
      fn(x369 : @kernel.Term) -> @kernel.Thm raise {
        s368(x369)
      }
    })(x370))
  }, @list.List([lemma()]))
  let t363 = @simp.gen_rewrite_tac(fn(x362 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x358 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x352 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s353 = @equal.land_conv(x352)
        fn(x354 : @kernel.Term) -> @kernel.Thm raise {
          s353(x354)
        }
      })((fn(x355 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s356 = @equal.rand_conv(x355)
        fn(x357 : @kernel.Term) -> @kernel.Thm raise {
          s356(x357)
        }
      })(x358))
    })((fn(x359 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s360 = @equal.rand_conv(x359)
      fn(x361 : @kernel.Term) -> @kernel.Thm raise {
        s360(x361)
      }
    })(x362))
  }, @list.List([lemma()]))
  let t351 = @simp.rewrite_tac(@list.List([eqclauses_def(), @fole.eqaxioms_def(), @sets.image_clauses(), @sets.image_union()]))
  let t498 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t351), t363), t371), t372), t373), @tactics.conj_tac), t378), @tactics.disch_tac), t379), @tactics.conj_tac), t387), @tactics.disch_tac), t388), @tactics.conj_tac), t400), @tactics.disch_tac), t401), t402), t403), t406), @tactics.gen_tac), @tactics.gen_tac), t407), t408), @tactics.conj_tac), t435), t436), t437), @tactics.eq_tac), t438), @tactics.disch_tac), t439), @tactics.disch_tac), @tactics.disch_tac), @tactics.eq_tac), t440), @tactics.disch_tac), t447), t448), t453), t454), @tactics.conj_tac), t456), t460), t482), @tactics.conj_tac), t492), @tactics.conj_tac), t497)
  eqclauses_eqaxioms_c.set(@tactics.prove(@term_syntax.parse_term("∀ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), ∀ L : (((Num, Num)) -> Bool, ((Num, Num)) -> Bool), !(Dom(M) == {}) → satisfies(M, IMAGE(interp, Eqclauses(L))) == satisfies(M, Eqaxioms(L))"), t498))
}

///|
let eqclauses_eqaxioms_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EQCLAUSES_EQAXIOMS")

///|
/// `EQCLAUSES_EQAXIOMS`
pub fn eqclauses_eqaxioms() -> @kernel.Thm {
  eqclauses_eqaxioms_c.get()
}

///|
/// FUNCTIONS_VAREQLIST
fn step_49() -> Unit raise {
  let t501 = @simp.rewrite_tac(@list.List([@fol.list_union(), @sets.union_empty()]))
  let t500 = @simp.rewrite_tac(@list.List([@fole.equal_def(), @fol.functions_form(), @fol.not_def(), @lists.map(), @fol.functions_term()]))
  let t499 = @tactics.conv_tac(@equal.once_depth_conv(@pair.gen_beta_conv))
  let t502 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@fole.functions_insert(), @sets.union_empty()])), t499), t500), t501)
  let t503 = @list.List([@simp.rewrite_tac(@list.List([@fol.functions(), @sets.not_in_empty(), @sets.in_elim_thm(), @sets.extension(), @sets.in_unions()])), t502])
  let t504 = @tactics.thenl(@tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([@fole.varpairs_def(), @lists.map(), @sets.set_of_list()]))), t503)
  functions_vareqlist_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, functions(set_of_list(MAP(GABS((f : ((Term, Term)) -> Form) => ∀ s : Term, ∀ t : Term, GEQ(f((s, t)), Not(op_eq_eq_eq(s, t)))), Varpairs(n)))) == {}"), t504))
}

///|
let functions_vareqlist_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FUNCTIONS_VAREQLIST")

///|
/// `FUNCTIONS_VAREQLIST`
pub fn functions_vareqlist() -> @kernel.Thm {
  functions_vareqlist_c.get()
}

///|
/// FUNCTIONS_TERM_FN_VARPAIRS
fn step_50() -> Unit raise {
  let t512 = @simp.asm_rewrite_tac(@list.List([@sets.union_empty()]))
  let t511 = @simp.rewrite_tac(@list.List([@fole.varpairs_def(), @lists.map(), @fol.list_union(), @fol.functions_term()]))
  let t509 = @term_syntax.parse_term("(n : Num)")
  let t510 = @tactics.spec_tac(@term_syntax.parse_term("(n : Num)"), t509)
  let t508 = @tactics.subgoal_then(@term_syntax.parse_term("LIST_UNION(MAP(functions_term, MAP(FST, Varpairs((n : Num))))) == {} && LIST_UNION(MAP(functions_term, MAP(SND, Varpairs(n)))) == {}"), fn(x506 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x506
    @simp.rewrite_tac(@list.List([th]))
  })
  let t505 = @tactics.repeat_tac(@tactics.strip_tac)
  let t513 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.functions_term(), @fole.length_varpairs(), @lists.length_map()])), t505), t508), t510), @nums.induct_tac), t511), t512)
  functions_term_fn_varpairs_c.set(@tactics.prove(@term_syntax.parse_term("(∀ f : Num, ∀ n : Num, functions_term(Fn(f, MAP(FST, Varpairs(n)))) == {(f, n)}) && (∀ f : Num, ∀ n : Num, functions_term(Fn(f, MAP(SND, Varpairs(n)))) == {(f, n)})"), t513))
}

///|
let functions_term_fn_varpairs_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FUNCTIONS_TERM_FN_VARPAIRS")

///|
/// `FUNCTIONS_TERM_FN_VARPAIRS`
pub fn functions_term_fn_varpairs() -> @kernel.Thm {
  functions_term_fn_varpairs_c.get()
}

///|
/// FUNCTIONS_FORM_PRED_VARPAIRS
fn step_51() -> Unit raise {
  let t521 = @simp.asm_rewrite_tac(@list.List([@sets.union_empty()]))
  let t520 = @simp.rewrite_tac(@list.List([@fole.varpairs_def(), @lists.map(), @fol.list_union(), @fol.functions_term()]))
  let t518 = @term_syntax.parse_term("(n : Num)")
  let t519 = @tactics.spec_tac(@term_syntax.parse_term("(n : Num)"), t518)
  let t517 = @tactics.subgoal_then(@term_syntax.parse_term("LIST_UNION(MAP(functions_term, MAP(FST, Varpairs((n : Num))))) == {} && LIST_UNION(MAP(functions_term, MAP(SND, Varpairs(n)))) == {}"), fn(x515 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x515
    @simp.rewrite_tac(@list.List([th]))
  })
  let t514 = @tactics.repeat_tac(@tactics.strip_tac)
  let t522 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.functions_form(), @fole.length_varpairs(), @lists.length_map()])), t514), t517), t519), @nums.induct_tac), t520), t521)
  functions_form_pred_varpairs_c.set(@tactics.prove(@term_syntax.parse_term("(∀ p : Num, ∀ n : Num, functions_form(Atom(p, MAP(FST, Varpairs(n)))) == {}) && (∀ p : Num, ∀ n : Num, functions_form(Atom(p, MAP(SND, Varpairs(n)))) == {})"), t522))
}

///|
let functions_form_pred_varpairs_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FUNCTIONS_FORM_PRED_VARPAIRS")

///|
/// `FUNCTIONS_FORM_PRED_VARPAIRS`
pub fn functions_form_pred_varpairs() -> @kernel.Thm {
  functions_form_pred_varpairs_c.get()
}

///|
/// FUNCTIONS_FORM_EQCLAUSE_FUNC
fn step_52() -> Unit raise {
  let t531 = @simp.rewrite_tac(@list.List([@fol.list_union(), @sets.union_empty(), @sets.union_aci()]))
  let t530 = @simp.rewrite_tac(@list.List([@equal.gsym(@fole.equal_def()), functions_vareqlist()]))
  let t529 = @simp.rewrite_tac(@list.List([@fol.functions_form(), @fole.equal_def(), @lists.map(), functions_term_fn_varpairs()]))
  let t528 = @simp.rewrite_tac(@list.List([@sets.set_of_list(), @fole.functions_insert(), @fole.functions_union()]))
  let t527 = @simp.simp_tac(@list.List([@positive.functions_form_interp(), @sets.finite_set_of_list()]))
  let t526 = @simp.rewrite_tac(@list.List([eqclause_func()]))
  let t524 = @term_syntax.parse_term("(n : Num)")
  let t525 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(f : Num)"), t524]))
  let t532 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x523 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x523
  }, @list.List([@pair.forall_pair_thm()])), t525), t526), t527), t528), t529), t530), t531)
  functions_form_eqclause_func_c.set(@tactics.prove(@term_syntax.parse_term("∀ fn_ : (Num, Num), functions_form(interp(Eqclause_Func(fn_))) == {fn_}"), t532))
}

///|
let functions_form_eqclause_func_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FUNCTIONS_FORM_EQCLAUSE_FUNC")

///|
/// `FUNCTIONS_FORM_EQCLAUSE_FUNC`
pub fn functions_form_eqclause_func() -> @kernel.Thm {
  functions_form_eqclause_func_c.get()
}

///|
/// FUNCTIONS_FORM_EQCLAUSE_PRED
fn step_53() -> Unit raise {
  let t543 = @simp.rewrite_tac(@list.List([@fol.functions_form(), @sets.union_empty()]))
  let t542 = @simp.rewrite_tac(@list.List([functions_form_pred_varpairs()]))
  let t541 = @simp.once_rewrite_tac(@list.List([@fol.functions_form()]))
  let t540 = @simp.rewrite_tac(@list.List([@fol.not_def(), functions_form_pred_varpairs()]))
  let t539 = @simp.rewrite_tac(@list.List([functions_vareqlist(), @sets.union_empty()]))
  let t538 = @simp.rewrite_tac(@list.List([@sets.set_of_list(), @fole.functions_insert(), @fole.functions_union()]))
  let t537 = @simp.simp_tac(@list.List([@positive.functions_form_interp(), @sets.finite_set_of_list()]))
  let t536 = @simp.rewrite_tac(@list.List([eqclause_pred()]))
  let t534 = @term_syntax.parse_term("(n : Num)")
  let t535 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(p : Num)"), t534]))
  let t544 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x533 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x533
  }, @list.List([@pair.forall_pair_thm()])), t535), t536), t537), t538), t539), t540), t541), t542), t543)
  functions_form_eqclause_pred_c.set(@tactics.prove(@term_syntax.parse_term("∀ pn : (Num, Num), functions_form(interp(Eqclause_Pred(pn))) == {}"), t544))
}

///|
let functions_form_eqclause_pred_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FUNCTIONS_FORM_EQCLAUSE_PRED")

///|
/// `FUNCTIONS_FORM_EQCLAUSE_PRED`
pub fn functions_form_eqclause_pred() -> @kernel.Thm {
  functions_form_eqclause_pred_c.get()
}

///|
/// FUNCTIONS_EQCLAUSES
fn step_54() -> Unit raise {
  let t603 = @meson.meson_tac(@list.List([]))
  let t602 = @simp.rewrite_tac(@list.List([@pair.pair_eq(), @class.not_imp()]))
  let t601 = @simp.rewrite_tac(@list.List([@fol.functions(), @sets.in_unions(), @sets.in_elim_thm()]))
  let t600 = @simp.rewrite_tac(@list.List([@fol.language()]))
  let t599 = @simp.simp_tac(@list.List([@sets.in_insert(), @sets.not_in_empty()]))
  let t598 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) && (c : Bool)) == (a && !(b → !c))"))]))
  let t597 = @simp.rewrite_tac(@list.List([functions_form_eqclause_pred(), functions_form_eqclause_func()]))
  let t595 = @equal.gsym(eqclause_pred())
  let t596 = @simp.rewrite_tac(@list.List([@equal.gsym(eqclause_func()), t595]))
  let t594 = @simp.rewrite_tac(@list.List([eqclause_func(), eqclause_pred(), @sets.finite_set_of_list(), @positive.functions_form_interp()]))
  let t593 = @simp.once_rewrite_tac(@list.List([@pair.exists_pair_thm()]))
  let t592 = @simp.rewrite_tac(@list.List([@theorems.unwind_thm2()]))
  let t591 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) && (b : Bool)) && (c : Bool) && (d : Bool)) == (b && a && c && d)"))]))
  let t590 = @simp.gen_rewrite_tac(fn(x589 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x585 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x579 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s580 = @equal.land_conv(x579)
        fn(x581 : @kernel.Term) -> @kernel.Thm raise {
          s580(x581)
        }
      })((fn(x582 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s583 = @equal.binop_conv(x582)
        fn(x584 : @kernel.Term) -> @kernel.Thm raise {
          s583(x584)
        }
      })(x585))
    })((fn(x586 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s587 = @equal.binder_conv(x586)
      fn(x588 : @kernel.Term) -> @kernel.Thm raise {
        s587(x588)
      }
    })(x589))
  }, @list.List([@theorems.swap_exists_thm()]))
  let t578 = @simp.rewrite_tac(@list.List([@theorems.left_and_exists_thm()]))
  let t577 = @simp.rewrite_tac(@list.List([@class.not_imp()]))
  let t576 = @simp.simp_tac(@list.List([]))
  let t575 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool)) == !(a → !b)"))]))
  let t574 = @simp.rewrite_tac(@list.List([@theorems.unwind_thm2(), @sets.not_in_empty()]))
  let t573 = @simp.rewrite_tac(@list.List([@fol.list_union(), @sets.union_empty()]))
  let t572 = @simp.rewrite_tac(@list.List([@fol.functions_form(), @fol.not_def(), @fole.equal_def(), @lists.map(), @fol.functions_term()]))
  let t571 = @simp.rewrite_tac(@list.List([@theorems.exists_or_thm(), @theorems.unwind_thm2()]))
  let t570 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) || (b : Bool)) && (c : Bool)) == (a && c || b && c)"))]))
  let t569 = @simp.rewrite_tac(@list.List([@theorems.unwind_thm2()]))
  let t568 = @simp.rewrite_tac(@list.List([@fol.functions(), @sets.in_unions(), @sets.in_elim_thm(), @sets.in_insert(), @sets.not_in_empty()]))
  let t567 = @simp.simp_tac(@list.List([@positive.functions_form_interp(), @sets.finite_insert(), @sets.finite_empty()]))
  let t566 = @simp.rewrite_tac(@list.List([@theorems.unwind_thm2()]))
  let t565 = @simp.rewrite_tac(@list.List([@theorems.exists_or_thm()]))
  let t564 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) || (b : Bool)) && (c : Bool)) == (a && c || b && c)"))]))
  let t563 = @simp.rewrite_tac(@list.List([@sets.in_insert(), @sets.in_union(), @sets.not_in_empty(), @sets.in_elim_thm()]))
  let t562 = @simp.rewrite_tac(@list.List([@theorems.unwind_thm2()]))
  let t561 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.conj_assoc())]))
  let t560 = @simp.gen_rewrite_tac(fn(x559 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x553 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s554 = @equal.land_conv(x553)
      fn(x555 : @kernel.Term) -> @kernel.Thm raise {
        s554(x555)
      }
    })((fn(x556 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s557 = @equal.binder_conv(x556)
      fn(x558 : @kernel.Term) -> @kernel.Thm raise {
        s557(x558)
      }
    })(x559))
  }, @list.List([@theorems.swap_exists_thm()]))
  let t552 = @simp.rewrite_tac(@list.List([@theorems.left_and_exists_thm()]))
  let t550 = @term_syntax.parse_term("(n : Num)")
  let t551 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(f : Num)"), t550]))
  let t549 = @simp.gen_rewrite_tac(fn(x548 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x548
  }, @list.List([@pair.forall_pair_thm()]))
  let t547 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm(), @sets.in_image(), @sets.in_unions()]))
  let t546 = @simp.gen_rewrite_tac(fn(x545 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x545
  }, @list.List([@sets.extension()]))
  let t604 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.functions(), eqclauses_def()])), t546), t547), t549), t551), t552), t560), t561), t562), t563), t564), t565), t566), t567), t568), t569), t570), t571), t572), t573), t574), t575), t576), t577), t578), t590), t591), t592), t593), t594), t596), t597), t598), t599), t600), t601), t602), t603)
  functions_eqclauses_c.set(@tactics.prove(@term_syntax.parse_term("functions(IMAGE(interp, Eqclauses(language((s : (Form) -> Bool))))) == functions(s)"), t604))
}

///|
let functions_eqclauses_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FUNCTIONS_EQCLAUSES")

///|
/// `FUNCTIONS_EQCLAUSES`
pub fn functions_eqclauses() -> @kernel.Thm {
  functions_eqclauses_c.get()
}

///|
/// FUNCTIONS_FORM_NOT_UCLOSE
fn step_55() -> Unit raise {
  let t605 = @simp.rewrite_tac(@list.List([@fol.not_def(), @fol.functions_form(), @fole.functions_form_uclose(), @sets.union_empty()]))
  functions_form_not_uclose_c.set(@tactics.prove(@term_syntax.parse_term("functions_form(Not(uclose((p : Form)))) == functions_form(p)"), t605))
}

///|
let functions_form_not_uclose_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FUNCTIONS_FORM_NOT_UCLOSE")

///|
/// `FUNCTIONS_FORM_NOT_UCLOSE`
pub fn functions_form_not_uclose() -> @kernel.Thm {
  functions_form_not_uclose_c.get()
}

///|
/// PREDICATES_FORM_NOT_UCLOSE
fn step_56() -> Unit raise {
  let t606 = @simp.rewrite_tac(@list.List([@fol.not_def(), @fol.predicates_form(), @fole.predicates_form_uclose(), @sets.union_empty()]))
  predicates_form_not_uclose_c.set(@tactics.prove(@term_syntax.parse_term("predicates_form(Not(uclose((p : Form)))) == predicates_form(p)"), t606))
}

///|
let predicates_form_not_uclose_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PREDICATES_FORM_NOT_UCLOSE")

///|
/// `PREDICATES_FORM_NOT_UCLOSE`
pub fn predicates_form_not_uclose() -> @kernel.Thm {
  predicates_form_not_uclose_c.get()
}

///|
/// FUNCTIONS_INSERT_NOT_UCLOSE
fn step_57() -> Unit raise {
  let t609 = @meson.meson_tac(@list.List([functions_form_not_uclose()]))
  let t608 = @simp.rewrite_tac(@list.List([@sets.in_insert()]))
  let t607 = @simp.rewrite_tac(@list.List([@fol.functions(), @sets.in_unions(), @sets.in_elim_thm()]))
  let t610 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@sets.extension()])), t607), t608), t609)
  functions_insert_not_uclose_c.set(@tactics.prove(@term_syntax.parse_term("functions(INSERT((p : Form), (s : (Form) -> Bool))) == functions(INSERT(Not(uclose(p)), s))"), t610))
}

///|
let functions_insert_not_uclose_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FUNCTIONS_INSERT_NOT_UCLOSE")

///|
/// `FUNCTIONS_INSERT_NOT_UCLOSE`
pub fn functions_insert_not_uclose() -> @kernel.Thm {
  functions_insert_not_uclose_c.get()
}

///|
/// PREDICATES_INSERT_NOT_UCLOSE
fn step_58() -> Unit raise {
  let t613 = @meson.meson_tac(@list.List([predicates_form_not_uclose()]))
  let t612 = @simp.rewrite_tac(@list.List([@sets.in_insert()]))
  let t611 = @simp.rewrite_tac(@list.List([@fol.predicates(), @sets.in_unions(), @sets.in_elim_thm()]))
  let t614 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@sets.extension()])), t611), t612), t613)
  predicates_insert_not_uclose_c.set(@tactics.prove(@term_syntax.parse_term("predicates(INSERT((p : Form), (s : (Form) -> Bool))) == predicates(INSERT(Not(uclose(p)), s))"), t614))
}

///|
let predicates_insert_not_uclose_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PREDICATES_INSERT_NOT_UCLOSE")

///|
/// `PREDICATES_INSERT_NOT_UCLOSE`
pub fn predicates_insert_not_uclose() -> @kernel.Thm {
  predicates_insert_not_uclose_c.get()
}

///|
/// LANGUAGE_INSERT_NOT_UCLOSE
fn step_59() -> Unit raise {
  let t615 = @equal.gsym(predicates_insert_not_uclose())
  let t616 = @simp.rewrite_tac(@list.List([@fol.language(), @equal.gsym(functions_insert_not_uclose()), t615]))
  language_insert_not_uclose_c.set(@tactics.prove(@term_syntax.parse_term("language(INSERT((p : Form), (s : (Form) -> Bool))) == language(INSERT(Not(uclose(p)), s))"), t616))
}

///|
let language_insert_not_uclose_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LANGUAGE_INSERT_NOT_UCLOSE")

///|
/// `LANGUAGE_INSERT_NOT_UCLOSE`
pub fn language_insert_not_uclose() -> @kernel.Thm {
  language_insert_not_uclose_c.get()
}

///|
/// lemma1
fn step_60() -> Unit raise {
  let t617 = @meson.meson_tac(@list.List([]))
  lemma1_c.set(@tactics.prove(@term_syntax.parse_term("(∀ m : _, (p : (_) -> Bool)(m) && (q : (_) -> Bool)(m) && (r : (_) -> Bool)(m) && (s : (_) -> Bool)(m) → (t : (_) -> Bool)(m)) == !(∃ m : _, p(m) && q(m) && r(m) && s(m) && !t(m))"), t617))
}

///|
let lemma1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("lemma1")

///|
/// `lemma1`
pub fn lemma1() -> @kernel.Thm {
  lemma1_c.get()
}

///|
/// lemma2
fn step_61() -> Unit raise {
  let t618 = @sets.set_tac(@list.List([]))
  lemma2_c.set(@tactics.prove(@term_syntax.parse_term("UNION(INSERT((x : _), (s : (_) -> Bool)), (t : (_) -> Bool)) == INSERT(x, UNION(s, t))"), t618))
}

///|
let lemma2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("lemma2")

///|
/// `lemma2`
pub fn lemma2() -> @kernel.Thm {
  lemma2_c.get()
}

///|
/// EQCLAUSES_DEFINITE
fn step_62() -> Unit raise {
  let t711 = @simp.asm_rewrite_tac(@list.List([@resolution.literal_v1(), @fole.equal_def()]))
  let t710 = @tactics.conv_tac(@equal.once_depth_conv(@pair.gen_beta_conv))
  let t709 = @simp.asm_rewrite_tac(@list.List([]))
  let t708 = @tactics.repeat_tac(@tactics.strip_tac)
  let t707 = @simp.rewrite_tac(@list.List([@sets.in_insert(), @sets.in_set_of_list(), @lists.mem_map(), @pair.exists_pair_thm()]))
  let t706 = @simp.simp_tac(@list.List([@resolution.clause(), @sets.card_clauses(), @sets.finite_insert(), @sets.finite_empty(), @sets.not_in_empty(), @calc_num.arith(), @sets.finite_set_of_list()]))
  let t704 = @meson.meson_tac(@list.List([]))
  let t703 = @simp.rewrite_tac(@list.List([@resolution.positive(), @resolution.negative()]))
  let t702 = @tactics.conv_tac(@equal.once_depth_conv(@pair.gen_beta_conv))
  let t701 = @simp.asm_rewrite_tac(@list.List([]))
  let t700 = @simp.rewrite_tac(@list.List([@sets.in_set_of_list(), @lists.mem_map(), @pair.exists_pair_thm()]))
  let t699 = @list.List([@meson.meson_tac(@list.List([@resolution.positive(), @resolution.negative()])), @tactics.all_tac])
  let t697 = @simp.rewrite_tac(@list.List([@resolution.positive(), @resolution.negative(), @fole.equal_def(), @fol.not_def(), @fol.form_distinct()]))
  let t698 = @list.List([@tactics.then_tac(@tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  }), t697), @tactics.all_tac])
  let t695 = @simp.simp_tac(@list.List([]))
  let t694 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) → (c : Bool)) && ((b : Bool) → !c) && ((d : Bool) → !c) → ((a || b || d) && c) == a")))
  let t693 = @simp.rewrite_tac(@list.List([@sets.not_in_empty()]))
  let t705 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_elim_thm(), @sets.in_insert()])), @tactics.gen_tac), t693), t694), @tactics.conj_tac), t695), t698), @tactics.conj_tac), t699), t700), @tactics.strip_tac), t701), t702), t703), t704), @tactics.all_tac])
  let t692 = @tactics.subgoal_then(@term_syntax.parse_term("{(p : Form) | IN(p, INSERT(Atom((f : Num), MAP(SND, Varpairs((n : Num)))), INSERT(Not(Atom(f, MAP(FST, Varpairs(n)))), set_of_list(MAP(GABS((f : ((Term, Term)) -> Form) => ∀ s : Term, ∀ t : Term, GEQ(f((s, t)), Not(op_eq_eq_eq(s, t)))), Varpairs(n)))))) && positive(p)} == {Atom(f, MAP(SND, Varpairs(n)))}"), fn(x689 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s690 = @tactics.subst1_tac(x689)
    fn(x691 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s690(x691)
    }
  })
  let t687 = @simp.asm_rewrite_tac(@list.List([@resolution.literal_v1(), @fole.equal_def()]))
  let t686 = @tactics.conv_tac(@equal.once_depth_conv(@pair.gen_beta_conv))
  let t685 = @simp.asm_rewrite_tac(@list.List([]))
  let t684 = @tactics.repeat_tac(@tactics.strip_tac)
  let t683 = @simp.rewrite_tac(@list.List([@sets.in_insert(), @sets.in_set_of_list(), @lists.mem_map(), @pair.exists_pair_thm()]))
  let t682 = @simp.simp_tac(@list.List([@resolution.clause(), @sets.card_clauses(), @sets.finite_insert(), @sets.finite_empty(), @sets.not_in_empty(), @calc_num.arith(), @sets.finite_set_of_list()]))
  let t680 = @meson.meson_tac(@list.List([]))
  let t679 = @simp.rewrite_tac(@list.List([@resolution.positive(), @resolution.negative()]))
  let t678 = @tactics.conv_tac(@equal.once_depth_conv(@pair.gen_beta_conv))
  let t677 = @simp.asm_rewrite_tac(@list.List([]))
  let t676 = @simp.rewrite_tac(@list.List([@sets.in_set_of_list(), @lists.mem_map(), @pair.exists_pair_thm()]))
  let t674 = @simp.rewrite_tac(@list.List([@resolution.positive(), @resolution.negative(), @fole.equal_def(), @fol.not_def(), @fol.form_distinct()]))
  let t675 = @list.List([@tactics.then_tac(@tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  }), t674), @tactics.all_tac])
  let t672 = @simp.simp_tac(@list.List([]))
  let t671 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) → (c : Bool)) && ((b : Bool) → !c) → ((a || b) && c) == a")))
  let t670 = @simp.rewrite_tac(@list.List([@sets.not_in_empty()]))
  let t681 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_elim_thm(), @sets.in_insert()])), @tactics.gen_tac), t670), t671), @tactics.conj_tac), t672), t675), t676), @tactics.strip_tac), t677), t678), t679), t680), @tactics.all_tac])
  let t688 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("{(p : Form) | IN(p, INSERT(op_eq_eq_eq(Fn((f : Num), MAP(FST, Varpairs((n : Num)))), Fn(f, MAP(SND, Varpairs(n)))), set_of_list(MAP(GABS((f : ((Term, Term)) -> Form) => ∀ s : Term, ∀ t : Term, GEQ(f((s, t)), Not(op_eq_eq_eq(s, t)))), Varpairs(n))))) && positive(p)} == {op_eq_eq_eq(Fn(f, MAP(FST, Varpairs(n))), Fn(f, MAP(SND, Varpairs(n))))}"), fn(x667 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s668 = @tactics.subst1_tac(x667)
    fn(x669 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s668(x669)
    }
  }), t681), t682), t683), t684), t685), t686), t687), @tactics.all_tac])
  let t666 = @simp.asm_rewrite_tac(@list.List([eqclause_pred(), eqclause_func(), @prolog.definite(), @sets.set_of_list()]))
  let t664 = @term_syntax.parse_term("(n : Num)")
  let t665 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(f : Num)"), t664]))
  let t663 = @simp.rewrite_tac(@list.List([@theorems.left_imp_exists_thm()]))
  let t662 = @tactics.disch_then(@tactics.disj_cases_then(fn(x659 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s660 = @tactics.mp_tac(x659)
    fn(x661 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s660(x661)
    }
  }))
  let t657 = @meson.meson_tac(@list.List([@resolution.literal_v1()]))
  let t656 = @simp.simp_tac(@list.List([@fole.equal_def()]))
  let t655 = @simp.rewrite_tac(@list.List([@sets.not_in_empty(), @calc_num.arith(), @sets.in_insert()]))
  let t654 = @simp.simp_tac(@list.List([@resolution.clause(), @sets.finite_insert(), @sets.card_clauses(), @sets.finite_empty()]))
  let t652 = @meson.meson_tac(@list.List([@fol.not_def(), @fol.form_distinct()]))
  let t651 = @simp.rewrite_tac(@list.List([@fole.equal_def(), @resolution.positive(), @resolution.negative()]))
  let t653 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_elim_thm(), @sets.in_insert(), @sets.not_in_empty()])), t651), t652), @tactics.all_tac])
  let t650 = @tactics.subgoal_then(@term_syntax.parse_term("{(p : Form) | IN(p, {Not(op_eq_eq_eq(V(0), V(1))), Not(op_eq_eq_eq(V(2), V(1))), op_eq_eq_eq(V(0), V(2))}) && positive(p)} == {op_eq_eq_eq(V(0), V(2))}"), fn(x647 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s648 = @tactics.subst1_tac(x647)
    fn(x649 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s648(x649)
    }
  })
  let t658 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@prolog.definite(), @sets.in_sing()])), t650), t653), t654), t655), t656), t657), @tactics.all_tac])
  let t646 = @tactics.disch_then(@tactics.disj_cases_then2(fn(x640 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s641 = @tactics.subst1_tac(x640)
    fn(x642 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s641(x642)
    }
  }, fn(x643 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s644 = @tactics.mp_tac(x643)
    fn(x645 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s644(x645)
    }
  }))
  let t638 = @meson.meson_tac(@list.List([@resolution.literal_v1()]))
  let t637 = @simp.simp_tac(@list.List([@fole.equal_def()]))
  let t636 = @simp.rewrite_tac(@list.List([@sets.not_in_empty(), @calc_num.arith(), @sets.in_sing()]))
  let t635 = @simp.simp_tac(@list.List([@resolution.clause(), @sets.finite_insert(), @sets.card_clauses(), @sets.finite_empty()]))
  let t633 = @meson.meson_tac(@list.List([@fol.form_distinct()]))
  let t634 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_elim_thm(), @sets.in_sing(), @resolution.positive(), @resolution.negative(), @fole.equal_def(), @fol.not_def()])), t633), @tactics.all_tac])
  let t632 = @tactics.subgoal_then(@term_syntax.parse_term("{(p : Form) | p == op_eq_eq_eq(V(0), V(0)) && positive(p)} == {op_eq_eq_eq(V(0), V(0))}"), fn(x629 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s630 = @tactics.subst1_tac(x629)
    fn(x631 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s630(x631)
    }
  })
  let t639 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@prolog.definite(), @sets.in_sing()])), t632), t634), t635), t636), t637), t638), @tactics.all_tac])
  let t628 = @tactics.disch_then(@tactics.disj_cases_then2(fn(x622 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s623 = @tactics.subst1_tac(x622)
    fn(x624 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s623(x624)
    }
  }, fn(x625 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s626 = @tactics.mp_tac(x625)
    fn(x627 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s626(x627)
    }
  }))
  let t621 = @simp.once_rewrite_tac(@list.List([@pair.exists_pair_thm()]))
  let t620 = @simp.rewrite_tac(@list.List([@sets.in_insert(), @sets.in_union(), @sets.in_elim_thm()]))
  let t619 = @simp.rewrite_tac(@list.List([eqclauses_def()]))
  let t712 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t619), t620), t621), t628), t639), t646), t658), t662), t663), t665), @tactics.strip_tac), t666), t688), t692), t705), t706), t707), t708), t709), t710), t711)
  eqclauses_definite_c.set(@tactics.prove(@term_syntax.parse_term("∀ L : (((Num, Num)) -> Bool, ((Num, Num)) -> Bool), ∀ cl : (Form) -> Bool, IN(cl, Eqclauses(L)) → definite(cl)"), t712))
}

///|
let eqclauses_definite_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EQCLAUSES_DEFINITE")

///|
/// `EQCLAUSES_DEFINITE`
pub fn eqclauses_definite() -> @kernel.Thm {
  eqclauses_definite_c.get()
}

///|
/// EQLOGIC_COMPLETE
fn step_63() -> Unit raise {
  let t1191 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@lists.all_mem()), @pair.forall_pair_thm(), @trivia.o_thm()]))
  let t1190 = @simp.rewrite_tac(@list.List([@lists.all2_all()]))
  let t1189 = @simp.rewrite_tac(@list.List([@lists.all2_map2()]))
  let t1188 = @tactics.match_mp_tac(@lib.el(4, @bool.conjuncts_rule(@bool.spec_all(provable_rules()))))
  let t1187 = @simp.rewrite_tac(@list.List([@theorems.left_forall_imp_thm(), @theorems.exists_refl()]))
  let t1186 = @simp.gen_rewrite_tac(fn(x1185 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x1179 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s1180 = @equal.land_conv(x1179)
      fn(x1181 : @kernel.Term) -> @kernel.Thm raise {
        s1180(x1181)
      }
    })((fn(x1182 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s1183 = @equal.binder_conv(x1182)
      fn(x1184 : @kernel.Term) -> @kernel.Thm raise {
        s1183(x1184)
      }
    })(x1185))
  }, @list.List([@theorems.swap_forall_thm()]))
  let t1178 = @simp.gen_rewrite_tac(fn(x1175 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s1176 = @equal.land_conv(x1175)
    fn(x1177 : @kernel.Term) -> @kernel.Thm raise {
      s1176(x1177)
    }
  }, @list.List([@theorems.swap_forall_thm()]))
  let t1174 = @simp.once_rewrite_tac(@list.List([@theorems.imp_conj_alt()]))
  let t1173 = @simp.once_rewrite_tac(@list.List([@theorems.eq_sym_eq()]))
  let t1172 = @simp.rewrite_tac(@list.List([@fol.termsubst(), @equal.gsym(@lists.map_o())]))
  let t1171 = @simp.rewrite_tac(@list.List([@theorems.exists_refl()]))
  let t1170 = @simp.simp_tac(@list.List([@theorems.left_forall_imp_thm(), @theorems.left_exists_and_thm(), @theorems.right_exists_and_thm()]))
  let t1169 = @simp.once_rewrite_tac(@list.List([@theorems.eq_sym_eq()]))
  let t1168 = @simp.rewrite_tac(@list.List([@equal.gsym(@fole.equal_def())]))
  let t1167 = @simp.rewrite_tac(@list.List([@fole.equal_def(), @fol.form_inj(), @lists.cons_11()]))
  let t1166 = @simp.rewrite_tac(@list.List([@trivia.o_thm(), formsubst_eq()]))
  let t1165 = @simp.simp_tac(@list.List([@sets.in_elim_thm(), @theorems.left_imp_exists_thm()]))
  let t1163 = @meson.meson_tac(@list.List([@resolution.negate_neg(), @resolution.negate_atom(), @resolution.atom(), @resolution.negate_negate(), @resolution.literal(), @fol.not_def(), @fol.form_distinct()]))
  let t1162 = @simp.rewrite_tac(@list.List([@fole.equal_def()]))
  let t1161 = @tactics.conv_tac(@equal.once_depth_conv(@pair.gen_beta_conv))
  let t1160 = @simp.rewrite_tac(@list.List([@lists.mem_map(), @pair.exists_pair_thm()]))
  let t1159 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("!((p : Bool) && !p)")), @sets.in_elim_thm()]))
  let t1158 = @simp.rewrite_tac(@list.List([@lists.mem(), @class.taut(@term_syntax.parse_term("(((a : Bool) || (b : Bool)) && (c : Bool)) == (a && c || b && c)"))]))
  let t1157 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.set_of_list(), @sets.in_set_of_list(), @lists.map(), @lists.mem_map(), @sets.in_image(), @sets.in_delete(), @sets.in_insert(), @sets.not_in_empty()]))
  let t1164 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@fol.expand_tac("cl"), t1157), t1158), t1159), t1160), t1161), t1162), t1163), @tactics.all_tac])
  let t1156 = @tactics.subgoal_then(@term_syntax.parse_term("IMAGE(op_tilde_tilde, DELETE((cl : (Form) -> Bool), op_eq_eq_eq(Fn((f : Num), MAP(FST, Varpairs((n : Num)))), Fn(f, MAP(SND, Varpairs(n)))))) == {op_eq_eq_eq((s : Term), (t : Term)) | MEM((s, t), Varpairs(n))}"), fn(x1153 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1154 = @tactics.subst1_tac(x1153)
    fn(x1155 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1154(x1155)
    }
  })
  let t1152 = @simp.asm_simp_tac(@list.List([@prolog.hypotheses_conclusion()]))
  let t1151 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.in_set_of_list())]))
  let t1150 = @simp.rewrite_tac(@list.List([@equal.gsym(@lists.all_mem())]))
  let t1149 = @simp.rewrite_tac(@list.List([@lists.all_map()]))
  let t1148 = @tactics.disch_then(fn(x1147 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1144 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1145 = @tactics.mp_tac(x1144)
      fn(x1146 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1145(x1146)
      }
    })(@bool.conjunct2(x1147))
  })
  let t1141 = @simp.gen_rewrite_rule(fn(x1140 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x1140
  }, @list.List([@prolog.all2_triv()]))
  let t1143 = @tactics.first_x_assum(fn(x1142 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1137 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1138 = @tactics.mp_tac(x1137)
      fn(x1139 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1138(x1139)
      }
    })(t1141(x1142))
  })
  let t1136 = @tactics.first_x_assum(fn(x1131 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_10 = x1131
    @simp.gen_rewrite_tac(fn(x1133 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s1134 = @equal.rand_conv(x1133)
      fn(x1135 : @kernel.Term) -> @kernel.Thm raise {
        s1134(x1135)
      }
    }, @list.List([@equal.gsym(th_10)]))
  })
  let t1129 = @simp.rewrite_tac(@list.List([@fole.equal_def(), @fol.form_distinct()]))
  let t1128 = @simp.rewrite_tac(@list.List([@sets.in_set_of_list(), @lists.mem()]))
  let t1127 = @fol.expand_tac("cl")
  let t1126 = @simp.rewrite_tac(@list.List([@resolution.positive(), @resolution.negative(), @fol.form_distinct(), @fol.not_def()]))
  let t1125 = @simp.asm_rewrite_tac(@list.List([]))
  let t1130 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@prolog.conclusion_definite()), t1125), t1126), t1127), t1128), t1129), @tactics.all_tac])
  let t1124 = @tactics.subgoal_then(@term_syntax.parse_term("conclusion((cl : (Form) -> Bool)) == op_eq_eq_eq(Fn((f : Num), MAP(FST, Varpairs((n : Num)))), Fn(f, MAP(SND, Varpairs(n))))"), fn(x1121 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_9 = x1121
    let t1123 = @tactics.assume_tac(th_9)
    @tactics.then_tac(@tactics.subst_all_tac(th_9), t1123)
  })
  let t1120 = @tactics.disch_then(fn(x1119 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.strip_assume_tac(@equal.gsym(x1119))
  })
  let t1117 = @term_syntax.parse_term("(n : Num)")
  let t1118 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(f : Num)"), t1117]))
  let t1116 = @simp.rewrite_tac(@list.List([@theorems.left_imp_exists_thm()]))
  let t1115 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm(), @pair.exists_pair_thm(), eqclause_func()]))
  let t1113 = @meson.asm_meson_tac(@list.List([provable_rules(), formsubst_eq()]))
  let t1112 = @simp.simp_tac(@list.List([@theorems.left_imp_exists_thm()]))
  let t1111 = @simp.once_rewrite_tac(@list.List([@theorems.eq_sym_eq()]))
  let t1110 = @simp.rewrite_tac(@list.List([formsubst_eq()]))
  let t1109 = @simp.rewrite_tac(@list.List([@equal.gsym(@fole.equal_def())]))
  let t1108 = @simp.rewrite_tac(@list.List([@theorems.forall_and_thm(), @theorems.left_forall_imp_thm(), @theorems.exists_refl()]))
  let t1107 = @simp.simp_tac(@list.List([@trivia.o_thm()]))
  let t1106 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) || (b : Bool) → (c : Bool)) == ((a → c) && (b → c))"))]))
  let t1105 = @simp.rewrite_tac(@list.List([@sets.in_insert(), @sets.not_in_empty()]))
  let t1103 = @meson.meson_tac(@list.List([@resolution.negate_neg(), @resolution.negate_atom(), @resolution.atom(), @resolution.negate_negate(), @resolution.literal(), @fol.not_def(), @fol.form_distinct()]))
  let t1102 = @simp.rewrite_tac(@list.List([@fole.equal_def()]))
  let t1101 = @simp.rewrite_tac(@list.List([@theorems.exists_or_thm(), @theorems.unwind_thm2(), @class.taut(@term_syntax.parse_term("!((p : Bool) && !p)"))]))
  let t1100 = @simp.once_rewrite_tac(@list.List([@theorems.swap_exists_thm()]))
  let t1099 = @simp.rewrite_tac(@list.List([@pair.pair_eq(), @equal.gsym(@theorems.conj_assoc())]))
  let t1098 = @tactics.conv_tac(@equal.once_depth_conv(@pair.gen_beta_conv))
  let t1097 = @simp.rewrite_tac(@list.List([@pair.exists_pair_thm()]))
  let t1096 = @simp.rewrite_tac(@list.List([@lists.mem(), @class.taut(@term_syntax.parse_term("(((a : Bool) || (b : Bool)) && (c : Bool)) == (a && c || b && c)"))]))
  let t1095 = @simp.rewrite_tac(@list.List([@lists.map(), @equal.gsym(@fole.equal_def())]))
  let t1094 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t1092 = @calc_num.num_conv(@term_syntax.parse_term("1"))
  let t1093 = @simp.rewrite_tac(@list.List([@calc_num.num_conv(@term_syntax.parse_term("2")), t1092, @fole.varpairs_def()]))
  let t1091 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.set_of_list(), @sets.in_set_of_list(), @lists.map(), @lists.mem_map(), @sets.in_image(), @sets.in_delete(), @sets.in_insert(), @sets.not_in_empty()]))
  let t1104 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@fol.expand_tac("cl"), t1091), t1093), t1094), t1095), t1096), t1097), t1098), t1099), t1100), t1101), t1102), t1103), @tactics.all_tac])
  let t1090 = @tactics.subgoal_then(@term_syntax.parse_term("IMAGE(op_tilde_tilde, DELETE((cl : (Form) -> Bool), Atom(0, MAP(SND, Varpairs(2))))) == {op_eq_eq_eq(V(2), V(0)), op_eq_eq_eq(V(2), V(3)), op_eq_eq_eq(V(0), V(1))}"), fn(x1087 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1088 = @tactics.subst1_tac(x1087)
    fn(x1089 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1088(x1089)
    }
  })
  let t1086 = @simp.asm_simp_tac(@list.List([@prolog.hypotheses_conclusion()]))
  let t1085 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.in_set_of_list())]))
  let t1084 = @simp.rewrite_tac(@list.List([@equal.gsym(@lists.all_mem())]))
  let t1083 = @simp.rewrite_tac(@list.List([@lists.all_map()]))
  let t1082 = @tactics.disch_then(fn(x1081 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1078 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1079 = @tactics.mp_tac(x1078)
      fn(x1080 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1079(x1080)
      }
    })(@bool.conjunct2(x1081))
  })
  let t1075 = @simp.gen_rewrite_rule(fn(x1074 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x1074
  }, @list.List([@prolog.all2_triv()]))
  let t1077 = @tactics.first_x_assum(fn(x1076 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1071 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1072 = @tactics.mp_tac(x1071)
      fn(x1073 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1072(x1073)
      }
    })(t1075(x1076))
  })
  let t1070 = @tactics.disch_then(@tactics.conjuncts_then(fn(x1069 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1066 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1067 = @tactics.subst_all_tac(x1066)
      fn(x1068 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1067(x1068)
      }
    })(@equal.sym(x1069))
  }))
  let t1065 = @simp.rewrite_tac(@list.List([@calc_num.arith(), @lists.map(), @lists.cons_11()]))
  let t1063 = @calc_num.num_conv(@term_syntax.parse_term("1"))
  let t1064 = @simp.asm_rewrite_tac(@list.List([@fole.varpairs_def(), @calc_num.num_conv(@term_syntax.parse_term("2")), t1063]))
  let t1062 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x1056 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1057 = @tactics.subst_all_tac(x1056)
    fn(x1058 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1057(x1058)
    }
  }, fn(x1059 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1060 = @tactics.mp_tac(x1059)
    fn(x1061 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1060(x1061)
    }
  }))
  let t1055 = @tactics.undisch_then(@term_syntax.parse_term("(n : Num) == 2"), fn(x1052 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1053 = @tactics.subst_all_tac(x1052)
    fn(x1054 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1053(x1054)
    }
  })
  let t1050 = @simp.asm_rewrite_tac(@list.List([@lists.length(), @lists.length_map(), @fole.length_varpairs(), @calc_num.arith()]))
  let t1046 = @term_syntax.parse_term("(LENGTH : (List[Term]) -> Num)")
  let t1051 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.disch_then(fn(x1049 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1048 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1043 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s1044 = @tactics.mp_tac(x1043)
        fn(x1045 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1044(x1045)
        }
      })(((x1047 : @kernel.Thm) => @equal.ap_term(t1046, x1047))(x1048))
    })(@bool.conjunct2(x1049))
  }), t1050)])
  let t1042 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 2"))
  let t1041 = @simp.rewrite_tac(@list.List([@fole.equal_def(), @fol.formsubst(), @fol.form_inj()]))
  let t1040 = @tactics.mp_tac(@kernel.assume_rule(@term_syntax.parse_term("formsubst((i : (Num) -> Term), Atom((p : Num), MAP(SND, Varpairs((n : Num))))) == op_eq_eq_eq((si : Term), (ti : Term))")))
  let t1038 = @simp.rewrite_tac(@list.List([@sets.in_set_of_list(), @lists.mem()]))
  let t1037 = @fol.expand_tac("cl")
  let t1036 = @simp.rewrite_tac(@list.List([@resolution.positive(), @resolution.negative(), @fol.form_distinct(), @fol.not_def()]))
  let t1035 = @simp.asm_rewrite_tac(@list.List([]))
  let t1039 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@prolog.conclusion_definite()), t1035), t1036), t1037), t1038), @tactics.all_tac])
  let t1034 = @tactics.subgoal_then(@term_syntax.parse_term("conclusion((cl : (Form) -> Bool)) == Atom((p : Num), MAP(SND, Varpairs((n : Num))))"), fn(x1031 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_8 = x1031
    let t1033 = @tactics.assume_tac(th_8)
    @tactics.then_tac(@tactics.subst_all_tac(th_8), t1033)
  })
  let t1030 = @tactics.disch_then(fn(x1029 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.strip_assume_tac(@equal.gsym(x1029))
  })
  let t1027 = @term_syntax.parse_term("(n : Num)")
  let t1028 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(p : Num)"), t1027]))
  let t1026 = @simp.rewrite_tac(@list.List([@theorems.left_imp_exists_thm()]))
  let t1114 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_elim_thm(), @pair.exists_pair_thm(), eqclause_pred()])), t1026), t1028), t1030), t1034), t1039), t1040), t1041), t1042), t1051), t1055), t1062), t1064), t1065), t1070), t1077), t1082), t1083), t1084), t1085), t1086), t1090), t1104), t1105), t1106), t1107), t1108), t1109), t1110), t1111), t1112), t1113)])
  let t1025 = @tactics.disch_then(@tactics.disj_cases_then(fn(x1022 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1023 = @tactics.mp_tac(x1022)
    fn(x1024 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1023(x1024)
    }
  }))
  let t1020 = @meson.asm_meson_tac(@list.List([provable_rules(), formsubst_eq()]))
  let t1019 = @simp.rewrite_tac(@list.List([@theorems.forall_and_thm(), @theorems.left_forall_imp_thm(), @theorems.exists_refl()]))
  let t1018 = @simp.simp_tac(@list.List([@trivia.o_thm()]))
  let t1017 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) || (b : Bool) → (c : Bool)) == ((a → c) && (b → c))"))]))
  let t1016 = @simp.rewrite_tac(@list.List([@sets.in_insert(), @sets.not_in_empty()]))
  let t1014 = @meson.meson_tac(@list.List([@resolution.negate_neg(), @resolution.negate_atom(), @resolution.atom(), @resolution.negate_negate(), @resolution.literal(), @fol.not_def(), @fol.form_distinct()]))
  let t1013 = @simp.rewrite_tac(@list.List([@fole.equal_def()]))
  let t1015 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_image(), @sets.in_delete(), @sets.in_insert(), @sets.not_in_empty()])), t1013), t1014), @tactics.all_tac])
  let t1012 = @tactics.subgoal_then(@term_syntax.parse_term("IMAGE(op_tilde_tilde, DELETE({Not(op_eq_eq_eq(V(0), V(1))), Not(op_eq_eq_eq(V(2), V(1))), op_eq_eq_eq(V(0), V(2))}, op_eq_eq_eq(V(0), V(2)))) == {op_eq_eq_eq(V(0), V(1)), op_eq_eq_eq(V(2), V(1))}"), fn(x1009 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1010 = @tactics.subst1_tac(x1009)
    fn(x1011 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1010(x1011)
    }
  })
  let t1008 = @simp.asm_simp_tac(@list.List([@prolog.hypotheses_conclusion()]))
  let t1007 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.in_set_of_list())]))
  let t1006 = @simp.rewrite_tac(@list.List([@equal.gsym(@lists.all_mem())]))
  let t1005 = @simp.rewrite_tac(@list.List([@lists.all_map()]))
  let t1004 = @tactics.disch_then(fn(x1003 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1000 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1001 = @tactics.mp_tac(x1000)
      fn(x1002 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1001(x1002)
      }
    })(@bool.conjunct2(x1003))
  })
  let t997 = @simp.gen_rewrite_rule(fn(x996 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x996
  }, @list.List([@prolog.all2_triv()]))
  let t999 = @tactics.first_x_assum(fn(x998 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x993 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s994 = @tactics.mp_tac(x993)
      fn(x995 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s994(x995)
      }
    })(t997(x998))
  })
  let t992 = @tactics.first_x_assum(fn(x987 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_7 = x987
    @simp.gen_rewrite_tac(fn(x989 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s990 = @equal.rand_conv(x989)
      fn(x991 : @kernel.Term) -> @kernel.Thm raise {
        s990(x991)
      }
    }, @list.List([@equal.sym(th_7)]))
  })
  let t985 = @meson.meson_tac(@list.List([@fol.not_def(), @fol.form_distinct()]))
  let t984 = @simp.rewrite_tac(@list.List([@resolution.positive(), @resolution.negative()]))
  let t983 = @simp.simp_tac(@list.List([@fole.equal_def(), @resolution.literal_v1()]))
  let t982 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) || (b : Bool) → (c : Bool)) == ((a → c) && (b → c))"))]))
  let t981 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) || (b : Bool)) && (c : Bool)) == (a && c || b && c)"))]))
  let t980 = @simp.simp_tac(@list.List([@sets.in_insert(), @sets.not_in_empty()]))
  let t979 = @simp.rewrite_tac(@list.List([@resolution.clause(), @sets.finite_insert(), @sets.finite_rules()]))
  let t978 = @simp.asm_rewrite_tac(@list.List([@sets.in_insert(), @sets.not_in_empty()]))
  let t986 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@prolog.conclusion_definite_alt()), t978), t979), t980), t981), t982), t983), t984), t985), @tactics.all_tac])
  let t1021 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("conclusion({Not(op_eq_eq_eq(V(0), V(1))), Not(op_eq_eq_eq(V(2), V(1))), op_eq_eq_eq(V(0), V(2))}) == op_eq_eq_eq(V(0), V(2))"), fn(x975 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_6 = x975
    let t977 = @tactics.assume_tac(th_6)
    @tactics.then_tac(@tactics.subst_all_tac(th_6), t977)
  }), t986), t992), t999), t1004), t1005), t1006), t1007), t1008), t1012), t1015), t1016), t1017), t1018), t1019), t1020), @tactics.all_tac])
  let t974 = @tactics.disch_then(@tactics.disj_cases_then2(fn(x968 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s969 = @tactics.subst_all_tac(x968)
    fn(x970 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s969(x970)
    }
  }, fn(x971 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s972 = @tactics.mp_tac(x971)
    fn(x973 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s972(x973)
    }
  }))
  let t966 = @meson.asm_meson_tac(@list.List([provable_rules()]))
  let t965 = @tactics.first_x_assum(fn(x960 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_5 = x960
    @simp.gen_rewrite_tac(fn(x962 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s963 = @equal.rand_conv(x962)
      fn(x964 : @kernel.Term) -> @kernel.Thm raise {
        s963(x964)
      }
    }, @list.List([@equal.sym(th_5)]))
  })
  let t958 = @simp.rewrite_tac(@list.List([@resolution.positive(), @fole.equal_def(), @resolution.negative(), @fol.not_def(), @fol.form_distinct()]))
  let t957 = @simp.asm_rewrite_tac(@list.List([@sets.in_sing()]))
  let t959 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@prolog.conclusion_definite()), t957), t958), @tactics.all_tac])
  let t967 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("conclusion({op_eq_eq_eq(V(0), V(0))}) == op_eq_eq_eq(V(0), V(0))"), fn(x954 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s955 = @tactics.subst_all_tac(x954)
    fn(x956 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s955(x956)
    }
  }), t959), t965), t966), @tactics.all_tac])
  let t953 = @tactics.disch_then(@tactics.disj_cases_then2(fn(x947 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s948 = @tactics.subst_all_tac(x947)
    fn(x949 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s948(x949)
    }
  }, fn(x950 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s951 = @tactics.mp_tac(x950)
    fn(x952 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s951(x952)
    }
  }))
  let t946 = @simp.rewrite_tac(@list.List([eqclauses_def(), @sets.in_union(), @sets.in_insert(), @equal.gsym(@theorems.disj_assoc())]))
  let t945 = @tactics.disch_then(fn(x942 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_4 = x942
    let t944 = @tactics.mp_tac(th_4)
    @tactics.then_tac(@tactics.assume_tac(@drule.match_mp(eqclauses_definite())(th_4)), t944)
  })
  let t940 = @meson.asm_meson_tac(@list.List([provable_rules()]))
  let t939 = @tactics.disch_then(fn(x938 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x935 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s936 = @tactics.subst_all_tac(x935)
      fn(x937 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s936(x937)
      }
    })(@equal.sym(x938))
  })
  let t933 = @simp.rewrite_tac(@list.List([@fole.equal_def(), @sets.not_in_empty(), @calc_num.arith(), @resolution.literal_v1()]))
  let t932 = @simp.simp_tac(@list.List([@sets.card_clauses(), @sets.finite_insert(), @sets.finite_empty()]))
  let t930 = @meson.asm_meson_tac(@list.List([]))
  let t931 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_elim_thm(), @sets.in_sing()])), t930), @tactics.all_tac])
  let t929 = @tactics.subgoal_then(@term_syntax.parse_term("{(p : Form) | p == op_eq_eq_eq((s0 : Term), (t0 : Term)) && positive(p)} == {op_eq_eq_eq(s0, t0)}"), fn(x926 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s927 = @tactics.subst1_tac(x926)
    fn(x928 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s927(x928)
    }
  })
  let t925 = @simp.simp_tac(@list.List([@sets.finite_insert(), @sets.finite_empty(), @sets.in_sing()]))
  let t924 = @simp.rewrite_tac(@list.List([@resolution.clause()]))
  let t922 = @meson.meson_tac(@list.List([@fol.form_distinct()]))
  let t923 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@resolution.positive(), @resolution.negative(), @fole.equal_def(), @fol.not_def()])), t922), @tactics.all_tac])
  let t921 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(b : Bool) && (b → (a : Bool)) → a && b")))
  let t920 = @simp.rewrite_tac(@list.List([@prolog.definite(), @sets.in_sing()]))
  let t934 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@prolog.conclusion_definite()), t920), t921), @tactics.conj_tac), t923), @tactics.disch_tac), t924), t925), t929), t931), t932), t933), @tactics.all_tac])
  let t919 = @tactics.subgoal_then(@term_syntax.parse_term("conclusion({op_eq_eq_eq((s0 : Term), (t0 : Term))}) == op_eq_eq_eq(s0, t0)"), fn(x916 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s917 = @tactics.subst1_tac(x916)
    fn(x918 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s917(x918)
    }
  })
  let t915 = @tactics.disch_then(fn(x912 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s913 = @tactics.subst_all_tac(x912)
    fn(x914 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s913(x914)
    }
  })
  let t910 = @term_syntax.parse_term("(t0 : Term)")
  let t911 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(s0 : Term)"), t910]))
  let t909 = @simp.asm_rewrite_tac(@list.List([@theorems.left_imp_exists_thm()]))
  let t905 = @term_syntax.parse_term("(e : Form)")
  let t908 = @tactics.first_x_assum(fn(x907 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x902 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s903 = @tactics.mp_tac(x902)
      fn(x904 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s903(x904)
      }
    })(((x906 : @kernel.Thm) => @bool.spec(t905, x906))(x907))
  })
  let t901 = @tactics.undisch_tac(@term_syntax.parse_term("formsubst((i : (Num) -> Term), conclusion((cl : (Form) -> Bool))) == op_eq_eq_eq((si : Term), (ti : Term))"))
  let t900 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Form)"))
  let t941 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@sets.in_elim_thm(), @theorems.left_imp_exists_thm()])), t900), @tactics.strip_tac), t901), t908), t909), t911), t915), t919), t934), t939), t940), @tactics.all_tac])
  let t899 = @tactics.disch_then(@tactics.disj_cases_then(fn(x896 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s897 = @tactics.mp_tac(x896)
    fn(x898 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s897(x898)
    }
  }))
  let t895 = @simp.rewrite_tac(@list.List([@sets.in_union(), @sets.in_insert(), @equal.gsym(@theorems.disj_assoc())]))
  let t894 = @tactics.undisch_tac(@term_syntax.parse_term("IN((cl : (Form) -> Bool), UNION({{(e : Form)} | IN(e, (E : (Form) -> Bool))}, Eqclauses(language(INSERT(op_eq_eq_eq((s : Term), (t : Term)), E)))))"))
  let t892 = @term_syntax.parse_term("(ti : Term)")
  let t893 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(si : Term)"), t892]))
  let t891 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) && (c : Bool) → (d : Bool)) → a && (b : Bool) && c → d")))
  let t888 = @term_syntax.parse_term("(ns : List[Num])")
  let t889 = @term_syntax.parse_term("(i : (Num) -> Term)")
  let t890 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(cl : (Form) -> Bool)"), t889, t888]))
  let t887 = @tactics.match_mp_tac(@prolog.ibackchain_induct())
  let t885 = @meson.meson_tac(@list.List([]))
  let t884 = @simp.asm_rewrite_tac(@list.List([]))
  let t883 = @tactics.disch_then(fn(x881 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_3 = x881
    @tactics.then_tac(@tactics.disch_tac, @tactics.mp_tac(th_3))
  })
  let t877 = @term_syntax.parse_term("op_eq_eq_eq((s : Term), (t : Term))")
  let t880 = @tactics.disch_then(fn(x879 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x874 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s875 = @tactics.mp_tac(x874)
      fn(x876 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s875(x876)
      }
    })(((x878 : @kernel.Thm) => @bool.spec(t877, x878))(x879))
  })
  let t873 = @tactics.match_mp_tac(@theorems.mono_forall())
  let t886 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.left_imp_exists_thm()])), t873), @tactics.gen_tac), t880), t883), t884), t885)])
  let t872 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, ∀ p : Form, ibackchain(UNION({{(e : Form)} | IN(e, (E : (Form) -> Bool))}, Eqclauses(language(INSERT(op_eq_eq_eq((s : Term), (t : Term)), E)))), n, p) → (∀ s : Term, ∀ t : Term, p == op_eq_eq_eq(s, t) → op_bar_minus(E, op_eq_eq_eq(s, t)))"), fn(x869 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s870 = @tactics.mp_tac(x869)
    fn(x871 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s870(x871)
    }
  })
  let t867 = @simp.simp_tac(@list.List([@sets.card_clauses(), @sets.finite_rules(), @calc_num.arith(), @sets.not_in_empty()]))
  let t865 = @meson.meson_tac(@list.List([@fole.equal_def(), @resolution.positive(), @resolution.negative(), @fol.not_def(), @fol.form_distinct()]))
  let t866 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_elim_thm(), @sets.in_sing()])), t865), @tactics.all_tac])
  let t864 = @tactics.subgoal_then(@term_syntax.parse_term("{(p : Form) | p == op_eq_eq_eq((u : Term), (v : Term)) && positive(p)} == {op_eq_eq_eq(u, v)}"), fn(x861 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s862 = @tactics.subst1_tac(x861)
    fn(x863 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s862(x863)
    }
  })
  let t860 = @simp.rewrite_tac(@list.List([@equal.gsym(@fole.equal_def())]))
  let t859 = @simp.simp_tac(@list.List([@sets.finite_rules(), @prolog.definite(), @resolution.clause(), @sets.in_sing(), @resolution.literal_v1(), @fole.equal_def()]))
  let t858 = @tactics.disch_then(fn(x855 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s856 = @tactics.subst1_tac(x855)
    fn(x857 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s856(x857)
    }
  })
  let t853 = @term_syntax.parse_term("(v : Term)")
  let t854 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(u : Term)"), t853]))
  let t852 = @simp.rewrite_tac(@list.List([@theorems.left_imp_exists_thm()]))
  let t851 = @tactics.disch_then(fn(x843 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x843
    let t848 = @bool.conjunct1(th_2)
    @tactics.first_assum(fn(x850 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x845 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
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
  let t841 = @simp.simp_tac(@list.List([@sets.in_elim_thm(), @theorems.left_imp_exists_thm()]))
  let t840 = @simp.rewrite_tac(@list.List([eqclauses_definite()]))
  let t839 = @simp.rewrite_tac(@list.List([@sets.in_union(), @class.taut(@term_syntax.parse_term("((a : Bool) || (b : Bool) → (c : Bool)) == ((a → c) && (b → c))"))]))
  let t837 = @meson.asm_meson_tac(@list.List([]))
  let t836 = @simp.simp_tac(@list.List([@fol.satisfies(), @fol.valuation(), @sets.in_sing()]))
  let t834 = @meson.meson_tac(@list.List([]))
  let t833 = @simp.rewrite_tac(@list.List([@sets.in_sing(), @theorems.unwind_thm2()]))
  let t832 = @simp.simp_tac(@list.List([@resolution.holds_interp(), @sets.finite_rules()]))
  let t831 = @simp.simp_tac(@list.List([@theorems.left_imp_exists_thm(), @theorems.left_and_exists_thm(), @theorems.right_and_exists_thm()]))
  let t830 = @simp.rewrite_tac(@list.List([@sets.in_image(), @sets.in_elim_thm(), @sets.in_sing()]))
  let t829 = @tactics.disch_then(fn(x828 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x825 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s826 = @tactics.mp_tac(x825)
      fn(x827 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s826(x827)
      }
    })(@bool.conjunct1(x828))
  })
  let t824 = @simp.simp_tac(@list.List([]))
  let t823 = @simp.rewrite_tac(@list.List([@theorems.forall_and_thm()]))
  let t822 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) || (b : Bool) → (c : Bool)) == ((a → c) && (b → c))"))]))
  let t821 = @simp.rewrite_tac(@list.List([@sets.in_union(), @class.taut(@term_syntax.parse_term("(((a : Bool) || (b : Bool)) && (c : Bool)) == (a && c || b && c)"))]))
  let t820 = @simp.asm_rewrite_tac(@list.List([@fol.satisfies(), @fol.valuation()]))
  let t835 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @simp.simp_tac(@list.List([@sets.image_union(), @equal.gsym(eqclauses_eqaxioms())]))), @tactics.disch_tac), t820), t821), t822), t823), t824), t829), t830), t831), t832), t833), t834), @tactics.all_tac])
  let t818 = @simp.rewrite_tac(@list.List([@sets.in_(), @logic_canon.terms_rules()]))
  let t817 = @tactics.exists_tac(@term_syntax.parse_term("V(0)"))
  let t816 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.not_in_empty(), @class.not_forall_thm()]))
  let t819 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x813 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s814 = @tactics.subst1_tac(x813)
    fn(x815 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s814(x815)
    }
  }), t816), t817), t818), @tactics.all_tac])
  let t811 = @simp.asm_rewrite_tac(@list.List([@sets.in_union()]))
  let t810 = @simp.rewrite_tac(@list.List([@fole.functions_union(), @fole.functions_eqaxiom()]))
  let t809 = @simp.rewrite_tac(@list.List([@equal.gsym(@fol.language())]))
  let t808 = @simp.asm_rewrite_tac(@list.List([]))
  let t807 = @tactics.match_mp_tac(@bool.conjunct2(@bool.spec_all(@logic_canon.terms_rules())))
  let t806 = @tactics.conv_tac(@equal.once_depth_conv(@class.eta_conv))
  let t805 = @simp.rewrite_tac(@list.List([@sets.in_()]))
  let t804 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x798 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s799 = @tactics.assume_tac(x798)
    fn(x800 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s799(x800)
    }
  }, fn(x801 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s802 = @tactics.mp_tac(x801)
    fn(x803 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s802(x803)
    }
  }))
  let t797 = @tactics.repeat_tac(@tactics.gen_tac)
  let t796 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t812 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@fol.interpretation(), @fol.language(), @fol.dom_def()])), t796), t797), t804), t805), t806), @tactics.strip_tac), t807), t808), t809), t810), t811), @tactics.all_tac])
  let t794 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((w : Bool) && (x : Bool) → (a1 : Bool)) && (w → (b1 : Bool)) && (w → b1 → (y : Bool) → (c1 : Bool) && (d1 : Bool)) && (w → (e1 : Bool) → (z : Bool)) → (a1 && b1 && c1 && d1 → e1) → w && x && y → z")))
  let t793 = @simp.asm_rewrite_tac(@list.List([]))
  let t792 = @tactics.x_gen_tac(@term_syntax.parse_term("(C : ((Term) -> Bool, (Num, List[Term]) -> Term, (Num, List[Term]) -> Bool))"))
  let t791 = @tactics.first_x_assum(fn(x788 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x788
    let t790 = @tactics.match_mp_tac(@theorems.mono_forall())
    @tactics.then_tac(@tactics.mp_tac(th_1), t790)
  })
  let t787 = @tactics.disch_then(fn(x785 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x785
    @simp.once_rewrite_tac(@list.List([@drule.match_mp(@prolog.iminmodel_minimal())(th)]))
  })
  let t784 = @list.List([@simp.rewrite_tac(@list.List([@resolution.atom(), @fole.equal_def()])), @tactics.all_tac])
  let t783 = @tactics.subgoal_then(@term_syntax.parse_term("atom(op_eq_eq_eq((s : Term), (t : Term)))"), fn(x780 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s781 = @tactics.mp_tac(x780)
    fn(x782 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s781(x782)
    }
  })
  let t838 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(v : (Num) -> Term)")), @tactics.disch_tac), t783), t784), t787), t791), t792), t793), t794), @tactics.conj_tac), t812), @tactics.conj_tac), t819), @tactics.conj_tac), t835), t836), t837), @tactics.all_tac])
  let t779 = @simp.asm_rewrite_tac(@list.List([]))
  let t777 = @simp.asm_rewrite_tac(@list.List([@fole.functions_insert(), @sets.union_aci()]))
  let t776 = @simp.rewrite_tac(@list.List([@fole.functions_insert()]))
  let t778 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.image_union(), @fole.functions_union(), functions_eqclauses()])), t776), t777), @tactics.all_tac])
  let t775 = @tactics.subgoal_then(@term_syntax.parse_term("functions(IMAGE(interp, UNION({{(e : Form)} | IN(e, (E : (Form) -> Bool))}, Eqclauses(language(INSERT(op_eq_eq_eq((s : Term), (t : Term)), E)))))) == functions(INSERT(op_eq_eq_eq(s, t), E))"), fn(x772 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s773 = @tactics.assume_tac(x772)
    fn(x774 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s773(x774)
    }
  })
  let t770 = @meson.meson_tac(@list.List([]))
  let t769 = @simp.rewrite_tac(@list.List([@sets.in_unions(), @sets.in_sing(), @sets.in_elim_thm()]))
  let t768 = @simp.rewrite_tac(@list.List([@theorems.unwind_thm2()]))
  let t767 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) && (b : Bool)) && (c : Bool)) == (b && a && c)"))]))
  let t766 = @simp.gen_rewrite_tac(fn(x763 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s764 = @equal.land_conv(x763)
    fn(x765 : @kernel.Term) -> @kernel.Thm raise {
      s764(x765)
    }
  }, @list.List([@theorems.swap_exists_thm()]))
  let t762 = @simp.once_rewrite_tac(@list.List([@theorems.left_and_exists_thm()]))
  let t761 = @simp.rewrite_tac(@list.List([@theorems.unwind_thm2()]))
  let t760 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) && (b : Bool)) && (c : Bool)) == (b && a && c)"))]))
  let t759 = @simp.gen_rewrite_tac(fn(x756 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s757 = @equal.land_conv(x756)
    fn(x758 : @kernel.Term) -> @kernel.Thm raise {
      s757(x758)
    }
  }, @list.List([@theorems.swap_exists_thm()]))
  let t755 = @simp.once_rewrite_tac(@list.List([@theorems.left_and_exists_thm()]))
  let t754 = @simp.rewrite_tac(@list.List([@sets.in_unions(), @fol.functions(), @sets.in_elim_thm()]))
  let t753 = @simp.gen_rewrite_tac(fn(x752 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x752
  }, @list.List([@sets.extension()]))
  let t751 = @simp.gen_rewrite_tac(fn(x748 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s749 = @equal.rand_conv(x748)
    fn(x750 : @kernel.Term) -> @kernel.Thm raise {
      s749(x750)
    }
  }, @list.List([@fol.functions()]))
  let t746 = @simp.simp_tac(@list.List([@sets.in_elim_thm(), @theorems.left_imp_exists_thm(), @sets.finite_rules()]))
  let t747 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@positive.functions_image_interp()), t746), @tactics.all_tac])
  let t745 = @tactics.exists_tac(@term_syntax.parse_term("UNIONS({functions((p : (Form) -> Bool)) | IN(p, {{(e : Form)} | IN(e, (E : (Form) -> Bool))})})"))
  let t771 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.eq_trans()), t745), @tactics.conj_tac), t747), t751), t753), t754), @tactics.gen_tac), t755), t759), t760), t761), t762), t766), t767), t768), t769), t770), @tactics.all_tac])
  let t744 = @tactics.subgoal_then(@term_syntax.parse_term("functions(IMAGE(interp, {{(e : Form)} | IN(e, (E : (Form) -> Bool))})) == functions(E)"), fn(x741 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s742 = @tactics.assume_tac(x741)
    fn(x743 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s742(x743)
    }
  })
  let t740 = @list.List([@simp.rewrite_tac(@list.List([@fole.equal_def(), @resolution.atom()])), @tactics.all_tac])
  let t739 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(b : Bool) && (c : Bool) && (a : Bool) → (a && b → c == (d : Bool)) → d")))
  let t738 = @term_syntax.parse_term("op_eq_eq_eq((s : Term), (t : Term))")
  let t868 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("UNION({{(e : Form)} | IN(e, (E : (Form) -> Bool))}, Eqclauses(language(INSERT(op_eq_eq_eq((s : Term), (t : Term)), E))))"), t738]), @prolog.ibackchain_minimal())), t739), @tactics.conj_tac), t740), t744), t771), t775), t778), t779), @tactics.conj_tac), t838), t839), t840), t841), @tactics.gen_tac), t842), t851), t852), t854), t858), t859), t860), t864), t866), t867), @tactics.all_tac])
  let t737 = @tactics.subgoal_then(@term_syntax.parse_term("∃ n : Num, ibackchain(UNION({{(e : Form)} | IN(e, (E : (Form) -> Bool))}, Eqclauses(language(INSERT(op_eq_eq_eq((s : Term), (t : Term)), E)))), n, op_eq_eq_eq(s, t))"), fn(x734 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s735 = @tactics.mp_tac(x734)
    fn(x736 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s735(x736)
    }
  })
  let t732 = @equal.gsym(language_insert_not_uclose())
  let t733 = @simp.rewrite_tac(@list.List([@equal.gsym(functions_insert_not_uclose()), t732]))
  let t730 = @equal.gsym(lemma1())
  let t731 = @simp.rewrite_tac(@list.List([@fole.satisfies_union(), @equal.gsym(@theorems.conj_assoc()), t730]))
  let t729 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) && (b → (c : Bool))) == (a && b && c)"))]))
  let t728 = @simp.simp_tac(@list.List([@equal.gsym(@fole.satisfies_not())]))
  let t727 = @simp.rewrite_tac(@list.List([lemma2()]))
  let t726 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) && (c : Bool)) == (a && b && (b → c))"))]))
  let t725 = @simp.rewrite_tac(@list.List([@fole.normal_thm()]))
  let t724 = @simp.once_rewrite_tac(@list.List([functions_insert_not_uclose(), language_insert_not_uclose()]))
  let t723 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) && (c : Bool) && (b → (d : Bool))) == (a && b && c && d)"))]))
  let t722 = @simp.simp_tac(@list.List([@fole.satisfies_not()]))
  let t721 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) && (c : Bool) && (d : Bool)) == (a && b && c && (b → d))"))]))
  let t720 = @simp.once_rewrite_tac(@list.List([lemma1()]))
  let t719 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x713 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s714 = @tactics.assume_tac(x713)
    fn(x715 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s714(x715)
    }
  }, fn(x716 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s717 = @tactics.mp_tac(x716)
    fn(x718 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s717(x718)
    }
  }))
  let t1192 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t719), t720), t721), t722), t723), t724), t725), t726), t727), t728), t729), t731), t733), @tactics.disch_tac), t737), t868), t872), t886), t887), t890), t891), @tactics.strip_tac), t893), @tactics.disch_tac), t894), t895), t899), t941), t945), t946), t953), t967), t974), t1021), t1025), t1114), t1115), t1116), t1118), t1120), t1124), t1130), t1136), t1143), t1148), t1149), t1150), t1151), t1152), t1156), t1164), t1165), t1166), t1167), t1168), t1169), t1170), t1171), t1172), t1173), t1174), t1178), t1186), t1187), @tactics.disch_tac), t1188), t1189), t1190), t1191)
  eqlogic_complete_c.set(@tactics.prove(@term_syntax.parse_term("∀ E : (Form) -> Bool, ∀ s : Term, ∀ t : Term, (∀ e : Form, IN(e, E) → (∃ s : Term, ∃ t : Term, e == op_eq_eq_eq(s, t))) && (∀ M : ((Term) -> Bool, (Num, List[Term]) -> Term, (Num, List[Term]) -> Bool), interpretation(language(INSERT(op_eq_eq_eq(s, t), E)), M) && !(Dom(M) == {}) && normal(functions(INSERT(op_eq_eq_eq(s, t), E)), M) && satisfies(M, E) → satisfies(M, {op_eq_eq_eq(s, t)})) → op_bar_minus(E, op_eq_eq_eq(s, t))"), t1192))
}

///|
let eqlogic_complete_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EQLOGIC_COMPLETE")

///|
/// `EQLOGIC_COMPLETE`
pub fn eqlogic_complete() -> @kernel.Thm {
  eqlogic_complete_c.get()
}

///|
/// EQLOGIC_SOUND
fn step_64() -> Unit raise {
  let t1227 = @simp.rewrite_tac(@list.List([@sets.subset_univ()]))
  let t1226 = @tactics.first_assum(fn(x1223 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x1223
    let t1225 = @tactics.match_mp_tac(@fol.interpretation_sublanguage())
    @tactics.then_tac(@tactics.mp_tac(th_1), t1225)
  })
  let t1222 = @simp.asm_rewrite_tac(@list.List([]))
  let t1221 = @tactics.exists_tac(@term_syntax.parse_term("(UNIV : ((Num, Num)) -> Bool)"))
  let t1220 = @tactics.match_mp_tac(@fol.interpretation_termval())
  let t1219 = @simp.rewrite_tac(@list.List([@trivia.o_thm(), @fol.valuation()]))
  let t1218 = @tactics.first_assum(@tactics.match_mp_tac)
  let t1217 = @tactics.repeat_tac(@tactics.gen_tac)
  let t1216 = @simp.rewrite_tac(@list.List([@fol.termval_termsubst()]))
  let t1215 = @tactics.disch_then(@tactics.conjuncts_then(fn(x1214 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1211 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1212 = @tactics.subst_all_tac(x1211)
      fn(x1213 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1212(x1213)
      }
    })(@equal.sym(x1214))
  }))
  let t1210 = @tactics.repeat_tac(@tactics.gen_tac)
  let t1209 = @simp.rewrite_tac(@list.List([@fole.equal_def(), @fol.form_inj(), @lists.cons_11()]))
  let t1208 = @simp.rewrite_tac(@list.List([formsubst_eq()]))
  let t1228 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t1208), t1209), t1210), t1215), t1216), t1217), @tactics.disch_tac), t1218), t1219), @tactics.gen_tac), t1220), t1221), t1222), t1226), t1227)
  let t1207 = @simp.asm_simp_tac(@list.List([]))
  let t1206 = @tactics.match_mp_tac(@lists.mono_all2())
  let t1205 = @tactics.undisch_tac(@term_syntax.parse_term("ALL2((l : Term) => (r : Term) => ∀ v : (Num) -> A, valuation((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), v) → termval(M, v, l) == termval(M, v, r), (a : List[Term]), (b : List[Term]))"))
  let t1204 = @tactics.match_mp_tac(map_eq_all2())
  let t1203 = @simp.rewrite_tac(@list.List([@fol.termval()]))
  let t1229 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1203), @tactics.ap_term_tac), t1204), t1205), t1206), t1207)
  let t1230 = @list.List([@meson.asm_meson_tac(@list.List([])), t1229, t1228])
  let t1202 = @tactics.repeat_tac(@tactics.conj_tac)
  let t1201 = @simp.asm_simp_tac(@list.List([]))
  let t1200 = @simp.simp_tac(@list.List([equal_inj_alt(), @theorems.left_forall_imp_thm(), @theorems.right_exists_and_thm(), @theorems.left_exists_and_thm(), @theorems.exists_refl()]))
  let t1199 = @tactics.match_mp_tac(provable_induct())
  let t1198 = @simp.rewrite_tac(@list.List([@fole.normal(), @fol.satisfies(), terms_univ(), @sets.in_univ()]))
  let t1197 = @tactics.subgoal_then(@term_syntax.parse_term("∀ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), normal(UNIV, M) && interpretation((UNIV, UNIV), M) && (∀ v : (Num) -> A, ∀ p : Form, valuation(M, v) && IN(p, (E : (Form) -> Bool)) → holds(M, v, p)) → (∀ a : Form, op_bar_minus(E, a) → (∀ s : Term, ∀ t : Term, a == op_eq_eq_eq(s, t) → (∀ v : (Num) -> A, valuation(M, v) → holds(M, v, op_eq_eq_eq(s, t)))))"), fn(x1195 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1195
    @meson.meson_tac(@list.List([th]))
  })
  let t1194 = @simp.rewrite_tac(@list.List([@theorems.left_forall_imp_thm(), @theorems.right_exists_and_thm(), @theorems.exists_refl()]))
  let t1193 = @simp.simp_tac(@list.List([@sets.in_insert(), @sets.not_in_empty()]))
  let t1231 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@fol.satisfies()]))), t1193), t1194), t1197), @tactics.gen_tac), t1198), @tactics.strip_tac), t1199), t1200), t1201), t1202), t1230)
  eqlogic_sound_c.set(@tactics.prove(@term_syntax.parse_term("∀ E : (Form) -> Bool, ∀ s : Term, ∀ t : Term, op_bar_minus(E, op_eq_eq_eq(s, t)) → (∀ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), normal(UNIV, M) && interpretation((UNIV, UNIV), M) && satisfies(M, E) → satisfies(M, {op_eq_eq_eq(s, t)}))"), t1231))
}

///|
let eqlogic_sound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EQLOGIC_SOUND")

///|
/// `EQLOGIC_SOUND`
pub fn eqlogic_sound() -> @kernel.Thm {
  eqlogic_sound_c.get()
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
