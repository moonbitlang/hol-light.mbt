// Translated from upstream Arithmetic/tarski.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Arithmetic/tarski")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// Arithmetic/tarski.ml:5
fn step_1() -> Unit raise {
  @realax.prioritize_num(())
}

///|
/// number
fn step_2() -> Unit raise {
  thm_store.set("number", @pair.new_definition(@term_syntax.parse_term("(number : (Num) -> Num)((x : Num)) == 2 * DIV(x, 2) + (1 - MOD(x, 2))")))
}

///|
/// denumber
fn step_3() -> Unit raise {
  thm_store.set("denumber", @pair.new_definition(@term_syntax.parse_term("(denumber : (Num) -> Num) == number")))
}

///|
/// NUMBER_DENUMBER
fn step_4() -> Unit raise {
  let t2 = @int.arith_rule(@term_syntax.parse_term("(x : Num) < 2 → 1 - (1 - x) == x"))
  let t3 = @int.arith_rule(@term_syntax.parse_term("1 - (m : Num) < 2"))
  let t4 = @equal.gsym(@arith.thm("DIVISION"))
  let t5 = @simp.simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Num) < 2 → DIV(2 * (y : Num) + x, 2) == y")), @arith.thm("MOD_MULT_ADD"), @arith.thm("MOD_LT"), t4, @calc_num.thm("ARITH_EQ"), t3, t2]))
  let t1 = @simp.once_rewrite_tac(@list.List([@arith.thm("MULT_SYM")]))
  let t6 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("number"), thm_store.get("denumber")])), t1), t5)
  thm_store.set("NUMBER_DENUMBER", @tactics.prove(@term_syntax.parse_term("(∀ s : Num, denumber(number(s)) == s) && (∀ n : Num, number(denumber(n)) == n)"), t6))
}

///|
/// NUMBER_INJ
fn step_5() -> Unit raise {
  let t7 = @meson.meson_tac(@list.List([thm_store.get("NUMBER_DENUMBER")]))
  thm_store.set("NUMBER_INJ", @tactics.prove(@term_syntax.parse_term("∀ x : Num, ∀ y : Num, (number(x) == number(y)) == (x == y)"), t7))
}

///|
/// NUMBER_SURJ
fn step_6() -> Unit raise {
  let t8 = @meson.meson_tac(@list.List([thm_store.get("NUMBER_DENUMBER")]))
  thm_store.set("NUMBER_SURJ", @tactics.prove(@term_syntax.parse_term("∀ y : Num, ∃ x : Num, number(x) == y"), t8))
}

///|
/// gterm
fn step_7() -> Unit raise {
  let t9 = @term_syntax.parse_term("(gterm : (Term) -> Num)(V((x : Num))) == NPAIR(0, number(x)) && gterm(Z) == NPAIR(1, 0) && gterm(Suc((t : Term))) == NPAIR(2, gterm(t)) && gterm(op_plus_plus((s : Term), t)) == NPAIR(3, NPAIR(gterm(s), gterm(t))) && gterm(op_star_star(s, t)) == NPAIR(4, NPAIR(gterm(s), gterm(t)))")
  thm_store.set("gterm", @recursion.new_recursive_definition(@fol.thm("term_RECURSION"))(t9))
}

///|
/// gform
fn step_8() -> Unit raise {
  let t10 = @term_syntax.parse_term("(gform : (Form) -> Num)(False) == NPAIR(0, 0) && gform(True) == NPAIR(0, 1) && gform(op_eq_eq_eq((s : Term), (t : Term))) == NPAIR(1, NPAIR(gterm(s), gterm(t))) && gform(op_lt_lt(s, t)) == NPAIR(2, NPAIR(gterm(s), gterm(t))) && gform(op_lt_lt_eq(s, t)) == NPAIR(3, NPAIR(gterm(s), gterm(t))) && gform(Not((p : Form))) == NPAIR(4, gform(p)) && gform(op_amp_amp(p, (q : Form))) == NPAIR(5, NPAIR(gform(p), gform(q))) && gform(op_bar_bar(p, q)) == NPAIR(6, NPAIR(gform(p), gform(q))) && gform(op_minus_minus_gt(p, q)) == NPAIR(7, NPAIR(gform(p), gform(q))) && gform(op_lt_minus_gt(p, q)) == NPAIR(8, NPAIR(gform(p), gform(q))) && gform(op_bang_bang((x : Num), p)) == NPAIR(9, NPAIR(number(x), gform(p))) && gform(op_q_q(x, p)) == NPAIR(10, NPAIR(number(x), gform(p)))")
  thm_store.set("gform", @recursion.new_recursive_definition(@fol.thm("form_RECURSION"))(t10))
}

///|
/// GTERM_INJ
fn step_9() -> Unit raise {
  let t16 = @simp.asm_rewrite_tac(@list.List([@fol.thm("term_DISTINCT"), @fol.thm("term_INJ"), thm_store.get("gterm"), @definability.thm("NPAIR_INJ"), thm_store.get("NUMBER_INJ"), @calc_num.thm("ARITH_EQ")]))
  let t15 = @tactics.match_mp_tac(@fol.thm("term_INDUCT"))
  let t12 = @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac)
  let t13 = @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac)
  let t14 = @list.List([@tactics.all_tac, @tactics.gen_tac, @tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t13, t12])
  let t11 = @tactics.repeat_tac(@tactics.conj_tac)
  let t17 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@fol.thm("term_INDUCT")), t11), t14), t15), t16)
  thm_store.set("GTERM_INJ", @tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, (gterm(s) == gterm(t)) == (s == t)"), t17))
}

///|
/// GFORM_INJ
fn step_10() -> Unit raise {
  let t31 = @simp.rewrite_tac(@list.List([thm_store.get("GTERM_INJ"), thm_store.get("NUMBER_INJ")]))
  let t30 = @simp.asm_rewrite_tac(@list.List([@fol.thm("form_DISTINCT"), @fol.thm("form_INJ"), thm_store.get("gform"), @definability.thm("NPAIR_INJ"), @calc_num.thm("ARITH_EQ")]))
  let t29 = @tactics.match_mp_tac(@fol.thm("form_INDUCT"))
  let t19 = @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac)
  let t20 = @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac)
  let t21 = @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac)
  let t22 = @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac)
  let t23 = @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac)
  let t24 = @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac)
  let t25 = @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac)
  let t26 = @tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac)
  let t27 = @tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac)
  let t28 = @list.List([@tactics.all_tac, @tactics.all_tac, @tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), t27, t26, t25, t24, t23, t22, t21, t20, t19])
  let t18 = @tactics.repeat_tac(@tactics.conj_tac)
  let t32 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@fol.thm("form_INDUCT")), t18), t28), t29), t30), t31)
  thm_store.set("GFORM_INJ", @tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, (gform(p) == gform(q)) == (p == q)"), t32))
}

///|
/// GTERM_CASES
fn step_11() -> Unit raise {
  let t34 = @meson.meson_tac(@list.List([]))
  let t33 = @simp.asm_rewrite_tac(@list.List([thm_store.get("gterm"), @definability.thm("NPAIR_INJ"), @calc_num.thm("ARITH_EQ"), thm_store.get("NUMBER_INJ"), @fol.thm("term_DISTINCT"), @fol.thm("term_INJ")]))
  let t35 = @tactics.then_tac(@tactics.then_tac(@tactics.struct_cases_tac(@bool.spec(@term_syntax.parse_term("(u : Term)"), @fol.thm("term_CASES"))), t33), t34)
  thm_store.set("GTERM_CASES", @tactics.prove(@term_syntax.parse_term("(gterm((u : Term)) == NPAIR(0, number((x : Num)))) == (u == V(x)) && (gterm(u) == NPAIR(1, 0)) == (u == Z) && (gterm(u) == NPAIR(2, (n : Num))) == (∃ t : Term, u == Suc(t) && gterm(t) == n) && (gterm(u) == NPAIR(3, NPAIR((m : Num), n))) == (∃ s : Term, ∃ t : Term, u == op_plus_plus(s, t) && gterm(s) == m && gterm(t) == n) && (gterm(u) == NPAIR(4, NPAIR(m, n))) == (∃ s : Term, ∃ t : Term, u == op_star_star(s, t) && gterm(s) == m && gterm(t) == n)"), t35))
}

///|
/// GFORM_CASES
fn step_12() -> Unit raise {
  let t37 = @meson.meson_tac(@list.List([]))
  let t36 = @simp.asm_rewrite_tac(@list.List([thm_store.get("gform"), @definability.thm("NPAIR_INJ"), @calc_num.thm("ARITH_EQ"), thm_store.get("NUMBER_INJ"), @fol.thm("form_DISTINCT"), @fol.thm("form_INJ")]))
  let t38 = @tactics.then_tac(@tactics.then_tac(@tactics.struct_cases_tac(@bool.spec(@term_syntax.parse_term("(r : Form)"), @fol.thm("form_CASES"))), t36), t37)
  thm_store.set("GFORM_CASES", @tactics.prove(@term_syntax.parse_term("(gform((r : Form)) == NPAIR(0, 0)) == (r == False) && (gform(r) == NPAIR(0, 1)) == (r == True) && (gform(r) == NPAIR(1, NPAIR((m : Num), (n : Num)))) == (∃ s : Term, ∃ t : Term, r == op_eq_eq_eq(s, t) && gterm(s) == m && gterm(t) == n) && (gform(r) == NPAIR(2, NPAIR(m, n))) == (∃ s : Term, ∃ t : Term, r == op_lt_lt(s, t) && gterm(s) == m && gterm(t) == n) && (gform(r) == NPAIR(3, NPAIR(m, n))) == (∃ s : Term, ∃ t : Term, r == op_lt_lt_eq(s, t) && gterm(s) == m && gterm(t) == n) && (gform(r) == NPAIR(4, n)) == (∃ p : Form, r == Not(p) && gform(p) == n) && (gform(r) == NPAIR(5, NPAIR(m, n))) == (∃ p : Form, ∃ q : Form, r == op_amp_amp(p, q) && gform(p) == m && gform(q) == n) && (gform(r) == NPAIR(6, NPAIR(m, n))) == (∃ p : Form, ∃ q : Form, r == op_bar_bar(p, q) && gform(p) == m && gform(q) == n) && (gform(r) == NPAIR(7, NPAIR(m, n))) == (∃ p : Form, ∃ q : Form, r == op_minus_minus_gt(p, q) && gform(p) == m && gform(q) == n) && (gform(r) == NPAIR(8, NPAIR(m, n))) == (∃ p : Form, ∃ q : Form, r == op_lt_minus_gt(p, q) && gform(p) == m && gform(q) == n) && (gform(r) == NPAIR(9, NPAIR(number((x : Num)), n))) == (∃ p : Form, r == op_bang_bang(x, p) && gform(p) == n) && (gform(r) == NPAIR(10, NPAIR(number(x), n))) == (∃ p : Form, r == op_q_q(x, p) && gform(p) == n)"), t38))
}

///|
/// gnumeral
fn step_13() -> Unit raise {
  thm_store.set("gnumeral", @pair.new_definition(@term_syntax.parse_term("(gnumeral : (Num, Num) -> Bool)((m : Num), (n : Num)) == (gterm(numeral(m)) == n)")))
}

///|
/// arith_gnumeral1
fn step_14() -> Unit raise {
  thm_store.set("arith_gnumeral1", @pair.new_definition(@term_syntax.parse_term("(arith_gnumeral1 : (Term, Term) -> Form)((a : Term), (b : Term)) == formsubst(op_bar_minus_gt(3, a, op_bar_minus_gt(4, b, V)), op_q_q(0, op_q_q(1, op_amp_amp(op_eq_eq_eq(V(3), arith_pair(V(0), V(1))), op_eq_eq_eq(V(4), arith_pair(Suc(V(0)), arith_pair(numeral(2), V(1))))))))")))
}

///|
/// ARITH_GNUMERAL1
fn step_15() -> Unit raise {
  let t39 = @simp.rewrite_tac(@list.List([@fol.thm("termval"), @calc_num.thm("ARITH_EQ"), @trivia.thm("o_THM"), @fol.thm("valmod"), @definability.thm("ARITH_PAIR"), @fol.thm("TERMVAL_NUMERAL")]))
  let t40 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("arith_gnumeral1"), @fol.thm("holds"), @fol.thm("HOLDS_FORMSUBST")])), t39)
  thm_store.set("ARITH_GNUMERAL1", @tactics.prove(@term_syntax.parse_term("∀ v : (Num) -> Num, ∀ a : Term, ∀ b : Term, holds(v, arith_gnumeral1(a, b)) == (∃ x : Num, ∃ y : Num, termval(v, a) == NPAIR(x, y) && termval(v, b) == NPAIR(SUC(x), NPAIR(2, y)))"), t40))
}

///|
/// FV_GNUMERAL1
fn step_16() -> Unit raise {
  let t41 = @definability.fv_tac(@list.List([@definability.thm("FVT_PAIR"), @fol.thm("FVT_NUMERAL")]))
  let t42 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("arith_gnumeral1")])), t41)
  thm_store.set("FV_GNUMERAL1", @tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, FV(arith_gnumeral1(s, t)) == UNION(FVT(s), FVT(t))"), t42))
}

///|
/// arith_gnumeral1'
fn step_17() -> Unit raise {
  thm_store.set("arith_gnumeral1'", @pair.new_definition(@term_syntax.parse_term("(arith_gnumeral1' : (Term, Term) -> Form)((x : Term), (y : Term)) == arith_rtc(arith_gnumeral1, x, y)")))
}

///|
/// ARITH_GNUMERAL1'
fn step_18() -> Unit raise {
  let t44 = @simp.rewrite_tac(@list.List([thm_store.get("ARITH_GNUMERAL1")]))
  let t43 = @tactics.match_mp_tac(@definability.thm("ARITH_RTC"))
  let t45 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("arith_gnumeral1'")])), t43), t44)
  thm_store.set("ARITH_GNUMERAL1'", @tactics.prove(@term_syntax.parse_term("∀ v : (Num) -> Num, ∀ s : Term, ∀ t : Term, holds(v, arith_gnumeral1'(s, t)) == RTC((a : Num) => (b : Num) => ∃ x : Num, ∃ y : Num, a == NPAIR(x, y) && b == NPAIR(SUC(x), NPAIR(2, y)), termval(v, s), termval(v, t))"), t45))
}

///|
/// FV_GNUMERAL1'
fn step_19() -> Unit raise {
  let t46 = @simp.simp_tac(@list.List([thm_store.get("arith_gnumeral1'"), @definability.thm("FV_RTC"), thm_store.get("FV_GNUMERAL1")]))
  thm_store.set("FV_GNUMERAL1'", @tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, FV(arith_gnumeral1'(s, t)) == UNION(FVT(s), FVT(t))"), t46))
}

///|
/// arith_gnumeral
fn step_20() -> Unit raise {
  thm_store.set("arith_gnumeral", @pair.new_definition(@term_syntax.parse_term("(arith_gnumeral : (Term, Term) -> Form)((n : Term), (p : Term)) == formsubst(op_bar_minus_gt(0, n, op_bar_minus_gt(1, p, V)), arith_gnumeral1'(arith_pair(Z, numeral(3)), arith_pair(V(0), V(1))))")))
}

///|
/// ARITH_GNUMERAL
fn step_21() -> Unit raise {
  let t55 = @simp.simp_tac(@list.List([thm_store.get("gnumeral"), @trivia.thm("o_THM")]))
  let t54 = @simp.rewrite_tac(@list.List([@definability.thm("NPAIR"), @calc_num.thm("ARITH")]))
  let t56 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("gterm"), @fol.thm("numeral"), @trivia.thm("o_THM")])), t54), t55])
  let t50 = @term_syntax.parse_term("(f : (Num, Num) -> Num)")
  let t51 = (@term_syntax.parse_term("(a : Num) => (b : Num) => NPAIR(2, a)"), t50)
  let t49 = @term_syntax.parse_term("(e : Num)")
  let t52 = (@term_syntax.parse_term("3"), t49)
  let t48 = @term_syntax.parse_term("(fn_ : (Num) -> Num)")
  let t53 = @tactics.mp_tac(@kernel.inst_rule(@list.List([(@term_syntax.parse_term("o(gterm, numeral)"), t48), t52, t51]), @definability.thm("PRIMREC_SIGMA")))
  let t47 = @simp.rewrite_tac(@list.List([@fol.thm("termval"), @calc_num.thm("ARITH_EQ"), @trivia.thm("o_THM"), @fol.thm("valmod")]))
  let t57 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("arith_gnumeral"), @fol.thm("holds"), @fol.thm("HOLDS_FORMSUBST"), thm_store.get("ARITH_GNUMERAL1'"), @definability.thm("ARITH_PAIR"), @fol.thm("TERMVAL_NUMERAL")])), t47), t53), @tactics.ants_tac), t56)
  thm_store.set("ARITH_GNUMERAL", @tactics.prove(@term_syntax.parse_term("∀ v : (Num) -> Num, ∀ s : Term, ∀ t : Term, holds(v, arith_gnumeral(s, t)) == gnumeral(termval(v, s), termval(v, t))"), t57))
}

///|
/// FV_GNUMERAL
fn step_22() -> Unit raise {
  let t58 = @definability.fv_tac(@list.List([thm_store.get("FV_GNUMERAL1'"), @definability.thm("FVT_PAIR"), @fol.thm("FVT_NUMERAL")]))
  let t59 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("arith_gnumeral")])), t58)
  thm_store.set("FV_GNUMERAL", @tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, FV(arith_gnumeral(s, t)) == UNION(FVT(s), FVT(t))"), t59))
}

///|
/// qdiag
fn step_23() -> Unit raise {
  thm_store.set("qdiag", @pair.new_definition(@term_syntax.parse_term("(qdiag : (Num, Form) -> Form)((x : Num), (q : Form)) == qsubst((x, numeral(gform(q))), q)")))
}

///|
/// arith_qdiag
fn step_24() -> Unit raise {
  thm_store.set("arith_qdiag", @pair.new_definition(@term_syntax.parse_term("(arith_qdiag : (Num, Term, Term) -> Form)((x : Num), (s : Term), (t : Term)) == formsubst(op_bar_minus_gt(1, s, op_bar_minus_gt(2, t, V)), op_q_q(3, op_amp_amp(arith_gnumeral(V(1), V(3)), op_eq_eq_eq(arith_pair(numeral(10), arith_pair(numeral(number(x)), arith_pair(numeral(5), arith_pair(arith_pair(numeral(1), arith_pair(arith_pair(numeral(0), numeral(number(x))), V(3))), V(1))))), V(2)))))")))
}

///|
/// QDIAG_FV
fn step_25() -> Unit raise {
  let t60 = @simp.rewrite_tac(@list.List([thm_store.get("qdiag"), @fol.thm("FV_QSUBST"), @fol.thm("FVT_NUMERAL"), @sets.thm("UNION_EMPTY")]))
  thm_store.set("QDIAG_FV", @tactics.prove(@term_syntax.parse_term("FV(qdiag((x : Num), (q : Form))) == DELETE(FV(q), x)"), t60))
}

///|
/// HOLDS_QDIAG
fn step_26() -> Unit raise {
  let t61 = @simp.simp_tac(@list.List([thm_store.get("qdiag"), @fol.thm("HOLDS_QSUBST"), @fol.thm("FVT_NUMERAL"), @sets.thm("NOT_IN_EMPTY"), @fol.thm("TERMVAL_NUMERAL")]))
  thm_store.set("HOLDS_QDIAG", @tactics.prove(@term_syntax.parse_term("∀ v : (Num) -> Num, ∀ x : Num, ∀ q : Form, holds(v, qdiag(x, q)) == holds(op_bar_minus_gt(x, gform(q), v), q)"), t61))
}

///|
/// ARITH_QDIAG
fn step_27() -> Unit raise {
  let t65 = @meson.meson_tac(@list.List([]))
  let t64 = @simp.asm_rewrite_tac(@list.List([@trivia.thm("o_DEF"), @fol.thm("valmod"), @calc_num.thm("ARITH_EQ"), @fol.thm("termval")]))
  let t63 = @simp.asm_rewrite_tac(@list.List([@fol.thm("HOLDS_FORMSUBST"), @fol.thm("holds"), @fol.thm("termval"), @fol.thm("TERMVAL_NUMERAL"), thm_store.get("gnumeral"), thm_store.get("ARITH_GNUMERAL"), @definability.thm("ARITH_PAIR")]))
  let t62 = @simp.rewrite_tac(@list.List([thm_store.get("qdiag"), @fol.thm("qsubst"), thm_store.get("arith_qdiag"), thm_store.get("gform"), thm_store.get("gterm")]))
  let t66 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t62), t63), t64), t65)
  thm_store.set("ARITH_QDIAG", @tactics.prove(@term_syntax.parse_term("termval((v : (Num) -> Num), (s : Term)) == gform((p : Form)) → holds(v, arith_qdiag((x : Num), s, (t : Term))) == (termval(v, t) == gform(qdiag(x, p)))"), t66))
}

///|
/// FV_QDIAG
fn step_28() -> Unit raise {
  let t71 = @simp.rewrite_tac(@list.List([@fol.thm("valmod"), @calc_num.thm("ARITH_EQ"), @theorems.thm("DISJ_ACI")]))
  let t70 = @simp.rewrite_tac(@list.List([@theorems.thm("EXISTS_OR_THM"), @equal.gsym(@theorems.thm("CONJ_ASSOC")), @theorems.thm("UNWIND_THM2"), @calc_num.thm("ARITH_EQ")]))
  let t69 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) || (b : Bool)) && (c : Bool)) == (a && c || b && c)"))]))
  let t68 = @simp.rewrite_tac(@list.List([@theorems.thm("DISJ_ACI"), @sets.thm("IN_DELETE"), @sets.thm("IN_UNION"), @sets.thm("IN_SING")]))
  let t67 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM")]))
  let t72 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("arith_qdiag"), @fol.thm("FORMSUBST_FV"), @fol.thm("FV"), thm_store.get("FV_GNUMERAL"), @definability.thm("FVT_PAIR"), @sets.thm("UNION_EMPTY"), @fol.thm("FVT_NUMERAL"), @fol.thm("FVT"), @fol.thm("TERMSUBST_FVT")])), t67), t68), t69), t70), t71)
  thm_store.set("FV_QDIAG", @tactics.prove(@term_syntax.parse_term("∀ x : Num, ∀ s : Term, ∀ t : Term, FV(arith_qdiag(x, s, t)) == UNION(FVT(s), FVT(t))"), t72))
}

///|
/// diagonalize
fn step_29() -> Unit raise {
  thm_store.set("diagonalize", @pair.new_definition(@term_syntax.parse_term("(diagonalize : (Num, Form) -> Form)((x : Num), (q : Form)) == LET((y : Num) => LET_END(op_q_q(y, op_amp_amp(arith_qdiag(x, V(x), V(y)), formsubst(op_bar_minus_gt(x, V(y), V), q)))), VARIANT(INSERT(x, FV(q))))")))
}

///|
/// FV_DIAGONALIZE
fn step_30() -> Unit raise {
  let t83 = @meson.asm_meson_tac(@list.List([]))
  let t82 = @simp.rewrite_tac(@list.List([@fol.thm("valmod"), @class.thm("COND_RAND"), @fol.thm("FVT"), @sets.thm("IN_SING"), @class.thm("COND_EXPAND")]))
  let t81 = @simp.asm_rewrite_tac(@list.List([]))
  let t80 = @class.asm_cases_tac(@term_syntax.parse_term("(u : Num) == (y : Num)"))
  let t79 = @simp.asm_rewrite_tac(@list.List([]))
  let t78 = @class.asm_cases_tac(@term_syntax.parse_term("(u : Num) == (x : Num)"))
  let t77 = @list.List([@meson.asm_meson_tac(@list.List([@fol.thm("VARIANT_FINITE"), @sets.thm("FINITE_INSERT"), @fol.thm("FV_FINITE"), @sets.thm("IN_INSERT")])), @tactics.all_tac])
  let t76 = @tactics.subgoal_then(@term_syntax.parse_term("!((y : Num) == (x : Num)) && (∀ z : Num, IN(z, FV((q : Form))) → !(y == z))"), @tactics.strip_assume_tac)
  let t75 = @tactics.x_gen_tac(@term_syntax.parse_term("(u : Num)"))
  let t74 = @simp.rewrite_tac(@list.List([@fol.thm("FV"), thm_store.get("FV_QDIAG"), @fol.thm("FORMSUBST_FV"), @sets.thm("EXTENSION"), @sets.thm("IN_INSERT"), @sets.thm("IN_DELETE"), @sets.thm("IN_UNION"), @sets.thm("IN_ELIM_THM"), @fol.thm("FVT"), @sets.thm("NOT_IN_EMPTY")]))
  let t73 = @simp.rewrite_tac(@list.List([thm_store.get("diagonalize")]))
  let t84 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t73), @pair.let_tac), t74), t75), t76), t77), t78), t79), t80), t81), t82), t83)
  thm_store.set("FV_DIAGONALIZE", @tactics.prove(@term_syntax.parse_term("∀ x : Num, ∀ q : Form, FV(diagonalize(x, q)) == INSERT(x, FV(q))"), t84))
}

///|
/// ARITH_DIAGONALIZE
fn step_31() -> Unit raise {
  let t102 = @meson.asm_meson_tac(@list.List([@fol.thm("VARIANT_FINITE"), @sets.thm("FINITE_INSERT"), @fol.thm("FV_FINITE"), @sets.thm("IN_INSERT")]))
  let t101 = @simp.asm_rewrite_tac(@list.List([]))
  let t100 = @simp.rewrite_tac(@list.List([@fol.thm("termval")]))
  let t99 = @simp.rewrite_tac(@list.List([@trivia.thm("o_THM"), @fol.thm("termval"), @fol.thm("valmod")]))
  let t98 = @tactics.x_gen_tac(@term_syntax.parse_term("(u : Num)"))
  let t97 = @tactics.match_mp_tac(@fol.thm("HOLDS_VALUATION"))
  let t96 = @simp.rewrite_tac(@list.List([@fol.thm("HOLDS_FORMSUBST"), @fol.thm("termval"), @fol.thm("VALMOD_BASIC"), @theorems.thm("UNWIND_THM2")]))
  let t94 = @meson.asm_meson_tac(@list.List([@fol.thm("VARIANT_FINITE"), @sets.thm("FINITE_INSERT"), @fol.thm("FV_FINITE"), @sets.thm("IN_INSERT")]))
  let t93 = @tactics.subgoal_then(@term_syntax.parse_term("!((x : Num) == (y : Num))"), fn(x91 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x91
    @simp.asm_rewrite_tac(@list.List([th_1]))
  })
  let t90 = @simp.rewrite_tac(@list.List([@fol.thm("termval"), @fol.thm("valmod")]))
  let t95 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(thm_store.get("ARITH_QDIAG"))), t90), t93), t94), @tactics.all_tac])
  let t89 = @tactics.subgoal_then(@term_syntax.parse_term("∀ a : Num, holds(op_bar_minus_gt((y : Num), a, (v : (Num) -> Num)), arith_qdiag((x : Num), V(x), V(y))) == (termval(op_bar_minus_gt(y, a, v), V(y)) == gform(qdiag(x, (p : Form))))"), fn(x87 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x87
    @simp.rewrite_tac(@list.List([th]))
  })
  let t86 = @simp.rewrite_tac(@list.List([@fol.thm("holds")]))
  let t85 = @simp.rewrite_tac(@list.List([thm_store.get("diagonalize")]))
  let t103 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t85), @pair.let_tac), t86), t89), t95), t96), t97), t98), @tactics.disch_tac), t99), @class.cond_cases_tac), t100), @class.cond_cases_tac), t101), t102)
  thm_store.set("ARITH_DIAGONALIZE", @tactics.prove(@term_syntax.parse_term("(v : (Num) -> Num)((x : Num)) == gform((p : Form)) → (∀ q : Form, holds(v, diagonalize(x, q)) == holds(op_bar_minus_gt(x, gform(qdiag(x, p)), v), q))"), t103))
}

///|
/// fixpoint
fn step_32() -> Unit raise {
  thm_store.set("fixpoint", @pair.new_definition(@term_syntax.parse_term("(fixpoint : (Num, Form) -> Form)((x : Num), (q : Form)) == qdiag(x, diagonalize(x, q))")))
}

///|
/// FV_FIXPOINT
fn step_33() -> Unit raise {
  let t104 = @sets.set_tac(@list.List([]))
  let t105 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("fixpoint"), thm_store.get("FV_QDIAG"), thm_store.get("QDIAG_FV"), thm_store.get("FV_DIAGONALIZE"), @fol.thm("FVT_NUMERAL")])), t104)
  thm_store.set("FV_FIXPOINT", @tactics.prove(@term_syntax.parse_term("∀ x : Num, ∀ p : Form, FV(fixpoint(x, p)) == DELETE(FV(p), x)"), t105))
}

///|
/// HOLDS_FIXPOINT
fn step_34() -> Unit raise {
  let t115 = @simp.rewrite_tac(@list.List([@fol.thm("VALMOD_VALMOD_BASIC")]))
  let t114 = @tactics.disch_then(fn(x112 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x112
    @simp.rewrite_tac(@list.List([@drule.match_mp(thm_store.get("ARITH_DIAGONALIZE"))(th)]))
  })
  let t111 = @list.List([@simp.rewrite_tac(@list.List([@fol.thm("VALMOD_BASIC")])), @tactics.all_tac])
  let t110 = @tactics.subgoal_then(@term_syntax.parse_term("op_bar_minus_gt((x : Num), gform(diagonalize(x, (p : Form))), (v : (Num) -> Num), x) == gform(diagonalize(x, p))"), fn(x107 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s108 = @tactics.mp_tac(x107)
    fn(x109 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s108(x109)
    }
  })
  let t106 = @simp.simp_tac(@list.List([thm_store.get("fixpoint"), @fol.thm("holds"), thm_store.get("HOLDS_QDIAG")]))
  let t116 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t106), t110), t111), t114), t115)
  thm_store.set("HOLDS_FIXPOINT", @tactics.prove(@term_syntax.parse_term("∀ x : Num, ∀ p : Form, ∀ v : (Num) -> Num, holds(v, fixpoint(x, p)) == holds(op_bar_minus_gt(x, gform(fixpoint(x, p)), v), p)"), t116))
}

///|
/// HOLDS_IFF_FIXPOINT
fn step_35() -> Unit raise {
  let t117 = @simp.simp_tac(@list.List([@fol.thm("holds"), thm_store.get("HOLDS_FIXPOINT"), @fol.thm("HOLDS_QSUBST"), @fol.thm("FVT_NUMERAL"), @sets.thm("NOT_IN_EMPTY"), @fol.thm("TERMVAL_NUMERAL")]))
  thm_store.set("HOLDS_IFF_FIXPOINT", @tactics.prove(@term_syntax.parse_term("∀ x : Num, ∀ p : Form, ∀ v : (Num) -> Num, holds(v, op_lt_minus_gt(fixpoint(x, p), qsubst((x, numeral(gform(fixpoint(x, p)))), p)))"), t117))
}

///|
/// CARNAP
fn step_36() -> Unit raise {
  let t119 = @simp.rewrite_tac(@list.List([@fol.thm("arithtrue"), thm_store.get("HOLDS_IFF_FIXPOINT"), thm_store.get("FV_FIXPOINT")]))
  let t118 = @tactics.exists_tac(@term_syntax.parse_term("fixpoint((x : Num), (q : Form))"))
  let t120 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t118), t119)
  thm_store.set("CARNAP", @tactics.prove(@term_syntax.parse_term("∀ x : Num, ∀ q : Form, ∃ p : Form, FV(p) == DELETE(FV(q), x) && arithtrue(op_lt_minus_gt(p, qsubst((x, numeral(gform(p))), q)))"), t120))
}

///|
/// definable_by
fn step_37() -> Unit raise {
  thm_store.set("definable_by", @pair.new_definition(@term_syntax.parse_term("(definable_by : ((Form) -> Bool, (Num) -> Bool) -> Bool)((P : (Form) -> Bool), (s : (Num) -> Bool)) == (∃ p : Form, ∃ x : Num, P(p) && (∀ v : (Num) -> Num, holds(v, p) == IN(v(x), s)))")))
}

///|
/// definable
fn step_38() -> Unit raise {
  thm_store.set("definable", @pair.new_definition(@term_syntax.parse_term("(definable : ((Num) -> Bool) -> Bool)((s : (Num) -> Bool)) == (∃ p : Form, ∃ x : Num, ∀ v : (Num) -> Num, holds(v, p) == IN(v(x), s))")))
}

///|
/// TARSKI_THEOREM
fn step_39() -> Unit raise {
  let t134 = @meson.meson_tac(@list.List([]))
  let t133 = @simp.rewrite_tac(@list.List([@fol.thm("arithtrue"), thm_store.get("GFORM_INJ")]))
  let t132 = @simp.rewrite_tac(@list.List([@fol.thm("VALMOD_BASIC"), @fol.thm("TERMVAL_NUMERAL")]))
  let t131 = @simp.once_asm_rewrite_tac(@list.List([]))
  let t130 = @simp.simp_tac(@list.List([@fol.thm("arithtrue"), @fol.thm("holds"), @fol.thm("HOLDS_QSUBST"), @fol.thm("FVT_NUMERAL"), @sets.thm("NOT_IN_EMPTY")]))
  let t129 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(q : Form)"))(fn(x128 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x125 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s126 = @tactics.mp_tac(x125)
      fn(x127 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s126(x127)
      }
    })(@bool.conjunct2(x128))
  }))
  let t123 = @term_syntax.parse_term("Not((p : Form))")
  let t124 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(x : Num)"), t123]), thm_store.get("CARNAP")))
  let t121 = @term_syntax.parse_term("(x : Num)")
  let t122 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(p : Form)"), t121]))
  let t135 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("definable"), @sets.thm("IN_ELIM_THM"), @class.thm("NOT_EXISTS_THM")])), t122), @tactics.disch_tac), t124), t129), t130), t131), t132), t133), t134)
  thm_store.set("TARSKI_THEOREM", @tactics.prove(@term_syntax.parse_term("!definable({gform((p : Form)) | arithtrue(p)})"), t135))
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
}
