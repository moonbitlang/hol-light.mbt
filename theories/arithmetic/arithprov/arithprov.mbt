// Translated from upstream Arithmetic/arithprov.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Arithmetic/arithprov")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// Arithmetic/arithprov.ml:5
fn step_1() -> Unit raise {
  @realax.prioritize_num(())
}

///|
/// ALLN_DEF
fn step_2() -> Unit raise {
  let t8 = @simp.rewrite_tac(@list.List([@definability.thm("NPAIR_INJ"), @theorems.thm("RIGHT_EXISTS_AND_THM"), @theorems.thm("EXISTS_REFL"), @class.thm("SELECT_REFL"), @definability.thm("NPAIR_LT"), @theorems.thm("LEFT_EXISTS_AND_THM")]))
  let t7 = @tactics.first_assum(@tactics.repeat_tcl(@tactics.choose_then)(fn(x4 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s5 = @tactics.subst1_tac(x4)
    fn(x6 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s5(x6)
    }
  }))
  let t3 = @list.List([@tactics.all_tac, @tactics.first_assum(@tactics.match_mp_tac)])
  let t2 = @simp.asm_rewrite_tac(@list.List([]))
  let t1 = @tactics.repeat_tac(@tactics.strip_tac)
  let t9 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@drule.match_mp(@wf.thm("WF_REC"))(@wf.thm("WF_num")))), t1), @class.cond_cases_tac), t2), @tactics.binop_tac), t3), t7), t8)
  let th = @tactics.prove(@term_syntax.parse_term("∀ P : (Num) -> Bool, ∃ ALLN : (Num) -> Bool, ∀ z : Num, ALLN(z) == (if (∃ x : Num, ∃ y : Num, z == NPAIR(x, y)) { P(select((x : Num) => ∃ y : Num, NPAIR(x, y) == z)) && ALLN(select((y : Num) => ∃ x : Num, NPAIR(x, y) == z)) } else { true })"), t9)
  let t10 = @simp.rewrite_rule(@list.List([@class.thm("SKOLEM_THM")]))(th)
  thm_store.set("ALLN_DEF", @nums.new_specification(@list.List(["ALLN"]))(t10))
}

///|
/// ALLN
fn step_3() -> Unit raise {
  let t17 = @simp.rewrite_tac(@list.List([@theorems.thm("EXISTS_REFL"), @equal.gsym(@theorems.thm("EXISTS_REFL"))]))
  let t16 = @simp.rewrite_tac(@list.List([@definability.thm("NPAIR_INJ"), @theorems.thm("LEFT_EXISTS_AND_THM"), @theorems.thm("RIGHT_EXISTS_AND_THM")]))
  let t15 = @simp.rewrite_tac(@list.List([@definability.thm("NPAIR_NONZERO")]))
  let t14 = @simp.gen_rewrite_tac(fn(x11 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s12 = @equal.land_conv(x11)
    fn(x13 : @kernel.Term) -> @kernel.Thm raise {
      s12(x13)
    }
  }, @list.List([thm_store.get("ALLN_DEF")]))
  let t18 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t14), t15), t16), t17)
  thm_store.set("ALLN", @tactics.prove(@term_syntax.parse_term("ALLN((P : (Num) -> Bool), 0) == true && ALLN(P, NPAIR((x : Num), (y : Num))) == (P(x) && ALLN(P, y))"), t18))
}

///|
/// TERM1
fn step_4() -> Unit raise {
  thm_store.set("TERM1", @pair.new_definition(@term_syntax.parse_term("(TERM1 : (Num, Num) -> Bool)((x : Num), (y : Num)) == ((∃ l : Num, ∃ u : Num, x == l && y == NPAIR(NPAIR(0, u), l)) || (∃ l : Num, x == l && y == NPAIR(NPAIR(1, 0), l)) || (∃ t : Num, ∃ l : Num, x == NPAIR(t, l) && y == NPAIR(NPAIR(2, t), l)) || (∃ n : Num, ∃ s : Num, ∃ t : Num, ∃ l : Num, (n == 3 || n == 4) && x == NPAIR(s, NPAIR(t, l)) && y == NPAIR(NPAIR(n, NPAIR(s, t)), l)))")))
}

///|
/// TERM
fn step_5() -> Unit raise {
  thm_store.set("TERM", @pair.new_definition(@term_syntax.parse_term("(TERM : (Num) -> Bool)((n : Num)) == RTC(TERM1, 0, NPAIR(n, 0))")))
}

///|
/// isagterm
fn step_6() -> Unit raise {
  thm_store.set("isagterm", @pair.new_definition(@term_syntax.parse_term("(isagterm : (Num) -> Bool)((n : Num)) == (∃ t : Term, n == gterm(t))")))
}

///|
/// TERM_LEMMA1
fn step_7() -> Unit raise {
  let t22 = @meson.meson_tac(@list.List([@tarski.thm("gterm"), @tarski.thm("NUMBER_SURJ")]))
  let t21 = @simp.simp_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM"), thm_store.get("ALLN"), thm_store.get("isagterm")]))
  let t20 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) || (b : Bool) → (c : Bool)) == ((a → c) && (b → c))"))]))
  let t19 = @simp.rewrite_tac(@list.List([thm_store.get("TERM1")]))
  let t23 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t19), t20), t21), t22)
  thm_store.set("TERM_LEMMA1", @tactics.prove(@term_syntax.parse_term("∀ x : Num, ∀ y : Num, TERM1(x, y) → ALLN(isagterm, x) → ALLN(isagterm, y)"), t23))
}

///|
/// TERM_LEMMA2
fn step_8() -> Unit raise {
  let t25 = @meson.meson_tac(@list.List([@rstc.thm("RTC_INC"), @rstc.thm("RTC_TRANS"), thm_store.get("TERM1")]))
  let t24 = @simp.rewrite_tac(@list.List([@tarski.thm("gterm")]))
  let t26 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@fol.thm("term_INDUCT")), t24), t25)
  thm_store.set("TERM_LEMMA2", @tactics.prove(@term_syntax.parse_term("∀ t : Term, ∀ a : Num, RTC(TERM1, a, NPAIR(gterm(t), a))"), t26))
}

///|
/// TERM_THM
fn step_9() -> Unit raise {
  let t33 = @meson.meson_tac(@list.List([]))
  let t32 = @simp.rewrite_tac(@list.List([thm_store.get("TERM_LEMMA1")]))
  let t31 = @tactics.match_mp_tac(@rstc.thm("RTC_INDUCT"))
  let t30 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Num, ∀ y : Num, RTC(TERM1, x, y) → ALLN(isagterm, x) → ALLN(isagterm, y)"), fn(x28 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x28
    @meson.meson_tac(@list.List([thm_store.get("ALLN"), thm_store.get("isagterm"), th]))
  })
  let t27 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([thm_store.get("TERM_LEMMA2")]))])
  let t34 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("TERM")]))), @tactics.eq_tac), t27), t30), t31), t32), t33)
  thm_store.set("TERM_THM", @tactics.prove(@term_syntax.parse_term("∀ n : Num, TERM(n) == (∃ t : Term, n == gterm(t))"), t34))
}

///|
/// FORM1
fn step_10() -> Unit raise {
  thm_store.set("FORM1", @pair.new_definition(@term_syntax.parse_term("(FORM1 : (Num, Num) -> Bool)((x : Num), (y : Num)) == ((∃ l : Num, x == l && y == NPAIR(NPAIR(0, 0), l)) || (∃ l : Num, x == l && y == NPAIR(NPAIR(0, 1), l)) || (∃ n : Num, ∃ s : Num, ∃ t : Num, ∃ l : Num, (n == 1 || n == 2 || n == 3) && TERM(s) && TERM(t) && x == l && y == NPAIR(NPAIR(n, NPAIR(s, t)), l)) || (∃ p : Num, ∃ l : Num, x == NPAIR(p, l) && y == NPAIR(NPAIR(4, p), l)) || (∃ n : Num, ∃ p : Num, ∃ q : Num, ∃ l : Num, (n == 5 || n == 6 || n == 7 || n == 8) && x == NPAIR(p, NPAIR(q, l)) && y == NPAIR(NPAIR(n, NPAIR(p, q)), l)) || (∃ n : Num, ∃ u : Num, ∃ p : Num, ∃ l : Num, (n == 9 || n == 10) && x == NPAIR(p, l) && y == NPAIR(NPAIR(n, NPAIR(u, p)), l)))")))
}

///|
/// FORM
fn step_11() -> Unit raise {
  thm_store.set("FORM", @pair.new_definition(@term_syntax.parse_term("(FORM : (Num) -> Bool)((n : Num)) == RTC(FORM1, 0, NPAIR(n, 0))")))
}

///|
/// isagform
fn step_12() -> Unit raise {
  thm_store.set("isagform", @pair.new_definition(@term_syntax.parse_term("(isagform : (Num) -> Bool)((n : Num)) == (∃ t : Form, n == gform(t))")))
}

///|
/// FORM_LEMMA1
fn step_13() -> Unit raise {
  let t38 = @meson.meson_tac(@list.List([@tarski.thm("gform"), thm_store.get("TERM_THM"), @tarski.thm("NUMBER_SURJ")]))
  let t37 = @simp.simp_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM"), thm_store.get("ALLN"), thm_store.get("isagform")]))
  let t36 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) || (b : Bool) → (c : Bool)) == ((a → c) && (b → c))"))]))
  let t35 = @simp.rewrite_tac(@list.List([thm_store.get("FORM1")]))
  let t39 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t35), t36), t37), t38)
  thm_store.set("FORM_LEMMA1", @tactics.prove(@term_syntax.parse_term("∀ x : Num, ∀ y : Num, FORM1(x, y) → ALLN(isagform, x) → ALLN(isagform, y)"), t39))
}

///|
/// FORM_LEMMA2
fn step_14() -> Unit raise {
  let t42 = @bool.eq_imp_rule(@bool.spec_all(thm_store.get("FORM1"))).1
  let t43 = @meson.meson_tac(@list.List([@rstc.thm("RTC_INC"), @rstc.thm("RTC_TRANS"), thm_store.get("TERM_THM"), @simp.rewrite_rule(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) || (b : Bool) → (c : Bool)) == ((a → c) && (b → c))"))]))(t42)]))
  let t41 = @tactics.repeat_tac(@tactics.conj_tac)
  let t40 = @simp.rewrite_tac(@list.List([@tarski.thm("gform")]))
  let t44 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@fol.thm("form_INDUCT")), t40), t41), t43)
  thm_store.set("FORM_LEMMA2", @tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ a : Num, RTC(FORM1, a, NPAIR(gform(p), a))"), t44))
}

///|
/// FORM_THM
fn step_15() -> Unit raise {
  let t51 = @meson.meson_tac(@list.List([]))
  let t50 = @simp.rewrite_tac(@list.List([thm_store.get("FORM_LEMMA1")]))
  let t49 = @tactics.match_mp_tac(@rstc.thm("RTC_INDUCT"))
  let t48 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Num, ∀ y : Num, RTC(FORM1, x, y) → ALLN(isagform, x) → ALLN(isagform, y)"), fn(x46 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x46
    @meson.meson_tac(@list.List([thm_store.get("ALLN"), thm_store.get("isagform"), th]))
  })
  let t45 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([thm_store.get("FORM_LEMMA2")]))])
  let t52 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("FORM")]))), @tactics.eq_tac), t45), t48), t49), t50), t51)
  thm_store.set("FORM_THM", @tactics.prove(@term_syntax.parse_term("∀ n : Num, FORM(n) == (∃ p : Form, n == gform(p))"), t52))
}

///|
/// FREETERM1
fn step_16() -> Unit raise {
  thm_store.set("FREETERM1", @pair.new_definition(@term_syntax.parse_term("(FREETERM1 : (Num, Num, Num) -> Bool)((m : Num), (x : Num), (y : Num)) == ((∃ l : Num, ∃ u : Num, !(u == m) && x == l && y == NPAIR(NPAIR(0, u), l)) || (∃ l : Num, x == l && y == NPAIR(NPAIR(1, 0), l)) || (∃ t : Num, ∃ l : Num, x == NPAIR(t, l) && y == NPAIR(NPAIR(2, t), l)) || (∃ n : Num, ∃ s : Num, ∃ t : Num, ∃ l : Num, (n == 3 || n == 4) && x == NPAIR(s, NPAIR(t, l)) && y == NPAIR(NPAIR(n, NPAIR(s, t)), l)))")))
}

///|
/// FREETERM
fn step_17() -> Unit raise {
  thm_store.set("FREETERM", @pair.new_definition(@term_syntax.parse_term("(FREETERM : (Num, Num) -> Bool)((m : Num), (n : Num)) == RTC(FREETERM1(m), 0, NPAIR(n, 0))")))
}

///|
/// isafterm
fn step_18() -> Unit raise {
  thm_store.set("isafterm", @pair.new_definition(@term_syntax.parse_term("(isafterm : (Num, Num) -> Bool)((m : Num), (n : Num)) == (∃ t : Term, !IN(m, IMAGE(number, FVT(t))) && n == gterm(t))")))
}

///|
/// ISAFTERM
fn step_19() -> Unit raise {
  let t64 = @simp.asm_rewrite_tac(@list.List([@tarski.thm("gterm"), @fol.thm("FVT"), @sets.thm("IMAGE_UNION"), @sets.thm("NOT_IN_EMPTY"), @sets.thm("IN_SING"), @sets.thm("IN_UNION"), @sets.thm("IMAGE_CLAUSES")]))
  let t58 = @tactics.exists_tac(@term_syntax.parse_term("op_star_star((s : Term), (t : Term))"))
  let t57 = @tactics.x_choose_then(@term_syntax.parse_term("(t : Term)"))(@tactics.strip_assume_tac)
  let t59 = @tactics.then_tac(@tactics.disch_then(@tactics.conjuncts_then2(@tactics.x_choose_then(@term_syntax.parse_term("(s : Term)"))(@tactics.strip_assume_tac), t57)), t58)
  let t56 = @tactics.exists_tac(@term_syntax.parse_term("op_plus_plus((s : Term), (t : Term))"))
  let t55 = @tactics.x_choose_then(@term_syntax.parse_term("(t : Term)"))(@tactics.strip_assume_tac)
  let t60 = @tactics.then_tac(@tactics.disch_then(@tactics.conjuncts_then2(@tactics.x_choose_then(@term_syntax.parse_term("(s : Term)"))(@tactics.strip_assume_tac), t55)), t56)
  let t54 = @tactics.exists_tac(@term_syntax.parse_term("Suc((t : Term))"))
  let t61 = @tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(t : Term)"))(@tactics.strip_assume_tac)), t54)
  let t62 = @tactics.exists_tac(@term_syntax.parse_term("Z"))
  let t63 = @list.List([@tactics.then_tac(@tactics.disch_tac, @tactics.exists_tac(@term_syntax.parse_term("V((x : Num))"))), t62, t61, t60, t59])
  let t53 = @tactics.repeat_tac(@tactics.conj_tac)
  let t65 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("isafterm"), @tarski.thm("gterm")])), t53), t63), t64)
  thm_store.set("ISAFTERM", @tactics.prove(@term_syntax.parse_term("(!(number((x : Num)) == (m : Num)) → isafterm(m, NPAIR(0, number(x)))) && isafterm(m, NPAIR(1, 0)) && (isafterm(m, (t : Num)) → isafterm(m, NPAIR(2, t))) && (isafterm(m, (s : Num)) && isafterm(m, t) → isafterm(m, NPAIR(3, NPAIR(s, t)))) && (isafterm(m, s) && isafterm(m, t) → isafterm(m, NPAIR(4, NPAIR(s, t))))"), t65))
}

///|
/// FREETERM_LEMMA1
fn step_20() -> Unit raise {
  let t69 = @meson.meson_tac(@list.List([thm_store.get("ISAFTERM"), @tarski.thm("NUMBER_SURJ")]))
  let t68 = @simp.simp_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM"), thm_store.get("ALLN")]))
  let t67 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) || (b : Bool) → (c : Bool)) == ((a → c) && (b → c))"))]))
  let t66 = @simp.rewrite_tac(@list.List([thm_store.get("FREETERM1")]))
  let t70 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t66), t67), t68), t69)
  thm_store.set("FREETERM_LEMMA1", @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ x : Num, ∀ y : Num, FREETERM1(m, x, y) → ALLN(isafterm(m), x) → ALLN(isafterm(m), y)"), t70))
}

///|
/// FREETERM_LEMMA2
fn step_21() -> Unit raise {
  let t80 = @meson.meson_tac(@list.List([@rstc.thm("RTC_INC"), @rstc.thm("RTC_TRANS"), thm_store.get("FREETERM1")]))
  let t79 = @simp.asm_rewrite_tac(@list.List([]))
  let t77 = @tactics.disch_then(fn(x74 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let th = x74
    let t76 = @tactics.mp_tac(th)
    @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.strip_tac), t76)
  })
  let t78 = @tactics.try_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t77))
  let t73 = @tactics.repeat_tac(@tactics.conj_tac)
  let t72 = @simp.rewrite_tac(@list.List([@class.thm("DE_MORGAN_THM")]))
  let t71 = @simp.rewrite_tac(@list.List([@tarski.thm("gterm"), @fol.thm("FVT"), @sets.thm("NOT_IN_EMPTY"), @sets.thm("IN_SING"), @sets.thm("IN_UNION"), @sets.thm("IMAGE_CLAUSES"), @sets.thm("IMAGE_UNION")]))
  let t81 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@fol.thm("term_INDUCT"))), t71), t72), t73), t78), t79), t80)
  thm_store.set("FREETERM_LEMMA2", @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ t : Term, ∀ a : Num, !IN(m, IMAGE(number, FVT(t))) → RTC(FREETERM1(m), a, NPAIR(gterm(t), a))"), t81))
}

///|
/// FREETERM_THM
fn step_22() -> Unit raise {
  let t89 = @meson.meson_tac(@list.List([]))
  let t88 = @simp.rewrite_tac(@list.List([thm_store.get("FREETERM_LEMMA1")]))
  let t87 = @tactics.match_mp_tac(@rstc.thm("RTC_INDUCT"))
  let t86 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Num, ∀ y : Num, RTC(FREETERM1((m : Num)), x, y) → ALLN(isafterm(m), x) → ALLN(isafterm(m), y)"), fn(x84 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x84
    @meson.meson_tac(@list.List([thm_store.get("ALLN"), thm_store.get("isagterm"), thm_store.get("isafterm"), th]))
  })
  let t83 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([thm_store.get("FREETERM_LEMMA2")]))])
  let t82 = @simp.rewrite_tac(@list.List([thm_store.get("FREETERM")]))
  let t90 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t82), @tactics.eq_tac), t83), t86), t87), t88), t89)
  thm_store.set("FREETERM_THM", @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, FREETERM(m, n) == (∃ t : Term, !IN(m, IMAGE(number, FVT(t))) && n == gterm(t))"), t90))
}

///|
/// FREEFORM1
fn step_23() -> Unit raise {
  thm_store.set("FREEFORM1", @pair.new_definition(@term_syntax.parse_term("(FREEFORM1 : (Num, Num, Num) -> Bool)((m : Num), (x : Num), (y : Num)) == ((∃ l : Num, x == l && y == NPAIR(NPAIR(0, 0), l)) || (∃ l : Num, x == l && y == NPAIR(NPAIR(0, 1), l)) || (∃ n : Num, ∃ s : Num, ∃ t : Num, ∃ l : Num, (n == 1 || n == 2 || n == 3) && FREETERM(m, s) && FREETERM(m, t) && x == l && y == NPAIR(NPAIR(n, NPAIR(s, t)), l)) || (∃ p : Num, ∃ l : Num, x == NPAIR(p, l) && y == NPAIR(NPAIR(4, p), l)) || (∃ n : Num, ∃ p : Num, ∃ q : Num, ∃ l : Num, (n == 5 || n == 6 || n == 7 || n == 8) && x == NPAIR(p, NPAIR(q, l)) && y == NPAIR(NPAIR(n, NPAIR(p, q)), l)) || (∃ n : Num, ∃ u : Num, ∃ p : Num, ∃ l : Num, (n == 9 || n == 10) && x == NPAIR(p, l) && y == NPAIR(NPAIR(n, NPAIR(u, p)), l)) || (∃ n : Num, ∃ p : Num, ∃ l : Num, (n == 9 || n == 10) && x == l && FORM(p) && y == NPAIR(NPAIR(n, NPAIR(m, p)), l)))")))
}

///|
/// FREEFORM
fn step_24() -> Unit raise {
  thm_store.set("FREEFORM", @pair.new_definition(@term_syntax.parse_term("(FREEFORM : (Num, Num) -> Bool)((m : Num), (n : Num)) == RTC(FREEFORM1(m), 0, NPAIR(n, 0))")))
}

///|
/// isafform
fn step_25() -> Unit raise {
  thm_store.set("isafform", @pair.new_definition(@term_syntax.parse_term("(isafform : (Num, Num) -> Bool)((m : Num), (n : Num)) == (∃ p : Form, !IN(m, IMAGE(number, FV(p))) && n == gform(p))")))
}

///|
/// ISAFFORM
fn step_26() -> Unit raise {
  let tac0 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(p : Form)"))(@tactics.strip_assume_tac))
  let t91 = @tactics.x_choose_then(@term_syntax.parse_term("(t : Term)"))(@tactics.strip_assume_tac)
  let tac1 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.x_choose_then(@term_syntax.parse_term("(s : Term)"))(@tactics.strip_assume_tac), t91))
  let t92 = @tactics.x_choose_then(@term_syntax.parse_term("(q : Form)"))(@tactics.strip_assume_tac)
  let tac2 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.x_choose_then(@term_syntax.parse_term("(p : Form)"))(@tactics.strip_assume_tac), t92))
  let t109 = @tactics.asm_tac(@sets.set_tac)(@list.List([@tarski.thm("NUMBER_DENUMBER")]))
  let t108 = @simp.asm_rewrite_tac(@list.List([@fol.thm("FV"), @sets.thm("IN_DELETE"), @sets.thm("NOT_IN_EMPTY"), @sets.thm("IN_SING"), @sets.thm("IN_UNION"), @tarski.thm("gform"), @tarski.thm("NUMBER_DENUMBER"), @sets.thm("IMAGE_CLAUSES"), @sets.thm("IMAGE_UNION")]))
  let t94 = @tactics.then_tac(tac0, @tactics.exists_tac(@term_syntax.parse_term("op_q_q(denumber((m : Num)), (p : Form))")))
  let t95 = @tactics.then_tac(tac0, @tactics.exists_tac(@term_syntax.parse_term("op_bang_bang(denumber((m : Num)), (p : Form))")))
  let t96 = @tactics.then_tac(tac0, @tactics.exists_tac(@term_syntax.parse_term("op_q_q(denumber((x : Num)), (p : Form))")))
  let t97 = @tactics.then_tac(tac0, @tactics.exists_tac(@term_syntax.parse_term("op_bang_bang(denumber((x : Num)), (p : Form))")))
  let t98 = @tactics.then_tac(tac2, @tactics.exists_tac(@term_syntax.parse_term("op_lt_minus_gt((p : Form), (q : Form))")))
  let t99 = @tactics.then_tac(tac2, @tactics.exists_tac(@term_syntax.parse_term("op_minus_minus_gt((p : Form), (q : Form))")))
  let t100 = @tactics.then_tac(tac2, @tactics.exists_tac(@term_syntax.parse_term("op_bar_bar((p : Form), (q : Form))")))
  let t101 = @tactics.then_tac(tac2, @tactics.exists_tac(@term_syntax.parse_term("op_amp_amp((p : Form), (q : Form))")))
  let t102 = @tactics.then_tac(tac0, @tactics.exists_tac(@term_syntax.parse_term("Not((p : Form))")))
  let t103 = @tactics.then_tac(tac1, @tactics.exists_tac(@term_syntax.parse_term("op_lt_lt_eq((s : Term), (t : Term))")))
  let t104 = @tactics.then_tac(tac1, @tactics.exists_tac(@term_syntax.parse_term("op_lt_lt((s : Term), (t : Term))")))
  let t105 = @tactics.then_tac(tac1, @tactics.exists_tac(@term_syntax.parse_term("op_eq_eq_eq((s : Term), (t : Term))")))
  let t106 = @tactics.exists_tac(@term_syntax.parse_term("True"))
  let t107 = @list.List([@tactics.exists_tac(@term_syntax.parse_term("False")), t106, t105, t104, t103, t102, t101, t100, t99, t98, t97, t96, t95, t94])
  let t93 = @tactics.repeat_tac(@tactics.conj_tac)
  let t110 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("isafform"), @tarski.thm("gform"), thm_store.get("isagform"), thm_store.get("isafterm")])), t93), t107), t108), t109)
  thm_store.set("ISAFFORM", @tactics.prove(@term_syntax.parse_term("isafform((m : Num), NPAIR(0, 0)) && isafform(m, NPAIR(0, 1)) && (isafterm(m, (s : Num)) && isafterm(m, (t : Num)) → isafform(m, NPAIR(1, NPAIR(s, t)))) && (isafterm(m, s) && isafterm(m, t) → isafform(m, NPAIR(2, NPAIR(s, t)))) && (isafterm(m, s) && isafterm(m, t) → isafform(m, NPAIR(3, NPAIR(s, t)))) && (isafform(m, (p : Num)) → isafform(m, NPAIR(4, p))) && (isafform(m, p) && isafform(m, (q : Num)) → isafform(m, NPAIR(5, NPAIR(p, q)))) && (isafform(m, p) && isafform(m, q) → isafform(m, NPAIR(6, NPAIR(p, q)))) && (isafform(m, p) && isafform(m, q) → isafform(m, NPAIR(7, NPAIR(p, q)))) && (isafform(m, p) && isafform(m, q) → isafform(m, NPAIR(8, NPAIR(p, q)))) && (isafform(m, p) → isafform(m, NPAIR(9, NPAIR((x : Num), p)))) && (isafform(m, p) → isafform(m, NPAIR(10, NPAIR(x, p)))) && (isagform(p) → isafform(m, NPAIR(9, NPAIR(m, p)))) && (isagform(p) → isafform(m, NPAIR(10, NPAIR(m, p))))"), t110))
}

///|
/// FREEFORM_LEMMA1
fn step_27() -> Unit raise {
  let t116 = @meson.meson_tac(@list.List([thm_store.get("ISAFFORM")]))
  let t115 = @simp.rewrite_tac(@list.List([thm_store.get("FORM_THM"), @equal.gsym(thm_store.get("isagform"))]))
  let t114 = @simp.rewrite_tac(@list.List([thm_store.get("FREETERM_THM"), @equal.gsym(thm_store.get("isafterm"))]))
  let t113 = @simp.simp_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM"), thm_store.get("ALLN")]))
  let t112 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) || (b : Bool) → (c : Bool)) == ((a → c) && (b → c))"))]))
  let t111 = @simp.rewrite_tac(@list.List([thm_store.get("FREEFORM1")]))
  let t117 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t111), t112), t113), t114), t115), t116)
  thm_store.set("FREEFORM_LEMMA1", @tactics.prove(@term_syntax.parse_term("∀ x : Num, ∀ y : Num, FREEFORM1((m : Num), x, y) → ALLN(isafform(m), x) → ALLN(isafform(m), y)"), t117))
}

///|
/// FREEFORM_LEMMA2
fn step_28() -> Unit raise {
  let t118 = @sets.set_tac(@list.List([@tarski.thm("NUMBER_INJ")]))
  let lemma = @tactics.prove(@term_syntax.parse_term("IN((m : Num), IMAGE(number, DELETE((s : (Num) -> Bool), (k : Num)))) == (IN(m, IMAGE(number, s)) && !(m == number(k)))"), t118)
  let t128 = @bool.eq_imp_rule(@bool.spec_all(thm_store.get("FREEFORM1"))).1
  let t129 = @meson.meson_tac(@list.List([@rstc.thm("RTC_INC"), @rstc.thm("RTC_TRANS"), thm_store.get("FORM_THM"), @simp.rewrite_rule(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) || (b : Bool) → (c : Bool)) == ((a → c) && (b → c))")), thm_store.get("FREETERM_THM")]))(t128)]))
  let t127 = @simp.asm_rewrite_tac(@list.List([]))
  let t125 = @tactics.disch_then(fn(x122 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let th = x122
    let t124 = @tactics.mp_tac(th)
    @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.strip_tac), t124)
  })
  let t126 = @tactics.try_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t125))
  let t121 = @tactics.repeat_tac(@tactics.conj_tac)
  let t120 = @simp.rewrite_tac(@list.List([@class.thm("DE_MORGAN_THM")]))
  let t119 = @simp.rewrite_tac(@list.List([@tarski.thm("gform"), @fol.thm("FV"), @sets.thm("NOT_IN_EMPTY"), @sets.thm("IN_DELETE"), @sets.thm("IN_SING"), @sets.thm("IN_UNION"), lemma, @sets.thm("IMAGE_UNION"), @sets.thm("IMAGE_CLAUSES")]))
  let t130 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@fol.thm("form_INDUCT"))), t119), t120), t121), t126), t127), t129)
  thm_store.set("FREEFORM_LEMMA2", @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ p : Form, ∀ a : Num, !IN(m, IMAGE(number, FV(p))) → RTC(FREEFORM1(m), a, NPAIR(gform(p), a))"), t130))
}

///|
/// FREEFORM_THM
fn step_29() -> Unit raise {
  let t138 = @meson.meson_tac(@list.List([]))
  let t137 = @simp.rewrite_tac(@list.List([thm_store.get("FREEFORM_LEMMA1")]))
  let t136 = @tactics.match_mp_tac(@rstc.thm("RTC_INDUCT"))
  let t135 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Num, ∀ y : Num, RTC(FREEFORM1((m : Num)), x, y) → ALLN(isafform(m), x) → ALLN(isafform(m), y)"), fn(x133 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x133
    @meson.meson_tac(@list.List([thm_store.get("ALLN"), thm_store.get("isagform"), thm_store.get("isafform"), th]))
  })
  let t132 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([thm_store.get("FREEFORM_LEMMA2")]))])
  let t131 = @simp.rewrite_tac(@list.List([thm_store.get("FREEFORM")]))
  let t139 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t131), @tactics.eq_tac), t132), t135), t136), t137), t138)
  thm_store.set("FREEFORM_THM", @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, FREEFORM(m, n) == (∃ p : Form, !IN(m, IMAGE(number, FV(p))) && n == gform(p))"), t139))
}

///|
/// AXIOM, AXIOM_THM
fn step_30() -> Unit raise {
  let t151 = @meson.asm_meson_tac(@list.List([@sets.thm("IN_IMAGE"), @tarski.thm("NUMBER_DENUMBER")]))
  let t150 = @simp.rewrite_tac(@list.List([@theorems.thm("UNWIND_THM2"), @sets.thm("IN_IMAGE")]))
  let t149 = @simp.gen_rewrite_tac(fn(x148 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x142 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s143 = @equal.rand_conv(x142)
      fn(x144 : @kernel.Term) -> @kernel.Thm raise {
        s143(x144)
      }
    })((fn(x145 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s146 = @equal.binder_conv(x145)
      fn(x147 : @kernel.Term) -> @kernel.Thm raise {
        s146(x147)
      }
    })(x148))
  }, @list.List([@theorems.thm("SWAP_EXISTS_THM")]))
  let t141 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) && (b : Bool)) && (c : Bool)) == (b && a && c)"))]))
  let t140 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_AND_EXISTS_THM")]))
  let t152 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("FREETERM_THM"), thm_store.get("FREEFORM_THM")])), @tactics.conj_tac), t140), t141), t149), t150), t151)
  let th0 = @tactics.prove(@term_syntax.parse_term("(∃ x : Num, ∃ p : Form, (P : (Num, Num) -> Bool)(number(x), gform(p)) && !IN(x, FV(p))) == (∃ x : Num, ∃ p : Num, FREEFORM(x, p) && P(x, p)) && (∃ x : Num, ∃ t : Term, P(number(x), gterm(t)) && !IN(x, FVT(t))) == (∃ x : Num, ∃ t : Num, FREETERM(x, t) && P(x, t))"), t152)
  let t153 = @meson.meson_tac(@list.List([thm_store.get("FORM_THM"), thm_store.get("TERM_THM")]))
  let th1 = @tactics.prove(@term_syntax.parse_term("(∃ p : Form, (P : (Num) -> Bool)(gform(p))) == (∃ p : Num, FORM(p) && P(p)) && (∃ t : Term, P(gterm(t))) == (∃ t : Num, TERM(t) && P(t))"), t153)
  let t154 = @meson.meson_tac(@list.List([@tarski.thm("NUMBER_DENUMBER")]))
  let th2 = @tactics.prove(@term_syntax.parse_term("(∃ x : Num, (P : (Num) -> Bool)(number(x))) == (∃ x : Num, P(x))"), t154)
  let t159 = @equal.rhs(@kernel.concl(@bool.spec(@term_syntax.parse_term("(a : Form)"), @fol.thm("axiom_CASES"))))
  let t160 = @simp.rewrite_conv(@list.List([@theorems.thm("RIGHT_AND_EXISTS_THM")]))
  let t158 = @simp.rewrite_conv(@list.List([th2]))
  let t157 = @simp.rewrite_conv(@list.List([th1]))
  let t156 = @simp.rewrite_conv(@list.List([th0]))
  let t155 = @simp.rewrite_conv(@list.List([@tarski.thm("gform"), @tarski.thm("gterm")]))
  let th = @equal.thenc(@equal.thenc(@equal.thenc(@equal.thenc(@equal.thenc(@simp.rewrite_conv(@list.List([@equal.gsym(@tarski.thm("GFORM_INJ"))])), t155), t156), t157), t158), t160)(t159)
  let t162 = @equal.rhs(@kernel.concl(th))
  let t161 = @term_syntax.parse_term("gform((a : Form))")
  let t163 = @basics.subst(@list.List([(@term_syntax.parse_term("(a : Num)"), t161)]), t162)
  let dtm = @basics.mk_eq(@term_syntax.parse_term("(AXIOM : (Num) -> Bool)((a : Num))"), t163)
  let axiom = @pair.new_definition(dtm)
  let t164 = @simp.rewrite_tac(@list.List([@fol.thm("axiom_CASES"), axiom, th]))
  let axiom_thm = @tactics.prove(@term_syntax.parse_term("∀ p : Form, AXIOM(gform(p)) == axiom(p)"), t164)
  let (axiom_1, axiom_thm_1) = (axiom, axiom_thm)
  thm_store.set("AXIOM", axiom_1)
  thm_store.set("AXIOM_THM", axiom_thm_1)
}

///|
/// GTERM_CASES_ALT
fn step_31() -> Unit raise {
  let t165 = @simp.rewrite_tac(@list.List([@equal.gsym(@tarski.thm("GTERM_CASES")), @tarski.thm("NUMBER_DENUMBER")]))
  thm_store.set("GTERM_CASES_ALT", @tactics.prove(@term_syntax.parse_term("(gterm((u : Term)) == NPAIR(0, (x : Num))) == (u == V(denumber(x)))"), t165))
}

///|
/// GFORM_CASES_ALT
fn step_32() -> Unit raise {
  let t166 = @simp.rewrite_tac(@list.List([@equal.gsym(@tarski.thm("GFORM_CASES")), @tarski.thm("NUMBER_DENUMBER")]))
  thm_store.set("GFORM_CASES_ALT", @tactics.prove(@term_syntax.parse_term("(gform((r : Form)) == NPAIR(9, NPAIR((x : Num), (n : Num)))) == (∃ p : Form, r == op_bang_bang(denumber(x), p) && gform(p) == n) && (gform(r) == NPAIR(10, NPAIR(x, n))) == (∃ p : Form, r == op_q_q(denumber(x), p) && gform(p) == n)"), t166))
}

///|
/// AXIOM_FORMULA
fn step_33() -> Unit raise {
  let t171 = @meson.meson_tac(@list.List([@tarski.thm("NUMBER_DENUMBER")]))
  let t170 = @simp.rewrite_tac(@list.List([@tarski.thm("GFORM_CASES"), @tarski.thm("GTERM_CASES"), thm_store.get("GTERM_CASES_ALT"), thm_store.get("GFORM_CASES_ALT")]))
  let t169 = @tactics.conv_tac(@equal.binder_conv(@equal.sym_conv))
  let t168 = @simp.asm_rewrite_tac(@list.List([]))
  let t167 = @tactics.repeat_tac(@tactics.strip_tac)
  let t172 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("AXIOM"), thm_store.get("FREEFORM_THM"), thm_store.get("FREETERM_THM"), thm_store.get("FORM_THM"), thm_store.get("TERM_THM")])), t167), t168), t169), t170), t171)
  thm_store.set("AXIOM_FORMULA", @tactics.prove(@term_syntax.parse_term("∀ a : Num, AXIOM(a) → (∃ p : Form, a == gform(p))"), t172))
}

///|
/// AXIOM_THM_STRONG
fn step_34() -> Unit raise {
  let t173 = @meson.meson_tac(@list.List([thm_store.get("AXIOM_THM"), thm_store.get("AXIOM_FORMULA")]))
  thm_store.set("AXIOM_THM_STRONG", @tactics.prove(@term_syntax.parse_term("∀ a : Num, AXIOM(a) == (∃ p : Form, axiom(p) && a == gform(p))"), t173))
}

///|
/// PROV1
fn step_35() -> Unit raise {
  thm_store.set("PROV1", @pair.new_definition(@term_syntax.parse_term("(PROV1 : ((Num) -> Bool, Num, Num) -> Bool)((A : (Num) -> Bool), (x : Num), (y : Num)) == ((∃ a : Num, (AXIOM(a) || IN(a, A)) && y == NPAIR(a, x)) || (∃ p : Num, ∃ q : Num, ∃ l : Num, x == NPAIR(NPAIR(7, NPAIR(p, q)), NPAIR(p, l)) && y == NPAIR(q, l)) || (∃ p : Num, ∃ u : Num, ∃ l : Num, x == NPAIR(p, l) && y == NPAIR(NPAIR(9, NPAIR(u, p)), l)))")))
}

///|
/// PROV
fn step_36() -> Unit raise {
  thm_store.set("PROV", @pair.new_definition(@term_syntax.parse_term("(PROV : ((Num) -> Bool, Num) -> Bool)((A : (Num) -> Bool), (n : Num)) == RTC(PROV1(A), 0, NPAIR(n, 0))")))
}

///|
/// isaprove
fn step_37() -> Unit raise {
  thm_store.set("isaprove", @pair.new_definition(@term_syntax.parse_term("(isaprove : ((Form) -> Bool, Num) -> Bool)((A : (Form) -> Bool), (n : Num)) == (∃ p : Form, gform(p) == n && op_bar_minus_minus(A, p))")))
}

///|
/// PROV_LEMMA1
fn step_38() -> Unit raise {
  let t199 = @meson.asm_meson_tac(@list.List([@fol.thm("proves_RULES")]))
  let t198 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.thm("CONJ_ASSOC")), @theorems.thm("UNWIND_THM2")]))
  let t197 = @simp.asm_rewrite_tac(@list.List([@tarski.thm("GFORM_INJ")]))
  let t196 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x192 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.strip_assume_tac(@equal.gsym(x192))
  }, fn(x193 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s194 = @tactics.mp_tac(x193)
    fn(x195 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s194(x195)
    }
  }))
  let t191 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    @tactics.all_tac
  })
  let t188 = @term_syntax.parse_term("(Q : Form)")
  let t189 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(P : Form)"), t188]))
  let t187 = @simp.rewrite_tac(@list.List([@tarski.thm("gform"), @definability.thm("NPAIR_INJ"), @calc_num.thm("ARITH_EQ")]))
  let t186 = @tactics.match_mp_tac(@fol.thm("form_INDUCT"))
  let t185 = @simp.once_rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t184 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_AND_EXISTS_THM")]))
  let t181 = @meson.asm_meson_tac(@list.List([@tarski.thm("NUMBER_DENUMBER"), @sets.thm("IN_IMAGE"), @tarski.thm("GFORM_INJ"), @fol.thm("proves_RULES"), @tarski.thm("gform")]))
  let t182 = @meson.asm_meson_tac(@list.List([@sets.thm("IN_IMAGE"), @tarski.thm("GFORM_INJ"), @fol.thm("proves_RULES"), @tarski.thm("gform")]))
  let t183 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("AXIOM_THM_STRONG"), @fol.thm("proves_RULES")])), t182, @tactics.all_tac, t181])
  let t180 = @simp.asm_rewrite_tac(@list.List([]))
  let t179 = @tactics.repeat_tac(@tactics.gen_tac)
  let t178 = @tactics.repeat_tac(@tactics.conj_tac)
  let t177 = @simp.rewrite_tac(@list.List([thm_store.get("isaprove")]))
  let t176 = @simp.simp_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM"), thm_store.get("ALLN")]))
  let t175 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) || (b : Bool) → (c : Bool)) == ((a → c) && (b → c))"))]))
  let t174 = @simp.rewrite_tac(@list.List([thm_store.get("PROV1")]))
  let t200 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t174), t175), t176), t177), t178), t179), @tactics.strip_tac), t180), t183), t184), t185), t186), t187), t189), t191), t196), t197), t198), t199)
  thm_store.set("PROV_LEMMA1", @tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : _, ∀ q : _, PROV1(IMAGE(gform, A), (x : Num), (y : Num)) → ALLN(isaprove(A), x) → ALLN(isaprove(A), y)"), t200))
}

///|
/// PROV_LEMMA2
fn step_39() -> Unit raise {
  let t202 = @meson.meson_tac(@list.List([@rstc.thm("RTC_INC"), @rstc.thm("RTC_TRANS"), thm_store.get("PROV1"), @sets.thm("IN_IMAGE"), thm_store.get("AXIOM_THM")]))
  let t201 = @simp.rewrite_tac(@list.List([@tarski.thm("gform")]))
  let t203 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@fol.thm("proves_INDUCT"))), t201), t202)
  thm_store.set("PROV_LEMMA2", @tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, op_bar_minus_minus(A, p) → (∀ a : Num, RTC(PROV1(IMAGE(gform, A)), a, NPAIR(gform(p), a)))"), t203))
}

///|
/// PROV_THM_STRONG
fn step_40() -> Unit raise {
  let t211 = @meson.meson_tac(@list.List([]))
  let t210 = @simp.rewrite_tac(@list.List([thm_store.get("PROV_LEMMA1")]))
  let t209 = @tactics.match_mp_tac(@rstc.thm("RTC_INDUCT"))
  let t208 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Num, ∀ y : Num, RTC(PROV1(IMAGE(gform, (A : (Form) -> Bool))), x, y) → ALLN(isaprove(A), x) → ALLN(isaprove(A), y)"), fn(x206 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x206
    @meson.meson_tac(@list.List([thm_store.get("ALLN"), thm_store.get("isaprove"), @tarski.thm("GFORM_INJ"), th]))
  })
  let t205 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([thm_store.get("PROV_LEMMA2")]))])
  let t204 = @simp.rewrite_tac(@list.List([thm_store.get("PROV")]))
  let t212 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t204), @tactics.eq_tac), t205), t208), t209), t210), t211)
  thm_store.set("PROV_THM_STRONG", @tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ n : Num, PROV(IMAGE(gform, A), n) == (∃ p : Form, op_bar_minus_minus(A, p) && gform(p) == n)"), t212))
}

///|
/// PROV_THM
fn step_41() -> Unit raise {
  let t213 = @meson.meson_tac(@list.List([thm_store.get("PROV_THM_STRONG"), @tarski.thm("GFORM_INJ")]))
  thm_store.set("PROV_THM", @tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, PROV(IMAGE(gform, A), gform(p)) == op_bar_minus_minus(A, p)"), t213))
}

///|
/// arith_term1, ARITH_TERM1
fn step_42() -> Unit raise {
  let (arith_term1, arith_term1_1) = @definability.objectify(@list.List([]))("arith_term1")(thm_store.get("TERM1"))
  thm_store.set("arith_term1", arith_term1)
  thm_store.set("ARITH_TERM1", arith_term1_1)
}

///|
/// FV_TERM1
fn step_43() -> Unit raise {
  let t214 = @definability.fv_tac(@list.List([thm_store.get("arith_term1"), @definability.thm("FVT_PAIR"), @fol.thm("FVT_NUMERAL")]))
  thm_store.set("FV_TERM1", @tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, FV(arith_term1(s, t)) == UNION(FVT(s), FVT(t))"), t214))
}

///|
/// arith_term, ARITH_TERM
fn step_44() -> Unit raise {
  let (arith_term, arith_term_1) = @definability.objectify_rtc(thm_store.get("ARITH_TERM1"))("arith_term")(thm_store.get("TERM"))
  thm_store.set("arith_term", arith_term)
  thm_store.set("ARITH_TERM", arith_term_1)
}

///|
/// FV_TERM
fn step_45() -> Unit raise {
  let t215 = @definability.fv_tac(@list.List([thm_store.get("arith_term"), @definability.thm("FV_RTC"), thm_store.get("FV_TERM1"), @definability.thm("FVT_PAIR"), @fol.thm("FVT_NUMERAL")]))
  thm_store.set("FV_TERM", @tactics.prove(@term_syntax.parse_term("∀ t : Term, FV(arith_term(t)) == FVT(t)"), t215))
}

///|
/// arith_form1, ARITH_FORM1
fn step_46() -> Unit raise {
  let (arith_form1, arith_form1_1) = @definability.objectify(@list.List([thm_store.get("ARITH_TERM")]))("arith_form1")(thm_store.get("FORM1"))
  thm_store.set("arith_form1", arith_form1)
  thm_store.set("ARITH_FORM1", arith_form1_1)
}

///|
/// FV_FORM1
fn step_47() -> Unit raise {
  let t216 = @definability.fv_tac(@list.List([thm_store.get("arith_form1"), thm_store.get("FV_TERM"), @definability.thm("FVT_PAIR"), @fol.thm("FVT_NUMERAL")]))
  thm_store.set("FV_FORM1", @tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, FV(arith_form1(s, t)) == UNION(FVT(s), FVT(t))"), t216))
}

///|
/// arith_form, ARITH_FORM
fn step_48() -> Unit raise {
  let (arith_form, arith_form_1) = @definability.objectify_rtc(thm_store.get("ARITH_FORM1"))("arith_form")(thm_store.get("FORM"))
  thm_store.set("arith_form", arith_form)
  thm_store.set("ARITH_FORM", arith_form_1)
}

///|
/// FV_FORM
fn step_49() -> Unit raise {
  let t217 = @definability.fv_tac(@list.List([thm_store.get("arith_form"), @definability.thm("FV_RTC"), thm_store.get("FV_FORM1"), @definability.thm("FVT_PAIR"), @fol.thm("FVT_NUMERAL")]))
  thm_store.set("FV_FORM", @tactics.prove(@term_syntax.parse_term("∀ t : Term, FV(arith_form(t)) == FVT(t)"), t217))
}

///|
/// arith_freeterm1, ARITH_FREETERM1
fn step_50() -> Unit raise {
  let (arith_freeterm1, arith_freeterm1_1) = @definability.objectify(@list.List([]))("arith_freeterm1")(thm_store.get("FREETERM1"))
  thm_store.set("arith_freeterm1", arith_freeterm1)
  thm_store.set("ARITH_FREETERM1", arith_freeterm1_1)
}

///|
/// FV_FREETERM1
fn step_51() -> Unit raise {
  let t218 = @definability.fv_tac(@list.List([thm_store.get("arith_freeterm1"), @definability.thm("FVT_PAIR"), @fol.thm("FVT_NUMERAL")]))
  thm_store.set("FV_FREETERM1", @tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, ∀ u : Term, FV(arith_freeterm1(s, t, u)) == UNION(FVT(s), UNION(FVT(t), FVT(u)))"), t218))
}

///|
/// arith_freeterm, ARITH_FREETERM
fn step_52() -> Unit raise {
  let (arith_freeterm, arith_freeterm_1) = @definability.objectify_rtcp(thm_store.get("ARITH_FREETERM1"))("arith_freeterm")(thm_store.get("FREETERM"))
  thm_store.set("arith_freeterm", arith_freeterm)
  thm_store.set("ARITH_FREETERM", arith_freeterm_1)
}

///|
/// FV_FREETERM
fn step_53() -> Unit raise {
  let t219 = @definability.fv_tac(@list.List([thm_store.get("arith_freeterm"), @definability.thm("FV_RTCP"), thm_store.get("FV_FREETERM1"), @definability.thm("FVT_PAIR"), @fol.thm("FVT_NUMERAL")]))
  thm_store.set("FV_FREETERM", @tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, FV(arith_freeterm(s, t)) == UNION(FVT(s), FVT(t))"), t219))
}

///|
/// arith_freeform1, ARITH_FREEFORM1
fn step_54() -> Unit raise {
  let (arith_freeform1, arith_freeform1_1) = @definability.objectify(@list.List([thm_store.get("ARITH_FREETERM"), thm_store.get("ARITH_FORM")]))("arith_freeform1")(thm_store.get("FREEFORM1"))
  thm_store.set("arith_freeform1", arith_freeform1)
  thm_store.set("ARITH_FREEFORM1", arith_freeform1_1)
}

///|
/// FV_FREEFORM1
fn step_55() -> Unit raise {
  let t220 = @definability.fv_tac(@list.List([thm_store.get("arith_freeform1"), thm_store.get("FV_FREETERM"), thm_store.get("FV_FORM"), @definability.thm("FVT_PAIR"), @fol.thm("FVT_NUMERAL")]))
  thm_store.set("FV_FREEFORM1", @tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, ∀ u : Term, FV(arith_freeform1(s, t, u)) == UNION(FVT(s), UNION(FVT(t), FVT(u)))"), t220))
}

///|
/// arith_freeform, ARITH_FREEFORM
fn step_56() -> Unit raise {
  let (arith_freeform, arith_freeform_1) = @definability.objectify_rtcp(thm_store.get("ARITH_FREEFORM1"))("arith_freeform")(thm_store.get("FREEFORM"))
  thm_store.set("arith_freeform", arith_freeform)
  thm_store.set("ARITH_FREEFORM", arith_freeform_1)
}

///|
/// FV_FREEFORM
fn step_57() -> Unit raise {
  let t221 = @definability.fv_tac(@list.List([thm_store.get("arith_freeform"), @definability.thm("FV_RTCP"), thm_store.get("FV_FREEFORM1"), @definability.thm("FVT_PAIR"), @fol.thm("FVT_NUMERAL")]))
  thm_store.set("FV_FREEFORM", @tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, FV(arith_freeform(s, t)) == UNION(FVT(s), FVT(t))"), t221))
}

///|
/// arith_axiom, ARITH_AXIOM
fn step_58() -> Unit raise {
  let (arith_axiom, arith_axiom_1) = @definability.objectify(@list.List([thm_store.get("ARITH_FORM"), thm_store.get("ARITH_FREEFORM"), thm_store.get("ARITH_FREETERM"), thm_store.get("ARITH_TERM")]))("arith_axiom")(thm_store.get("AXIOM"))
  thm_store.set("arith_axiom", arith_axiom)
  thm_store.set("ARITH_AXIOM", arith_axiom_1)
}

///|
/// FV_AXIOM
fn step_59() -> Unit raise {
  let t222 = @definability.fv_tac(@list.List([thm_store.get("arith_axiom"), thm_store.get("FV_FREETERM"), thm_store.get("FV_FREEFORM"), thm_store.get("FV_TERM"), thm_store.get("FV_FORM"), @definability.thm("FVT_PAIR"), @fol.thm("FVT_NUMERAL")]))
  thm_store.set("FV_AXIOM", @tactics.prove(@term_syntax.parse_term("∀ t : Term, FV(arith_axiom(t)) == FVT(t)"), t222))
}

///|
/// arith_prov1, ARITH_PROV1
fn step_60() -> Unit raise {
  let prov1_p = @simp.rewrite_rule(@list.List([@sets.thm("IN")]))(thm_store.get("PROV1"))
  let (arith_prov1, arith_prov1_1) = @definability.objectify(@list.List([@kernel.assume_rule(@term_syntax.parse_term("∀ v : (Num) -> Num, ∀ n : Term, holds(v, (A : (Term) -> Form)(n)) == (Ax : (Num) -> Bool)(termval(v, n))")), thm_store.get("ARITH_AXIOM")]))("arith_prov1")(prov1_p)
  thm_store.set("arith_prov1", arith_prov1)
  thm_store.set("ARITH_PROV1#v1", arith_prov1_1)
}

///|
/// ARITH_PROV1
fn step_61() -> Unit raise {
  let t225 = @simp.rewrite_tac(@list.List([thm_store.get("PROV1"), @sets.thm("IN")]))
  let t224 = @simp.asm_rewrite_tac(@list.List([@fol.thm("termval"), @fol.thm("valmod"), @trivia.thm("o_THM"), @calc_num.thm("ARITH_EQ"), @definability.thm("ARITH_PAIR"), @fol.thm("TERMVAL_NUMERAL"), thm_store.get("ARITH_AXIOM")]))
  let t223 = @tactics.repeat_tac(@tactics.strip_tac)
  let t226 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("arith_prov1"), @fol.thm("holds"), @fol.thm("HOLDS_FORMSUBST")])), t223), t224), t225)
  thm_store.set("ARITH_PROV1#v2", @tactics.prove(@term_syntax.parse_term("(∀ v : (Num) -> Num, ∀ t : Term, holds(v, (A : (Term) -> Form)(t)) == (Ax : (Num) -> Bool)(termval(v, t))) → (∀ v : (Num) -> Num, ∀ s : Term, ∀ t : Term, holds(v, arith_prov1(A, s, t)) == PROV1(Ax, termval(v, s), termval(v, t)))"), t226))
}

///|
/// FV_PROV1
fn step_62() -> Unit raise {
  let t227 = @definability.fv_tac(@list.List([thm_store.get("arith_prov1"), thm_store.get("FV_AXIOM"), @fol.thm("FVT_NUMERAL"), @definability.thm("FVT_PAIR")]))
  thm_store.set("FV_PROV1", @tactics.prove(@term_syntax.parse_term("(∀ t : Term, FV((A : (Term) -> Form)(t)) == FVT(t)) → (∀ s : Term, ∀ t : Term, FV(arith_prov1(A, s, t)) == UNION(FVT(s), FVT(t)))"), t227))
}

///|
/// arith_prov
fn step_63() -> Unit raise {
  thm_store.set("arith_prov", @pair.new_definition(@term_syntax.parse_term("(arith_prov : ((Term) -> Form, Term) -> Form)((A : (Term) -> Form), (n : Term)) == formsubst(op_bar_minus_gt(0, n, V), arith_rtc(arith_prov1(A), numeral(0), arith_pair(V(0), numeral(0))))")))
}

///|
/// ARITH_PROV
fn step_64() -> Unit raise {
  let t243 = @simp.rewrite_tac(@list.List([thm_store.get("PROV")]))
  let t242 = @simp.rewrite_tac(@list.List([@fol.thm("termval"), @fol.thm("valmod"), @trivia.thm("o_DEF"), @fol.thm("TERMVAL_NUMERAL"), @definability.thm("ARITH_PAIR")]))
  let t241 = @simp.asm_rewrite_tac(@list.List([thm_store.get("arith_prov"), @fol.thm("HOLDS_FORMSUBST")]))
  let t240 = @tactics.conv_tac(@equal.top_depth_conv(@class.eta_conv))
  let t237 = @drule.match_mp(@definability.thm("ARITH_RTC"))
  let t239 = @tactics.disch_then(fn(x238 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x234 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s235 = @tactics.mp_tac(x234)
      fn(x236 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s235(x236)
      }
    })(t237(x238))
  })
  let t231 = @drule.match_mp(thm_store.get("ARITH_PROV1#v2"))
  let t233 = @tactics.disch_then(fn(x232 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x228 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s229 = @tactics.mp_tac(x228)
      fn(x230 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s229(x230)
      }
    })(t231(x232))
  })
  let t244 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t233), t239), t240), @tactics.disch_tac), t241), t242), t243)
  thm_store.set("ARITH_PROV", @tactics.prove(@term_syntax.parse_term("∀ Ax : (Num) -> Bool, ∀ A : (Term) -> Form, (∀ v : (Num) -> Num, ∀ t : Term, holds(v, A(t)) == Ax(termval(v, t))) → (∀ v : (Num) -> Num, ∀ n : Term, holds(v, arith_prov(A, n)) == PROV(Ax, termval(v, n)))"), t244))
}

///|
/// FV_PROV
fn step_65() -> Unit raise {
  let t245 = @definability.fv_tac(@list.List([thm_store.get("arith_prov"), thm_store.get("FV_PROV1"), @definability.thm("FV_RTC"), @fol.thm("FVT_NUMERAL"), @definability.thm("FVT_PAIR")]))
  thm_store.set("FV_PROV", @tactics.prove(@term_syntax.parse_term("(∀ t : Term, FV((A : (Term) -> Form)(t)) == FVT(t)) → (∀ t : Term, FV(arith_prov(A, t)) == FVT(t))"), t245))
}

///|
/// PROV_DEFINABLE
fn step_66() -> Unit raise {
  let t257 = @meson.meson_tac(@list.List([]))
  let t256 = @simp.asm_rewrite_tac(@list.List([@fol.thm("termval")]))
  let t255 = @tactics.exists_tac(@term_syntax.parse_term("arith_prov((t : Term) => formsubst(op_bar_minus_gt((x : Num), t, V), (A : Form)), V(x))"))
  let t254 = @simp.rewrite_tac(@list.List([thm_store.get("PROV_THM_STRONG")]))
  let t252 = @simp.rewrite_tac(@list.List([@trivia.thm("o_THM"), @fol.thm("VALMOD_BASIC"), @sets.thm("IMAGE"), @sets.thm("IN_ELIM_THM")]))
  let t253 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@fol.thm("HOLDS_FORMSUBST")])), t252), @tactics.all_tac])
  let t251 = @simp.rewrite_tac(@list.List([]))
  let t249 = @term_syntax.parse_term("(t : Term) => formsubst(op_bar_minus_gt((x : Num), t, V), (A : Form))")
  let t250 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("IMAGE(gform, (Ax : (Form) -> Bool))"), t249]), thm_store.get("ARITH_PROV")))
  let t246 = @term_syntax.parse_term("(x : Num)")
  let t248 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(A : Form)"))((x247 : @kernel.Thm) => @tactics.x_choose_tac(t246, x247)))
  let t258 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@tarski.thm("definable"), @sets.thm("IN_ELIM_THM")]))), t248), t250), t251), @tactics.ants_tac), t253), t254), @tactics.disch_tac), t255), t256), t257)
  thm_store.set("PROV_DEFINABLE", @tactics.prove(@term_syntax.parse_term("∀ Ax : (Form) -> Bool, definable({gform((p : Form)) | IN(p, Ax)}) → definable({gform((p : Form)) | op_bar_minus_minus(Ax, p)})"), t258))
}

///|
/// GODEL_CRUDE
fn step_67() -> Unit raise {
  let t267 = @simp.simp_tac(@list.List([@class.thm("NOT_EXISTS_THM")]))
  let t266 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(!(c : Bool) → (a : Bool) == (b : Bool)) → a → !b → c")))
  let t263 = @drule.match_mp(thm_store.get("PROV_DEFINABLE"))
  let t265 = @tactics.first_x_assum(fn(x264 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x260 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s261 = @tactics.mp_tac(x260)
      fn(x262 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s261(x262)
      }
    })(t263(x264))
  })
  let t259 = @tactics.mp_tac(@tarski.thm("TARSKI_THEOREM"))
  let t268 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t259), t265), t266), t267)
  thm_store.set("GODEL_CRUDE", @tactics.prove(@term_syntax.parse_term("∀ Ax : (Form) -> Bool, definable({gform((p : Form)) | IN(p, Ax)}) → (∃ p : Form, !(arithtrue(p) == op_bar_minus_minus(Ax, p)))"), t268))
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
}
