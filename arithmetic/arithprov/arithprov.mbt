// Translated from upstream Arithmetic/arithprov.ml; edit this file directly.

///|
/// Arithmetic/arithprov.ml:5
fn step_1() -> Unit raise {
  @realax.prioritize_num(())
}

///|
/// ALLN_DEF
fn step_2() -> Unit raise {
  let t8 = @simp.rewrite_tac(@list.List([@definability.npair_inj(), @theorems.right_exists_and_thm(), @theorems.exists_refl(), @class.select_refl(), @definability.npair_lt(), @theorems.left_exists_and_thm()]))
  let t7 = @tactics.first_assum(@tactics.repeat_tcl(@tactics.choose_then)(fn(x4 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s5 = @tactics.subst1_tac(x4)
    fn(x6 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s5(x6)
    }
  }))
  let t3 = @list.List([@tactics.all_tac, @tactics.first_assum(@tactics.match_mp_tac)])
  let t2 = @simp.asm_rewrite_tac(@list.List([]))
  let t1 = @tactics.repeat_tac(@tactics.strip_tac)
  let t9 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@drule.match_mp(@wf.wf_rec())(@wf.wf_num()))), t1), @class.cond_cases_tac), t2), @tactics.binop_tac), t3), t7), t8)
  let th = @tactics.prove(@term_syntax.parse_term("∀ P : (Num) -> Bool, ∃ ALLN : (Num) -> Bool, ∀ z : Num, ALLN(z) == (if (∃ x : Num, ∃ y : Num, z == NPAIR(x, y)) { P(select((x : Num) => ∃ y : Num, NPAIR(x, y) == z)) && ALLN(select((y : Num) => ∃ x : Num, NPAIR(x, y) == z)) } else { true })"), t9)
  let t10 = @simp.rewrite_rule(@list.List([@class.skolem_thm()]))(th)
  alln_def_c.set(@nums.new_specification(@list.List(["ALLN"]))(t10))
}

///|
let alln_def_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ALLN_DEF")

///|
/// `ALLN_DEF`
pub fn alln_def() -> @kernel.Thm {
  alln_def_c.get()
}

///|
/// ALLN
fn step_3() -> Unit raise {
  let t17 = @simp.rewrite_tac(@list.List([@theorems.exists_refl(), @equal.gsym(@theorems.exists_refl())]))
  let t16 = @simp.rewrite_tac(@list.List([@definability.npair_inj(), @theorems.left_exists_and_thm(), @theorems.right_exists_and_thm()]))
  let t15 = @simp.rewrite_tac(@list.List([@definability.npair_nonzero()]))
  let t14 = @simp.gen_rewrite_tac(fn(x11 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s12 = @equal.land_conv(x11)
    fn(x13 : @kernel.Term) -> @kernel.Thm raise {
      s12(x13)
    }
  }, @list.List([alln_def()]))
  let t18 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t14), t15), t16), t17)
  alln_c.set(@tactics.prove(@term_syntax.parse_term("ALLN((P : (Num) -> Bool), 0) == true && ALLN(P, NPAIR((x : Num), (y : Num))) == (P(x) && ALLN(P, y))"), t18))
}

///|
let alln_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ALLN")

///|
/// `ALLN`
pub fn alln() -> @kernel.Thm {
  alln_c.get()
}

///|
/// TERM1
fn step_4() -> Unit raise {
  term1_c.set(@pair.new_definition(@term_syntax.parse_term("(TERM1 : (Num, Num) -> Bool)((x : Num), (y : Num)) == ((∃ l : Num, ∃ u : Num, x == l && y == NPAIR(NPAIR(0, u), l)) || (∃ l : Num, x == l && y == NPAIR(NPAIR(1, 0), l)) || (∃ t : Num, ∃ l : Num, x == NPAIR(t, l) && y == NPAIR(NPAIR(2, t), l)) || (∃ n : Num, ∃ s : Num, ∃ t : Num, ∃ l : Num, (n == 3 || n == 4) && x == NPAIR(s, NPAIR(t, l)) && y == NPAIR(NPAIR(n, NPAIR(s, t)), l)))")))
}

///|
let term1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TERM1")

///|
/// `TERM1`
pub fn term1() -> @kernel.Thm {
  term1_c.get()
}

///|
/// TERM
fn step_5() -> Unit raise {
  term_c.set(@pair.new_definition(@term_syntax.parse_term("(TERM : (Num) -> Bool)((n : Num)) == RTC(TERM1, 0, NPAIR(n, 0))")))
}

///|
let term_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TERM")

///|
/// `TERM`
pub fn term() -> @kernel.Thm {
  term_c.get()
}

///|
/// isagterm
fn step_6() -> Unit raise {
  isagterm_c.set(@pair.new_definition(@term_syntax.parse_term("(isagterm : (Num) -> Bool)((n : Num)) == (∃ t : Term, n == gterm(t))")))
}

///|
let isagterm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("isagterm")

///|
/// `isagterm`
pub fn isagterm() -> @kernel.Thm {
  isagterm_c.get()
}

///|
/// TERM_LEMMA1
fn step_7() -> Unit raise {
  let t22 = @meson.meson_tac(@list.List([@tarski.gterm(), @tarski.number_surj()]))
  let t21 = @simp.simp_tac(@list.List([@theorems.left_imp_exists_thm(), alln(), isagterm()]))
  let t20 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) || (b : Bool) → (c : Bool)) == ((a → c) && (b → c))"))]))
  let t19 = @simp.rewrite_tac(@list.List([term1()]))
  let t23 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t19), t20), t21), t22)
  term_lemma1_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Num, ∀ y : Num, TERM1(x, y) → ALLN(isagterm, x) → ALLN(isagterm, y)"), t23))
}

///|
let term_lemma1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TERM_LEMMA1")

///|
/// `TERM_LEMMA1`
pub fn term_lemma1() -> @kernel.Thm {
  term_lemma1_c.get()
}

///|
/// TERM_LEMMA2
fn step_8() -> Unit raise {
  let t25 = @meson.meson_tac(@list.List([@rstc.rtc_inc(), @rstc.rtc_trans(), term1()]))
  let t24 = @simp.rewrite_tac(@list.List([@tarski.gterm()]))
  let t26 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@fol.term_induct()), t24), t25)
  term_lemma2_c.set(@tactics.prove(@term_syntax.parse_term("∀ t : Term, ∀ a : Num, RTC(TERM1, a, NPAIR(gterm(t), a))"), t26))
}

///|
let term_lemma2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TERM_LEMMA2")

///|
/// `TERM_LEMMA2`
pub fn term_lemma2() -> @kernel.Thm {
  term_lemma2_c.get()
}

///|
/// TERM_THM
fn step_9() -> Unit raise {
  let t33 = @meson.meson_tac(@list.List([]))
  let t32 = @simp.rewrite_tac(@list.List([term_lemma1()]))
  let t31 = @tactics.match_mp_tac(@rstc.rtc_induct())
  let t30 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Num, ∀ y : Num, RTC(TERM1, x, y) → ALLN(isagterm, x) → ALLN(isagterm, y)"), fn(x28 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x28
    @meson.meson_tac(@list.List([alln(), isagterm(), th]))
  })
  let t27 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([term_lemma2()]))])
  let t34 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([term()]))), @tactics.eq_tac), t27), t30), t31), t32), t33)
  term_thm_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, TERM(n) == (∃ t : Term, n == gterm(t))"), t34))
}

///|
let term_thm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TERM_THM")

///|
/// `TERM_THM`
pub fn term_thm() -> @kernel.Thm {
  term_thm_c.get()
}

///|
/// FORM1
fn step_10() -> Unit raise {
  form1_c.set(@pair.new_definition(@term_syntax.parse_term("(FORM1 : (Num, Num) -> Bool)((x : Num), (y : Num)) == ((∃ l : Num, x == l && y == NPAIR(NPAIR(0, 0), l)) || (∃ l : Num, x == l && y == NPAIR(NPAIR(0, 1), l)) || (∃ n : Num, ∃ s : Num, ∃ t : Num, ∃ l : Num, (n == 1 || n == 2 || n == 3) && TERM(s) && TERM(t) && x == l && y == NPAIR(NPAIR(n, NPAIR(s, t)), l)) || (∃ p : Num, ∃ l : Num, x == NPAIR(p, l) && y == NPAIR(NPAIR(4, p), l)) || (∃ n : Num, ∃ p : Num, ∃ q : Num, ∃ l : Num, (n == 5 || n == 6 || n == 7 || n == 8) && x == NPAIR(p, NPAIR(q, l)) && y == NPAIR(NPAIR(n, NPAIR(p, q)), l)) || (∃ n : Num, ∃ u : Num, ∃ p : Num, ∃ l : Num, (n == 9 || n == 10) && x == NPAIR(p, l) && y == NPAIR(NPAIR(n, NPAIR(u, p)), l)))")))
}

///|
let form1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FORM1")

///|
/// `FORM1`
pub fn form1() -> @kernel.Thm {
  form1_c.get()
}

///|
/// FORM
fn step_11() -> Unit raise {
  form_c.set(@pair.new_definition(@term_syntax.parse_term("(FORM : (Num) -> Bool)((n : Num)) == RTC(FORM1, 0, NPAIR(n, 0))")))
}

///|
let form_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FORM")

///|
/// `FORM`
pub fn form() -> @kernel.Thm {
  form_c.get()
}

///|
/// isagform
fn step_12() -> Unit raise {
  isagform_c.set(@pair.new_definition(@term_syntax.parse_term("(isagform : (Num) -> Bool)((n : Num)) == (∃ t : Form, n == gform(t))")))
}

///|
let isagform_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("isagform")

///|
/// `isagform`
pub fn isagform() -> @kernel.Thm {
  isagform_c.get()
}

///|
/// FORM_LEMMA1
fn step_13() -> Unit raise {
  let t38 = @meson.meson_tac(@list.List([@tarski.gform(), term_thm(), @tarski.number_surj()]))
  let t37 = @simp.simp_tac(@list.List([@theorems.left_imp_exists_thm(), alln(), isagform()]))
  let t36 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) || (b : Bool) → (c : Bool)) == ((a → c) && (b → c))"))]))
  let t35 = @simp.rewrite_tac(@list.List([form1()]))
  let t39 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t35), t36), t37), t38)
  form_lemma1_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Num, ∀ y : Num, FORM1(x, y) → ALLN(isagform, x) → ALLN(isagform, y)"), t39))
}

///|
let form_lemma1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FORM_LEMMA1")

///|
/// `FORM_LEMMA1`
pub fn form_lemma1() -> @kernel.Thm {
  form_lemma1_c.get()
}

///|
/// FORM_LEMMA2
fn step_14() -> Unit raise {
  let t42 = @bool.eq_imp_rule(@bool.spec_all(form1())).1
  let t43 = @meson.meson_tac(@list.List([@rstc.rtc_inc(), @rstc.rtc_trans(), term_thm(), @simp.rewrite_rule(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) || (b : Bool) → (c : Bool)) == ((a → c) && (b → c))"))]))(t42)]))
  let t41 = @tactics.repeat_tac(@tactics.conj_tac)
  let t40 = @simp.rewrite_tac(@list.List([@tarski.gform()]))
  let t44 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@fol.form_induct()), t40), t41), t43)
  form_lemma2_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ a : Num, RTC(FORM1, a, NPAIR(gform(p), a))"), t44))
}

///|
let form_lemma2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FORM_LEMMA2")

///|
/// `FORM_LEMMA2`
pub fn form_lemma2() -> @kernel.Thm {
  form_lemma2_c.get()
}

///|
/// FORM_THM
fn step_15() -> Unit raise {
  let t51 = @meson.meson_tac(@list.List([]))
  let t50 = @simp.rewrite_tac(@list.List([form_lemma1()]))
  let t49 = @tactics.match_mp_tac(@rstc.rtc_induct())
  let t48 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Num, ∀ y : Num, RTC(FORM1, x, y) → ALLN(isagform, x) → ALLN(isagform, y)"), fn(x46 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x46
    @meson.meson_tac(@list.List([alln(), isagform(), th]))
  })
  let t45 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([form_lemma2()]))])
  let t52 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([form()]))), @tactics.eq_tac), t45), t48), t49), t50), t51)
  form_thm_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, FORM(n) == (∃ p : Form, n == gform(p))"), t52))
}

///|
let form_thm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FORM_THM")

///|
/// `FORM_THM`
pub fn form_thm() -> @kernel.Thm {
  form_thm_c.get()
}

///|
/// FREETERM1
fn step_16() -> Unit raise {
  freeterm1_c.set(@pair.new_definition(@term_syntax.parse_term("(FREETERM1 : (Num, Num, Num) -> Bool)((m : Num), (x : Num), (y : Num)) == ((∃ l : Num, ∃ u : Num, !(u == m) && x == l && y == NPAIR(NPAIR(0, u), l)) || (∃ l : Num, x == l && y == NPAIR(NPAIR(1, 0), l)) || (∃ t : Num, ∃ l : Num, x == NPAIR(t, l) && y == NPAIR(NPAIR(2, t), l)) || (∃ n : Num, ∃ s : Num, ∃ t : Num, ∃ l : Num, (n == 3 || n == 4) && x == NPAIR(s, NPAIR(t, l)) && y == NPAIR(NPAIR(n, NPAIR(s, t)), l)))")))
}

///|
let freeterm1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FREETERM1")

///|
/// `FREETERM1`
pub fn freeterm1() -> @kernel.Thm {
  freeterm1_c.get()
}

///|
/// FREETERM
fn step_17() -> Unit raise {
  freeterm_c.set(@pair.new_definition(@term_syntax.parse_term("(FREETERM : (Num, Num) -> Bool)((m : Num), (n : Num)) == RTC(FREETERM1(m), 0, NPAIR(n, 0))")))
}

///|
let freeterm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FREETERM")

///|
/// `FREETERM`
pub fn freeterm() -> @kernel.Thm {
  freeterm_c.get()
}

///|
/// isafterm
fn step_18() -> Unit raise {
  isafterm_c.set(@pair.new_definition(@term_syntax.parse_term("(isafterm : (Num, Num) -> Bool)((m : Num), (n : Num)) == (∃ t : Term, !IN(m, IMAGE(number, FVT(t))) && n == gterm(t))")))
}

///|
let isafterm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("isafterm")

///|
/// `isafterm`
pub fn isafterm() -> @kernel.Thm {
  isafterm_c.get()
}

///|
/// ISAFTERM
fn step_19() -> Unit raise {
  let t64 = @simp.asm_rewrite_tac(@list.List([@tarski.gterm(), @fol.fvt(), @sets.image_union(), @sets.not_in_empty(), @sets.in_sing(), @sets.in_union(), @sets.image_clauses()]))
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
  let t65 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([isafterm(), @tarski.gterm()])), t53), t63), t64)
  isafterm_v1_c.set(@tactics.prove(@term_syntax.parse_term("(!(number((x : Num)) == (m : Num)) → isafterm(m, NPAIR(0, number(x)))) && isafterm(m, NPAIR(1, 0)) && (isafterm(m, (t : Num)) → isafterm(m, NPAIR(2, t))) && (isafterm(m, (s : Num)) && isafterm(m, t) → isafterm(m, NPAIR(3, NPAIR(s, t)))) && (isafterm(m, s) && isafterm(m, t) → isafterm(m, NPAIR(4, NPAIR(s, t))))"), t65))
}

///|
let isafterm_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ISAFTERM")

///|
/// `ISAFTERM`
pub fn isafterm_v1() -> @kernel.Thm {
  isafterm_v1_c.get()
}

///|
/// FREETERM_LEMMA1
fn step_20() -> Unit raise {
  let t69 = @meson.meson_tac(@list.List([isafterm_v1(), @tarski.number_surj()]))
  let t68 = @simp.simp_tac(@list.List([@theorems.left_imp_exists_thm(), alln()]))
  let t67 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) || (b : Bool) → (c : Bool)) == ((a → c) && (b → c))"))]))
  let t66 = @simp.rewrite_tac(@list.List([freeterm1()]))
  let t70 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t66), t67), t68), t69)
  freeterm_lemma1_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ x : Num, ∀ y : Num, FREETERM1(m, x, y) → ALLN(isafterm(m), x) → ALLN(isafterm(m), y)"), t70))
}

///|
let freeterm_lemma1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FREETERM_LEMMA1")

///|
/// `FREETERM_LEMMA1`
pub fn freeterm_lemma1() -> @kernel.Thm {
  freeterm_lemma1_c.get()
}

///|
/// FREETERM_LEMMA2
fn step_21() -> Unit raise {
  let t80 = @meson.meson_tac(@list.List([@rstc.rtc_inc(), @rstc.rtc_trans(), freeterm1()]))
  let t79 = @simp.asm_rewrite_tac(@list.List([]))
  let t77 = @tactics.disch_then(fn(x74 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x74
    let t76 = @tactics.mp_tac(th)
    @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.strip_tac), t76)
  })
  let t78 = @tactics.try_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t77))
  let t73 = @tactics.repeat_tac(@tactics.conj_tac)
  let t72 = @simp.rewrite_tac(@list.List([@class.de_morgan_thm()]))
  let t71 = @simp.rewrite_tac(@list.List([@tarski.gterm(), @fol.fvt(), @sets.not_in_empty(), @sets.in_sing(), @sets.in_union(), @sets.image_clauses(), @sets.image_union()]))
  let t81 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@fol.term_induct())), t71), t72), t73), t78), t79), t80)
  freeterm_lemma2_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ t : Term, ∀ a : Num, !IN(m, IMAGE(number, FVT(t))) → RTC(FREETERM1(m), a, NPAIR(gterm(t), a))"), t81))
}

///|
let freeterm_lemma2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FREETERM_LEMMA2")

///|
/// `FREETERM_LEMMA2`
pub fn freeterm_lemma2() -> @kernel.Thm {
  freeterm_lemma2_c.get()
}

///|
/// FREETERM_THM
fn step_22() -> Unit raise {
  let t89 = @meson.meson_tac(@list.List([]))
  let t88 = @simp.rewrite_tac(@list.List([freeterm_lemma1()]))
  let t87 = @tactics.match_mp_tac(@rstc.rtc_induct())
  let t86 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Num, ∀ y : Num, RTC(FREETERM1((m : Num)), x, y) → ALLN(isafterm(m), x) → ALLN(isafterm(m), y)"), fn(x84 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x84
    @meson.meson_tac(@list.List([alln(), isagterm(), isafterm(), th]))
  })
  let t83 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([freeterm_lemma2()]))])
  let t82 = @simp.rewrite_tac(@list.List([freeterm()]))
  let t90 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t82), @tactics.eq_tac), t83), t86), t87), t88), t89)
  freeterm_thm_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, FREETERM(m, n) == (∃ t : Term, !IN(m, IMAGE(number, FVT(t))) && n == gterm(t))"), t90))
}

///|
let freeterm_thm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FREETERM_THM")

///|
/// `FREETERM_THM`
pub fn freeterm_thm() -> @kernel.Thm {
  freeterm_thm_c.get()
}

///|
/// FREEFORM1
fn step_23() -> Unit raise {
  freeform1_c.set(@pair.new_definition(@term_syntax.parse_term("(FREEFORM1 : (Num, Num, Num) -> Bool)((m : Num), (x : Num), (y : Num)) == ((∃ l : Num, x == l && y == NPAIR(NPAIR(0, 0), l)) || (∃ l : Num, x == l && y == NPAIR(NPAIR(0, 1), l)) || (∃ n : Num, ∃ s : Num, ∃ t : Num, ∃ l : Num, (n == 1 || n == 2 || n == 3) && FREETERM(m, s) && FREETERM(m, t) && x == l && y == NPAIR(NPAIR(n, NPAIR(s, t)), l)) || (∃ p : Num, ∃ l : Num, x == NPAIR(p, l) && y == NPAIR(NPAIR(4, p), l)) || (∃ n : Num, ∃ p : Num, ∃ q : Num, ∃ l : Num, (n == 5 || n == 6 || n == 7 || n == 8) && x == NPAIR(p, NPAIR(q, l)) && y == NPAIR(NPAIR(n, NPAIR(p, q)), l)) || (∃ n : Num, ∃ u : Num, ∃ p : Num, ∃ l : Num, (n == 9 || n == 10) && x == NPAIR(p, l) && y == NPAIR(NPAIR(n, NPAIR(u, p)), l)) || (∃ n : Num, ∃ p : Num, ∃ l : Num, (n == 9 || n == 10) && x == l && FORM(p) && y == NPAIR(NPAIR(n, NPAIR(m, p)), l)))")))
}

///|
let freeform1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FREEFORM1")

///|
/// `FREEFORM1`
pub fn freeform1() -> @kernel.Thm {
  freeform1_c.get()
}

///|
/// FREEFORM
fn step_24() -> Unit raise {
  freeform_c.set(@pair.new_definition(@term_syntax.parse_term("(FREEFORM : (Num, Num) -> Bool)((m : Num), (n : Num)) == RTC(FREEFORM1(m), 0, NPAIR(n, 0))")))
}

///|
let freeform_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FREEFORM")

///|
/// `FREEFORM`
pub fn freeform() -> @kernel.Thm {
  freeform_c.get()
}

///|
/// isafform
fn step_25() -> Unit raise {
  isafform_c.set(@pair.new_definition(@term_syntax.parse_term("(isafform : (Num, Num) -> Bool)((m : Num), (n : Num)) == (∃ p : Form, !IN(m, IMAGE(number, FV(p))) && n == gform(p))")))
}

///|
let isafform_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("isafform")

///|
/// `isafform`
pub fn isafform() -> @kernel.Thm {
  isafform_c.get()
}

///|
/// ISAFFORM
fn step_26() -> Unit raise {
  let tac0 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(p : Form)"))(@tactics.strip_assume_tac))
  let t91 = @tactics.x_choose_then(@term_syntax.parse_term("(t : Term)"))(@tactics.strip_assume_tac)
  let tac1 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.x_choose_then(@term_syntax.parse_term("(s : Term)"))(@tactics.strip_assume_tac), t91))
  let t92 = @tactics.x_choose_then(@term_syntax.parse_term("(q : Form)"))(@tactics.strip_assume_tac)
  let tac2 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.x_choose_then(@term_syntax.parse_term("(p : Form)"))(@tactics.strip_assume_tac), t92))
  let t109 = @tactics.asm_tac(@sets.set_tac)(@list.List([@tarski.number_denumber()]))
  let t108 = @simp.asm_rewrite_tac(@list.List([@fol.fv(), @sets.in_delete(), @sets.not_in_empty(), @sets.in_sing(), @sets.in_union(), @tarski.gform(), @tarski.number_denumber(), @sets.image_clauses(), @sets.image_union()]))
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
  let t110 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([isafform(), @tarski.gform(), isagform(), isafterm()])), t93), t107), t108), t109)
  isafform_v1_c.set(@tactics.prove(@term_syntax.parse_term("isafform((m : Num), NPAIR(0, 0)) && isafform(m, NPAIR(0, 1)) && (isafterm(m, (s : Num)) && isafterm(m, (t : Num)) → isafform(m, NPAIR(1, NPAIR(s, t)))) && (isafterm(m, s) && isafterm(m, t) → isafform(m, NPAIR(2, NPAIR(s, t)))) && (isafterm(m, s) && isafterm(m, t) → isafform(m, NPAIR(3, NPAIR(s, t)))) && (isafform(m, (p : Num)) → isafform(m, NPAIR(4, p))) && (isafform(m, p) && isafform(m, (q : Num)) → isafform(m, NPAIR(5, NPAIR(p, q)))) && (isafform(m, p) && isafform(m, q) → isafform(m, NPAIR(6, NPAIR(p, q)))) && (isafform(m, p) && isafform(m, q) → isafform(m, NPAIR(7, NPAIR(p, q)))) && (isafform(m, p) && isafform(m, q) → isafform(m, NPAIR(8, NPAIR(p, q)))) && (isafform(m, p) → isafform(m, NPAIR(9, NPAIR((x : Num), p)))) && (isafform(m, p) → isafform(m, NPAIR(10, NPAIR(x, p)))) && (isagform(p) → isafform(m, NPAIR(9, NPAIR(m, p)))) && (isagform(p) → isafform(m, NPAIR(10, NPAIR(m, p))))"), t110))
}

///|
let isafform_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ISAFFORM")

///|
/// `ISAFFORM`
pub fn isafform_v1() -> @kernel.Thm {
  isafform_v1_c.get()
}

///|
/// FREEFORM_LEMMA1
fn step_27() -> Unit raise {
  let t116 = @meson.meson_tac(@list.List([isafform_v1()]))
  let t115 = @simp.rewrite_tac(@list.List([form_thm(), @equal.gsym(isagform())]))
  let t114 = @simp.rewrite_tac(@list.List([freeterm_thm(), @equal.gsym(isafterm())]))
  let t113 = @simp.simp_tac(@list.List([@theorems.left_imp_exists_thm(), alln()]))
  let t112 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) || (b : Bool) → (c : Bool)) == ((a → c) && (b → c))"))]))
  let t111 = @simp.rewrite_tac(@list.List([freeform1()]))
  let t117 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t111), t112), t113), t114), t115), t116)
  freeform_lemma1_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Num, ∀ y : Num, FREEFORM1((m : Num), x, y) → ALLN(isafform(m), x) → ALLN(isafform(m), y)"), t117))
}

///|
let freeform_lemma1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FREEFORM_LEMMA1")

///|
/// `FREEFORM_LEMMA1`
pub fn freeform_lemma1() -> @kernel.Thm {
  freeform_lemma1_c.get()
}

///|
/// FREEFORM_LEMMA2
fn step_28() -> Unit raise {
  let t118 = @sets.set_tac(@list.List([@tarski.number_inj()]))
  let lemma = @tactics.prove(@term_syntax.parse_term("IN((m : Num), IMAGE(number, DELETE((s : (Num) -> Bool), (k : Num)))) == (IN(m, IMAGE(number, s)) && !(m == number(k)))"), t118)
  let t128 = @bool.eq_imp_rule(@bool.spec_all(freeform1())).1
  let t129 = @meson.meson_tac(@list.List([@rstc.rtc_inc(), @rstc.rtc_trans(), form_thm(), @simp.rewrite_rule(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) || (b : Bool) → (c : Bool)) == ((a → c) && (b → c))")), freeterm_thm()]))(t128)]))
  let t127 = @simp.asm_rewrite_tac(@list.List([]))
  let t125 = @tactics.disch_then(fn(x122 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x122
    let t124 = @tactics.mp_tac(th)
    @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.strip_tac), t124)
  })
  let t126 = @tactics.try_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t125))
  let t121 = @tactics.repeat_tac(@tactics.conj_tac)
  let t120 = @simp.rewrite_tac(@list.List([@class.de_morgan_thm()]))
  let t119 = @simp.rewrite_tac(@list.List([@tarski.gform(), @fol.fv(), @sets.not_in_empty(), @sets.in_delete(), @sets.in_sing(), @sets.in_union(), lemma, @sets.image_union(), @sets.image_clauses()]))
  let t130 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@fol.form_induct())), t119), t120), t121), t126), t127), t129)
  freeform_lemma2_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ p : Form, ∀ a : Num, !IN(m, IMAGE(number, FV(p))) → RTC(FREEFORM1(m), a, NPAIR(gform(p), a))"), t130))
}

///|
let freeform_lemma2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FREEFORM_LEMMA2")

///|
/// `FREEFORM_LEMMA2`
pub fn freeform_lemma2() -> @kernel.Thm {
  freeform_lemma2_c.get()
}

///|
/// FREEFORM_THM
fn step_29() -> Unit raise {
  let t138 = @meson.meson_tac(@list.List([]))
  let t137 = @simp.rewrite_tac(@list.List([freeform_lemma1()]))
  let t136 = @tactics.match_mp_tac(@rstc.rtc_induct())
  let t135 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Num, ∀ y : Num, RTC(FREEFORM1((m : Num)), x, y) → ALLN(isafform(m), x) → ALLN(isafform(m), y)"), fn(x133 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x133
    @meson.meson_tac(@list.List([alln(), isagform(), isafform(), th]))
  })
  let t132 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([freeform_lemma2()]))])
  let t131 = @simp.rewrite_tac(@list.List([freeform()]))
  let t139 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t131), @tactics.eq_tac), t132), t135), t136), t137), t138)
  freeform_thm_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, FREEFORM(m, n) == (∃ p : Form, !IN(m, IMAGE(number, FV(p))) && n == gform(p))"), t139))
}

///|
let freeform_thm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FREEFORM_THM")

///|
/// `FREEFORM_THM`
pub fn freeform_thm() -> @kernel.Thm {
  freeform_thm_c.get()
}

///|
let axiom_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("AXIOM")

///|
/// `AXIOM`
pub fn axiom() -> @kernel.Thm {
  axiom_c.get()
}

///|
let axiom_thm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("AXIOM_THM")

///|
/// `AXIOM_THM`
pub fn axiom_thm() -> @kernel.Thm {
  axiom_thm_c.get()
}

///|
/// AXIOM, AXIOM_THM
fn step_30() -> Unit raise {
  let t151 = @meson.asm_meson_tac(@list.List([@sets.in_image(), @tarski.number_denumber()]))
  let t150 = @simp.rewrite_tac(@list.List([@theorems.unwind_thm2(), @sets.in_image()]))
  let t149 = @simp.gen_rewrite_tac(fn(x148 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x142 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s143 = @equal.rand_conv(x142)
      fn(x144 : @kernel.Term) -> @kernel.Thm raise {
        s143(x144)
      }
    })((fn(x145 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s146 = @equal.binder_conv(x145)
      fn(x147 : @kernel.Term) -> @kernel.Thm raise {
        s146(x147)
      }
    })(x148))
  }, @list.List([@theorems.swap_exists_thm()]))
  let t141 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) && (b : Bool)) && (c : Bool)) == (b && a && c)"))]))
  let t140 = @simp.rewrite_tac(@list.List([@theorems.left_and_exists_thm()]))
  let t152 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([freeterm_thm(), freeform_thm()])), @tactics.conj_tac), t140), t141), t149), t150), t151)
  let th0 = @tactics.prove(@term_syntax.parse_term("(∃ x : Num, ∃ p : Form, (P : (Num, Num) -> Bool)(number(x), gform(p)) && !IN(x, FV(p))) == (∃ x : Num, ∃ p : Num, FREEFORM(x, p) && P(x, p)) && (∃ x : Num, ∃ t : Term, P(number(x), gterm(t)) && !IN(x, FVT(t))) == (∃ x : Num, ∃ t : Num, FREETERM(x, t) && P(x, t))"), t152)
  let t153 = @meson.meson_tac(@list.List([form_thm(), term_thm()]))
  let th1 = @tactics.prove(@term_syntax.parse_term("(∃ p : Form, (P : (Num) -> Bool)(gform(p))) == (∃ p : Num, FORM(p) && P(p)) && (∃ t : Term, P(gterm(t))) == (∃ t : Num, TERM(t) && P(t))"), t153)
  let t154 = @meson.meson_tac(@list.List([@tarski.number_denumber()]))
  let th2 = @tactics.prove(@term_syntax.parse_term("(∃ x : Num, (P : (Num) -> Bool)(number(x))) == (∃ x : Num, P(x))"), t154)
  let t159 = @equal.rhs(@kernel.concl(@bool.spec(@term_syntax.parse_term("(a : Form)"), @fol.axiom_cases())))
  let t160 = @simp.rewrite_conv(@list.List([@theorems.right_and_exists_thm()]))
  let t158 = @simp.rewrite_conv(@list.List([th2]))
  let t157 = @simp.rewrite_conv(@list.List([th1]))
  let t156 = @simp.rewrite_conv(@list.List([th0]))
  let t155 = @simp.rewrite_conv(@list.List([@tarski.gform(), @tarski.gterm()]))
  let th = @equal.thenc(@equal.thenc(@equal.thenc(@equal.thenc(@equal.thenc(@simp.rewrite_conv(@list.List([@equal.gsym(@tarski.gform_inj())])), t155), t156), t157), t158), t160)(t159)
  let t162 = @equal.rhs(@kernel.concl(th))
  let t161 = @term_syntax.parse_term("gform((a : Form))")
  let t163 = @basics.subst(@list.List([(@term_syntax.parse_term("(a : Num)"), t161)]), t162)
  let dtm = @basics.mk_eq(@term_syntax.parse_term("(AXIOM : (Num) -> Bool)((a : Num))"), t163)
  let axiom = @pair.new_definition(dtm)
  let t164 = @simp.rewrite_tac(@list.List([@fol.axiom_cases(), axiom, th]))
  let axiom_thm = @tactics.prove(@term_syntax.parse_term("∀ p : Form, AXIOM(gform(p)) == axiom(p)"), t164)
  let (axiom_1, axiom_thm_1) = (axiom, axiom_thm)
  axiom_c.set(axiom_1)
  axiom_thm_c.set(axiom_thm_1)
}

///|
/// GTERM_CASES_ALT
fn step_31() -> Unit raise {
  let t165 = @simp.rewrite_tac(@list.List([@equal.gsym(@tarski.gterm_cases()), @tarski.number_denumber()]))
  gterm_cases_alt_c.set(@tactics.prove(@term_syntax.parse_term("(gterm((u : Term)) == NPAIR(0, (x : Num))) == (u == V(denumber(x)))"), t165))
}

///|
let gterm_cases_alt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GTERM_CASES_ALT")

///|
/// `GTERM_CASES_ALT`
pub fn gterm_cases_alt() -> @kernel.Thm {
  gterm_cases_alt_c.get()
}

///|
/// GFORM_CASES_ALT
fn step_32() -> Unit raise {
  let t166 = @simp.rewrite_tac(@list.List([@equal.gsym(@tarski.gform_cases()), @tarski.number_denumber()]))
  gform_cases_alt_c.set(@tactics.prove(@term_syntax.parse_term("(gform((r : Form)) == NPAIR(9, NPAIR((x : Num), (n : Num)))) == (∃ p : Form, r == op_bang_bang(denumber(x), p) && gform(p) == n) && (gform(r) == NPAIR(10, NPAIR(x, n))) == (∃ p : Form, r == op_q_q(denumber(x), p) && gform(p) == n)"), t166))
}

///|
let gform_cases_alt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GFORM_CASES_ALT")

///|
/// `GFORM_CASES_ALT`
pub fn gform_cases_alt() -> @kernel.Thm {
  gform_cases_alt_c.get()
}

///|
/// AXIOM_FORMULA
fn step_33() -> Unit raise {
  let t171 = @meson.meson_tac(@list.List([@tarski.number_denumber()]))
  let t170 = @simp.rewrite_tac(@list.List([@tarski.gform_cases(), @tarski.gterm_cases(), gterm_cases_alt(), gform_cases_alt()]))
  let t169 = @tactics.conv_tac(@equal.binder_conv(@equal.sym_conv))
  let t168 = @simp.asm_rewrite_tac(@list.List([]))
  let t167 = @tactics.repeat_tac(@tactics.strip_tac)
  let t172 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([axiom(), freeform_thm(), freeterm_thm(), form_thm(), term_thm()])), t167), t168), t169), t170), t171)
  axiom_formula_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Num, AXIOM(a) → (∃ p : Form, a == gform(p))"), t172))
}

///|
let axiom_formula_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("AXIOM_FORMULA")

///|
/// `AXIOM_FORMULA`
pub fn axiom_formula() -> @kernel.Thm {
  axiom_formula_c.get()
}

///|
/// AXIOM_THM_STRONG
fn step_34() -> Unit raise {
  let t173 = @meson.meson_tac(@list.List([axiom_thm(), axiom_formula()]))
  axiom_thm_strong_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Num, AXIOM(a) == (∃ p : Form, axiom(p) && a == gform(p))"), t173))
}

///|
let axiom_thm_strong_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("AXIOM_THM_STRONG")

///|
/// `AXIOM_THM_STRONG`
pub fn axiom_thm_strong() -> @kernel.Thm {
  axiom_thm_strong_c.get()
}

///|
/// PROV1
fn step_35() -> Unit raise {
  prov1_c.set(@pair.new_definition(@term_syntax.parse_term("(PROV1 : ((Num) -> Bool, Num, Num) -> Bool)((A : (Num) -> Bool), (x : Num), (y : Num)) == ((∃ a : Num, (AXIOM(a) || IN(a, A)) && y == NPAIR(a, x)) || (∃ p : Num, ∃ q : Num, ∃ l : Num, x == NPAIR(NPAIR(7, NPAIR(p, q)), NPAIR(p, l)) && y == NPAIR(q, l)) || (∃ p : Num, ∃ u : Num, ∃ l : Num, x == NPAIR(p, l) && y == NPAIR(NPAIR(9, NPAIR(u, p)), l)))")))
}

///|
let prov1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROV1")

///|
/// `PROV1`
pub fn prov1() -> @kernel.Thm {
  prov1_c.get()
}

///|
/// PROV
fn step_36() -> Unit raise {
  prov_c.set(@pair.new_definition(@term_syntax.parse_term("(PROV : ((Num) -> Bool, Num) -> Bool)((A : (Num) -> Bool), (n : Num)) == RTC(PROV1(A), 0, NPAIR(n, 0))")))
}

///|
let prov_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROV")

///|
/// `PROV`
pub fn prov() -> @kernel.Thm {
  prov_c.get()
}

///|
/// isaprove
fn step_37() -> Unit raise {
  isaprove_c.set(@pair.new_definition(@term_syntax.parse_term("(isaprove : ((Form) -> Bool, Num) -> Bool)((A : (Form) -> Bool), (n : Num)) == (∃ p : Form, gform(p) == n && op_bar_minus_minus(A, p))")))
}

///|
let isaprove_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("isaprove")

///|
/// `isaprove`
pub fn isaprove() -> @kernel.Thm {
  isaprove_c.get()
}

///|
/// PROV_LEMMA1
fn step_38() -> Unit raise {
  let t199 = @meson.asm_meson_tac(@list.List([@fol.proves_rules()]))
  let t198 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.conj_assoc()), @theorems.unwind_thm2()]))
  let t197 = @simp.asm_rewrite_tac(@list.List([@tarski.gform_inj()]))
  let t196 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x192 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.strip_assume_tac(@equal.gsym(x192))
  }, fn(x193 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s194 = @tactics.mp_tac(x193)
    fn(x195 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s194(x195)
    }
  }))
  let t191 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t188 = @term_syntax.parse_term("(Q : Form)")
  let t189 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(P : Form)"), t188]))
  let t187 = @simp.rewrite_tac(@list.List([@tarski.gform(), @definability.npair_inj(), @calc_num.arith_eq()]))
  let t186 = @tactics.match_mp_tac(@fol.form_induct())
  let t185 = @simp.once_rewrite_tac(@list.List([@theorems.left_imp_exists_thm()]))
  let t184 = @simp.rewrite_tac(@list.List([@theorems.left_and_exists_thm()]))
  let t181 = @meson.asm_meson_tac(@list.List([@tarski.number_denumber(), @sets.in_image(), @tarski.gform_inj(), @fol.proves_rules(), @tarski.gform()]))
  let t182 = @meson.asm_meson_tac(@list.List([@sets.in_image(), @tarski.gform_inj(), @fol.proves_rules(), @tarski.gform()]))
  let t183 = @list.List([@meson.asm_meson_tac(@list.List([axiom_thm_strong(), @fol.proves_rules()])), t182, @tactics.all_tac, t181])
  let t180 = @simp.asm_rewrite_tac(@list.List([]))
  let t179 = @tactics.repeat_tac(@tactics.gen_tac)
  let t178 = @tactics.repeat_tac(@tactics.conj_tac)
  let t177 = @simp.rewrite_tac(@list.List([isaprove()]))
  let t176 = @simp.simp_tac(@list.List([@theorems.left_imp_exists_thm(), alln()]))
  let t175 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) || (b : Bool) → (c : Bool)) == ((a → c) && (b → c))"))]))
  let t174 = @simp.rewrite_tac(@list.List([prov1()]))
  let t200 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t174), t175), t176), t177), t178), t179), @tactics.strip_tac), t180), t183), t184), t185), t186), t187), t189), t191), t196), t197), t198), t199)
  prov_lemma1_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : _, ∀ q : _, PROV1(IMAGE(gform, A), (x : Num), (y : Num)) → ALLN(isaprove(A), x) → ALLN(isaprove(A), y)"), t200))
}

///|
let prov_lemma1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROV_LEMMA1")

///|
/// `PROV_LEMMA1`
pub fn prov_lemma1() -> @kernel.Thm {
  prov_lemma1_c.get()
}

///|
/// PROV_LEMMA2
fn step_39() -> Unit raise {
  let t202 = @meson.meson_tac(@list.List([@rstc.rtc_inc(), @rstc.rtc_trans(), prov1(), @sets.in_image(), axiom_thm()]))
  let t201 = @simp.rewrite_tac(@list.List([@tarski.gform()]))
  let t203 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@fol.proves_induct())), t201), t202)
  prov_lemma2_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, op_bar_minus_minus(A, p) → (∀ a : Num, RTC(PROV1(IMAGE(gform, A)), a, NPAIR(gform(p), a)))"), t203))
}

///|
let prov_lemma2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROV_LEMMA2")

///|
/// `PROV_LEMMA2`
pub fn prov_lemma2() -> @kernel.Thm {
  prov_lemma2_c.get()
}

///|
/// PROV_THM_STRONG
fn step_40() -> Unit raise {
  let t211 = @meson.meson_tac(@list.List([]))
  let t210 = @simp.rewrite_tac(@list.List([prov_lemma1()]))
  let t209 = @tactics.match_mp_tac(@rstc.rtc_induct())
  let t208 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Num, ∀ y : Num, RTC(PROV1(IMAGE(gform, (A : (Form) -> Bool))), x, y) → ALLN(isaprove(A), x) → ALLN(isaprove(A), y)"), fn(x206 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x206
    @meson.meson_tac(@list.List([alln(), isaprove(), @tarski.gform_inj(), th]))
  })
  let t205 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([prov_lemma2()]))])
  let t204 = @simp.rewrite_tac(@list.List([prov()]))
  let t212 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t204), @tactics.eq_tac), t205), t208), t209), t210), t211)
  prov_thm_strong_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ n : Num, PROV(IMAGE(gform, A), n) == (∃ p : Form, op_bar_minus_minus(A, p) && gform(p) == n)"), t212))
}

///|
let prov_thm_strong_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROV_THM_STRONG")

///|
/// `PROV_THM_STRONG`
pub fn prov_thm_strong() -> @kernel.Thm {
  prov_thm_strong_c.get()
}

///|
/// PROV_THM
fn step_41() -> Unit raise {
  let t213 = @meson.meson_tac(@list.List([prov_thm_strong(), @tarski.gform_inj()]))
  prov_thm_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, PROV(IMAGE(gform, A), gform(p)) == op_bar_minus_minus(A, p)"), t213))
}

///|
let prov_thm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROV_THM")

///|
/// `PROV_THM`
pub fn prov_thm() -> @kernel.Thm {
  prov_thm_c.get()
}

///|
let arith_term1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("arith_term1")

///|
/// `arith_term1`
pub fn arith_term1() -> @kernel.Thm {
  arith_term1_c.get()
}

///|
let arith_term1_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ARITH_TERM1")

///|
/// `ARITH_TERM1`
pub fn arith_term1_v1() -> @kernel.Thm {
  arith_term1_v1_c.get()
}

///|
/// arith_term1, ARITH_TERM1
fn step_42() -> Unit raise {
  let (arith_term1, arith_term1_1) = @definability.objectify(@list.List([]))("arith_term1")(term1())
  arith_term1_c.set(arith_term1)
  arith_term1_v1_c.set(arith_term1_1)
}

///|
/// FV_TERM1
fn step_43() -> Unit raise {
  let t214 = @definability.fv_tac(@list.List([arith_term1(), @definability.fvt_pair(), @fol.fvt_numeral()]))
  fv_term1_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, FV(arith_term1(s, t)) == UNION(FVT(s), FVT(t))"), t214))
}

///|
let fv_term1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FV_TERM1")

///|
/// `FV_TERM1`
pub fn fv_term1() -> @kernel.Thm {
  fv_term1_c.get()
}

///|
let arith_term_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("arith_term")

///|
/// `arith_term`
pub fn arith_term() -> @kernel.Thm {
  arith_term_c.get()
}

///|
let arith_term_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ARITH_TERM")

///|
/// `ARITH_TERM`
pub fn arith_term_v1() -> @kernel.Thm {
  arith_term_v1_c.get()
}

///|
/// arith_term, ARITH_TERM
fn step_44() -> Unit raise {
  let (arith_term, arith_term_1) = @definability.objectify_rtc(arith_term1_v1())("arith_term")(term())
  arith_term_c.set(arith_term)
  arith_term_v1_c.set(arith_term_1)
}

///|
/// FV_TERM
fn step_45() -> Unit raise {
  let t215 = @definability.fv_tac(@list.List([arith_term(), @definability.fv_rtc(), fv_term1(), @definability.fvt_pair(), @fol.fvt_numeral()]))
  fv_term_c.set(@tactics.prove(@term_syntax.parse_term("∀ t : Term, FV(arith_term(t)) == FVT(t)"), t215))
}

///|
let fv_term_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FV_TERM")

///|
/// `FV_TERM`
pub fn fv_term() -> @kernel.Thm {
  fv_term_c.get()
}

///|
let arith_form1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("arith_form1")

///|
/// `arith_form1`
pub fn arith_form1() -> @kernel.Thm {
  arith_form1_c.get()
}

///|
let arith_form1_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ARITH_FORM1")

///|
/// `ARITH_FORM1`
pub fn arith_form1_v1() -> @kernel.Thm {
  arith_form1_v1_c.get()
}

///|
/// arith_form1, ARITH_FORM1
fn step_46() -> Unit raise {
  let (arith_form1, arith_form1_1) = @definability.objectify(@list.List([arith_term_v1()]))("arith_form1")(form1())
  arith_form1_c.set(arith_form1)
  arith_form1_v1_c.set(arith_form1_1)
}

///|
/// FV_FORM1
fn step_47() -> Unit raise {
  let t216 = @definability.fv_tac(@list.List([arith_form1(), fv_term(), @definability.fvt_pair(), @fol.fvt_numeral()]))
  fv_form1_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, FV(arith_form1(s, t)) == UNION(FVT(s), FVT(t))"), t216))
}

///|
let fv_form1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FV_FORM1")

///|
/// `FV_FORM1`
pub fn fv_form1() -> @kernel.Thm {
  fv_form1_c.get()
}

///|
let arith_form_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("arith_form")

///|
/// `arith_form`
pub fn arith_form() -> @kernel.Thm {
  arith_form_c.get()
}

///|
let arith_form_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ARITH_FORM")

///|
/// `ARITH_FORM`
pub fn arith_form_v1() -> @kernel.Thm {
  arith_form_v1_c.get()
}

///|
/// arith_form, ARITH_FORM
fn step_48() -> Unit raise {
  let (arith_form, arith_form_1) = @definability.objectify_rtc(arith_form1_v1())("arith_form")(form())
  arith_form_c.set(arith_form)
  arith_form_v1_c.set(arith_form_1)
}

///|
/// FV_FORM
fn step_49() -> Unit raise {
  let t217 = @definability.fv_tac(@list.List([arith_form(), @definability.fv_rtc(), fv_form1(), @definability.fvt_pair(), @fol.fvt_numeral()]))
  fv_form_c.set(@tactics.prove(@term_syntax.parse_term("∀ t : Term, FV(arith_form(t)) == FVT(t)"), t217))
}

///|
let fv_form_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FV_FORM")

///|
/// `FV_FORM`
pub fn fv_form() -> @kernel.Thm {
  fv_form_c.get()
}

///|
let arith_freeterm1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("arith_freeterm1")

///|
/// `arith_freeterm1`
pub fn arith_freeterm1() -> @kernel.Thm {
  arith_freeterm1_c.get()
}

///|
let arith_freeterm1_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ARITH_FREETERM1")

///|
/// `ARITH_FREETERM1`
pub fn arith_freeterm1_v1() -> @kernel.Thm {
  arith_freeterm1_v1_c.get()
}

///|
/// arith_freeterm1, ARITH_FREETERM1
fn step_50() -> Unit raise {
  let (arith_freeterm1, arith_freeterm1_1) = @definability.objectify(@list.List([]))("arith_freeterm1")(freeterm1())
  arith_freeterm1_c.set(arith_freeterm1)
  arith_freeterm1_v1_c.set(arith_freeterm1_1)
}

///|
/// FV_FREETERM1
fn step_51() -> Unit raise {
  let t218 = @definability.fv_tac(@list.List([arith_freeterm1(), @definability.fvt_pair(), @fol.fvt_numeral()]))
  fv_freeterm1_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, ∀ u : Term, FV(arith_freeterm1(s, t, u)) == UNION(FVT(s), UNION(FVT(t), FVT(u)))"), t218))
}

///|
let fv_freeterm1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FV_FREETERM1")

///|
/// `FV_FREETERM1`
pub fn fv_freeterm1() -> @kernel.Thm {
  fv_freeterm1_c.get()
}

///|
let arith_freeterm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("arith_freeterm")

///|
/// `arith_freeterm`
pub fn arith_freeterm() -> @kernel.Thm {
  arith_freeterm_c.get()
}

///|
let arith_freeterm_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ARITH_FREETERM")

///|
/// `ARITH_FREETERM`
pub fn arith_freeterm_v1() -> @kernel.Thm {
  arith_freeterm_v1_c.get()
}

///|
/// arith_freeterm, ARITH_FREETERM
fn step_52() -> Unit raise {
  let (arith_freeterm, arith_freeterm_1) = @definability.objectify_rtcp(arith_freeterm1_v1())("arith_freeterm")(freeterm())
  arith_freeterm_c.set(arith_freeterm)
  arith_freeterm_v1_c.set(arith_freeterm_1)
}

///|
/// FV_FREETERM
fn step_53() -> Unit raise {
  let t219 = @definability.fv_tac(@list.List([arith_freeterm(), @definability.fv_rtcp(), fv_freeterm1(), @definability.fvt_pair(), @fol.fvt_numeral()]))
  fv_freeterm_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, FV(arith_freeterm(s, t)) == UNION(FVT(s), FVT(t))"), t219))
}

///|
let fv_freeterm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FV_FREETERM")

///|
/// `FV_FREETERM`
pub fn fv_freeterm() -> @kernel.Thm {
  fv_freeterm_c.get()
}

///|
let arith_freeform1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("arith_freeform1")

///|
/// `arith_freeform1`
pub fn arith_freeform1() -> @kernel.Thm {
  arith_freeform1_c.get()
}

///|
let arith_freeform1_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ARITH_FREEFORM1")

///|
/// `ARITH_FREEFORM1`
pub fn arith_freeform1_v1() -> @kernel.Thm {
  arith_freeform1_v1_c.get()
}

///|
/// arith_freeform1, ARITH_FREEFORM1
fn step_54() -> Unit raise {
  let (arith_freeform1, arith_freeform1_1) = @definability.objectify(@list.List([arith_freeterm_v1(), arith_form_v1()]))("arith_freeform1")(freeform1())
  arith_freeform1_c.set(arith_freeform1)
  arith_freeform1_v1_c.set(arith_freeform1_1)
}

///|
/// FV_FREEFORM1
fn step_55() -> Unit raise {
  let t220 = @definability.fv_tac(@list.List([arith_freeform1(), fv_freeterm(), fv_form(), @definability.fvt_pair(), @fol.fvt_numeral()]))
  fv_freeform1_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, ∀ u : Term, FV(arith_freeform1(s, t, u)) == UNION(FVT(s), UNION(FVT(t), FVT(u)))"), t220))
}

///|
let fv_freeform1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FV_FREEFORM1")

///|
/// `FV_FREEFORM1`
pub fn fv_freeform1() -> @kernel.Thm {
  fv_freeform1_c.get()
}

///|
let arith_freeform_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("arith_freeform")

///|
/// `arith_freeform`
pub fn arith_freeform() -> @kernel.Thm {
  arith_freeform_c.get()
}

///|
let arith_freeform_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ARITH_FREEFORM")

///|
/// `ARITH_FREEFORM`
pub fn arith_freeform_v1() -> @kernel.Thm {
  arith_freeform_v1_c.get()
}

///|
/// arith_freeform, ARITH_FREEFORM
fn step_56() -> Unit raise {
  let (arith_freeform, arith_freeform_1) = @definability.objectify_rtcp(arith_freeform1_v1())("arith_freeform")(freeform())
  arith_freeform_c.set(arith_freeform)
  arith_freeform_v1_c.set(arith_freeform_1)
}

///|
/// FV_FREEFORM
fn step_57() -> Unit raise {
  let t221 = @definability.fv_tac(@list.List([arith_freeform(), @definability.fv_rtcp(), fv_freeform1(), @definability.fvt_pair(), @fol.fvt_numeral()]))
  fv_freeform_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, FV(arith_freeform(s, t)) == UNION(FVT(s), FVT(t))"), t221))
}

///|
let fv_freeform_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FV_FREEFORM")

///|
/// `FV_FREEFORM`
pub fn fv_freeform() -> @kernel.Thm {
  fv_freeform_c.get()
}

///|
let arith_axiom_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("arith_axiom")

///|
/// `arith_axiom`
pub fn arith_axiom() -> @kernel.Thm {
  arith_axiom_c.get()
}

///|
let arith_axiom_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ARITH_AXIOM")

///|
/// `ARITH_AXIOM`
pub fn arith_axiom_v1() -> @kernel.Thm {
  arith_axiom_v1_c.get()
}

///|
/// arith_axiom, ARITH_AXIOM
fn step_58() -> Unit raise {
  let (arith_axiom, arith_axiom_1) = @definability.objectify(@list.List([arith_form_v1(), arith_freeform_v1(), arith_freeterm_v1(), arith_term_v1()]))("arith_axiom")(axiom())
  arith_axiom_c.set(arith_axiom)
  arith_axiom_v1_c.set(arith_axiom_1)
}

///|
/// FV_AXIOM
fn step_59() -> Unit raise {
  let t222 = @definability.fv_tac(@list.List([arith_axiom(), fv_freeterm(), fv_freeform(), fv_term(), fv_form(), @definability.fvt_pair(), @fol.fvt_numeral()]))
  fv_axiom_c.set(@tactics.prove(@term_syntax.parse_term("∀ t : Term, FV(arith_axiom(t)) == FVT(t)"), t222))
}

///|
let fv_axiom_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FV_AXIOM")

///|
/// `FV_AXIOM`
pub fn fv_axiom() -> @kernel.Thm {
  fv_axiom_c.get()
}

///|
let arith_prov1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("arith_prov1")

///|
/// `arith_prov1`
pub fn arith_prov1() -> @kernel.Thm {
  arith_prov1_c.get()
}

///|
let arith_prov1_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ARITH_PROV1")

///|
/// `ARITH_PROV1`
pub fn arith_prov1_v1() -> @kernel.Thm {
  arith_prov1_v1_c.get()
}

///|
/// arith_prov1, ARITH_PROV1
fn step_60() -> Unit raise {
  let prov1_p = @simp.rewrite_rule(@list.List([@sets.in_()]))(prov1())
  let (arith_prov1, arith_prov1_1) = @definability.objectify(@list.List([@kernel.assume_rule(@term_syntax.parse_term("∀ v : (Num) -> Num, ∀ n : Term, holds(v, (A : (Term) -> Form)(n)) == (Ax : (Num) -> Bool)(termval(v, n))")), arith_axiom_v1()]))("arith_prov1")(prov1_p)
  arith_prov1_c.set(arith_prov1)
  arith_prov1_v1_c.set(arith_prov1_1)
}

///|
/// ARITH_PROV1
fn step_61() -> Unit raise {
  let t225 = @simp.rewrite_tac(@list.List([prov1(), @sets.in_()]))
  let t224 = @simp.asm_rewrite_tac(@list.List([@fol.termval(), @fol.valmod(), @trivia.o_thm(), @calc_num.arith_eq(), @definability.arith_pair_v1(), @fol.termval_numeral(), arith_axiom_v1()]))
  let t223 = @tactics.repeat_tac(@tactics.strip_tac)
  let t226 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([arith_prov1(), @fol.holds(), @fol.holds_formsubst()])), t223), t224), t225)
  arith_prov1_v2_c.set(@tactics.prove(@term_syntax.parse_term("(∀ v : (Num) -> Num, ∀ t : Term, holds(v, (A : (Term) -> Form)(t)) == (Ax : (Num) -> Bool)(termval(v, t))) → (∀ v : (Num) -> Num, ∀ s : Term, ∀ t : Term, holds(v, arith_prov1(A, s, t)) == PROV1(Ax, termval(v, s), termval(v, t)))"), t226))
}

///|
let arith_prov1_v2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ARITH_PROV1")

///|
/// `ARITH_PROV1`
pub fn arith_prov1_v2() -> @kernel.Thm {
  arith_prov1_v2_c.get()
}

///|
/// FV_PROV1
fn step_62() -> Unit raise {
  let t227 = @definability.fv_tac(@list.List([arith_prov1(), fv_axiom(), @fol.fvt_numeral(), @definability.fvt_pair()]))
  fv_prov1_c.set(@tactics.prove(@term_syntax.parse_term("(∀ t : Term, FV((A : (Term) -> Form)(t)) == FVT(t)) → (∀ s : Term, ∀ t : Term, FV(arith_prov1(A, s, t)) == UNION(FVT(s), FVT(t)))"), t227))
}

///|
let fv_prov1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FV_PROV1")

///|
/// `FV_PROV1`
pub fn fv_prov1() -> @kernel.Thm {
  fv_prov1_c.get()
}

///|
/// arith_prov
fn step_63() -> Unit raise {
  arith_prov_c.set(@pair.new_definition(@term_syntax.parse_term("(arith_prov : ((Term) -> Form, Term) -> Form)((A : (Term) -> Form), (n : Term)) == formsubst(op_bar_minus_gt(0, n, V), arith_rtc(arith_prov1(A), numeral(0), arith_pair(V(0), numeral(0))))")))
}

///|
let arith_prov_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("arith_prov")

///|
/// `arith_prov`
pub fn arith_prov() -> @kernel.Thm {
  arith_prov_c.get()
}

///|
/// ARITH_PROV
fn step_64() -> Unit raise {
  let t243 = @simp.rewrite_tac(@list.List([prov()]))
  let t242 = @simp.rewrite_tac(@list.List([@fol.termval(), @fol.valmod(), @trivia.o_def(), @fol.termval_numeral(), @definability.arith_pair_v1()]))
  let t241 = @simp.asm_rewrite_tac(@list.List([arith_prov(), @fol.holds_formsubst()]))
  let t240 = @tactics.conv_tac(@equal.top_depth_conv(@class.eta_conv))
  let t237 = @drule.match_mp(@definability.arith_rtc_v1())
  let t239 = @tactics.disch_then(fn(x238 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x234 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s235 = @tactics.mp_tac(x234)
      fn(x236 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s235(x236)
      }
    })(t237(x238))
  })
  let t231 = @drule.match_mp(arith_prov1_v2())
  let t233 = @tactics.disch_then(fn(x232 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x228 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s229 = @tactics.mp_tac(x228)
      fn(x230 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s229(x230)
      }
    })(t231(x232))
  })
  let t244 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t233), t239), t240), @tactics.disch_tac), t241), t242), t243)
  arith_prov_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ Ax : (Num) -> Bool, ∀ A : (Term) -> Form, (∀ v : (Num) -> Num, ∀ t : Term, holds(v, A(t)) == Ax(termval(v, t))) → (∀ v : (Num) -> Num, ∀ n : Term, holds(v, arith_prov(A, n)) == PROV(Ax, termval(v, n)))"), t244))
}

///|
let arith_prov_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ARITH_PROV")

///|
/// `ARITH_PROV`
pub fn arith_prov_v1() -> @kernel.Thm {
  arith_prov_v1_c.get()
}

///|
/// FV_PROV
fn step_65() -> Unit raise {
  let t245 = @definability.fv_tac(@list.List([arith_prov(), fv_prov1(), @definability.fv_rtc(), @fol.fvt_numeral(), @definability.fvt_pair()]))
  fv_prov_c.set(@tactics.prove(@term_syntax.parse_term("(∀ t : Term, FV((A : (Term) -> Form)(t)) == FVT(t)) → (∀ t : Term, FV(arith_prov(A, t)) == FVT(t))"), t245))
}

///|
let fv_prov_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FV_PROV")

///|
/// `FV_PROV`
pub fn fv_prov() -> @kernel.Thm {
  fv_prov_c.get()
}

///|
/// PROV_DEFINABLE
fn step_66() -> Unit raise {
  let t257 = @meson.meson_tac(@list.List([]))
  let t256 = @simp.asm_rewrite_tac(@list.List([@fol.termval()]))
  let t255 = @tactics.exists_tac(@term_syntax.parse_term("arith_prov((t : Term) => formsubst(op_bar_minus_gt((x : Num), t, V), (A : Form)), V(x))"))
  let t254 = @simp.rewrite_tac(@list.List([prov_thm_strong()]))
  let t252 = @simp.rewrite_tac(@list.List([@trivia.o_thm(), @fol.valmod_basic(), @sets.image(), @sets.in_elim_thm()]))
  let t253 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@fol.holds_formsubst()])), t252), @tactics.all_tac])
  let t251 = @simp.rewrite_tac(@list.List([]))
  let t249 = @term_syntax.parse_term("(t : Term) => formsubst(op_bar_minus_gt((x : Num), t, V), (A : Form))")
  let t250 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("IMAGE(gform, (Ax : (Form) -> Bool))"), t249]), arith_prov_v1()))
  let t246 = @term_syntax.parse_term("(x : Num)")
  let t248 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(A : Form)"))((x247 : @kernel.Thm) => @tactics.x_choose_tac(t246, x247)))
  let t258 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@tarski.definable(), @sets.in_elim_thm()]))), t248), t250), t251), @tactics.ants_tac), t253), t254), @tactics.disch_tac), t255), t256), t257)
  prov_definable_c.set(@tactics.prove(@term_syntax.parse_term("∀ Ax : (Form) -> Bool, definable({gform((p : Form)) | IN(p, Ax)}) → definable({gform((p : Form)) | op_bar_minus_minus(Ax, p)})"), t258))
}

///|
let prov_definable_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROV_DEFINABLE")

///|
/// `PROV_DEFINABLE`
pub fn prov_definable() -> @kernel.Thm {
  prov_definable_c.get()
}

///|
/// GODEL_CRUDE
fn step_67() -> Unit raise {
  let t267 = @simp.simp_tac(@list.List([@class.not_exists_thm()]))
  let t266 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(!(c : Bool) → (a : Bool) == (b : Bool)) → a → !b → c")))
  let t263 = @drule.match_mp(prov_definable())
  let t265 = @tactics.first_x_assum(fn(x264 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x260 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s261 = @tactics.mp_tac(x260)
      fn(x262 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s261(x262)
      }
    })(t263(x264))
  })
  let t259 = @tactics.mp_tac(@tarski.tarski_theorem())
  let t268 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t259), t265), t266), t267)
  godel_crude_c.set(@tactics.prove(@term_syntax.parse_term("∀ Ax : (Form) -> Bool, definable({gform((p : Form)) | IN(p, Ax)}) → (∃ p : Form, !(arithtrue(p) == op_bar_minus_minus(Ax, p)))"), t268))
}

///|
let godel_crude_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GODEL_CRUDE")

///|
/// `GODEL_CRUDE`
pub fn godel_crude() -> @kernel.Thm {
  godel_crude_c.get()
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
