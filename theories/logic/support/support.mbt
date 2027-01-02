// Translated from upstream Logic/support.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Logic/support")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// NEGATE_LITERAL
fn step_1() -> Unit raise {
  let t3 = @meson.asm_meson_tac(@list.List([@resolution.thm("ATOM"), @resolution.thm("NEGATE_ATOM"), @resolution.thm("NEGATE_NEG")]))
  let t2 = @simp.asm_simp_tac(@list.List([]))
  let t1 = @tactics.repeat_tac(@tactics.strip_tac)
  let t4 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@resolution.thm("literal"), @resolution.thm("ATOM")])), t1), t2), t3)
  thm_store.set("NEGATE_LITERAL", @tactics.prove(@term_syntax.parse_term("∀ q : Form, literal(q) → literal(op_tilde_tilde(q))"), t4))
}

///|
/// RESOLVE_CLAUSE
fn step_2() -> Unit raise {
  let t5 = @meson.meson_tac(@list.List([@sets.thm("DELETE_SUBSET"), @sets.thm("FINITE_SUBSET")]))
  let t6 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@resolution.thm("clause"), @resolution.thm("resolve"), @sets.thm("FINITE_UNION"), @sets.thm("IN_UNION"), @sets.thm("IN_DELETE")])), t5)
  thm_store.set("RESOLVE_CLAUSE", @tactics.prove(@term_syntax.parse_term("∀ c1 : (Form) -> Bool, ∀ c2 : (Form) -> Bool, ∀ p : Form, clause(c1) && clause(c2) → clause(resolve(p, c1, c2))"), t6))
}

///|
/// PRESPROOF_CLAUSE
fn step_3() -> Unit raise {
  let t9 = @meson.asm_meson_tac(@list.List([thm_store.get("RESOLVE_CLAUSE")]))
  let t8 = @tactics.match_mp_tac(@resolution.thm("presproof_INDUCT"))
  let t7 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_FORALL_IMP_THM")]))
  let t10 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ")])), @tactics.gen_tac), t7), @tactics.disch_tac), t8), t9)
  thm_store.set("PRESPROOF_CLAUSE", @tactics.prove(@term_syntax.parse_term("∀ hyps : ((Form) -> Bool) -> Bool, ∀ cl : (Form) -> Bool, (∀ c : (Form) -> Bool, IN(c, hyps) → clause(c)) && presproof(hyps, cl) → clause(cl)"), t10))
}

///|
/// RESOLVE_MONO
fn step_4() -> Unit raise {
  let t11 = @meson.meson_tac(@list.List([]))
  let t12 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @resolution.thm("resolve"), @sets.thm("IN_UNION"), @sets.thm("IN_DELETE")])), t11)
  thm_store.set("RESOLVE_MONO", @tactics.prove(@term_syntax.parse_term("∀ c1 : (Form) -> Bool, ∀ c2 : (Form) -> Bool, ∀ c1' : (Form) -> Bool, ∀ c2' : (Form) -> Bool, ∀ p : Form, SUBSET(c1, c1') && SUBSET(c2, c2') → SUBSET(resolve(p, c1, c2), resolve(p, c1', c2'))"), t12))
}

///|
/// RESOLVE_SYM
fn step_5() -> Unit raise {
  let t13 = @simp.simp_tac(@list.List([@resolution.thm("resolve"), @resolution.thm("NEGATE_NEGATE"), @sets.thm("UNION_ACI")]))
  thm_store.set("RESOLVE_SYM", @tactics.prove(@term_syntax.parse_term("∀ c1 : (Form) -> Bool, ∀ c2 : (Form) -> Bool, ∀ p : Form, literal(p) → resolve(op_tilde_tilde(p), c1, c2) == resolve(p, c2, c1)"), t13))
}

///|
/// RESOLVE_TAUT_L
fn step_6() -> Unit raise {
  let t28 = @meson.asm_meson_tac(@list.List([@resolution.thm("NEGATE_REFL"), @resolution.thm("NEGATE_NEGATE")]))
  let t27 = @list.List([@tactics.first_x_assum(@tactics.disj_cases_then((x24 : @kernel.Thm) => @tactics.subst_all_tac(x24))), @tactics.all_tac])
  let t23 = @class.asm_cases_tac(@term_syntax.parse_term("(p : Form) == (q : Form) || p == op_tilde_tilde(q)"))
  let t22 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(q : Form)"))(@tactics.strip_assume_tac))
  let t21 = @tactics.disch_then(@tactics.conjuncts_then2((x15 : @kernel.Thm) => @tactics.assume_tac(x15), (x18 : @kernel.Thm) => @tactics.mp_tac(x18)))
  let t14 = @tactics.repeat_tac(@tactics.gen_tac)
  let t29 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@given.thm("tautologous"), @sets.thm("SUBSET"), @resolution.thm("resolve"), @sets.thm("IN_DELETE"), @sets.thm("IN_UNION"), @resolution.thm("clause")])), t14), t21), t22), t23), t27), t28)
  thm_store.set("RESOLVE_TAUT_L", @tactics.prove(@term_syntax.parse_term("∀ c1 : (Form) -> Bool, ∀ c2 : (Form) -> Bool, ∀ p : Form, clause(c1) && tautologous(c1) → tautologous(resolve(p, c1, c2)) || SUBSET(c2, resolve(p, c1, c2))"), t29))
}

///|
/// RESOLVE_TAUT_R
fn step_7() -> Unit raise {
  let t51 = @meson.asm_meson_tac(@list.List([@resolution.thm("NEGATE_REFL"), @resolution.thm("NEGATE_NEGATE")]))
  let t50 = @list.List([@tactics.first_x_assum(@tactics.disj_cases_then((x47 : @kernel.Thm) => @tactics.subst_all_tac(x47))), @tactics.all_tac])
  let t46 = @class.asm_cases_tac(@term_syntax.parse_term("(p : Form) == (q : Form) || p == op_tilde_tilde(q)"))
  let t45 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(q : Form)"))(@tactics.strip_assume_tac))
  let t44 = @tactics.disch_then(@tactics.conjuncts_then2((x38 : @kernel.Thm) => @tactics.mp_tac(x38), (x41 : @kernel.Thm) => @tactics.assume_tac(x41)))
  let t37 = @tactics.disch_then(@tactics.conjuncts_then2((x31 : @kernel.Thm) => @tactics.assume_tac(x31), (x34 : @kernel.Thm) => @tactics.mp_tac(x34)))
  let t30 = @tactics.repeat_tac(@tactics.gen_tac)
  let t52 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@given.thm("tautologous"), @sets.thm("SUBSET"), @resolution.thm("resolve"), @sets.thm("IN_DELETE"), @sets.thm("IN_UNION"), @resolution.thm("clause")])), t30), t37), t44), t45), t46), t50), t51)
  thm_store.set("RESOLVE_TAUT_R", @tactics.prove(@term_syntax.parse_term("∀ c1 : (Form) -> Bool, ∀ c2 : (Form) -> Bool, ∀ p : Form, clause(c2) && tautologous(c2) && literal(p) → tautologous(resolve(p, c1, c2)) || SUBSET(c1, resolve(p, c1, c2))"), t52))
}

///|
/// SUBSET_TAUT
fn step_8() -> Unit raise {
  let t53 = @meson.meson_tac(@list.List([]))
  let t54 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@given.thm("tautologous"), @sets.thm("SUBSET")])), t53)
  thm_store.set("SUBSET_TAUT", @tactics.prove(@term_syntax.parse_term("∀ c1 : (Form) -> Bool, ∀ c2 : (Form) -> Bool, tautologous(c1) && SUBSET(c1, c2) → tautologous(c2)"), t54))
}

///|
/// npresproof_RULES, npresproof_INDUCT, npresproof_CASES
fn step_9() -> Unit raise {
  let (npresproof_rules, npresproof_induct, npresproof_cases) = @ind_defs.new_inductive_definition(@term_syntax.parse_term("(∀ cl : (Form) -> Bool, IN(cl, (hyps : ((Form) -> Bool) -> Bool)) → (npresproof : (((Form) -> Bool) -> Bool, (Form) -> Bool, Num) -> Bool)(hyps, cl, 1)) && (∀ p : Form, ∀ n1 : Num, ∀ n2 : Num, ∀ cl1 : (Form) -> Bool, ∀ cl2 : (Form) -> Bool, npresproof(hyps, cl1, n1) && npresproof(hyps, cl2, n2) && IN(p, cl1) && IN(op_tilde_tilde(p), cl2) → npresproof(hyps, resolve(p, cl1, cl2), n1 + (n2 + 1)))"))
  thm_store.set("npresproof_RULES", npresproof_rules)
  thm_store.set("npresproof_INDUCT", npresproof_induct)
  thm_store.set("npresproof_CASES", npresproof_cases)
}

///|
/// NPRESPROOF
fn step_10() -> Unit raise {
  let t57 = @meson.meson_tac(@list.List([@resolution.thm("presproof_RULES")]))
  let t58 = @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("npresproof_INDUCT")), t57)
  let t56 = @meson.meson_tac(@list.List([thm_store.get("npresproof_RULES")]))
  let t59 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@resolution.thm("presproof_INDUCT")), t56), t58])
  let t55 = @simp.rewrite_tac(@list.List([@theorems.thm("FORALL_AND_THM"), @theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t60 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) == (b : Bool)) == ((a → b) && (b → a))"))]))), t55), @tactics.conj_tac), t59)
  thm_store.set("NPRESPROOF", @tactics.prove(@term_syntax.parse_term("∀ hyps : ((Form) -> Bool) -> Bool, ∀ cl : (Form) -> Bool, presproof(hyps, cl) == (∃ n : Num, npresproof(hyps, cl, n))"), t60))
}

///|
/// NPRESPROOF_CLAUSE
fn step_11() -> Unit raise {
  let t61 = @meson.meson_tac(@list.List([thm_store.get("NPRESPROOF"), thm_store.get("PRESPROOF_CLAUSE")]))
  thm_store.set("NPRESPROOF_CLAUSE", @tactics.prove(@term_syntax.parse_term("∀ hyps : ((Form) -> Bool) -> Bool, ∀ cl : (Form) -> Bool, ∀ n : Num, (∀ c : (Form) -> Bool, IN(c, hyps) → clause(c)) && npresproof(hyps, cl, n) → clause(cl)"), t61))
}

///|
/// psresproof_RULES, psresproof_INDUCT, psresproof_CASES
fn step_12() -> Unit raise {
  let (psresproof_rules, psresproof_induct, psresproof_cases) = @ind_defs.new_inductive_definition(@term_syntax.parse_term("(∀ c : (Form) -> Bool, IN(c, (hyps : ((Form) -> Bool) -> Bool)) && !tautologous(c) → (psresproof : (((Form) -> Bool) -> Bool, ((Form) -> Bool) -> Bool, Bool, (Form) -> Bool) -> Bool)(hyps, (sos : ((Form) -> Bool) -> Bool), IN(c, sos), c)) && (∀ c1 : (Form) -> Bool, ∀ c2 : (Form) -> Bool, ∀ s1 : Bool, ∀ s2 : Bool, ∀ p : Form, psresproof(hyps, sos, s1, c1) && psresproof(hyps, sos, s2, c2) && IN(p, c1) && IN(op_tilde_tilde(p), c2) && (s1 || s2) && !tautologous(resolve(p, c1, c2)) → psresproof(hyps, sos, true, resolve(p, c1, c2)))"))
  thm_store.set("psresproof_RULES", psresproof_rules)
  thm_store.set("psresproof_INDUCT", psresproof_induct)
  thm_store.set("psresproof_CASES", psresproof_cases)
}

///|
/// PSRESPROOF_CLAUSE
fn step_13() -> Unit raise {
  let t63 = @simp.asm_simp_tac(@list.List([thm_store.get("RESOLVE_CLAUSE")]))
  let t62 = @tactics.match_mp_tac(thm_store.get("psresproof_INDUCT"))
  let t64 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t62), t63)
  thm_store.set("PSRESPROOF_CLAUSE", @tactics.prove(@term_syntax.parse_term("∀ hyps : ((Form) -> Bool) -> Bool, ∀ sos : ((Form) -> Bool) -> Bool, (∀ c : (Form) -> Bool, IN(c, hyps) → clause(c)) → (∀ s : Bool, ∀ cl : (Form) -> Bool, psresproof(hyps, sos, s, cl) → clause(cl))"), t64))
}

///|
/// SUPPORT_ASYMMETRIC
fn step_14() -> Unit raise {
  let t387 = @meson.asm_meson_tac(@list.List([thm_store.get("SUBSET_TAUT"), thm_store.get("RESOLVE_MONO"), @sets.thm("SUBSET_REFL"), @sets.thm("SUBSET_TRANS"), @int.arith_rule(@term_syntax.parse_term("(m : Num) < (ne : Num) && ne < (nc : Num) → m < (nb : Num) + (nc + 1)"))]))
  let t386 = @simp.asm_rewrite_tac(@list.List([]))
  let t380 = @term_syntax.parse_term("(p : Form)")
  let t381 = @term_syntax.parse_term("(E : (Form) -> Bool)")
  let t382 = @list.List([@term_syntax.parse_term("(A : (Form) -> Bool)"), t381, t380])
  let t385 = @tactics.disch_then(fn(x384 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x377 : @kernel.Thm) => @tactics.mp_tac(x377))(((x383 : @kernel.Thm) => @bool.specl(t382, x383))(x384))
  })
  let t376 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(ne : Num) < (nc : Num) → ne < (nb : Num) + (nc + 1)"))]))
  let t372 = @term_syntax.parse_term("(ne : Num)")
  let t375 = @tactics.first_x_assum(fn(x374 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x369 : @kernel.Thm) => @tactics.mp_tac(x369))(((x373 : @kernel.Thm) => @bool.spec(t372, x373))(x374))
  })
  let t367 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(ne : Num) < (nc : Num) → ne < (nb : Num) + (nc + 1)"))]))
  let t365 = @meson.meson_tac(@list.List([]))
  let t364 = @simp.rewrite_tac(@list.List([@resolution.thm("resolve"), @sets.thm("SUBSET"), @sets.thm("IN_UNION"), @sets.thm("IN_DELETE")]))
  let t363 = @tactics.undisch_tac(@term_syntax.parse_term("!IN(op_tilde_tilde((p : Form)), (E : (Form) -> Bool))"))
  let t362 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([thm_store.get("RESOLVE_MONO"), @sets.thm("SUBSET_REFL"), @sets.thm("SUBSET_TRANS")]))])
  let t361 = @tactics.exists_tac(@term_syntax.parse_term("resolve((p : Form), (A : (Form) -> Bool), (E : (Form) -> Bool))"))
  let t366 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.thm("SUBSET_TRANS")), t361), @tactics.conj_tac), t362), t363), t364), t365), @tactics.all_tac])
  let t360 = @simp.asm_rewrite_tac(@list.List([]))
  let t368 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(E : (Form) -> Bool)")), t360), @tactics.conj_tac), t366), t367)])
  let t359 = @class.asm_cases_tac(@term_syntax.parse_term("IN(op_tilde_tilde((p : Form)), (E : (Form) -> Bool))"))
  let t355 = @kernel.assume_rule(@term_syntax.parse_term("IN(op_tilde_tilde((p : Form)), (C : (Form) -> Bool))"))
  let t358 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x357 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x352 : @kernel.Thm) => @tactics.assume_tac(x352))((fn(x356 : @kernel.Thm) -> @kernel.Thm raise {
      @drule.match_mp(x356)(t355)
    })(x357))
  }))
  let t350 = @meson.asm_meson_tac(@list.List([thm_store.get("RESOLVE_MONO"), @sets.thm("SUBSET_REFL"), @sets.thm("SUBSET_TRANS"), @int.arith_rule(@term_syntax.parse_term("(ne : Num) < (nc : Num) → ne < (nb : Num) + (nc + 1)"))]))
  let t349 = @simp.asm_rewrite_tac(@list.List([]))
  let t348 = @tactics.exists_tac(@term_syntax.parse_term("(E : (Form) -> Bool)"))
  let t345 = @kernel.assume_rule(@term_syntax.parse_term("!IN(op_tilde_tilde((p : Form)), (C : (Form) -> Bool))"))
  let t351 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.first_x_assum(fn(x347 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x342 : @kernel.Thm) => @tactics.assume_tac(x342))((fn(x346 : @kernel.Thm) -> @kernel.Thm raise {
      @drule.match_mp(x346)(t345)
    })(x347))
  })), t348), t349), t350)])
  let t341 = @class.asm_cases_tac(@term_syntax.parse_term("IN(op_tilde_tilde((p : Form)), (C : (Form) -> Bool))"))
  let t340 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(ne : Num)"))(@tactics.strip_assume_tac))
  let t338 = @meson.meson_tac(@list.List([]))
  let t337 = @simp.rewrite_tac(@list.List([@resolution.thm("resolve"), @sets.thm("SUBSET"), @sets.thm("IN_UNION"), @sets.thm("IN_DELETE")]))
  let t336 = @tactics.undisch_tac(@term_syntax.parse_term("!IN(op_tilde_tilde((p : Form)), (E : (Form) -> Bool))"))
  let t335 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([thm_store.get("RESOLVE_MONO"), @sets.thm("SUBSET_REFL"), @sets.thm("SUBSET_TRANS")]))])
  let t334 = @tactics.exists_tac(@term_syntax.parse_term("resolve((p : Form), (A : (Form) -> Bool), (E : (Form) -> Bool))"))
  let t333 = @tactics.match_mp_tac(@sets.thm("SUBSET_TRANS"))
  let t332 = @simp.asm_rewrite_tac(@list.List([]))
  let t331 = @tactics.exists_tac(@term_syntax.parse_term("(E : (Form) -> Bool)"))
  let t329 = @meson.asm_meson_tac(@list.List([thm_store.get("SUBSET_TAUT"), thm_store.get("RESOLVE_MONO"), @sets.thm("SUBSET_REFL"), @sets.thm("SUBSET_TRANS")]))
  let t328 = @simp.asm_rewrite_tac(@list.List([]))
  let t327 = @tactics.repeat_tac(@tactics.exists_tac(@term_syntax.parse_term("true")))
  let t326 = @tactics.match_mp_tac(@bool.conjunct2(@bool.spec_all(thm_store.get("psresproof_RULES"))))
  let t325 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("RESOLVE_MONO"), @sets.thm("SUBSET_REFL"), @sets.thm("SUBSET_TRANS")])), @tactics.all_tac])
  let t330 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("resolve((p : Form), (A : (Form) -> Bool), (E : (Form) -> Bool))")), @tactics.conj_tac), t325), @tactics.disj1_tac), t326), t327), t328), t329), @tactics.all_tac])
  let t324 = @class.asm_cases_tac(@term_syntax.parse_term("IN(op_tilde_tilde((p : Form)), (E : (Form) -> Bool))"))
  let t322 = @meson.asm_meson_tac(@list.List([thm_store.get("RESOLVE_MONO"), @sets.thm("SUBSET_REFL"), @sets.thm("SUBSET_TRANS")]))
  let t321 = @simp.asm_rewrite_tac(@list.List([]))
  let t320 = @tactics.exists_tac(@term_syntax.parse_term("(E : (Form) -> Bool)"))
  let t317 = @kernel.assume_rule(@term_syntax.parse_term("!IN(op_tilde_tilde((p : Form)), (C : (Form) -> Bool))"))
  let t323 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.first_x_assum(fn(x319 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x314 : @kernel.Thm) => @tactics.assume_tac(x314))((fn(x318 : @kernel.Thm) -> @kernel.Thm raise {
      @drule.match_mp(x318)(t317)
    })(x319))
  })), t320), t321), t322)])
  let t339 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.disch_tac, @class.asm_cases_tac(@term_syntax.parse_term("IN(op_tilde_tilde((p : Form)), (C : (Form) -> Bool))"))), t323), t324), t330), t331), t332), t333), t334), @tactics.conj_tac), t335), t336), t337), t338), @tactics.all_tac])
  let t313 = @tactics.disch_then(@tactics.conjuncts_then2((x307 : @kernel.Thm) => @tactics.assume_tac(x307), @tactics.disj_cases_then((x310 : @kernel.Thm) => @tactics.mp_tac(x310))))
  let t306 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(E : (Form) -> Bool)"))((x303 : @kernel.Thm) => @tactics.mp_tac(x303)))
  let t302 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("SUBSET_TAUT"), thm_store.get("RESOLVE_MONO"), @sets.thm("SUBSET_REFL"), @sets.thm("SUBSET_TRANS")])), @tactics.all_tac])
  let t301 = @simp.asm_rewrite_tac(@list.List([]))
  let t295 = @term_syntax.parse_term("(q : Form)")
  let t296 = @term_syntax.parse_term("(C : (Form) -> Bool)")
  let t297 = @list.List([@term_syntax.parse_term("(D : (Form) -> Bool)"), t296, t295])
  let t300 = @tactics.disch_then(fn(x299 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x292 : @kernel.Thm) => @tactics.mp_tac(x292))(((x298 : @kernel.Thm) => @bool.specl(t297, x298))(x299))
  })
  let t288 = @int.arith_rule(@term_syntax.parse_term("(nc : Num) < (nb : Num) + (nc + 1)"))
  let t291 = @tactics.first_assum(fn(x290 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x285 : @kernel.Thm) => @tactics.mp_tac(x285))((fn(x289 : @kernel.Thm) -> @kernel.Thm raise {
      @drule.match_mp(x289)(t288)
    })(x290))
  })
  let t283 = @simp.asm_rewrite_tac(@list.List([]))
  let t282 = @tactics.match_mp_tac(@bool.conjunct2(@bool.spec_all(thm_store.get("npresproof_RULES"))))
  let t281 = @simp.asm_rewrite_tac(@list.List([@arith.thm("LT_ADD_RCANCEL")]))
  let t280 = @tactics.exists_tac(@term_syntax.parse_term("(nd : Num) + ((nc : Num) + 1)"))
  let t279 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("RESOLVE_MONO"), @sets.thm("SUBSET_REFL"), @sets.thm("SUBSET_TRANS")])), @tactics.all_tac])
  let t278 = @tactics.exists_tac(@term_syntax.parse_term("resolve((q : Form), (D : (Form) -> Bool), (C : (Form) -> Bool))"))
  let t274 = @kernel.assume_rule(@term_syntax.parse_term("!IN(op_tilde_tilde((p : Form)), (C : (Form) -> Bool))"))
  let t277 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x276 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x271 : @kernel.Thm) => @tactics.assume_tac(x271))((fn(x275 : @kernel.Thm) -> @kernel.Thm raise {
      @drule.match_mp(x275)(t274)
    })(x276))
  }))
  let t269 = @meson.asm_meson_tac(@list.List([thm_store.get("RESOLVE_MONO"), @sets.thm("SUBSET_REFL"), @sets.thm("SUBSET_TRANS"), @int.arith_rule(@term_syntax.parse_term("(d : Num) < (b : Num) && (m : Num) < d + (c : Num) → m < b + c"))]))
  let t265 = @meson.asm_meson_tac(@list.List([thm_store.get("SUBSET_TAUT"), thm_store.get("RESOLVE_MONO"), @sets.thm("SUBSET_REFL"), @sets.thm("SUBSET_TRANS")]))
  let t264 = @meson.meson_tac(@list.List([]))
  let t263 = @simp.rewrite_tac(@list.List([@resolution.thm("resolve"), @sets.thm("IN_UNION"), @sets.thm("IN_DELETE")]))
  let t262 = @tactics.undisch_tac(@term_syntax.parse_term("IN(op_tilde_tilde((p : Form)), (C : (Form) -> Bool))"))
  let t261 = @list.List([@meson.asm_meson_tac(@list.List([@resolution.thm("NEGATE_NEGATE")])), @tactics.all_tac])
  let t266 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("!(op_tilde_tilde((p : Form)) == op_tilde_tilde((q : Form)))"), (x258 : @kernel.Thm) => @tactics.mp_tac(x258)), t261), t262), t263), t264)
  let t257 = @simp.asm_rewrite_tac(@list.List([]))
  let t267 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@bool.conjunct2(@bool.spec_all(thm_store.get("npresproof_RULES")))), t257), t266, t265])
  let t268 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t267), @tactics.all_tac])
  let t256 = @simp.asm_rewrite_tac(@list.List([]))
  let t250 = @term_syntax.parse_term("(p : Form)")
  let t251 = @term_syntax.parse_term("resolve((q : Form), (D : (Form) -> Bool), (C : (Form) -> Bool))")
  let t252 = @list.List([@term_syntax.parse_term("(A : (Form) -> Bool)"), t251, t250])
  let t255 = @tactics.disch_then(fn(x254 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x247 : @kernel.Thm) => @tactics.mp_tac(x247))(((x253 : @kernel.Thm) => @bool.specl(t252, x253))(x254))
  })
  let t246 = @simp.asm_rewrite_tac(@list.List([]))
  let t245 = @simp.rewrite_tac(@list.List([@arith.thm("LT_ADD_RCANCEL")]))
  let t241 = @term_syntax.parse_term("(nd : Num) + ((nc : Num) + 1)")
  let t244 = @tactics.first_x_assum(fn(x243 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x238 : @kernel.Thm) => @tactics.mp_tac(x238))(((x242 : @kernel.Thm) => @bool.spec(t241, x242))(x243))
  })
  let t235 = @kernel.assume_rule(@term_syntax.parse_term("IN(op_tilde_tilde((p : Form)), (C : (Form) -> Bool))"))
  let t270 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.first_x_assum(fn(x237 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x232 : @kernel.Thm) => @tactics.assume_tac(x232))((fn(x236 : @kernel.Thm) -> @kernel.Thm raise {
      @drule.match_mp(x236)(t235)
    })(x237))
  })), t244), t245), t246), t255), t256), @tactics.ants_tac), t268), t269), @tactics.all_tac])
  let t231 = @class.asm_cases_tac(@term_syntax.parse_term("IN(op_tilde_tilde((p : Form)), (C : (Form) -> Bool))"))
  let t284 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(nd : Num)"))(@tactics.strip_assume_tac)), t231), t270), t277), t278), @tactics.conj_tac), t279), @tactics.disj2_tac), t280), t281), t282), t283)])
  let t230 = @tactics.first_x_assum(@tactics.disj_cases_then((x227 : @kernel.Thm) => @tactics.mp_tac(x227)))
  let t225 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Num) < (nb : Num) → x < nb + ((nc : Num) + 1)"))]))
  let t223 = @meson.meson_tac(@list.List([]))
  let t222 = @simp.rewrite_tac(@list.List([@resolution.thm("resolve"), @sets.thm("SUBSET"), @sets.thm("IN_UNION"), @sets.thm("IN_DELETE")]))
  let t220 = @term_syntax.parse_term("!IN(op_tilde_tilde((p : Form)), (C : (Form) -> Bool)) → SUBSET(resolve((q : Form), resolve(p, (A : (Form) -> Bool), (B : (Form) -> Bool)), C), resolve(p, A, resolve(q, B, C)))")
  let t221 = @term_syntax.parse_term("!IN((q : Form), (D : (Form) -> Bool))")
  let t224 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.map_every((x217 : @kernel.Term) => @tactics.undisch_tac(x217), @list.List([@term_syntax.parse_term("SUBSET((D : (Form) -> Bool), resolve((p : Form), (A : (Form) -> Bool), (B : (Form) -> Bool)))"), t221, t220])), t222), t223), @tactics.all_tac])
  let t226 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(D : (Form) -> Bool)")), @tactics.conj_tac), t224), t225)])
  let t216 = @class.asm_cases_tac(@term_syntax.parse_term("IN((q : Form), (D : (Form) -> Bool))"))
  let t214 = @tactics.conjuncts_then((x211 : @kernel.Thm) => @tactics.assume_tac(x211))
  let t215 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(D : (Form) -> Bool)"))(t214))
  let t210 = @simp.asm_rewrite_tac(@list.List([]))
  let t204 = @term_syntax.parse_term("(p : Form)")
  let t205 = @term_syntax.parse_term("(B : (Form) -> Bool)")
  let t206 = @list.List([@term_syntax.parse_term("(A : (Form) -> Bool)"), t205, t204])
  let t209 = @tactics.disch_then(fn(x208 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x201 : @kernel.Thm) => @tactics.mp_tac(x201))(((x207 : @kernel.Thm) => @bool.specl(t206, x207))(x208))
  })
  let t200 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(nb : Num) < nb + ((nc : Num) + 1)"))]))
  let t196 = @term_syntax.parse_term("(nb : Num)")
  let t199 = @tactics.first_assum(fn(x198 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x193 : @kernel.Thm) => @tactics.mp_tac(x193))(((x197 : @kernel.Thm) => @bool.spec(t196, x197))(x198))
  })
  let t191 = @meson.asm_meson_tac(@list.List([@sets.thm("SUBSET_TRANS"), thm_store.get("RESOLVE_TAUT_L"), thm_store.get("RESOLVE_CLAUSE"), @int.arith_rule(@term_syntax.parse_term("(nc : Num) < (nb : Num) + (nc + 1)"))]))
  let t187 = @kernel.assume_rule(@term_syntax.parse_term("!IN(op_tilde_tilde((p : Form)), (C : (Form) -> Bool))"))
  let t190 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x189 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x184 : @kernel.Thm) => @tactics.assume_tac(x184))((fn(x188 : @kernel.Thm) -> @kernel.Thm raise {
      @drule.match_mp(x188)(t187)
    })(x189))
  }))
  let t182 = @meson.asm_meson_tac(@list.List([@sets.thm("SUBSET_TRANS"), @int.arith_rule(@term_syntax.parse_term("(x : Num) < (nc : Num) → x < (nb : Num) + (nc + 1)"))]))
  let t181 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("SUBSET_TAUT")])), @tactics.all_tac])
  let t180 = @simp.asm_rewrite_tac(@list.List([]))
  let t174 = @term_syntax.parse_term("(p : Form)")
  let t175 = @term_syntax.parse_term("(C : (Form) -> Bool)")
  let t176 = @list.List([@term_syntax.parse_term("(A : (Form) -> Bool)"), t175, t174])
  let t179 = @tactics.disch_then(fn(x178 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x171 : @kernel.Thm) => @tactics.mp_tac(x171))(((x177 : @kernel.Thm) => @bool.specl(t176, x177))(x178))
  })
  let t167 = @int.arith_rule(@term_syntax.parse_term("(nc : Num) < (nb : Num) + (nc + 1)"))
  let t170 = @tactics.first_x_assum(fn(x169 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x164 : @kernel.Thm) => @tactics.mp_tac(x164))((fn(x168 : @kernel.Thm) -> @kernel.Thm raise {
      @drule.match_mp(x168)(t167)
    })(x169))
  })
  let t163 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("RESOLVE_MONO"), @sets.thm("SUBSET_REFL"), @sets.thm("SUBSET_TRANS"), thm_store.get("RESOLVE_TAUT_L"), thm_store.get("RESOLVE_CLAUSE")])), @tactics.all_tac])
  let t162 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET(resolve((p : Form), (A : (Form) -> Bool), (C : (Form) -> Bool)), resolve(p, A, resolve((q : Form), (B : (Form) -> Bool), C)))"), (x159 : @kernel.Thm) => @tactics.assume_tac(x159))
  let t156 = @kernel.assume_rule(@term_syntax.parse_term("IN(op_tilde_tilde((p : Form)), (C : (Form) -> Bool))"))
  let t183 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.first_x_assum(fn(x158 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x153 : @kernel.Thm) => @tactics.assume_tac(x153))((fn(x157 : @kernel.Thm) -> @kernel.Thm raise {
      @drule.match_mp(x157)(t156)
    })(x158))
  })), t162), t163), t170), t179), t180), @tactics.ants_tac), t181), t182), @tactics.all_tac])
  let t192 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("IN(op_tilde_tilde((p : Form)), (C : (Form) -> Bool))")), t183), t190), t191), @tactics.all_tac])
  let t152 = @class.asm_cases_tac(@term_syntax.parse_term("tautologous(resolve((p : Form), (A : (Form) -> Bool), (B : (Form) -> Bool)))"))
  let t150 = @meson.asm_meson_tac(@list.List([thm_store.get("RESOLVE_TAUT_R"), @sets.thm("SUBSET_TRANS"), thm_store.get("RESOLVE_CLAUSE"), thm_store.get("SUBSET_TAUT")]))
  let t151 = @list.List([@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("IN(op_tilde_tilde((p : Form)), (C : (Form) -> Bool))"), fn(x147 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x147
    let t149 = @tactics.assume_tac(th)
    @tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([th]))), t149)
  }), t150), @tactics.all_tac])
  let t146 = @class.asm_cases_tac(@term_syntax.parse_term("tautologous(resolve((q : Form), resolve((p : Form), (A : (Form) -> Bool), (B : (Form) -> Bool)), (C : (Form) -> Bool)))"))
  let t144 = @meson.asm_meson_tac(@list.List([@resolution.thm("NEGATE_NEGATE")]))
  let t143 = @simp.rewrite_tac(@list.List([@resolution.thm("resolve"), @sets.thm("IN_UNION"), @sets.thm("IN_DELETE"), @sets.thm("SUBSET")]))
  let t137 = @term_syntax.parse_term("!((p : Form) == (q : Form))")
  let t138 = @term_syntax.parse_term("!((q : Form) == op_tilde_tilde((p : Form)))")
  let t139 = @term_syntax.parse_term("IN(op_tilde_tilde((q : Form)), (C : (Form) -> Bool))")
  let t140 = @term_syntax.parse_term("IN((q : Form), (B : (Form) -> Bool))")
  let t141 = @term_syntax.parse_term("IN(op_tilde_tilde((p : Form)), resolve((q : Form), (B : (Form) -> Bool), (C : (Form) -> Bool)))")
  let t142 = @term_syntax.parse_term("IN(op_tilde_tilde((p : Form)), (B : (Form) -> Bool))")
  let t145 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.map_every((x134 : @kernel.Term) => @tactics.undisch_tac(x134), @list.List([@term_syntax.parse_term("IN((p : Form), (A : (Form) -> Bool))"), t142, t141, t140, t139, t138, t137])), t143), t144), @tactics.all_tac])
  let t133 = @tactics.subgoal_then(@term_syntax.parse_term("IN(op_tilde_tilde((p : Form)), (C : (Form) -> Bool)) → IN(op_tilde_tilde(p), resolve((q : Form), resolve(p, (A : (Form) -> Bool), (B : (Form) -> Bool)), C))"), (x130 : @kernel.Thm) => @tactics.assume_tac(x130))
  let t128 = @meson.meson_tac(@list.List([]))
  let t127 = @simp.rewrite_tac(@list.List([@resolution.thm("resolve"), @sets.thm("IN_UNION"), @sets.thm("IN_DELETE"), @sets.thm("SUBSET")]))
  let t123 = @term_syntax.parse_term("IN(op_tilde_tilde((q : Form)), (C : (Form) -> Bool))")
  let t124 = @term_syntax.parse_term("IN((q : Form), (B : (Form) -> Bool))")
  let t125 = @term_syntax.parse_term("IN(op_tilde_tilde((p : Form)), resolve((q : Form), (B : (Form) -> Bool), (C : (Form) -> Bool)))")
  let t126 = @term_syntax.parse_term("IN(op_tilde_tilde((p : Form)), (B : (Form) -> Bool))")
  let t129 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.map_every((x120 : @kernel.Term) => @tactics.undisch_tac(x120), @list.List([@term_syntax.parse_term("IN((p : Form), (A : (Form) -> Bool))"), t126, t125, t124, t123])), t127), t128), @tactics.all_tac])
  let t119 = @tactics.subgoal_then(@term_syntax.parse_term("IN(op_tilde_tilde((p : Form)), (C : (Form) -> Bool)) → SUBSET(resolve(p, (A : (Form) -> Bool), resolve((q : Form), resolve(p, A, (B : (Form) -> Bool)), C)), resolve(p, A, resolve(q, B, C)))"), (x116 : @kernel.Thm) => @tactics.assume_tac(x116))
  let t114 = @meson.meson_tac(@list.List([]))
  let t113 = @simp.rewrite_tac(@list.List([@resolution.thm("resolve"), @sets.thm("IN_UNION"), @sets.thm("IN_DELETE"), @sets.thm("SUBSET")]))
  let t109 = @term_syntax.parse_term("IN(op_tilde_tilde((q : Form)), (C : (Form) -> Bool))")
  let t110 = @term_syntax.parse_term("IN((q : Form), (B : (Form) -> Bool))")
  let t111 = @term_syntax.parse_term("IN(op_tilde_tilde((p : Form)), resolve((q : Form), (B : (Form) -> Bool), (C : (Form) -> Bool)))")
  let t112 = @term_syntax.parse_term("IN(op_tilde_tilde((p : Form)), (B : (Form) -> Bool))")
  let t115 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.map_every((x106 : @kernel.Term) => @tactics.undisch_tac(x106), @list.List([@term_syntax.parse_term("IN((p : Form), (A : (Form) -> Bool))"), t112, t111, t110, t109])), t113), t114), @tactics.all_tac])
  let t105 = @tactics.subgoal_then(@term_syntax.parse_term("!IN(op_tilde_tilde((p : Form)), (C : (Form) -> Bool)) → SUBSET(resolve((q : Form), resolve(p, (A : (Form) -> Bool), (B : (Form) -> Bool)), C), resolve(p, A, resolve(q, B, C)))"), (x102 : @kernel.Thm) => @tactics.assume_tac(x102))
  let t100 = @meson.asm_meson_tac(@list.List([@sets.thm("SUBSET_TRANS"), @int.arith_rule(@term_syntax.parse_term("(x : Num) < (c : Num) → x < (b : Num) + (c + 1)"))]))
  let t99 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("SUBSET_TAUT")])), @tactics.all_tac])
  let t98 = @simp.asm_rewrite_tac(@list.List([]))
  let t92 = @term_syntax.parse_term("(q : Form)")
  let t93 = @term_syntax.parse_term("(C : (Form) -> Bool)")
  let t94 = @list.List([@term_syntax.parse_term("(A : (Form) -> Bool)"), t93, t92])
  let t97 = @tactics.disch_then(fn(x96 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x89 : @kernel.Thm) => @tactics.mp_tac(x89))(((x95 : @kernel.Thm) => @bool.specl(t94, x95))(x96))
  })
  let t85 = @int.arith_rule(@term_syntax.parse_term("(nc : Num) < (nb : Num) + (nc + 1)"))
  let t88 = @tactics.first_assum(fn(x87 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x82 : @kernel.Thm) => @tactics.mp_tac(x82))((fn(x86 : @kernel.Thm) -> @kernel.Thm raise {
      @drule.match_mp(x86)(t85)
    })(x87))
  })
  let t80 = @meson.asm_meson_tac(@list.List([thm_store.get("RESOLVE_TAUT_L"), @given.thm("tautologous")]))
  let t79 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET_REFL")]))
  let t81 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("RESOLVE_MONO")), t79), t80), @tactics.all_tac])
  let t78 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET(resolve((q : Form), (A : (Form) -> Bool), (C : (Form) -> Bool)), resolve(q, A, resolve(q, (B : (Form) -> Bool), C)))"), (x75 : @kernel.Thm) => @tactics.assume_tac(x75))
  let t101 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.first_x_assum((x72 : @kernel.Thm) => @tactics.subst_all_tac(x72)), t78), t81), t88), t97), t98), @tactics.ants_tac), t99), t100), @tactics.all_tac])
  let t71 = @class.asm_cases_tac(@term_syntax.parse_term("(p : Form) == (q : Form)"))
  let t70 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("RESOLVE_TAUT_R"), thm_store.get("RESOLVE_CLAUSE"), @resolution.thm("clause")])), @tactics.all_tac])
  let t69 = @class.asm_cases_tac(@term_syntax.parse_term("tautologous(resolve((q : Form), (B : (Form) -> Bool), (C : (Form) -> Bool)))"))
  let t68 = @list.List([@meson.asm_meson_tac(@list.List([@resolution.thm("clause")])), @tactics.all_tac])
  let t67 = @tactics.subgoal_then(@term_syntax.parse_term("literal((p : Form)) && literal((q : Form))"), @tactics.strip_assume_tac)
  let t66 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("PSRESPROOF_CLAUSE"), thm_store.get("NPRESPROOF_CLAUSE"), @sets.thm("IN_DIFF")])), @tactics.all_tac])
  let t65 = @tactics.subgoal_then(@term_syntax.parse_term("clause((A : (Form) -> Bool)) && clause((B : (Form) -> Bool)) && clause((C : (Form) -> Bool))"), @tactics.strip_assume_tac)
  let t388 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t65), t66), t67), t68), t69), t70), t71), t101), t105), t115), t119), t129), t133), t145), t146), t151), t152), t192), t199), t200), t209), t210), t215), t216), t226), t230), t284), @tactics.disch_tac), t291), t300), t301), @tactics.ants_tac), t302), t306), t313), t339), t340), t341), t351), t358), t359), t368), t375), t376), t385), t386), t387)
  thm_store.set("SUPPORT_ASYMMETRIC", @tactics.prove(@term_syntax.parse_term("∀ hyps : ((Form) -> Bool) -> Bool, ∀ sos : ((Form) -> Bool) -> Bool, ∀ A : (Form) -> Bool, ∀ B : (Form) -> Bool, ∀ C : (Form) -> Bool, ∀ p : Form, ∀ q : Form, ∀ nb : Num, ∀ nc : Num, (∀ c : (Form) -> Bool, IN(c, hyps) → clause(c) && !tautologous(c)) && !tautologous(resolve(p, A, resolve(q, B, C))) && psresproof(hyps, sos, true, A) && npresproof(DIFF(hyps, sos), B, nb) && npresproof(DIFF(hyps, sos), C, nc) && IN(p, A) && IN(op_tilde_tilde(p), resolve(q, B, C)) && IN(q, B) && IN(op_tilde_tilde(q), C) && IN(op_tilde_tilde(p), B) && !(q == op_tilde_tilde(p)) && (∀ m : Num, m < nb + (nc + 1) → (∀ c1 : (Form) -> Bool, ∀ c2 : (Form) -> Bool, ∀ p : Form, psresproof(hyps, sos, true, c1) && npresproof(DIFF(hyps, sos), c2, m) && IN(p, c1) && IN(op_tilde_tilde(p), c2) && !tautologous(resolve(p, c1, c2)) → (∃ cl' : (Form) -> Bool, SUBSET(cl', resolve(p, c1, c2)) && (psresproof(hyps, sos, true, cl') || (∃ m' : Num, m' < m && npresproof(DIFF(hyps, sos), cl', m')))))) → (∃ cl' : (Form) -> Bool, SUBSET(cl', resolve(p, A, resolve(q, B, C))) && (psresproof(hyps, sos, true, cl') || (∃ m : Num, m < nb + (nc + 1) && npresproof(DIFF(hyps, sos), cl', m))))"), t388))
}

///|
/// SUPPORT_SYMMETRIC
fn step_15() -> Unit raise {
  let t429 = @simp.asm_simp_tac(@list.List([thm_store.get("RESOLVE_SYM"), @resolution.thm("NEGATE_NEGATE")]))
  let t428 = @simp.gen_rewrite_tac(fn(x427 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x421 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s422 = @equal.land_conv(x421)
      fn(x423 : @kernel.Term) -> @kernel.Thm raise {
        s422(x423)
      }
    })((fn(x424 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s425 = @equal.once_depth_conv(x424)
      fn(x426 : @kernel.Term) -> @kernel.Thm raise {
        s425(x426)
      }
    })(x427))
  }, @list.List([@int.arith_rule(@term_syntax.parse_term("(a : Num) + ((b : Num) + 1) == b + (a + 1)"))]))
  let t420 = @list.List([@meson.asm_meson_tac(@list.List([@resolution.thm("clause")])), @tactics.all_tac])
  let t419 = @tactics.subgoal_then(@term_syntax.parse_term("literal((q : Form))"), (x416 : @kernel.Thm) => @tactics.assume_tac(x416))
  let t415 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("PSRESPROOF_CLAUSE"), thm_store.get("NPRESPROOF_CLAUSE"), @sets.thm("IN_DIFF")])), @tactics.all_tac])
  let t414 = @tactics.subgoal_then(@term_syntax.parse_term("clause((A : (Form) -> Bool)) && clause((B : (Form) -> Bool)) && clause((C : (Form) -> Bool))"), @tactics.strip_assume_tac)
  let t413 = @simp.asm_rewrite_tac(@list.List([]))
  let t405 = @term_syntax.parse_term("(nb : Num)")
  let t406 = @term_syntax.parse_term("(nc : Num)")
  let t407 = @term_syntax.parse_term("op_tilde_tilde((q : Form))")
  let t408 = @term_syntax.parse_term("(p : Form)")
  let t409 = @term_syntax.parse_term("(B : (Form) -> Bool)")
  let t410 = @term_syntax.parse_term("(C : (Form) -> Bool)")
  let t411 = @term_syntax.parse_term("(A : (Form) -> Bool)")
  let t412 = @term_syntax.parse_term("(sos : ((Form) -> Bool) -> Bool)")
  let t430 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(hyps : ((Form) -> Bool) -> Bool)"), t412, t411, t410, t409, t408, t407, t406, t405]), thm_store.get("SUPPORT_ASYMMETRIC"))), t413), t414), t415), t419), t420), t428), t429)
  let t404 = @simp.asm_rewrite_tac(@list.List([]))
  let t396 = @term_syntax.parse_term("(nc : Num)")
  let t397 = @term_syntax.parse_term("(nb : Num)")
  let t398 = @term_syntax.parse_term("(q : Form)")
  let t399 = @term_syntax.parse_term("(p : Form)")
  let t400 = @term_syntax.parse_term("(C : (Form) -> Bool)")
  let t401 = @term_syntax.parse_term("(B : (Form) -> Bool)")
  let t402 = @term_syntax.parse_term("(A : (Form) -> Bool)")
  let t403 = @term_syntax.parse_term("(sos : ((Form) -> Bool) -> Bool)")
  let t431 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(hyps : ((Form) -> Bool) -> Bool)"), t403, t402, t401, t400, t399, t398, t397, t396]), thm_store.get("SUPPORT_ASYMMETRIC"))), t404), t430])
  let t393 = @simp.rewrite_rule(@list.List([@resolution.thm("resolve"), @sets.thm("IN_UNION"), @sets.thm("IN_DELETE")]))
  let t395 = @tactics.disch_then(fn(x394 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x390 : @kernel.Thm) => @tactics.mp_tac(x390))(t393(x394))
  })
  let t389 = @tactics.mp_tac(@kernel.assume_rule(@term_syntax.parse_term("IN(op_tilde_tilde((p : Form)), resolve((q : Form), (B : (Form) -> Bool), (C : (Form) -> Bool)))")))
  let t432 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t389), t395), @tactics.strip_tac), t431)
  thm_store.set("SUPPORT_SYMMETRIC", @tactics.prove(@term_syntax.parse_term("∀ hyps : ((Form) -> Bool) -> Bool, ∀ sos : ((Form) -> Bool) -> Bool, ∀ A : (Form) -> Bool, ∀ B : (Form) -> Bool, ∀ C : (Form) -> Bool, ∀ p : Form, ∀ q : Form, ∀ nb : Num, ∀ nc : Num, (∀ c : (Form) -> Bool, IN(c, hyps) → clause(c) && !tautologous(c)) && !tautologous(resolve(p, A, resolve(q, B, C))) && psresproof(hyps, sos, true, A) && npresproof(DIFF(hyps, sos), B, nb) && npresproof(DIFF(hyps, sos), C, nc) && IN(p, A) && IN(op_tilde_tilde(p), resolve(q, B, C)) && IN(q, B) && IN(op_tilde_tilde(q), C) && (∀ m : Num, m < nb + (nc + 1) → (∀ c1 : (Form) -> Bool, ∀ c2 : (Form) -> Bool, ∀ p : Form, psresproof(hyps, sos, true, c1) && npresproof(DIFF(hyps, sos), c2, m) && IN(p, c1) && IN(op_tilde_tilde(p), c2) && !tautologous(resolve(p, c1, c2)) → (∃ cl' : (Form) -> Bool, SUBSET(cl', resolve(p, c1, c2)) && (psresproof(hyps, sos, true, cl') || (∃ m' : Num, m' < m && npresproof(DIFF(hyps, sos), cl', m')))))) → (∃ cl' : (Form) -> Bool, SUBSET(cl', resolve(p, A, resolve(q, B, C))) && (psresproof(hyps, sos, true, cl') || (∃ m : Num, m < nb + (nc + 1) && npresproof(DIFF(hyps, sos), cl', m))))"), t432))
}

///|
/// SUPPORT_LEMMA
fn step_16() -> Unit raise {
  let t504 = @simp.asm_rewrite_tac(@list.List([]))
  let t495 = @term_syntax.parse_term("(nc : Num)")
  let t496 = @term_syntax.parse_term("(nb : Num)")
  let t497 = @term_syntax.parse_term("(q : Form)")
  let t498 = @term_syntax.parse_term("(p : Form)")
  let t499 = @term_syntax.parse_term("(C : (Form) -> Bool)")
  let t500 = @term_syntax.parse_term("(B : (Form) -> Bool)")
  let t501 = @term_syntax.parse_term("(A : (Form) -> Bool)")
  let t502 = @term_syntax.parse_term("(sos : ((Form) -> Bool) -> Bool)")
  let t503 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(hyps : ((Form) -> Bool) -> Bool)"), t502, t501, t500, t499, t498, t497, t496, t495]), thm_store.get("SUPPORT_SYMMETRIC")))
  let t494 = @tactics.disch_then(@tactics.conjuncts_then2((x488 : @kernel.Thm) => @tactics.subst_all_tac(x488), (x491 : @kernel.Thm) => @tactics.mp_tac(x491)))
  let t487 = @tactics.disch_then(@tactics.conjuncts_then2((x481 : @kernel.Thm) => @tactics.subst_all_tac(x481), (x484 : @kernel.Thm) => @tactics.mp_tac(x484)))
  let t476 = @term_syntax.parse_term("(C : (Form) -> Bool)")
  let t477 = @term_syntax.parse_term("(B : (Form) -> Bool)")
  let t478 = @term_syntax.parse_term("(nc : Num)")
  let t479 = @term_syntax.parse_term("(nb : Num)")
  let t480 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(q : Form)"), t479, t478, t477, t476]))
  let t475 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t473 = @simp.asm_simp_tac(@list.List([]))
  let t472 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.thm("IN_DIFF")])))
  let t467 = @term_syntax.parse_term("(Z : (Form) -> Bool)")
  let t471 = @tactics.disch_then(fn(x470 : @kernel.Thm) -> (@tactics.Tactic) raise {
    (fn(x469 : @kernel.Thm) -> (@tactics.Tactic) raise {
      ((x464 : @kernel.Thm) => @tactics.mp_tac(x464))(((x468 : @kernel.Thm) => @bool.spec(t467, x468))(x469))
    })(@bool.conjunct1(x470))
  })
  let t462 = @term_syntax.parse_term("(sos : ((Form) -> Bool) -> Bool)")
  let t463 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(hyps : ((Form) -> Bool) -> Bool)"), t462]), thm_store.get("psresproof_RULES")))
  let t461 = @simp.asm_rewrite_tac(@list.List([]))
  let t459 = @term_syntax.parse_term("false")
  let t460 = @tactics.map_every((x456 : @kernel.Term) => @tactics.exists_tac(x456), @list.List([@term_syntax.parse_term("true"), t459]))
  let t455 = @tactics.match_mp_tac(@bool.conjunct2(@bool.spec_all(thm_store.get("psresproof_RULES"))))
  let t454 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET_REFL")]))
  let t453 = @tactics.exists_tac(@term_syntax.parse_term("resolve((p : Form), (A : (Form) -> Bool), (Z : (Form) -> Bool))"))
  let t474 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.conjuncts_then2((x447 : @kernel.Thm) => @tactics.subst_all_tac(x447), (x450 : @kernel.Thm) => @tactics.assume_tac(x450))), t453), t454), @tactics.disj1_tac), t455), t460), t461), t463), t471), t472), t473), @tactics.all_tac])
  let t446 = @tactics.disch_then(@tactics.disj_cases_then((x443 : @kernel.Thm) => @tactics.mp_tac(x443)))
  let t442 = @simp.gen_rewrite_tac(fn(x439 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s440 = @equal.land_conv(x439)
    fn(x441 : @kernel.Term) -> @kernel.Thm raise {
      s440(x441)
    }
  }, @list.List([thm_store.get("npresproof_CASES")]))
  let t438 = @tactics.mp_tac(@kernel.assume_rule(@term_syntax.parse_term("npresproof(DIFF((hyps : ((Form) -> Bool) -> Bool), (sos : ((Form) -> Bool) -> Bool)), (Z : (Form) -> Bool), (n : Num))")))
  let t435 = @term_syntax.parse_term("(p : Form)")
  let t436 = @term_syntax.parse_term("(Z : (Form) -> Bool)")
  let t437 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(A : (Form) -> Bool)"), t436, t435]))
  let t434 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t433 = @tactics.match_mp_tac(@arith.thm("num_WF"))
  let t505 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t433), t434), @tactics.strip_tac), t437), @tactics.strip_tac), t438), t442), t446), t474), t475), t480), t487), t494), @tactics.strip_tac), t503), t504)
  thm_store.set("SUPPORT_LEMMA", @tactics.prove(@term_syntax.parse_term("∀ hyps : ((Form) -> Bool) -> Bool, ∀ sos : ((Form) -> Bool) -> Bool, (∀ c : (Form) -> Bool, IN(c, hyps) → clause(c) && !tautologous(c)) → (∀ n : Num, ∀ c1 : (Form) -> Bool, ∀ c2 : (Form) -> Bool, ∀ p : Form, psresproof(hyps, sos, true, c1) && npresproof(DIFF(hyps, sos), c2, n) && IN(p, c1) && IN(op_tilde_tilde(p), c2) && !tautologous(resolve(p, c1, c2)) → (∃ cl' : (Form) -> Bool, SUBSET(cl', resolve(p, c1, c2)) && (psresproof(hyps, sos, true, cl') || (∃ m : Num, m < n && npresproof(DIFF(hyps, sos), cl', m)))))"), t505))
}

///|
/// SUPPORT_INDUCT_LEMMA
fn step_17() -> Unit raise {
  let t530 = @meson.meson_tac(@list.List([thm_store.get("NPRESPROOF")]))
  let t529 = @simp.asm_rewrite_tac(@list.List([]))
  let t522 = @term_syntax.parse_term("(p : Form)")
  let t523 = @term_syntax.parse_term("(c2 : (Form) -> Bool)")
  let t524 = @term_syntax.parse_term("(c1 : (Form) -> Bool)")
  let t525 = @list.List([@term_syntax.parse_term("(n : Num)"), t524, t523, t522])
  let t528 = @tactics.disch_then(fn(x527 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x519 : @kernel.Thm) => @tactics.mp_tac(x519))(((x526 : @kernel.Thm) => @bool.specl(t525, x526))(x527))
  })
  let t516 = @term_syntax.parse_term("(n : Num)")
  let t518 = @tactics.disch_then((x517 : @kernel.Thm) => @tactics.x_choose_tac(t516, x517))
  let t513 = @simp.gen_rewrite_rule(fn(x512 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x512
  }, @list.List([thm_store.get("NPRESPROOF")]))
  let t515 = @tactics.first_assum(fn(x514 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x509 : @kernel.Thm) => @tactics.mp_tac(x509))(t513(x514))
  })
  let t508 = @simp.asm_rewrite_tac(@list.List([]))
  let t506 = @term_syntax.parse_term("(sos : ((Form) -> Bool) -> Bool)")
  let t507 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(hyps : ((Form) -> Bool) -> Bool)"), t506]), thm_store.get("SUPPORT_LEMMA")))
  let t531 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t507), t508), t515), t518), t528), t529), t530)
  thm_store.set("SUPPORT_INDUCT_LEMMA", @tactics.prove(@term_syntax.parse_term("∀ hyps : ((Form) -> Bool) -> Bool, ∀ sos : ((Form) -> Bool) -> Bool, ∀ p : Form, ∀ c1 : (Form) -> Bool, ∀ c2 : (Form) -> Bool, (∀ c : (Form) -> Bool, IN(c, hyps) → clause(c) && !tautologous(c)) && psresproof(hyps, sos, true, c1) && presproof(DIFF(hyps, sos), c2) && IN(p, c1) && IN(op_tilde_tilde(p), c2) && !tautologous(resolve(p, c1, c2)) → (∃ cl' : (Form) -> Bool, SUBSET(cl', resolve(p, c1, c2)) && (presproof(DIFF(hyps, sos), cl') || psresproof(hyps, sos, true, cl')))"), t531))
}

///|
/// SUPPORT_INDUCT
fn step_18() -> Unit raise {
  let t621 = @meson.asm_meson_tac(@list.List([thm_store.get("SUBSET_TAUT"), thm_store.get("RESOLVE_MONO")]))
  let t620 = @simp.asm_rewrite_tac(@list.List([]))
  let t619 = @tactics.repeat_tac(@tactics.exists_tac(@term_syntax.parse_term("true")))
  let t618 = @tactics.match_mp_tac(@bool.conjunct2(@bool.spec_all(thm_store.get("psresproof_RULES"))))
  let t617 = @simp.asm_simp_tac(@list.List([thm_store.get("RESOLVE_MONO")]))
  let t622 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("resolve((p : Form), (c1' : (Form) -> Bool), (c2' : (Form) -> Bool))")), t617), @tactics.disj2_tac), t618), t619), t620), t621)
  let t616 = @meson.asm_meson_tac(@list.List([thm_store.get("RESOLVE_MONO"), @sets.thm("SUBSET_TRANS"), thm_store.get("SUBSET_TAUT")]))
  let t615 = @simp.asm_rewrite_tac(@list.List([]))
  let t611 = @term_syntax.parse_term("(c2' : (Form) -> Bool)")
  let t612 = @term_syntax.parse_term("(c1' : (Form) -> Bool)")
  let t613 = @term_syntax.parse_term("(p : Form)")
  let t614 = @term_syntax.parse_term("(sos : ((Form) -> Bool) -> Bool)")
  let t623 = @tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(hyps : ((Form) -> Bool) -> Bool)"), t614, t613, t612, t611]), thm_store.get("SUPPORT_INDUCT_LEMMA"))), t615), t616)
  let t609 = @meson.asm_meson_tac(@list.List([thm_store.get("RESOLVE_MONO"), @sets.thm("SUBSET_TRANS"), thm_store.get("SUBSET_TAUT"), @resolution.thm("clause"), @sets.thm("SUBSET"), thm_store.get("RESOLVE_SYM")]))
  let t610 = @list.List([@meson.asm_meson_tac(@list.List([@resolution.thm("NEGATE_NEGATE"), thm_store.get("SUBSET_TAUT"), thm_store.get("RESOLVE_MONO"), @resolution.thm("clause"), @sets.thm("SUBSET"), thm_store.get("RESOLVE_SYM")])), t609])
  let t608 = @simp.asm_rewrite_tac(@list.List([]))
  let t604 = @term_syntax.parse_term("(c1' : (Form) -> Bool)")
  let t605 = @term_syntax.parse_term("(c2' : (Form) -> Bool)")
  let t606 = @term_syntax.parse_term("op_tilde_tilde((p : Form))")
  let t607 = @term_syntax.parse_term("(sos : ((Form) -> Bool) -> Bool)")
  let t624 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(hyps : ((Form) -> Bool) -> Bool)"), t607, t606, t605, t604]), thm_store.get("SUPPORT_INDUCT_LEMMA"))), t608), @tactics.ants_tac), t610)
  let t625 = @list.List([@meson.asm_meson_tac(@list.List([@resolution.thm("presproof_RULES"), thm_store.get("RESOLVE_MONO")])), t624, t623, t622])
  let t603 = @tactics.first_x_assum(@tactics.disj_cases_tac)
  let t602 = @tactics.undisch_then(@term_syntax.parse_term("presproof(DIFF((hyps : ((Form) -> Bool) -> Bool), (sos : ((Form) -> Bool) -> Bool)), (c1' : (Form) -> Bool)) || psresproof(hyps, sos, true, c1')"), @tactics.disj_cases_tac)
  let t600 = @meson.asm_meson_tac(@list.List([@sets.thm("SUBSET")]))
  let t599 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @resolution.thm("resolve"), @sets.thm("IN_UNION"), @sets.thm("IN_DELETE")]))
  let t598 = @simp.asm_rewrite_tac(@list.List([]))
  let t601 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(c2' : (Form) -> Bool)")), t598), t599), t600)])
  let t597 = @class.asm_cases_tac(@term_syntax.parse_term("IN(op_tilde_tilde((p : Form)), (c2' : (Form) -> Bool))"))
  let t595 = @meson.asm_meson_tac(@list.List([@sets.thm("SUBSET")]))
  let t594 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @resolution.thm("resolve"), @sets.thm("IN_UNION"), @sets.thm("IN_DELETE")]))
  let t593 = @simp.asm_rewrite_tac(@list.List([]))
  let t596 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(c1' : (Form) -> Bool)")), t593), t594), t595)])
  let t592 = @class.asm_cases_tac(@term_syntax.parse_term("IN((p : Form), (c1' : (Form) -> Bool))"))
  let t590 = @tactics.repeat_tcl(@tactics.conjuncts_then)((x587 : @kernel.Thm) => @tactics.assume_tac(x587))
  let t591 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(c2' : (Form) -> Bool)"))(t590))
  let t585 = @tactics.repeat_tcl(@tactics.conjuncts_then)((x582 : @kernel.Thm) => @tactics.assume_tac(x582))
  let t586 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(c1' : (Form) -> Bool)"))(t585))
  let t578 = @kernel.assume_rule(@term_syntax.parse_term("!tautologous((c1 : (Form) -> Bool))"))
  let t581 = @tactics.first_x_assum(fn(x580 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x575 : @kernel.Thm) => @tactics.mp_tac(x575))((fn(x579 : @kernel.Thm) -> @kernel.Thm raise {
      @drule.match_mp(x579)(t578)
    })(x580))
  })
  let t571 = @kernel.assume_rule(@term_syntax.parse_term("!tautologous((c2 : (Form) -> Bool))"))
  let t574 = @tactics.first_x_assum(fn(x573 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x568 : @kernel.Thm) => @tactics.mp_tac(x568))((fn(x572 : @kernel.Thm) -> @kernel.Thm raise {
      @drule.match_mp(x572)(t571)
    })(x573))
  })
  let t567 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("RESOLVE_TAUT_R"), @resolution.thm("clause"), @sets.thm("SUBSET_TRANS"), @sets.thm("SUBSET_UNION")])), @tactics.all_tac])
  let t566 = @class.asm_cases_tac(@term_syntax.parse_term("tautologous((c2 : (Form) -> Bool))"))
  let t564 = @meson.asm_meson_tac(@list.List([thm_store.get("RESOLVE_TAUT_L"), @sets.thm("SUBSET_TRANS"), @sets.thm("SUBSET_UNION")]))
  let t563 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("RESOLVE_TAUT_L"), thm_store.get("SUBSET_TAUT")])), @tactics.all_tac])
  let t565 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("!tautologous((c2 : (Form) -> Bool))"), (x560 : @kernel.Thm) => @tactics.assume_tac(x560)), t563), t564), @tactics.all_tac])
  let t559 = @class.asm_cases_tac(@term_syntax.parse_term("tautologous((c1 : (Form) -> Bool))"))
  let t558 = @simp.asm_simp_tac(@list.List([thm_store.get("RESOLVE_CLAUSE")]))
  let t557 = @tactics.disch_then(@tactics.repeat_tcl(@tactics.conjuncts_then)((x554 : @kernel.Thm) => @tactics.assume_tac(x554)))
  let t551 = @term_syntax.parse_term("(c2 : (Form) -> Bool)")
  let t552 = @term_syntax.parse_term("(c1 : (Form) -> Bool)")
  let t553 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(p : Form)"), t552, t551]))
  let t549 = @simp.asm_simp_tac(@list.List([]))
  let t544 = @term_syntax.parse_term("(cl : (Form) -> Bool)")
  let t548 = @tactics.disch_then(fn(x547 : @kernel.Thm) -> (@tactics.Tactic) raise {
    (fn(x546 : @kernel.Thm) -> (@tactics.Tactic) raise {
      ((x541 : @kernel.Thm) => @tactics.mp_tac(x541))(((x545 : @kernel.Thm) => @bool.spec(t544, x545))(x546))
    })(@bool.conjunct1(x547))
  })
  let t539 = @term_syntax.parse_term("(sos : ((Form) -> Bool) -> Bool)")
  let t540 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(hyps : ((Form) -> Bool) -> Bool)"), t539]), thm_store.get("psresproof_RULES")))
  let t538 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([@resolution.thm("presproof_RULES"), @sets.thm("IN_DIFF")]))])
  let t537 = @class.asm_cases_tac(@term_syntax.parse_term("IN((cl : (Form) -> Bool), (sos : ((Form) -> Bool) -> Bool))"))
  let t536 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET_REFL")]))
  let t535 = @tactics.exists_tac(@term_syntax.parse_term("(cl : (Form) -> Bool)"))
  let t534 = @simp.asm_simp_tac(@list.List([]))
  let t533 = @tactics.repeat_tac(@tactics.strip_tac)
  let t550 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(cl : (Form) -> Bool)")), t533), t534), t535), t536), t537), t538), @tactics.disj2_tac), t540), t548), t549), @tactics.all_tac])
  let t532 = @tactics.match_mp_tac(@resolution.thm("presproof_INDUCT"))
  let t626 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t532), @tactics.conj_tac), t550), t553), t557), t558), @tactics.disch_tac), t559), t565), t566), t567), t574), t581), t586), t591), t592), t596), t597), t601), t602), t603), t625)
  thm_store.set("SUPPORT_INDUCT", @tactics.prove(@term_syntax.parse_term("∀ hyps : ((Form) -> Bool) -> Bool, ∀ sos : ((Form) -> Bool) -> Bool, (∀ c : (Form) -> Bool, IN(c, hyps) → clause(c) && !tautologous(c)) → (∀ cl : (Form) -> Bool, presproof(hyps, cl) → clause(cl) && (!tautologous(cl) → (∃ cl' : (Form) -> Bool, SUBSET(cl', cl) && (presproof(DIFF(hyps, sos), cl') || psresproof(hyps, sos, true, cl')))))"), t626))
}

///|
/// SUPPORT
fn step_19() -> Unit raise {
  let t630 = @meson.asm_meson_tac(@list.List([]))
  let t629 = @simp.asm_rewrite_tac(@list.List([]))
  let t627 = @term_syntax.parse_term("(sos : ((Form) -> Bool) -> Bool)")
  let t628 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(hyps : ((Form) -> Bool) -> Bool)"), t627]), thm_store.get("SUPPORT_INDUCT")))
  let t631 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t628), t629), t630)
  thm_store.set("SUPPORT", @tactics.prove(@term_syntax.parse_term("∀ sos : ((Form) -> Bool) -> Bool, ∀ hyps : ((Form) -> Bool) -> Bool, ∀ cl : (Form) -> Bool, (∀ c : (Form) -> Bool, IN(c, hyps) → clause(c) && !tautologous(c)) && presproof(hyps, cl) && !tautologous(cl) → (∃ cl' : (Form) -> Bool, SUBSET(cl', cl) && (presproof(DIFF(hyps, sos), cl') || psresproof(hyps, sos, true, cl')))"), t631))
}

///|
/// spresproof_RULES, spresproof_INDUCT, spresproof_CASES
fn step_20() -> Unit raise {
  let (spresproof_rules, spresproof_induct, spresproof_cases) = @ind_defs.new_inductive_definition(@term_syntax.parse_term("(∀ c : (Form) -> Bool, IN(c, (hyps : ((Form) -> Bool) -> Bool)) && IN(c, (sos : ((Form) -> Bool) -> Bool)) && !tautologous(c) → (spresproof : (((Form) -> Bool) -> Bool, ((Form) -> Bool) -> Bool, (Form) -> Bool) -> Bool)(hyps, sos, c)) && (∀ c1 : (Form) -> Bool, ∀ c2 : (Form) -> Bool, ∀ p : Form, spresproof(hyps, sos, c1) && (spresproof(hyps, sos, c2) || IN(c2, hyps)) && IN(p, c1) && IN(op_tilde_tilde(p), c2) && !tautologous(resolve(p, c1, c2)) → spresproof(hyps, sos, resolve(p, c1, c2)))"))
  thm_store.set("spresproof_RULES", spresproof_rules)
  thm_store.set("spresproof_INDUCT", spresproof_induct)
  thm_store.set("spresproof_CASES", spresproof_cases)
}

///|
/// SPRESPROOF_PSRESPROOF
fn step_21() -> Unit raise {
  let t691 = @meson.asm_meson_tac(@list.List([@resolution.thm("NEGATE_NEGATE"), @resolution.thm("clause")]))
  let t690 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_DIFF")]))
  let t689 = @tactics.match_mp_tac(@bool.conjunct2(@bool.spec_all(thm_store.get("spresproof_RULES"))))
  let t688 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("RESOLVE_SYM"), @resolution.thm("clause")])), @tactics.all_tac])
  let t687 = @tactics.subgoal_then(@term_syntax.parse_term("resolve((p : Form), (c1 : (Form) -> Bool), (c2 : (Form) -> Bool)) == resolve(op_tilde_tilde(p), c2, c1)"), (x684 : @kernel.Thm) => @tactics.subst_all_tac(x684))
  let t683 = @tactics.repeat_tac(@tactics.strip_tac)
  let t681 = @meson.meson_tac(@list.List([thm_store.get("spresproof_RULES"), @sets.thm("IN_DIFF")]))
  let t682 = @list.List([@meson.meson_tac(@list.List([thm_store.get("spresproof_RULES")])), t681, @tactics.all_tac])
  let t680 = @simp.asm_rewrite_tac(@list.List([]))
  let t678 = @term_syntax.parse_term("(s2 : Bool)")
  let t679 = @tactics.map_every(@class.bool_cases_tac, @list.List([@term_syntax.parse_term("(s1 : Bool)"), t678]))
  let t677 = @tactics.pop_assum_list(fn(x676 : @list.List[@kernel.Thm]) -> (@tactics.Tactic) raise {
    ((x672 : @kernel.Thm) => @tactics.mp_tac(x672))(((x675 : @list.List[@kernel.Thm]) => @lib.end_itlist(@bool.conj, x675))(x676))
  })
  let t671 = @simp.rewrite_tac(@list.List([]))
  let t670 = @tactics.disch_then(@tactics.repeat_tcl(@tactics.conjuncts_then)((x667 : @kernel.Thm) => @tactics.assume_tac(x667)))
  let t666 = @tactics.repeat_tac(@tactics.gen_tac)
  let t664 = @meson.asm_meson_tac(@list.List([thm_store.get("spresproof_RULES")]))
  let t665 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), @class.cond_cases_tac), t664), @tactics.all_tac])
  let t663 = @tactics.match_mp_tac(thm_store.get("psresproof_INDUCT"))
  let t662 = @tactics.subgoal_then(@term_syntax.parse_term("∀ s : Bool, ∀ cl : (Form) -> Bool, psresproof((hyps : ((Form) -> Bool) -> Bool), (sos : ((Form) -> Bool) -> Bool), s, cl) → (if s { spresproof(hyps, sos, cl) } else { IN(cl, hyps) && !IN(cl, sos) && !tautologous(cl) })"), fn(x659 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x659
    let t661 = @simp.rewrite_tac(@list.List([]))
    @tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("true"), th)), t661)
  })
  let t657 = @meson.asm_meson_tac(@list.List([@sets.thm("IN_DIFF")]))
  let t656 = @tactics.match_mp_tac(@bool.conjunct1(@bool.spec_all(thm_store.get("psresproof_RULES"))))
  let t655 = @simp.asm_simp_tac(@list.List([thm_store.get("psresproof_RULES")]))
  let t653 = @term_syntax.parse_term("IN((c2 : (Form) -> Bool), (sos : ((Form) -> Bool) -> Bool))")
  let t654 = @tactics.map_every((x650 : @kernel.Term) => @tactics.exists_tac(x650), @list.List([@term_syntax.parse_term("true"), t653]))
  let t648 = @simp.asm_rewrite_tac(@list.List([]))
  let t649 = @list.List([@tactics.then_tac(@tactics.repeat_tac(@tactics.exists_tac(@term_syntax.parse_term("true"))), t648), @tactics.all_tac])
  let t647 = @tactics.match_mp_tac(@bool.conjunct2(@bool.spec_all(thm_store.get("psresproof_RULES"))))
  let t646 = @tactics.repeat_tac(@tactics.strip_tac)
  let t644 = @simp.asm_rewrite_tac(@list.List([]))
  let t639 = @term_syntax.parse_term("(c : (Form) -> Bool)")
  let t643 = @tactics.disch_then(fn(x642 : @kernel.Thm) -> (@tactics.Tactic) raise {
    (fn(x641 : @kernel.Thm) -> (@tactics.Tactic) raise {
      ((x636 : @kernel.Thm) => @tactics.mp_tac(x636))(((x640 : @kernel.Thm) => @bool.spec(t639, x640))(x641))
    })(@bool.conjunct1(x642))
  })
  let t634 = @term_syntax.parse_term("(sos : ((Form) -> Bool) -> Bool)")
  let t635 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(hyps : ((Form) -> Bool) -> Bool)"), t634]), thm_store.get("psresproof_RULES")))
  let t645 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t635), t643), t644), @tactics.all_tac])
  let t658 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("spresproof_INDUCT")), @tactics.conj_tac), t645), t646), t647), t649), t654), t655), t656), t657), @tactics.all_tac])
  let t633 = @simp.rewrite_tac(@list.List([@theorems.thm("FORALL_AND_THM")]))
  let t632 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) == (b : Bool)) == ((a → b) && (b → a))"))]))
  let t692 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), @tactics.disch_tac), t632), t633), @tactics.conj_tac), t658), t662), t663), @tactics.conj_tac), t665), t666), t670), t671), t677), t679), t680), t682), t683), t687), t688), t689), t690), t691)
  thm_store.set("SPRESPROOF_PSRESPROOF", @tactics.prove(@term_syntax.parse_term("∀ hyps : ((Form) -> Bool) -> Bool, ∀ sos : ((Form) -> Bool) -> Bool, (∀ c : (Form) -> Bool, IN(c, hyps) → clause(c) && !tautologous(c)) → (∀ cl : (Form) -> Bool, spresproof(hyps, sos, cl) == psresproof(hyps, sos, true, cl))"), t692))
}

///|
/// SPRESPROOF_CLAUSE_NONTAUT
fn step_22() -> Unit raise {
  let t695 = @meson.asm_meson_tac(@list.List([thm_store.get("RESOLVE_CLAUSE")]))
  let t694 = @simp.asm_simp_tac(@list.List([thm_store.get("RESOLVE_CLAUSE"), @sets.thm("IN_DIFF")]))
  let t693 = @tactics.match_mp_tac(thm_store.get("spresproof_INDUCT"))
  let t696 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t693), t694), t695)
  thm_store.set("SPRESPROOF_CLAUSE_NONTAUT", @tactics.prove(@term_syntax.parse_term("∀ hyps : ((Form) -> Bool) -> Bool, ∀ sos : ((Form) -> Bool) -> Bool, (∀ c : (Form) -> Bool, IN(c, hyps) → clause(c) && !tautologous(c)) → (∀ c : (Form) -> Bool, spresproof(hyps, sos, c) → clause(c) && !tautologous(c))"), t696))
}

///|
/// SPRESPROOF_CLAUSE
fn step_23() -> Unit raise {
  let t699 = @meson.asm_meson_tac(@list.List([thm_store.get("RESOLVE_CLAUSE")]))
  let t698 = @simp.asm_simp_tac(@list.List([thm_store.get("RESOLVE_CLAUSE"), @sets.thm("IN_DIFF")]))
  let t697 = @tactics.match_mp_tac(thm_store.get("spresproof_INDUCT"))
  let t700 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t697), t698), t699)
  thm_store.set("SPRESPROOF_CLAUSE", @tactics.prove(@term_syntax.parse_term("∀ hyps : ((Form) -> Bool) -> Bool, ∀ sos : ((Form) -> Bool) -> Bool, (∀ c : (Form) -> Bool, IN(c, hyps) → clause(c)) → (∀ c : (Form) -> Bool, spresproof(hyps, sos, c) → clause(c))"), t700))
}

///|
/// SPRESPROOF_MONO
fn step_24() -> Unit raise {
  let t704 = @meson.asm_meson_tac(@list.List([@sets.thm("IN_DIFF"), thm_store.get("spresproof_RULES")]))
  let t703 = @tactics.match_mp_tac(thm_store.get("spresproof_INDUCT"))
  let t702 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @theorems.thm("RIGHT_FORALL_IMP_THM")]))
  let t701 = @simp.once_rewrite_tac(@list.List([@theorems.thm("IMP_CONJ_ALT")]))
  let t705 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), @tactics.gen_tac), t701), t702), @tactics.disch_tac), t703), t704)
  thm_store.set("SPRESPROOF_MONO", @tactics.prove(@term_syntax.parse_term("∀ hyps1 : ((Form) -> Bool) -> Bool, ∀ hyps2 : ((Form) -> Bool) -> Bool, ∀ sos : ((Form) -> Bool) -> Bool, ∀ cl : (Form) -> Bool, spresproof(hyps1, sos, cl) && SUBSET(hyps1, hyps2) → spresproof(hyps2, sos, cl)"), t705))
}

///|
/// SPRESPROOF_MONO_SOS
fn step_25() -> Unit raise {
  let t709 = @meson.asm_meson_tac(@list.List([thm_store.get("spresproof_RULES")]))
  let t708 = @tactics.match_mp_tac(thm_store.get("spresproof_INDUCT"))
  let t707 = @tactics.repeat_tac(@tactics.gen_tac)
  let t706 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @theorems.thm("RIGHT_FORALL_IMP_THM")]))
  let t710 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) && (c : Bool) → (d : Bool)) == (b && c → a → d)"))])), t706), t707), @tactics.strip_tac), t708), t709)
  thm_store.set("SPRESPROOF_MONO_SOS", @tactics.prove(@term_syntax.parse_term("∀ hyps1 : ((Form) -> Bool) -> Bool, ∀ hyps2 : ((Form) -> Bool) -> Bool, ∀ sos1 : ((Form) -> Bool) -> Bool, ∀ sos2 : ((Form) -> Bool) -> Bool, ∀ cl : (Form) -> Bool, spresproof(hyps1, sos1, cl) && SUBSET(hyps1, hyps2) && SUBSET(sos1, sos2) → spresproof(hyps2, sos2, cl)"), t710))
}

///|
/// TAUTOLOGOUS_SATISFIED
fn step_26() -> Unit raise {
  let t711 = @meson.meson_tac(@list.List([@resolution.thm("PHOLDS_NEGATE")]))
  let t712 = @tactics.then_tac(@simp.simp_tac(@list.List([@resolution.thm("clause"), @given.thm("tautologous"), @resolution.thm("PHOLDS_INTERP")])), t711)
  thm_store.set("TAUTOLOGOUS_SATISFIED", @tactics.prove(@term_syntax.parse_term("∀ c : (Form) -> Bool, ∀ d : (Form) -> Bool, clause(c) && tautologous(c) → pholds(d, interp(c))"), t712))
}

///|
/// PRESPROOF_SOUND
fn step_27() -> Unit raise {
  let t713 = @meson.meson_tac(@list.List([@fol_prop.thm("PSATISFIABLE_MONO"), @linear.thm("PPRESPROOF_SOUND"), @sets.thm("IMAGE_SUBSET"), @linear.thm("PPRESPROOF")]))
  thm_store.set("PRESPROOF_SOUND", @tactics.prove(@term_syntax.parse_term("∀ asm : ((Form) -> Bool) -> Bool, (∀ c : (Form) -> Bool, IN(c, asm) → clause(c)) && presproof(asm, {}) → !psatisfiable(IMAGE(interp, asm))"), t713))
}

///|
/// SPRESPROOF_REFUTATION_COMPLETE
fn step_28() -> Unit raise {
  let t758 = @simp.simp_tac(@list.List([@sets.thm("IN_ELIM_THM"), @sets.thm("SUBSET")]))
  let t757 = @tactics.match_mp_tac(@simp.once_rewrite_rule(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) → (c : Bool)) == (b → a → c)"))]))(thm_store.get("SPRESPROOF_MONO")))
  let t755 = @simp.asm_simp_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t754 = @tactics.match_mp_tac(thm_store.get("SPRESPROOF_PSRESPROOF"))
  let t752 = @term_syntax.parse_term("(cl : (Form) -> Bool)")
  let t753 = @tactics.spec_tac(@term_syntax.parse_term("({} : (Form) -> Bool)"), t752)
  let t751 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(b : Bool) == (a : Bool) → a → b")))
  let t756 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("psresproof({(c : (Form) -> Bool) | IN(c, (hyps : ((Form) -> Bool) -> Bool)) && !tautologous(c)}, (sos : ((Form) -> Bool) -> Bool), true, {})")), t751), t753), t754), t755), @tactics.all_tac])
  let t750 = @tactics.subgoal_then(@term_syntax.parse_term("spresproof({(c : (Form) -> Bool) | IN(c, (hyps : ((Form) -> Bool) -> Bool)) && !tautologous(c)}, (sos : ((Form) -> Bool) -> Bool), {})"), (x747 : @kernel.Thm) => @tactics.mp_tac(x747))
  let t745 = @meson.meson_tac(@list.List([]))
  let t744 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_IMAGE"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_DIFF")]))
  let t743 = @tactics.match_mp_tac(@simp.once_rewrite_rule(@list.List([@theorems.thm("IMP_CONJ_ALT")]))(@fol_prop.thm("PSATISFIABLE_MONO")))
  let t742 = @list.List([@tactics.all_tac, @simp.asm_simp_tac(@list.List([@sets.thm("IN_ELIM_THM"), @sets.thm("IN_DIFF")]))])
  let t741 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) → (c : Bool)) && (b : Bool) → a → (b → !c) → (d : Bool)")))
  let t740 = @tactics.undisch_tac(@term_syntax.parse_term("psatisfiable({interp((cl : (Form) -> Bool)) | IN(cl, DIFF((hyps : ((Form) -> Bool) -> Bool), (sos : ((Form) -> Bool) -> Bool)))})"))
  let t738 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ_ALT")]))(thm_store.get("PRESPROOF_SOUND")))
  let t746 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(fn(x739 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x735 : @kernel.Thm) => @tactics.mp_tac(x735))(t738(x739))
  }), t740), t741), @tactics.conj_tac), t742), t743), t744), t745), @tactics.all_tac])
  let t734 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET_EMPTY"), @theorems.thm("UNWIND_THM2")]))
  let t730 = @simp.rewrite_tac(@list.List([@given.thm("tautologous"), @sets.thm("NOT_IN_EMPTY")]))
  let t729 = @simp.asm_simp_tac(@list.List([thm_store.get("TAUTOLOGOUS_SATISFIED")]))
  let t728 = @simp.asm_rewrite_tac(@list.List([]))
  let t727 = @class.asm_cases_tac(@term_syntax.parse_term("tautologous((cl : (Form) -> Bool))"))
  let t726 = @tactics.x_gen_tac(@term_syntax.parse_term("(cl : (Form) -> Bool)"))
  let t725 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t724 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : Form)"))
  let t723 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t722 = @simp.simp_tac(@list.List([@sets.thm("IN_ELIM_THM"), @theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t721 = @tactics.x_gen_tac(@term_syntax.parse_term("(d : (Form) -> Bool)"))
  let t720 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t719 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(!(b : Bool) → !(a : Bool)) == (a → b)")), @fol_prop.thm("psatisfiable")]))
  let t718 = @tactics.undisch_tac(@term_syntax.parse_term("!psatisfiable({interp((cl : (Form) -> Bool)) | IN(cl, (hyps : ((Form) -> Bool) -> Bool))})"))
  let t717 = @list.List([@simp.asm_simp_tac(@list.List([@sets.thm("IN_ELIM_THM")])), @tactics.all_tac])
  let t731 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@resolution.thm("PRESPROOF_REFUTATION_COMPLETE")), @tactics.conj_tac), t717), t718), t719), t720), t721), t722), t723), t724), t725), t726), t727), t728), t729)
  let t732 = @list.List([@simp.asm_simp_tac(@list.List([@sets.thm("IN_ELIM_THM")])), t731, t730])
  let t733 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.conj_tac), t732), @tactics.all_tac])
  let t714 = @term_syntax.parse_term("({} : (Form) -> Bool)")
  let t715 = @term_syntax.parse_term("{(c : (Form) -> Bool) | IN(c, (hyps : ((Form) -> Bool) -> Bool)) && !tautologous(c)}")
  let t716 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(sos : ((Form) -> Bool) -> Bool)"), t715, t714]), thm_store.get("SUPPORT")))
  let t759 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t716), @tactics.ants_tac), t733), t734), @tactics.strip_tac), t746), t750), t756), t757), t758)
  thm_store.set("SPRESPROOF_REFUTATION_COMPLETE", @tactics.prove(@term_syntax.parse_term("∀ hyps : ((Form) -> Bool) -> Bool, ∀ sos : ((Form) -> Bool) -> Bool, (∀ c : (Form) -> Bool, IN(c, hyps) → clause(c)) && !psatisfiable({interp((cl : (Form) -> Bool)) | IN(cl, hyps)}) && psatisfiable({interp((cl : (Form) -> Bool)) | IN(cl, DIFF(hyps, sos))}) → spresproof(hyps, sos, {})"), t759))
}

///|
/// sresproof_RULES, sresproof_INDUCT, sresproof_CASES
fn step_29() -> Unit raise {
  let (sresproof_rules, sresproof_induct, sresproof_cases) = @ind_defs.new_inductive_definition(@term_syntax.parse_term("(∀ c : (Form) -> Bool, IN(c, (hyps : ((Form) -> Bool) -> Bool)) && IN(c, (sos : ((Form) -> Bool) -> Bool)) && !tautologous(c) → (sresproof : (((Form) -> Bool) -> Bool, ((Form) -> Bool) -> Bool, (Form) -> Bool) -> Bool)(hyps, sos, c)) && (∀ cl1 : (Form) -> Bool, ∀ cl2 : (Form) -> Bool, ∀ cl2' : (Form) -> Bool, ∀ ps1 : (Form) -> Bool, ∀ ps2 : (Form) -> Bool, ∀ i : (Num) -> Term, sresproof(hyps, sos, cl1) && (sresproof(hyps, sos, cl2) || IN(cl2, hyps)) && IMAGE(formsubst(rename(cl2, FVS(cl1))), cl2) == cl2' && SUBSET(ps1, cl1) && SUBSET(ps2, cl2') && !(ps1 == {}) && !(ps2 == {}) && (∃ i : (Num) -> Term, Unifies(i, UNION(ps1, {op_tilde_tilde((p : Form)) | IN(p, ps2)}))) && mgu(UNION(ps1, {op_tilde_tilde((p : Form)) | IN(p, ps2)})) == i && !tautologous(IMAGE(formsubst(i), UNION(DIFF(cl1, ps1), DIFF(cl2', ps2)))) → sresproof(hyps, sos, IMAGE(formsubst(i), UNION(DIFF(cl1, ps1), DIFF(cl2', ps2)))))"))
  thm_store.set("sresproof_RULES", sresproof_rules)
  thm_store.set("sresproof_INDUCT", sresproof_induct)
  thm_store.set("sresproof_CASES", sresproof_cases)
}

///|
/// SRESPROOF_CLAUSE
fn step_30() -> Unit raise {
  let t761 = @meson.asm_meson_tac(@list.List([@given.thm("CLAUSE_UNION"), @given.thm("CLAUSE_DIFF"), @resolution.thm("IMAGE_FORMSUBST_CLAUSE")]))
  let t760 = @tactics.match_mp_tac(thm_store.get("sresproof_INDUCT"))
  let t762 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t760), t761)
  thm_store.set("SRESPROOF_CLAUSE", @tactics.prove(@term_syntax.parse_term("∀ hyps : ((Form) -> Bool) -> Bool, ∀ sos : ((Form) -> Bool) -> Bool, (∀ c : (Form) -> Bool, IN(c, hyps) → clause(c)) → (∀ c : (Form) -> Bool, sresproof(hyps, sos, c) → clause(c))"), t762))
}

///|
/// PSATISFIES_IMAGE_LEMMA
fn step_31() -> Unit raise {
  let t765 = @meson.asm_meson_tac(@list.List([@sets.thm("IN_IMAGE"), @resolution.thm("PHOLDS_INTERP_IMAGE")]))
  let t764 = @simp.asm_rewrite_tac(@list.List([]))
  let t763 = @tactics.repeat_tac(@tactics.strip_tac)
  let t766 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @simp.rewrite_tac(@list.List([@fol_prop.thm("psatisfies"), @sets.thm("IN_ELIM_THM")]))), @tactics.gen_tac), @tactics.eq_tac), t763), t764), t765)
  thm_store.set("PSATISFIES_IMAGE_LEMMA", @tactics.prove(@term_syntax.parse_term("(∀ c : (Form) -> Bool, IN(c, (s : ((Form) -> Bool) -> Bool)) → clause(c)) → (∀ d : (Form) -> Bool, psatisfies(d, {formsubst((v : (Num) -> Term), (p : Form)) | (prop : ((Num) -> Term) -> Bool)(v) && IN(p, IMAGE(interp, s))}) == psatisfies(d, {interp((cl : (Form) -> Bool)) | IN(cl, {IMAGE(formsubst((v : (Num) -> Term)), (c : (Form) -> Bool)) | prop(v) && IN(c, s)})}))"), t766))
}

///|
/// SOS_RESOLUTION_COMPLETE
fn step_32() -> Unit raise {
  let t1019 = @simp.asm_rewrite_tac(@list.List([]))
  let t1018 = @tactics.disch_then(fn(x1017 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x1014 : @kernel.Thm) => @tactics.subst1_tac(x1014))(@equal.sym(x1017))
  })
  let t1013 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t1012 = @simp.rewrite_tac(@list.List([@class.thm("NOT_IMP"), @class.thm("NOT_FORALL_THM")]))
  let t1009 = @simp.gen_rewrite_rule(fn(x1008 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1008
  }, @list.List([@resolution.thm("instance_of")]))
  let t1011 = @tactics.first_x_assum(fn(x1010 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x1005 : @kernel.Thm) => @tactics.mp_tac(x1005))(t1009(x1010))
  })
  let t1002 = @drule.match_mp(@given.thm("TAUTOLOGOUS_INSTANCE"))
  let t1004 = @tactics.disch_then(fn(x1003 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x999 : @kernel.Thm) => @tactics.mp_tac(x999))(t1002(x1003))
  })
  let t998 = @simp.asm_rewrite_tac(@list.List([]))
  let t997 = @tactics.exists_tac(@term_syntax.parse_term("(B : (Form) -> Bool)"))
  let t996 = @tactics.match_mp_tac(@bool.conjunct2(@bool.spec_all(thm_store.get("sresproof_RULES"))))
  let t995 = @simp.asm_rewrite_tac(@list.List([]))
  let t994 = @tactics.disch_then(fn(x991 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_1 = x991
    let t993 = @tactics.exists_tac(@kernel.rand(@kernel.concl(th_1)))
    @tactics.then_tac(@tactics.assume_tac(th_1), t993)
  })
  let t986 = @meson.asm_meson_tac(@list.List([thm_store.get("SRESPROOF_CLAUSE"), @resolution.thm("clause"), @resolution.thm("QFREE_LITERAL"), @sets.thm("SUBSET"), @resolution.thm("IMAGE_FORMSUBST_CLAUSE"), @resolution.thm("QFREE_NEGATE")]))
  let t987 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN_UNION"), @sets.thm("IN_ELIM_THM")])), t986)
  let t985 = @meson.asm_meson_tac(@list.List([thm_store.get("SRESPROOF_CLAUSE"), @resolution.thm("clause"), @sets.thm("FINITE_SUBSET"), @sets.thm("FINITE_IMAGE")]))
  let t983 = @meson.meson_tac(@list.List([]))
  let t984 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_IMAGE"), @sets.thm("IN_ELIM_THM")])), t983), @tactics.all_tac])
  let t988 = @tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("{op_tilde_tilde((l : Form)) | IN(l, (B1 : (Form) -> Bool))} == IMAGE(op_tilde_tilde, B1)"), (x980 : @kernel.Thm) => @tactics.subst1_tac(x980)), t984), t985)
  let t989 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("SRESPROOF_CLAUSE"), @resolution.thm("clause"), @sets.thm("FINITE_SUBSET")])), t988, t987])
  let t979 = @tactics.repeat_tac(@tactics.conj_tac)
  let t978 = @simp.asm_rewrite_tac(@list.List([@sets.thm("FINITE_UNION")]))
  let t990 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@unif.thm("ISMGU_MGU")), t978), t979), t989), @tactics.all_tac])
  let t977 = @simp.asm_rewrite_tac(@list.List([]))
  let t973 = @term_syntax.parse_term("mgu(UNION((A1 : (Form) -> Bool), {op_tilde_tilde((l : Form)) | IN(l, (B1 : (Form) -> Bool))}))")
  let t976 = @tactics.disch_then(fn(x975 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x970 : @kernel.Thm) => @tactics.mp_tac(x970))(((x974 : @kernel.Thm) => @bool.spec(t973, x974))(x975))
  })
  let t969 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2((x963 : @kernel.Thm) => @tactics.assume_tac(x963), (x966 : @kernel.Thm) => @tactics.mp_tac(x966))))
  let t961 = @tactics.x_choose_then(@term_syntax.parse_term("(B1 : (Form) -> Bool)"))((x958 : @kernel.Thm) => @tactics.mp_tac(x958))
  let t962 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(A1 : (Form) -> Bool)"))(t961))
  let t953 = @meson.asm_meson_tac(@list.List([thm_store.get("SRESPROOF_CLAUSE"), @resolution.thm("clause"), @resolution.thm("QFREE_LITERAL")]))
  let t952 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_IMAGE"), @trivia.thm("o_THM")]))
  let t951 = @simp.rewrite_tac(@list.List([@equal.gsym(@unif.thm("FORMSUBST_TERMSUBST_LEMMA"))]))
  let t947 = @simp.asm_rewrite_tac(@list.List([@trivia.thm("o_THM")]))
  let t946 = @tactics.match_mp_tac(@lists.thm("MAP_EQ"))
  let t945 = @tactics.repeat_tac(@tactics.strip_tac)
  let t948 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@fol.thm("termsubst"), @fol.thm("term_INJ"), @trivia.thm("o_THM"), @equal.gsym(@lists.thm("MAP_o"))])), t945), t946), t947)
  let t949 = @list.List([@simp.asm_rewrite_tac(@list.List([@fol.thm("termsubst"), @equal.gsym(@fol.thm("TERMSUBST_TERMSUBST")), @trivia.thm("o_THM")])), t948])
  let t944 = @tactics.match_mp_tac(@fol.thm("term_INDUCT"))
  let t950 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), t944), @tactics.conj_tac), t949), @tactics.all_tac])
  let t943 = @tactics.subgoal_then(@term_syntax.parse_term("termsubst((k : (Num) -> Term)) == o(termsubst(o(termsubst(k), (j : (Num) -> Term))), termsubst(rename((B : (Form) -> Bool), FVS((A : (Form) -> Bool)))))"), (x940 : @kernel.Thm) => @tactics.mp_tac(x940))
  let t939 = @tactics.exists_tac(@term_syntax.parse_term("o(termsubst((k : (Num) -> Term)), (j : (Num) -> Term))"))
  let t938 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.thm("IMAGE_o"))]))
  let t937 = @fol.expand_tac("C")
  let t936 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(k : (Num) -> Term)"))((x933 : @kernel.Thm) => @tactics.subst1_tac(x933)))
  let t932 = @simp.rewrite_tac(@list.List([@resolution.thm("instance_of")]))
  let t954 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("instance_of((B' : (Form) -> Bool), (B : (Form) -> Bool))")), t932), t936), t937), t938), t939), t943), t950), t951), t952), t953)
  let t931 = @simp.asm_rewrite_tac(@list.List([]))
  let t955 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@sets.thm("INTER_COMM")])), t931)
  let t956 = @meson.asm_meson_tac(@list.List([@resolution.thm("IMAGE_FORMSUBST_CLAUSE"), thm_store.get("SRESPROOF_CLAUSE")]))
  let t957 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("SRESPROOF_CLAUSE")])), t956, t955, t954, @tactics.all_tac])
  let t930 = @tactics.repeat_tac(@tactics.conj_tac)
  let t929 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(j : (Num) -> Term)"))(fn(x928 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x925 : @kernel.Thm) => @tactics.assume_tac(x925))(@bool.conjunct1(x928))
  }))
  let t924 = @simp.gen_rewrite_tac(fn(x923 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x917 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s918 = @equal.land_conv(x917)
      fn(x919 : @kernel.Term) -> @kernel.Thm raise {
        s918(x919)
      }
    })((fn(x920 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s921 = @equal.top_depth_conv(x920)
      fn(x922 : @kernel.Term) -> @kernel.Thm raise {
        s921(x922)
      }
    })(x923))
  }, @list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("o_THM"), @trivia.thm("I_DEF"), @theorems.thm("BETA_THM")]))
  let t916 = @tactics.disch_then(@tactics.conjuncts_then2((x910 : @kernel.Thm) => @tactics.mp_tac(x910), (x913 : @kernel.Thm) => @tactics.assume_tac(x913)))
  let t909 = @simp.asm_rewrite_tac(@list.List([@unif.thm("renaming")]))
  let t908 = @list.List([@meson.asm_meson_tac(@list.List([@resolution.thm("FVS_CLAUSE_FINITE"), thm_store.get("SRESPROOF_CLAUSE")])), @tactics.all_tac])
  let t906 = @term_syntax.parse_term("FVS((A : (Form) -> Bool))")
  let t907 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(B : (Form) -> Bool)"), t906]), @resolution.thm("rename")))
  let t905 = @simp.abbrev_tac(@term_syntax.parse_term("(C : (Form) -> Bool) == IMAGE(formsubst(rename((B : (Form) -> Bool), FVS((A : (Form) -> Bool)))), B)"))
  let t899 = @term_syntax.parse_term("(p : Form)")
  let t900 = @term_syntax.parse_term("resolve((p : Form), (A' : (Form) -> Bool), (B' : (Form) -> Bool))")
  let t901 = @term_syntax.parse_term("(B' : (Form) -> Bool)")
  let t902 = @term_syntax.parse_term("(A' : (Form) -> Bool)")
  let t903 = @term_syntax.parse_term("IMAGE(formsubst(rename((B : (Form) -> Bool), FVS((A : (Form) -> Bool)))), B)")
  let t904 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(A : (Form) -> Bool)"), t903, t902, t901, t900, t899]), @resolution.thm("LIFTING_LEMMA")))
  let t898 = @tactics.disch_then(@tactics.conjuncts_then((x895 : @kernel.Thm) => @tactics.assume_tac(x895)))
  let t894 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (c : Bool) || (b : Bool) && c) == ((a || b) && c)"))]))
  let t893 = @simp.rewrite_tac(@list.List([@equal.gsym(@resolution.thm("instance_of"))]))
  let t892 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_EXISTS_AND_THM")]))
  let t891 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(B : (Form) -> Bool)"))((x888 : @kernel.Thm) => @tactics.mp_tac(x888)))
  let t887 = @simp.rewrite_tac(@list.List([@theorems.thm("OR_EXISTS_THM")]))
  let t886 = @simp.gen_rewrite_tac(fn(x885 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x879 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s880 = @equal.land_conv(x879)
      fn(x881 : @kernel.Term) -> @kernel.Thm raise {
        s880(x881)
      }
    })((fn(x882 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s883 = @equal.rand_conv(x882)
      fn(x884 : @kernel.Term) -> @kernel.Thm raise {
        s883(x884)
      }
    })(x885))
  }, @list.List([@theorems.thm("SWAP_EXISTS_THM")]))
  let t878 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t877 = @tactics.disch_then(@tactics.conjuncts_then2((x874 : @kernel.Thm) => @tactics.mp_tac(x874), @tactics.strip_assume_tac))
  let t873 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.x_choose_then(@term_syntax.parse_term("(A : (Form) -> Bool)"))(@tactics.strip_assume_tac), (x870 : @kernel.Thm) => @tactics.mp_tac(x870)))
  let t867 = @term_syntax.parse_term("(p : Form)")
  let t868 = @term_syntax.parse_term("(B' : (Form) -> Bool)")
  let t869 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(A' : (Form) -> Bool)"), t868, t867]))
  let t865 = @meson.asm_meson_tac(@list.List([thm_store.get("sresproof_RULES"), @given.thm("TAUTOLOGOUS_INSTANCE")]))
  let t866 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE"), @resolution.thm("instance_of"), @sets.thm("IN_ELIM_THM")])), t865), @tactics.all_tac])
  let t864 = @tactics.match_mp_tac(thm_store.get("spresproof_INDUCT"))
  let t862 = @meson.meson_tac(@list.List([@resolution.thm("INSTANCE_OF_EMPTY")]))
  let t861 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((b : Bool) → (c : Bool)) → ((a : Bool) → b) → a → c")))
  let t858 = @term_syntax.parse_term("({} : (Form) -> Bool)")
  let t863 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x860 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x855 : @kernel.Thm) => @tactics.mp_tac(x855))(((x859 : @kernel.Thm) => @bool.spec(t858, x859))(x860))
  }), t861), t862)])
  let t854 = @tactics.subgoal_then(@term_syntax.parse_term("∀ cl0 : (Form) -> Bool, spresproof({IMAGE(formsubst(v), cl) | v : (Num) -> Term, cl : (Form) -> Bool | IN(cl, (hyps : ((Form) -> Bool) -> Bool))}, {IMAGE(formsubst(v), cl) | v : (Num) -> Term, cl : (Form) -> Bool | IN(cl, (sos : ((Form) -> Bool) -> Bool))}, cl0) → (∃ cl : (Form) -> Bool, sresproof(hyps, sos, cl) && instance_of(cl0, cl))"), (x851 : @kernel.Thm) => @tactics.mp_tac(x851))
  let t849 = @meson.asm_meson_tac(@list.List([]))
  let t848 = @simp.asm_rewrite_tac(@list.List([]))
  let t847 = @tactics.repeat_tac(@tactics.strip_tac)
  let t846 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_DIFF")]))
  let t843 = @drule.match_mp(@simp.once_rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@fol_prop.thm("PSATISFIABLE_MONO")))
  let t845 = @tactics.first_assum(fn(x844 : @kernel.Thm) -> (@tactics.Tactic) raise {
    @tactics.match_mp_tac(t843(x844))
  })
  let t841 = @simp.asm_rewrite_tac(@list.List([]))
  let t840 = @meson.asm_meson_tac(@list.List([@resolution.thm("IMAGE_FORMSUBST_CLAUSE")]))
  let t842 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE"), @sets.thm("IN_ELIM_THM")])), t840), t841, @tactics.all_tac])
  let t839 = @tactics.repeat_tac(@tactics.conj_tac)
  let t838 = @tactics.match_mp_tac(thm_store.get("SPRESPROOF_REFUTATION_COMPLETE"))
  let t835 = @meson.meson_tac(@list.List([]))
  let t836 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM")])), t835)
  let t834 = @meson.meson_tac(@list.List([]))
  let t837 = @list.List([@tactics.all_tac, @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM")])), t834), t836])
  let t833 = @tactics.repeat_tac(@tactics.conj_tac)
  let t832 = @tactics.exists_tac(@term_syntax.parse_term("{IMAGE(formsubst((v : (Num) -> Term)), (c : (Form) -> Bool)) | (∀ x : Num, IN(v(x), herbase(functions(IMAGE(interp, (hyps : ((Form) -> Bool) -> Bool)))))) && IN(c, (sos : ((Form) -> Bool) -> Bool))}"))
  let t831 = @tactics.exists_tac(@term_syntax.parse_term("{IMAGE(formsubst((v : (Num) -> Term)), (c : (Form) -> Bool)) | (∀ x : Num, IN(v(x), herbase(functions(IMAGE(interp, (hyps : ((Form) -> Bool) -> Bool)))))) && IN(c, hyps)}"))
  let t850 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("SPRESPROOF_MONO_SOS")), t831), t832), t833), t837), t838), t839), t842), t845), t846), t847), t848), t849), @tactics.all_tac])
  let t830 = @tactics.subgoal_then(@term_syntax.parse_term("spresproof({IMAGE(formsubst(v), cl) | v : (Num) -> Term, cl : (Form) -> Bool | IN(cl, (hyps : ((Form) -> Bool) -> Bool))}, {IMAGE(formsubst(v), cl) | v : (Num) -> Term, cl : (Form) -> Bool | IN(cl, (sos : ((Form) -> Bool) -> Bool))}, {})"), (x827 : @kernel.Thm) => @tactics.mp_tac(x827))
  let t825 = @equal.gsym(@fol_prop.thm("psatisfiable"))
  let t826 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.thm("IN_DIFF")), @fol_prop.thm("psatisfies"), t825]))
  let t824 = @simp.asm_simp_tac(@list.List([thm_store.get("PSATISFIES_IMAGE_LEMMA"), @resolution.thm("IMAGE_FORMSUBST_CLAUSE"), @sets.thm("IN_DIFF")]))
  let t822 = @meson.meson_tac(@list.List([@herbrand.thm("HERBASE_SUBSET_TERMS")]))
  let t821 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @sets.thm("IN_IMAGE"), @fol.thm("language")]))
  let t820 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool)) → (b → (c : Bool)) → a → c")))
  let t819 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : Form)"))
  let t818 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t817 = @simp.rewrite_tac(@list.List([@fol_prop.thm("psatisfies")]))
  let t816 = @tactics.disch_then(fn(x813 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x813
    let t815 = @tactics.mp_tac(th)
    @tactics.then_tac(@tactics.exists_tac(@equal.lhand(@kernel.concl(th))), t815)
  })
  let t811 = @meson.asm_meson_tac(@list.List([@prenex.thm("QFREE_FORMSUBST"), @resolution.thm("QFREE_INTERP"), @resolution.thm("clause")]))
  let t810 = @simp.asm_rewrite_tac(@list.List([]))
  let t809 = @tactics.repeat_tac(@tactics.strip_tac)
  let t812 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @sets.thm("IN_IMAGE"), @sets.thm("IN_DIFF")])), t809), t810), t811), @tactics.all_tac])
  let t808 = @simp.asm_rewrite_tac(@list.List([]))
  let t804 = @term_syntax.parse_term("(v : (Num) -> A)")
  let t807 = @tactics.disch_then(fn(x806 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x801 : @kernel.Thm) => @tactics.mp_tac(x801))(((x805 : @kernel.Thm) => @bool.spec(t804, x805))(x806))
  })
  let t798 = @drule.match_mp(@logic_canon.thm("VALUATION_EXISTS"))
  let t796 = @term_syntax.parse_term("(v : (Num) -> A)")
  let t800 = @tactics.first_assum(fn(x799 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x797 : @kernel.Thm) => @tactics.x_choose_tac(t796, x797))(t798(x799))
  })
  let t792 = @bool.gen_all(@logic_canon.thm("SATISFIES_PSATISFIES"))
  let t793 = @drule.match_mp(@simp.once_rewrite_rule(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) && (c : Bool) → (d : Bool)) == (b → a && c → d)"))]))(t792))
  let t795 = @tactics.disch_then(fn(x794 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x789 : @kernel.Thm) => @tactics.mp_tac(x789))(t793(x794))
  })
  let t788 = @simp.asm_rewrite_tac(@list.List([]))
  let t784 = @term_syntax.parse_term("IMAGE(interp, DIFF((hyps : ((Form) -> Bool) -> Bool), (sos : ((Form) -> Bool) -> Bool)))")
  let t787 = @tactics.disch_then(fn(x786 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x781 : @kernel.Thm) => @tactics.mp_tac(x781))(((x785 : @kernel.Thm) => @bool.spec(t784, x785))(x786))
  })
  let t779 = @drule.match_mp(@logic_canon.thm("SATISFIES_INSTANCES"))
  let t823 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(fn(x780 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x776 : @kernel.Thm) => @tactics.mp_tac(x776))(t779(x780))
  }), t787), t788), t795), t800), t807), t808), @tactics.ants_tac), t812), t816), t817), t818), t819), t820), t821), t822), @tactics.all_tac])
  let t775 = @tactics.subgoal_then(@term_syntax.parse_term("∃ d : (Form) -> Bool, psatisfies(d, {formsubst((v : (Num) -> Term), (p : Form)) | (∀ x : Num, IN(v(x), herbase(functions(IMAGE(interp, (hyps : ((Form) -> Bool) -> Bool)))))) && IN(p, IMAGE(interp, DIFF(hyps, (sos : ((Form) -> Bool) -> Bool))))})"), (x772 : @kernel.Thm) => @tactics.mp_tac(x772))
  let t770 = @meson.asm_meson_tac(@list.List([@resolution.thm("QFREE_INTERP")]))
  let t771 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE")])), t770), @tactics.all_tac])
  let t769 = @simp.asm_rewrite_tac(@list.List([]))
  let t768 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("IMAGE(interp, (hyps : ((Form) -> Bool) -> Bool))"), @herbrand.thm("HERBRAND_THEOREM")))
  let t767 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1020 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("SUBSET")])), t767), t768), t769), @tactics.ants_tac), t771), t775), t823), t824), t826), @tactics.disch_tac), @tactics.disch_tac), t830), t850), t854), t863), t864), @tactics.conj_tac), t866), t869), t873), t877), t878), t886), t887), t891), t892), t893), t894), t898), t904), t905), t907), @tactics.ants_tac), t908), t909), t916), t924), t929), @tactics.ants_tac), t930), t957), t962), t969), t976), t977), @tactics.ants_tac), t990), t994), t995), t996), t997), t998), t1004), t1011), t1012), t1013), @tactics.gen_tac), t1018), t1019)
  thm_store.set("SOS_RESOLUTION_COMPLETE", @tactics.prove(@term_syntax.parse_term("(∀ cl : (Form) -> Bool, IN(cl, (hyps : ((Form) -> Bool) -> Bool)) → clause(cl)) && SUBSET((sos : ((Form) -> Bool) -> Bool), hyps) && !(∃ M : ((Term) -> Bool, (Num, List[Term]) -> Term, (Num, List[Term]) -> Bool), interpretation(language(IMAGE(interp, hyps)), M) && !(Dom(M) == {}) && satisfies(M, IMAGE(interp, hyps))) && (∃ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), interpretation(language(IMAGE(interp, hyps)), M) && !(Dom(M) == {}) && satisfies(M, IMAGE(interp, DIFF(hyps, sos)))) → sresproof(hyps, sos, {})"), t1020))
}

///|
/// SOS_GIVEN_GENERAL
fn step_33() -> Unit raise {
  let t1211 = @meson.asm_meson_tac(@list.List([@given.thm("subsumes_TRANS"), @given.thm("level_CLAUSE")]))
  let t1209 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_UNION")]))
  let t1207 = @term_syntax.parse_term("(cl2 : (Form) -> Bool)")
  let t1208 = @tactics.map_every((x1204 : @kernel.Term) => @tactics.exists_tac(x1204), @list.List([@term_syntax.parse_term("(cl1 : (Form) -> Bool)"), t1207]))
  let t1210 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([@given.thm("TAUTOLOGOUS_INSTANCE"), thm_store.get("SUBSET_TAUT"), @given.thm("subsumes")]))])), t1208), t1209), @tactics.all_tac])
  let t1200 = @term_syntax.parse_term("(r : (Form) -> Bool)")
  let t1203 = @tactics.disch_then(fn(x1202 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x1197 : @kernel.Thm) => @tactics.mp_tac(x1197))(((x1201 : @kernel.Thm) => @bool.spec(t1200, x1201))(x1202))
  })
  let t1196 = @simp.rewrite_tac(@list.List([@given.thm("SUBSUMES"), @given.thm("allntresolvents"), @sets.thm("IN_ELIM_THM"), @given.thm("allresolvents")]))
  let t1193 = @drule.match_mp(@given.thm("LEVEL_STEP"))
  let t1190 = @term_syntax.parse_term("(n : Num)")
  let t1195 = @tactics.first_assum(fn(x1194 : @kernel.Thm) -> (@tactics.Tactic) raise {
    (fn(x1192 : @kernel.Thm) -> (@tactics.Tactic) raise {
      ((x1187 : @kernel.Thm) => @tactics.mp_tac(x1187))(((x1191 : @kernel.Thm) => @bool.spec(t1190, x1191))(x1192))
    })(t1193(x1194))
  })
  let t1186 = @tactics.exists_tac(@term_syntax.parse_term("SUC((n : Num))"))
  let t1185 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(r : (Form) -> Bool)"))(@tactics.strip_assume_tac))
  let t1184 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t1183 = @tactics.disch_then(@tactics.disj_cases_then2((x1177 : @kernel.Thm) => @tactics.assume_tac(x1177), (x1180 : @kernel.Thm) => @tactics.mp_tac(x1180)))
  let t1176 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t1175 = @tactics.disch_then(@tactics.disj_cases_then2((x1169 : @kernel.Thm) => @tactics.assume_tac(x1169), (x1172 : @kernel.Thm) => @tactics.mp_tac(x1172)))
  let t1167 = @simp.asm_rewrite_tac(@list.List([]))
  let t1166 = @tactics.conv_tac(@equal.once_depth_conv(@pair.let_conv))
  let t1164 = @term_syntax.parse_term("(ps2 : (Form) -> Bool)")
  let t1165 = @tactics.map_every((x1161 : @kernel.Term) => @tactics.exists_tac(x1161), @list.List([@term_syntax.parse_term("(ps1 : (Form) -> Bool)"), t1164]))
  let t1160 = @tactics.conv_tac(@equal.once_depth_conv(@pair.let_conv))
  let t1159 = @simp.asm_rewrite_tac(@list.List([@resolution.thm("isaresolvent")]))
  let t1158 = @list.List([@meson.asm_meson_tac(@list.List([@given.thm("level_CLAUSE")])), @tactics.all_tac])
  let t1157 = @list.List([@meson.asm_meson_tac(@list.List([@given.thm("level_CLAUSE")])), @tactics.all_tac])
  let t1168 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @tactics.conj_tac), t1157), @tactics.conj_tac), t1158), t1159), t1160), t1165), t1166), t1167), @tactics.all_tac])
  let t1152 = @term_syntax.parse_term("IMAGE(formsubst((i : (Num) -> Term)), UNION(DIFF((c1 : (Form) -> Bool), (ps1 : (Form) -> Bool)), DIFF((c2' : (Form) -> Bool), (ps2 : (Form) -> Bool))))")
  let t1153 = @term_syntax.parse_term("(cl2 : (Form) -> Bool)")
  let t1154 = @term_syntax.parse_term("(c2 : (Form) -> Bool)")
  let t1155 = @term_syntax.parse_term("(cl1 : (Form) -> Bool)")
  let t1156 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(c1 : (Form) -> Bool)"), t1155, t1154, t1153, t1152]), @given.thm("ISARESOLVENT_SUBSUME")))
  let t1150 = @meson.asm_meson_tac(@list.List([@given.thm("subsumes_TRANS"), @given.thm("level_CLAUSE")]))
  let t1148 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_UNION")]))
  let t1146 = @term_syntax.parse_term("(c2 : (Form) -> Bool)")
  let t1147 = @tactics.map_every((x1143 : @kernel.Term) => @tactics.exists_tac(x1143), @list.List([@term_syntax.parse_term("(cl1 : (Form) -> Bool)"), t1146]))
  let t1149 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([@given.thm("TAUTOLOGOUS_INSTANCE"), thm_store.get("SUBSET_TAUT"), @given.thm("subsumes")]))])), t1147), t1148), @tactics.all_tac])
  let t1139 = @term_syntax.parse_term("(r : (Form) -> Bool)")
  let t1142 = @tactics.disch_then(fn(x1141 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x1136 : @kernel.Thm) => @tactics.mp_tac(x1136))(((x1140 : @kernel.Thm) => @bool.spec(t1139, x1140))(x1141))
  })
  let t1135 = @simp.rewrite_tac(@list.List([@given.thm("SUBSUMES"), @given.thm("allntresolvents"), @sets.thm("IN_ELIM_THM"), @given.thm("allresolvents")]))
  let t1132 = @drule.match_mp(@given.thm("LEVEL_STEP"))
  let t1129 = @term_syntax.parse_term("(n : Num)")
  let t1134 = @tactics.first_assum(fn(x1133 : @kernel.Thm) -> (@tactics.Tactic) raise {
    (fn(x1131 : @kernel.Thm) -> (@tactics.Tactic) raise {
      ((x1126 : @kernel.Thm) => @tactics.mp_tac(x1126))(((x1130 : @kernel.Thm) => @bool.spec(t1129, x1130))(x1131))
    })(t1132(x1133))
  })
  let t1125 = @tactics.exists_tac(@term_syntax.parse_term("SUC((n : Num))"))
  let t1124 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(r : (Form) -> Bool)"))(@tactics.strip_assume_tac))
  let t1123 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t1122 = @tactics.disch_then(@tactics.disj_cases_then2((x1116 : @kernel.Thm) => @tactics.assume_tac(x1116), (x1119 : @kernel.Thm) => @tactics.mp_tac(x1119)))
  let t1114 = @simp.asm_rewrite_tac(@list.List([]))
  let t1113 = @tactics.conv_tac(@equal.once_depth_conv(@pair.let_conv))
  let t1111 = @term_syntax.parse_term("(ps2 : (Form) -> Bool)")
  let t1112 = @tactics.map_every((x1108 : @kernel.Term) => @tactics.exists_tac(x1108), @list.List([@term_syntax.parse_term("(ps1 : (Form) -> Bool)"), t1111]))
  let t1107 = @tactics.conv_tac(@equal.once_depth_conv(@pair.let_conv))
  let t1106 = @simp.asm_rewrite_tac(@list.List([@resolution.thm("isaresolvent")]))
  let t1105 = @list.List([@meson.asm_meson_tac(@list.List([@given.thm("level_CLAUSE")])), @tactics.all_tac])
  let t1115 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @tactics.conj_tac), t1105), t1106), t1107), t1112), t1113), t1114), @tactics.all_tac])
  let t1102 = @term_syntax.parse_term("IMAGE(formsubst((i : (Num) -> Term)), UNION(DIFF((c1 : (Form) -> Bool), (ps1 : (Form) -> Bool)), DIFF((c2' : (Form) -> Bool), (ps2 : (Form) -> Bool))))")
  let t1103 = @term_syntax.parse_term("(c2 : (Form) -> Bool)")
  let t1104 = @term_syntax.parse_term("(cl1 : (Form) -> Bool)")
  let t1151 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(c1 : (Form) -> Bool)"), t1104, t1103, t1102]), @given.thm("ISARESOLVENT_SUBSUME_L"))), @tactics.ants_tac), t1115), t1122), t1123), t1124), t1125), t1134), t1135), t1142), @tactics.ants_tac), t1149), t1150), @tactics.all_tac])
  let t1101 = @list.List([@meson.asm_meson_tac(@list.List([@resolution.thm("IMAGE_FORMSUBST_CLAUSE"), @given.thm("CLAUSE_UNION"), @given.thm("CLAUSE_DIFF")])), @tactics.all_tac])
  let t1100 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(a : Bool) && (a → (c : Bool) → (b : Bool)) → c → a && b")))
  let t1099 = @list.List([@meson.asm_meson_tac(@list.List([@sets.thm("IN_SET_OF_LIST"), @sets.thm("IN_UNION")])), @tactics.all_tac])
  let t1098 = @tactics.subgoal_then(@term_syntax.parse_term("clause((c2 : (Form) -> Bool))"), (x1095 : @kernel.Thm) => @tactics.assume_tac(x1095))
  let t1092 = @term_syntax.parse_term("(cl2 : (Form) -> Bool)")
  let t1093 = @term_syntax.parse_term("(cl1 : (Form) -> Bool)")
  let t1094 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(n : Num)"), t1093, t1092]))
  let t1091 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t1089 = @meson.asm_meson_tac(@list.List([@given.thm("subsumes_REFL"), @given.thm("level_MONO_SUBSET"), @sets.thm("SUBSET"), @int.arith_rule(@term_syntax.parse_term("(n : Num) <= (m : Num) + n"))]))
  let t1088 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNION")]))
  let t1087 = @tactics.undisch_tac(@term_syntax.parse_term("IN((c2 : (Form) -> Bool), set_of_list((used : List[(Form) -> Bool]))) || (∃ cl' : (Form) -> Bool, subsumes(cl', c2) && IN(cl', level((used, (unused : List[(Form) -> Bool])), (n2 : Num))))"))
  let t1086 = @list.List([@meson.asm_meson_tac(@list.List([@given.thm("level_MONO_SUBSET"), @sets.thm("SUBSET"), @arith.thm("LE_ADD")])), @tactics.all_tac])
  let t1085 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_EXISTS_AND_THM"), @theorems.thm("LEFT_EXISTS_AND_THM")]))
  let t1084 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) && (c : Bool) && (d : Bool)) == ((a && c) && b && d)"))]))
  let t1083 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNION")]))
  let t1090 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(n1 : Num) + (n2 : Num)")), t1083), t1084), t1085), @tactics.conj_tac), t1086), t1087), t1088), @tactics.strip_tac), t1089), @tactics.all_tac])
  let t1082 = @tactics.subgoal_then(@term_syntax.parse_term("∃ n : Num, ∃ cl1 : (Form) -> Bool, ∃ cl2 : (Form) -> Bool, subsumes(cl1, (c1 : (Form) -> Bool)) && subsumes(cl2, (c2 : (Form) -> Bool)) && IN(cl1, level(((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])), n)) && (cl2 == c2 && IN(c2, set_of_list(used)) || IN(cl2, level((used, unused), n)))"), (x1079 : @kernel.Thm) => @tactics.mp_tac(x1079))
  let t1076 = @term_syntax.parse_term("(n2 : Num)")
  let t1078 = @tactics.disch_then((x1077 : @kernel.Thm) => @tactics.x_choose_tac(t1076, x1077))
  let t1074 = @meson.asm_meson_tac(@list.List([]))
  let t1073 = @simp.rewrite_tac(@list.List([@given.thm("SUBSUMES")]))
  let t1070 = @drule.match_mp(@given.thm("LEVEL_0"))
  let t1072 = @tactics.first_assum(fn(x1071 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x1067 : @kernel.Thm) => @tactics.mp_tac(x1067))(t1070(x1071))
  })
  let t1066 = @tactics.exists_tac(@term_syntax.parse_term("0"))
  let t1065 = @list.List([@meson.asm_meson_tac(@list.List([@given.thm("subsumes_REFL")])), @tactics.all_tac])
  let t1064 = @tactics.disch_then(@tactics.disj_cases_tac)
  let t1063 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNION")]))
  let t1061 = @meson.meson_tac(@list.List([]))
  let t1062 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN_UNION")])), t1061), @tactics.all_tac])
  let t1075 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.first_x_assum(@tactics.disj_cases_then((x1058 : @kernel.Thm) => @tactics.mp_tac(x1058))), t1062), t1063), t1064), t1065), t1066), t1072), t1073), t1074), @tactics.all_tac])
  let t1057 = @tactics.subgoal_then(@term_syntax.parse_term("∃ n2 : Num, IN((c2 : (Form) -> Bool), set_of_list((used : List[(Form) -> Bool]))) || (∃ cl' : (Form) -> Bool, subsumes(cl', c2) && IN(cl', level((used, (unused : List[(Form) -> Bool])), n2)))"), (x1054 : @kernel.Thm) => @tactics.mp_tac(x1054))
  let t1053 = @tactics.disch_then(@tactics.repeat_tcl(@tactics.conjuncts_then)((x1050 : @kernel.Thm) => @tactics.assume_tac(x1050)))
  let t1044 = @term_syntax.parse_term("(n1 : Num)")
  let t1049 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.conjuncts_then2((x1041 : @kernel.Thm) => @tactics.assume_tac(x1041), (x1045 : @kernel.Thm) => @tactics.x_choose_tac(t1044, x1045)), (x1046 : @kernel.Thm) => @tactics.mp_tac(x1046)))
  let t1035 = @term_syntax.parse_term("(i : (Num) -> Term)")
  let t1036 = @term_syntax.parse_term("(ps2 : (Form) -> Bool)")
  let t1037 = @term_syntax.parse_term("(ps1 : (Form) -> Bool)")
  let t1038 = @term_syntax.parse_term("(c2' : (Form) -> Bool)")
  let t1039 = @term_syntax.parse_term("(c2 : (Form) -> Bool)")
  let t1040 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(c1 : (Form) -> Bool)"), t1039, t1038, t1037, t1036, t1035]))
  let t1033 = @meson.asm_meson_tac(@list.List([]))
  let t1032 = @simp.rewrite_tac(@list.List([@given.thm("SUBSUMES"), @sets.thm("IN_UNION")]))
  let t1029 = @drule.match_mp(@given.thm("LEVEL_0"))
  let t1031 = @tactics.first_assum(fn(x1030 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x1026 : @kernel.Thm) => @tactics.mp_tac(x1026))(t1029(x1030))
  })
  let t1025 = @tactics.exists_tac(@term_syntax.parse_term("0"))
  let t1024 = @list.List([@meson.asm_meson_tac(@list.List([@sets.thm("IN_SET_OF_LIST")])), @tactics.all_tac])
  let t1034 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(c : (Form) -> Bool)")), @tactics.strip_tac), @tactics.conj_tac), t1024), t1025), t1031), t1032), t1033), @tactics.all_tac])
  let t1023 = @tactics.match_mp_tac(thm_store.get("sresproof_INDUCT"))
  let t1022 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_FORALL_IMP_THM")]))
  let t1021 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) && (c : Bool) → (d : Bool)) == (a && b → c → d)"))]))
  let t1212 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), t1021), t1022), @tactics.disch_tac), t1023), @tactics.conj_tac), t1034), t1040), t1049), t1053), t1057), t1075), t1078), t1082), t1090), t1091), t1094), t1098), t1099), t1100), @tactics.conj_tac), t1101), @tactics.disch_tac), @tactics.strip_tac), t1151), t1156), @tactics.ants_tac), t1168), t1175), t1176), t1183), t1184), t1185), t1186), t1195), t1196), t1203), @tactics.ants_tac), t1210), t1211)
  thm_store.set("SOS_GIVEN_GENERAL", @tactics.prove(@term_syntax.parse_term("∀ used : List[(Form) -> Bool], ∀ unused : List[(Form) -> Bool], ∀ cl : (Form) -> Bool, (∀ c : (Form) -> Bool, MEM(c, used) → clause(c)) && (∀ c : (Form) -> Bool, MEM(c, unused) → clause(c)) && sresproof(UNION(set_of_list(used), set_of_list(unused)), set_of_list(unused), cl) → clause(cl) && (∃ n : Num, ∃ cl' : (Form) -> Bool, subsumes(cl', cl) && IN(cl', level((used, unused), n)))"), t1212))
}

///|
/// SUBSUMES_EMPTY
fn step_34() -> Unit raise {
  let t1213 = @meson.meson_tac(@list.List([]))
  let t1214 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@given.thm("subsumes"), @sets.thm("IN_IMAGE"), @sets.thm("NOT_IN_EMPTY"), @sets.thm("EXTENSION"), @sets.thm("SUBSET")])), t1213)
  thm_store.set("SUBSUMES_EMPTY", @tactics.prove(@term_syntax.parse_term("∀ c : (Form) -> Bool, subsumes(c, {}) == (c == {})"), t1214))
}

///|
/// SOS_GIVEN
fn step_35() -> Unit raise {
  let t1221 = @simp.simp_tac(@list.List([thm_store.get("SUBSUMES_EMPTY"), @theorems.thm("UNWIND_THM2")]))
  let t1218 = @drule.match_mp(thm_store.get("SOS_GIVEN_GENERAL"))
  let t1220 = @tactics.disch_then(fn(x1219 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x1215 : @kernel.Thm) => @tactics.mp_tac(x1215))(t1218(x1219))
  })
  let t1222 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1220), t1221)
  thm_store.set("SOS_GIVEN", @tactics.prove(@term_syntax.parse_term("∀ used : List[(Form) -> Bool], ∀ unused : List[(Form) -> Bool], (∀ c : (Form) -> Bool, MEM(c, used) → clause(c)) && (∀ c : (Form) -> Bool, MEM(c, unused) → clause(c)) && sresproof(UNION(set_of_list(used), set_of_list(unused)), set_of_list(unused), {}) → (∃ n : Num, IN({}, level((used, unused), n)))"), t1222))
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
}
