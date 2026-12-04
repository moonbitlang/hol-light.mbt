// Translated from upstream Logic/canon.ml; edit this file directly.

///|
let terms_rules_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("terms_RULES")

///|
/// `terms_RULES`
pub fn terms_rules() -> @kernel.Thm {
  terms_rules_c.get()
}

///|
let terms_induct_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("terms_INDUCT")

///|
/// `terms_INDUCT`
pub fn terms_induct() -> @kernel.Thm {
  terms_induct_c.get()
}

///|
let terms_cases_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("terms_CASES")

///|
/// `terms_CASES`
pub fn terms_cases() -> @kernel.Thm {
  terms_cases_c.get()
}

///|
/// terms_RULES, terms_INDUCT, terms_CASES
fn step_1() -> Unit raise {
  let (terms_rules, terms_induct, terms_cases) = @ind_defs.new_inductive_definition(@term_syntax.parse_term("(∀ x : Num, (terms : (((Num, Num)) -> Bool, Term) -> Bool)((fns : ((Num, Num)) -> Bool), V(x))) && (∀ f : Num, ∀ l : List[Term], IN((f, LENGTH(l)), fns) && ALL(terms(fns), l) → terms(fns, Fn(f, l)))"))
  terms_rules_c.set(terms_rules)
  terms_induct_c.set(terms_induct)
  terms_cases_c.set(terms_cases)
}

///|
/// STUPID_CANONDOM_LEMMA
fn step_2() -> Unit raise {
  let t1 = @sets.set_tac(@list.List([]))
  let lemma0 = @tactics.prove(@term_syntax.parse_term("SUBSET((a : (_) -> Bool), (s : (_) -> Bool)) && SUBSET((b : (_) -> Bool), s) → SUBSET(UNION(a, b), s)"), t1)
  let t2 = @sets.set_tac(@list.List([]))
  let lemma1 = @tactics.prove(@term_syntax.parse_term("IN((a : _), (s : (_) -> Bool)) && SUBSET((b : (_) -> Bool), s) → SUBSET(INSERT(a, b), s)"), t2)
  let t5 = @meson.asm_meson_tac(@list.List([]))
  let t4 = @tactics.match_mp_tac(lemma0)
  let t3 = @tactics.repeat_tac(@tactics.strip_tac)
  let t6 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@lists.list_induct_tac, @simp.rewrite_tac(@list.List([@lists.all(), @fol.list_union(), @sets.empty_subset()]))), t3), t4), t5)
  let lemma2 = @tactics.prove(@term_syntax.parse_term("∀ l : List[(_) -> Bool], ALL((x : (_) -> Bool) => SUBSET(x, (s : (_) -> Bool)), l) → SUBSET(LIST_UNION(l), s)"), t6)
  let t13 = @simp.asm_rewrite_tac(@list.List([@lists.all_map(), @trivia.o_def()]))
  let t12 = @tactics.match_mp_tac(lemma2)
  let t11 = @simp.asm_rewrite_tac(@list.List([]))
  let t10 = @tactics.match_mp_tac(lemma1)
  let t9 = @tactics.repeat_tac(@tactics.strip_tac)
  let t8 = @simp.rewrite_tac(@list.List([@fol.functions_term(), @sets.empty_subset()]))
  let t7 = @tactics.match_mp_tac(terms_induct())
  let t14 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_()])), t7), t8), t9), t10), t11), t12), t13)
  stupid_canondom_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ t : Term, IN(t, terms(FST((L : (((Num, Num)) -> Bool, _))))) → SUBSET(functions_term(t), FST(L))"), t14))
}

///|
let stupid_canondom_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("STUPID_CANONDOM_LEMMA")

///|
/// `STUPID_CANONDOM_LEMMA`
pub fn stupid_canondom_lemma() -> @kernel.Thm {
  stupid_canondom_lemma_c.get()
}

///|
/// FINITE_SUBSET_INSTANCE
fn step_3() -> Unit raise {
  let t15 = @sets.set_tac(@list.List([]))
  let lemma = @tactics.prove(@term_syntax.parse_term("SUBSET(INSERT((a : _), (s : (_) -> Bool)), (t : (_) -> Bool)) == (IN(a, t) && SUBSET(s, t))"), t15)
  let t58 = @meson.meson_tac(@list.List([]))
  let t57 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_elim_thm(), @sets.in_insert()]))
  let t56 = @tactics.undisch_tac(@term_syntax.parse_term("IN((x : Form), {formsubst((v : (Num) -> Term), (p : Form)) | (P : ((Num) -> Term) -> Bool)(v) && IN(p, (s : (Form) -> Bool))})"))
  let t55 = @tactics.undisch_tac(@term_syntax.parse_term("SUBSET((s' : (Form) -> Bool), {formsubst((v : (Num) -> Term), (p : Form)) | (P : ((Num) -> Term) -> Bool)(v) && IN(p, (t0 : (Form) -> Bool))})"))
  let t53 = @term_syntax.parse_term("(q : Form)")
  let t54 = @tactics.spec_tac(@term_syntax.parse_term("select((p : Form) => ∃ v : (Num) -> Term, ((P : ((Num) -> Term) -> Bool)(v) && IN(p, (s : (Form) -> Bool))) && (x : Form) == formsubst(v, p))"), t53)
  let t52 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(v : (Num) -> Term)"))(fn(x49 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s50 = @tactics.mp_tac(x49)
    fn(x51 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s50(x51)
    }
  }))
  let t48 = @tactics.disch_then(fn(x47 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x44 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s45 = @tactics.mp_tac(x44)
      fn(x46 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s45(x46)
      }
    })(@class.select_rule(x47))
  })
  let t43 = @simp.once_rewrite_tac(@list.List([@theorems.swap_exists_thm()]))
  let t40 = @simp.rewrite_rule(@list.List([@sets.in_elim_thm()]))
  let t42 = @tactics.disch_then(fn(x41 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x37 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s38 = @tactics.mp_tac(x37)
      fn(x39 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s38(x39)
      }
    })(t40(x41))
  })
  let t34 = @simp.gen_rewrite_rule(fn(x33 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x33
  }, @list.List([@sets.in_()]))
  let t36 = @tactics.first_assum(fn(x35 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x30 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s31 = @tactics.mp_tac(x30)
      fn(x32 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s31(x32)
      }
    })(t34(x35))
  })
  let t29 = @simp.asm_rewrite_tac(@list.List([@sets.finite_insert(), lemma]))
  let t28 = @tactics.exists_tac(@term_syntax.parse_term("INSERT(select((p : Form) => ∃ v : (Num) -> Term, ((P : ((Num) -> Term) -> Bool)(v) && IN(p, (s : (Form) -> Bool))) && (x : Form) == formsubst(v, p)), (t0 : (Form) -> Bool))"))
  let t27 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(t0 : (Form) -> Bool)"))(@tactics.strip_assume_tac))
  let t26 = @tactics.disch_then(fn(x19 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x19
    let t24 = @bool.conjunct2(th)
    let t25 = @tactics.ante_res_then(fn(x21 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s22 = @tactics.mp_tac(x21)
      fn(x23 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s22(x23)
      }
    })(t24)
    @tactics.then_tac(@tactics.strip_assume_tac(th), t25)
  })
  let t18 = @simp.rewrite_tac(@list.List([lemma]))
  let t59 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t18), t26), t27), t28), t29), t36), t42), t43), t48), t52), t54), t55), t56), t57), t58)
  let t17 = @simp.rewrite_tac(@list.List([@sets.finite_rules(), @sets.empty_subset()]))
  let t16 = @tactics.exists_tac(@term_syntax.parse_term("({} : (Form) -> Bool)"))
  let t60 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.empty_subset()])), t16), t17), t59])
  let t61 = @tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@sets.finite_induct()), @tactics.conj_tac), t60)
  finite_subset_instance_c.set(@tactics.prove(@term_syntax.parse_term("∀ t' : (Form) -> Bool, FINITE(t') → SUBSET(t', {formsubst((v : (Num) -> Term), (p : Form)) | (P : ((Num) -> Term) -> Bool)(v) && IN(p, (s : (Form) -> Bool))}) → (∃ t : (Form) -> Bool, FINITE(t) && SUBSET(t, s) && SUBSET(t', {formsubst((v : (Num) -> Term), (p : Form)) | P(v) && IN(p, t)}))"), t61))
}

///|
let finite_subset_instance_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FINITE_SUBSET_INSTANCE")

///|
/// `FINITE_SUBSET_INSTANCE`
pub fn finite_subset_instance() -> @kernel.Thm {
  finite_subset_instance_c.get()
}

///|
/// FINITE_SUBSET_SKOLEM
fn step_4() -> Unit raise {
  let t62 = @sets.set_tac(@list.List([]))
  let lemma = @tactics.prove(@term_syntax.parse_term("SUBSET(INSERT((a : _), (s : (_) -> Bool)), (t : (_) -> Bool)) == (IN(a, t) && SUBSET(s, t))"), t62)
  let t63 = @sets.set_tac(@list.List([]))
  let t64 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_elim_thm(), @sets.in_insert()])), t63)
  let lemma2 = @tactics.prove(@term_syntax.parse_term("{SKOLEM((p : Form)) | IN(p, INSERT((x : Form), (s : (Form) -> Bool)))} == INSERT(SKOLEM(x), {SKOLEM((p : Form)) | IN(p, s)})"), t64)
  let t105 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x104 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x101 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s102 = @tactics.subst_all_tac(x101)
      fn(x103 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s102(x103)
      }
    })(@equal.sym(x104))
  }))
  let t100 = @simp.asm_rewrite_tac(@list.List([lemma2]))
  let t99 = @tactics.disch_then(fn(x98 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x95 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s96 = @tactics.mp_tac(x95)
      fn(x97 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s96(x97)
      }
    })(@class.select_rule(x98))
  })
  let t92 = @simp.rewrite_rule(@list.List([@sets.in_elim_thm()]))
  let t94 = @tactics.disch_then(fn(x93 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x89 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s90 = @tactics.mp_tac(x89)
      fn(x91 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s90(x91)
      }
    })(t92(x93))
  })
  let t86 = @simp.gen_rewrite_rule(fn(x85 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x85
  }, @list.List([@sets.in_()]))
  let t88 = @tactics.first_assum(fn(x87 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x82 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s83 = @tactics.mp_tac(x82)
      fn(x84 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s83(x84)
      }
    })(t86(x87))
  })
  let t81 = @simp.asm_rewrite_tac(@list.List([@sets.finite_insert(), lemma]))
  let t80 = @tactics.exists_tac(@term_syntax.parse_term("INSERT(select((p : Form) => IN(p, (s : (Form) -> Bool)) && (x : Form) == SKOLEM(p)), (t0 : (Form) -> Bool))"))
  let t79 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(t0 : (Form) -> Bool)"))(@tactics.strip_assume_tac))
  let t78 = @tactics.disch_then(fn(x71 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x71
    let t76 = @bool.conjunct2(th)
    let t77 = @tactics.ante_res_then(fn(x73 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s74 = @tactics.mp_tac(x73)
      fn(x75 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s74(x75)
      }
    })(t76)
    @tactics.then_tac(@tactics.strip_assume_tac(th), t77)
  })
  let t70 = @simp.rewrite_tac(@list.List([lemma]))
  let t69 = @tactics.repeat_tac(@tactics.gen_tac)
  let t67 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_elim_thm(), @sets.not_in_empty()]))
  let t66 = @simp.rewrite_tac(@list.List([@sets.finite_rules(), @sets.empty_subset(), @sets.not_in_empty()]))
  let t65 = @tactics.exists_tac(@term_syntax.parse_term("({} : (Form) -> Bool)"))
  let t68 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.empty_subset()])), t65), t66), t67), @tactics.all_tac])
  let t106 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@sets.finite_induct())), @tactics.conj_tac), t68), t69), @tactics.disch_tac), t70), t78), t79), t80), t81), t88), t94), t99), @tactics.strip_tac), t100), t105), @tactics.refl_tac)
  finite_subset_skolem_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (Form) -> Bool, ∀ u : (Form) -> Bool, FINITE(u) → SUBSET(u, {SKOLEM((p : Form)) | IN(p, s)}) → (∃ t : (Form) -> Bool, FINITE(t) && SUBSET(t, s) && u == {SKOLEM((p : Form)) | IN(p, t)})"), t106))
}

///|
let finite_subset_skolem_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FINITE_SUBSET_SKOLEM")

///|
/// `FINITE_SUBSET_SKOLEM`
pub fn finite_subset_skolem() -> @kernel.Thm {
  finite_subset_skolem_c.get()
}

///|
/// VALUATION_EXISTS
fn step_5() -> Unit raise {
  let t111 = @simp.asm_rewrite_tac(@list.List([@fol.valuation()]))
  let t110 = @tactics.exists_tac(@term_syntax.parse_term("(x : Num) => (a : A)"))
  let t107 = @term_syntax.parse_term("(a : A)")
  let t109 = @tactics.disch_then((x108 : @kernel.Thm) => @tactics.x_choose_tac(t107, x108))
  let t112 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@equal.gsym(@sets.member_not_empty())]))), t109), t110), t111)
  valuation_exists_c.set(@tactics.prove(@term_syntax.parse_term("∀ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), !(Dom(M) == {}) → (∃ v : (Num) -> A, valuation(M, v))"), t112))
}

///|
let valuation_exists_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("VALUATION_EXISTS")

///|
/// `VALUATION_EXISTS`
pub fn valuation_exists() -> @kernel.Thm {
  valuation_exists_c.get()
}

///|
/// HOLDS_ITLIST_EXISTS
fn step_6() -> Unit raise {
  let t128 = @meson.meson_tac(@list.List([]))
  let t127 = @simp.rewrite_tac(@list.List([@lists.all(), @nums.suc_inj(), @lists.hd(), @lists.tl()]))
  let t126 = @simp.rewrite_tac(@list.List([@lists.length(), @nums.not_suc()]))
  let t129 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.left_imp_exists_thm()])), @lists.list_induct_tac), t126), t127), t128)
  let t125 = @simp.asm_rewrite_tac(@list.List([@lists.all(), @lists.tl(), @lists.hd(), @lists.length()]))
  let t124 = @tactics.exists_tac(@term_syntax.parse_term("CONS((a : A), (as_ : List[A]))"))
  let t123 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(as_ : List[A])"))(@tactics.strip_assume_tac))
  let t122 = @tactics.conjuncts_then2(fn(x116 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s117 = @tactics.assume_tac(x116)
    fn(x118 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s117(x118)
    }
  }, fn(x119 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s120 = @tactics.mp_tac(x119)
    fn(x121 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s120(x121)
    }
  })
  let t130 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(a : A)"))(t122)), t123), t124), t125), t129])
  let t114 = @simp.rewrite_tac(@list.List([@lists.itlist_extra(), @sets.in_()]))
  let t115 = @list.List([@meson.meson_tac(@list.List([@lists.all(), @lists.length()])), t114])
  let t113 = @simp.asm_rewrite_tac(@list.List([@fol.holds_v1(), @lists.length(), @lists.itlist(), @lists.map2_def(), @lists.hd(), @lists.tl(), @lists.reverse(), @lists.append()]))
  let t131 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @lists.list_induct_tac), t113), t115), @tactics.gen_tac), @tactics.eq_tac), t130)
  holds_itlist_exists_c.set(@tactics.prove(@term_syntax.parse_term("∀ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), ∀ xs : List[Num], ∀ v : (Num) -> A, holds(M, v, ITLIST(op_q_q, xs, (p : Form))) == (∃ as_ : List[A], LENGTH(as_) == LENGTH(xs) && ALL(Dom(M), as_) && holds(M, ITLIST(valmod, REVERSE(MAP2((x : Num) => (a : A) => (x, a), xs, as_)), v), p))"), t131))
}

///|
let holds_itlist_exists_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("HOLDS_ITLIST_EXISTS")

///|
/// `HOLDS_ITLIST_EXISTS`
pub fn holds_itlist_exists() -> @kernel.Thm {
  holds_itlist_exists_c.get()
}

///|
/// canonical
fn step_7() -> Unit raise {
  canonical_c.set(@pair.new_definition(@term_syntax.parse_term("(canonical : ((((Num, Num)) -> Bool, ((Num, Num)) -> Bool), ((Term) -> Bool, (Num, List[Term]) -> Term, (Num, List[Term]) -> Bool)) -> Bool)((L : (((Num, Num)) -> Bool, ((Num, Num)) -> Bool)), (M : ((Term) -> Bool, (Num, List[Term]) -> Term, (Num, List[Term]) -> Bool))) == (Dom(M) == terms(FST(L)) && (∀ f : Num, Fun(M, f) == Fn(f)))")))
}

///|
let canonical_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("canonical")

///|
/// `canonical`
pub fn canonical() -> @kernel.Thm {
  canonical_c.get()
}

///|
/// prop_of_model
fn step_8() -> Unit raise {
  prop_of_model_c.set(@pair.new_definition(@term_syntax.parse_term("(prop_of_model : (((_) -> Bool, (Num, List[_]) -> _, (Num, List[_]) -> Bool), (Num) -> _, Form) -> Bool)((M : ((_) -> Bool, (Num, List[_]) -> _, (Num, List[_]) -> Bool)), (v : (Num) -> _), Atom((p : Num), (l : List[Term]))) == holds(M, v, Atom(p, l))")))
}

///|
let prop_of_model_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("prop_of_model")

///|
/// `prop_of_model`
pub fn prop_of_model() -> @kernel.Thm {
  prop_of_model_c.get()
}

///|
/// canon_of_prop
fn step_9() -> Unit raise {
  canon_of_prop_c.set(@pair.new_definition(@term_syntax.parse_term("(canon_of_prop : ((((Num, Num)) -> Bool, ((Num, Num)) -> Bool), (Form) -> Bool) -> ((Term) -> Bool, (Num, List[Term]) -> Term, (Num, List[Term]) -> Bool))((L : (((Num, Num)) -> Bool, ((Num, Num)) -> Bool)), (d : (Form) -> Bool)) == (terms(FST(L)), Fn, (p : Num) => (l : List[Term]) => d(Atom(p, l)))")))
}

///|
let canon_of_prop_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("canon_of_prop")

///|
/// `canon_of_prop`
pub fn canon_of_prop() -> @kernel.Thm {
  canon_of_prop_c.get()
}

///|
/// PHOLDS_PROP_OF_MODEL
fn step_10() -> Unit raise {
  let t136 = @tactics.disch_then(@tactics.conjuncts_then(@tactics.ante_res_then(fn(x133 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s134 = @tactics.subst1_tac(x133)
    fn(x135 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s134(x135)
    }
  })))
  let t137 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t136), @tactics.refl_tac)
  let t138 = @list.List([@simp.rewrite_tac(@list.List([prop_of_model(), @fol.holds()])), t137])
  let t132 = @simp.rewrite_tac(@list.List([@prenex.qfree(), @fol.holds(), @fol_prop.pholds()]))
  let t139 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@fol.form_induction()), t132), @tactics.conj_tac), t138)
  pholds_prop_of_model_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, qfree(p) → pholds(prop_of_model((M : ((_) -> Bool, (Num, List[_]) -> _, (Num, List[_]) -> Bool)), (v : (Num) -> _)), p) == holds(M, v, p)"), t139))
}

///|
let pholds_prop_of_model_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PHOLDS_PROP_OF_MODEL")

///|
/// `PHOLDS_PROP_OF_MODEL`
pub fn pholds_prop_of_model() -> @kernel.Thm {
  pholds_prop_of_model_c.get()
}

///|
/// PROP_OF_CANON_OF_PROP
fn step_11() -> Unit raise {
  let t152 = @simp.asm_rewrite_tac(@list.List([]))
  let t151 = @tactics.match_mp_tac(@lists.map_eq_degen())
  let t150 = @tactics.repeat_tac(@tactics.strip_tac)
  let t149 = @simp.rewrite_tac(@list.List([@fol.termval(), @fol.fun_def()]))
  let t148 = @tactics.match_mp_tac(@fol.term_induct())
  let t146 = @term_syntax.parse_term("(t : Term)")
  let t147 = @tactics.spec_tac(@term_syntax.parse_term("(h : Term)"), t146)
  let t145 = @simp.asm_rewrite_tac(@list.List([@lists.all()]))
  let t143 = @term_syntax.parse_term("(l : List[Term])")
  let t144 = @tactics.spec_tac(@term_syntax.parse_term("(l : List[Term])"), t143)
  let t142 = @tactics.match_mp_tac(@lists.map_eq_degen())
  let t141 = @tactics.repeat_tac(@tactics.ap_term_tac)
  let t140 = @tactics.repeat_tac(@tactics.gen_tac)
  let t153 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([prop_of_model(), canon_of_prop(), @fol.holds(), @fol.pred_def()])), t140), t141), t142), t144), @lists.list_induct_tac), t145), t147), t148), t149), t150), @tactics.ap_term_tac), t151), t152)
  prop_of_canon_of_prop_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ l : List[Term], prop_of_model(canon_of_prop((L : (((Num, Num)) -> Bool, ((Num, Num)) -> Bool)), (d : (Form) -> Bool)), V, Atom(p, l)) == d(Atom(p, l))"), t153))
}

///|
let prop_of_canon_of_prop_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROP_OF_CANON_OF_PROP")

///|
/// `PROP_OF_CANON_OF_PROP`
pub fn prop_of_canon_of_prop() -> @kernel.Thm {
  prop_of_canon_of_prop_c.get()
}

///|
/// HOLDS_CANON_OF_PROP
fn step_12() -> Unit raise {
  let t165 = @tactics.disch_then(@tactics.conjuncts_then(@tactics.ante_res_then(fn(x162 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s163 = @tactics.subst1_tac(x162)
    fn(x164 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s163(x164)
    }
  })))
  let t161 = @tactics.repeat_tac(@tactics.gen_tac)
  let t160 = @simp.rewrite_tac(@list.List([@fol_prop.pholds(), @prenex.qfree(), prop_of_canon_of_prop()]))
  let t159 = @tactics.match_mp_tac(@fol.form_induction())
  let t157 = @term_syntax.parse_term("(p : Form)")
  let t158 = @tactics.spec_tac(@term_syntax.parse_term("(p : Form)"), t157)
  let t166 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then(fn(x154 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x154
    let t156 = @simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(pholds_prop_of_model())(th))]))
    @tactics.then_tac(@tactics.mp_tac(th), t156)
  })), t158), t159), t160), t161), @tactics.strip_tac), t165), @tactics.refl_tac)
  holds_canon_of_prop_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, qfree(p) → holds(canon_of_prop((L : (((Num, Num)) -> Bool, ((Num, Num)) -> Bool)), (d : (Form) -> Bool)), V, p) == pholds(d, p)"), t166))
}

///|
let holds_canon_of_prop_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("HOLDS_CANON_OF_PROP")

///|
/// `HOLDS_CANON_OF_PROP`
pub fn holds_canon_of_prop() -> @kernel.Thm {
  holds_canon_of_prop_c.get()
}

///|
/// HOLDS_CANON_OF_PROP_GENERAL
fn step_13() -> Unit raise {
  let t184 = @simp.simp_tac(@list.List([@equal.gsym(@fol.termsubst_termval()), @fol.fun_def()]))
  let t183 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm()]))
  let t182 = @simp.rewrite_tac(@list.List([@fol.pred_def()]))
  let t181 = @simp.rewrite_tac(@list.List([prop_of_model(), canon_of_prop(), @fol.holds()]))
  let t180 = @tactics.repeat_tac(@tactics.gen_tac)
  let t178 = @tactics.disch_then(@tactics.conjuncts_then(@tactics.ante_res_then(fn(x175 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s176 = @tactics.subst1_tac(x175)
    fn(x177 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s176(x177)
    }
  })))
  let t179 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t178), @tactics.refl_tac)])
  let t174 = @tactics.repeat_tac(@tactics.gen_tac)
  let t173 = @simp.rewrite_tac(@list.List([@fol.formsubst(), @fol_prop.pholds(), @prenex.qfree(), prop_of_canon_of_prop()]))
  let t172 = @tactics.match_mp_tac(@fol.form_induction())
  let t170 = @term_syntax.parse_term("(p : Form)")
  let t171 = @tactics.spec_tac(@term_syntax.parse_term("(p : Form)"), t170)
  let t185 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x167 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x167
    let t169 = @simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(pholds_prop_of_model())(th))]))
    @tactics.then_tac(@tactics.mp_tac(th), t169)
  }), t171), t172), t173), t174), @tactics.strip_tac), t179), t180), t181), t182), @tactics.ap_term_tac), @tactics.ap_term_tac), @tactics.ap_thm_tac), @tactics.ap_term_tac), t183), t184)
  holds_canon_of_prop_general_c.set(@tactics.prove(@term_syntax.parse_term("qfree((p : Form)) → holds(canon_of_prop((L : (((Num, Num)) -> Bool, ((Num, Num)) -> Bool)), (d : (Form) -> Bool)), (v : (Num) -> Term), p) == pholds(d, formsubst(v, p))"), t185))
}

///|
let holds_canon_of_prop_general_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("HOLDS_CANON_OF_PROP_GENERAL")

///|
/// `HOLDS_CANON_OF_PROP_GENERAL`
pub fn holds_canon_of_prop_general() -> @kernel.Thm {
  holds_canon_of_prop_general_c.get()
}

///|
/// CANONICAL_CANON_OF_PROP
fn step_14() -> Unit raise {
  let t186 = @simp.rewrite_tac(@list.List([canonical(), canon_of_prop(), @fol.dom_def(), @fol.fun_def(), @class.fun_eq_thm()]))
  canonical_canon_of_prop_c.set(@tactics.prove(@term_syntax.parse_term("∀ d : (Form) -> Bool, canonical((L : (((Num, Num)) -> Bool, ((Num, Num)) -> Bool)), canon_of_prop(L, d))"), t186))
}

///|
let canonical_canon_of_prop_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CANONICAL_CANON_OF_PROP")

///|
/// `CANONICAL_CANON_OF_PROP`
pub fn canonical_canon_of_prop() -> @kernel.Thm {
  canonical_canon_of_prop_c.get()
}

///|
/// INTERPRETATION_CANON_OF_PROP
fn step_15() -> Unit raise {
  let t187 = @meson.meson_tac(@list.List([terms_rules(), @sets.in_()]))
  let t188 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.forall_pair_thm(), @sets.in_(), @class.eta_ax(), @fol.interpretation(), canon_of_prop(), @fol.fun_def(), @fol.dom_def()])), t187)
  interpretation_canon_of_prop_c.set(@tactics.prove(@term_syntax.parse_term("∀ L : (((Num, Num)) -> Bool, ((Num, Num)) -> Bool), ∀ d : (Form) -> Bool, interpretation(L, canon_of_prop(L, d))"), t188))
}

///|
let interpretation_canon_of_prop_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("INTERPRETATION_CANON_OF_PROP")

///|
/// `INTERPRETATION_CANON_OF_PROP`
pub fn interpretation_canon_of_prop() -> @kernel.Thm {
  interpretation_canon_of_prop_c.get()
}

///|
/// PROP_VALID_IMP_FOL_VALID
fn step_16() -> Unit raise {
  let t189 = @meson.meson_tac(@list.List([pholds_prop_of_model()]))
  prop_valid_imp_fol_valid_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, qfree(p) && (∀ d : (Form) -> Bool, pholds(d, p)) → (∀ M : ((_) -> Bool, (Num, List[_]) -> _, (Num, List[_]) -> Bool), ∀ v : (Num) -> _, holds(M, v, p))"), t189))
}

///|
let prop_valid_imp_fol_valid_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROP_VALID_IMP_FOL_VALID")

///|
/// `PROP_VALID_IMP_FOL_VALID`
pub fn prop_valid_imp_fol_valid() -> @kernel.Thm {
  prop_valid_imp_fol_valid_c.get()
}

///|
/// FOL_VALID_IMP_PROP_VALID
fn step_17() -> Unit raise {
  let t190 = @meson.meson_tac(@list.List([canonical_canon_of_prop(), holds_canon_of_prop()]))
  fol_valid_imp_prop_valid_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, qfree(p) && (∀ C : ((Term) -> Bool, (Num, List[Term]) -> Term, (Num, List[Term]) -> Bool), ∀ v : (Num) -> Term, canonical(language({p}), C) → holds(C, v, p)) → (∀ d : (Form) -> Bool, pholds(d, p))"), t190))
}

///|
let fol_valid_imp_prop_valid_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FOL_VALID_IMP_PROP_VALID")

///|
/// `FOL_VALID_IMP_PROP_VALID`
pub fn fol_valid_imp_prop_valid() -> @kernel.Thm {
  fol_valid_imp_prop_valid_c.get()
}

///|
/// SATISFIES_PSATISFIES
fn step_18() -> Unit raise {
  let t191 = @meson.meson_tac(@list.List([pholds_prop_of_model()]))
  let t192 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.satisfies(), @fol_prop.psatisfies()])), t191)
  satisfies_psatisfies_c.set(@tactics.prove(@term_syntax.parse_term("(∀ p : Form, IN(p, (s : (Form) -> Bool)) → qfree(p)) && satisfies((M : ((_) -> Bool, (Num, List[_]) -> _, (Num, List[_]) -> Bool)), s) && valuation(M, (v : (Num) -> _)) → psatisfies(prop_of_model(M, v), s)"), t192))
}

///|
let satisfies_psatisfies_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SATISFIES_PSATISFIES")

///|
/// `SATISFIES_PSATISFIES`
pub fn satisfies_psatisfies() -> @kernel.Thm {
  satisfies_psatisfies_c.get()
}

///|
/// PSATISFIES_INSTANCES
fn step_19() -> Unit raise {
  let t226 = @simp.rewrite_tac(@list.List([canon_of_prop(), @fol.fun_def()]))
  let t225 = @tactics.match_mp_tac(@fol.termval_triv())
  let t223 = @term_syntax.parse_term("(t : Term)")
  let t224 = @tactics.spec_tac(@term_syntax.parse_term("(v : (Num) -> Term)((x : Num))"), t223)
  let t222 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm(), @trivia.o_thm()]))
  let t227 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.eq_imp()), @tactics.ap_thm_tac), @tactics.ap_term_tac), t222), @tactics.gen_tac), t224), t225), t226)
  let t221 = @meson.asm_meson_tac(@list.List([@sets.inter_empty(), @prenex.qfree_bv_empty()]))
  let t228 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.holds_formsubst()])), t221), t227])
  let t220 = @tactics.subgoal_then(@term_syntax.parse_term("holds(canon_of_prop((L : (((Num, Num)) -> Bool, ((Num, Num)) -> Bool)), (d : (Form) -> Bool)), V, formsubst((v : (Num) -> Term), (p : Form))) == holds(canon_of_prop(L, d), o(termval(canon_of_prop(L, d), V), v), p)"), fn(x217 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s218 = @tactics.subst1_tac(x217)
    fn(x219 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s218(x219)
    }
  })
  let t216 = @list.List([@meson.asm_meson_tac(@list.List([holds_canon_of_prop(), @prenex.qfree_formsubst()])), @tactics.all_tac])
  let t215 = @tactics.subgoal_then(@term_syntax.parse_term("holds(canon_of_prop((L : (((Num, Num)) -> Bool, ((Num, Num)) -> Bool)), (d : (Form) -> Bool)), V, formsubst((v : (Num) -> Term), (p : Form)))"), fn(x212 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s213 = @tactics.mp_tac(x212)
    fn(x214 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s213(x214)
    }
  })
  let t211 = @simp.asm_rewrite_tac(@list.List([]))
  let t205 = @term_syntax.parse_term("(p : Form)")
  let t206 = @term_syntax.parse_term("(v : (Num) -> Term)")
  let t207 = @list.List([@term_syntax.parse_term("formsubst((v : (Num) -> Term), (p : Form))"), t206, t205])
  let t210 = @tactics.first_x_assum(fn(x209 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x202 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s203 = @tactics.mp_tac(x202)
      fn(x204 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s203(x204)
      }
    })(((x208 : @kernel.Thm) => @bool.specl(t207, x208))(x209))
  })
  let t201 = @simp.gen_rewrite_tac(fn(x200 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x194 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s195 = @equal.land_conv(x194)
      fn(x196 : @kernel.Term) -> @kernel.Thm raise {
        s195(x196)
      }
    })((fn(x197 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s198 = @equal.top_depth_conv(x197)
      fn(x199 : @kernel.Term) -> @kernel.Thm raise {
        s198(x199)
      }
    })(x200))
  }, @list.List([canon_of_prop(), @fol.dom_def(), @fol.valuation()]))
  let t193 = @tactics.repeat_tac(@tactics.gen_tac)
  let t229 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.satisfies(), @fol_prop.psatisfies(), @sets.in_elim_thm(), @theorems.left_imp_exists_thm()])), @tactics.strip_tac), t193), t201), @tactics.strip_tac), t210), t211), @tactics.disch_tac), t215), t216), t220), t228)
  psatisfies_instances_c.set(@tactics.prove(@term_syntax.parse_term("(∀ p : Form, IN(p, (s : (Form) -> Bool)) → qfree(p)) && psatisfies((d : (Form) -> Bool), {formsubst((v : (Num) -> Term), (p : Form)) | (∀ x : Num, IN(v(x), terms(FST((L : (((Num, Num)) -> Bool, ((Num, Num)) -> Bool)))))) && IN(p, s)}) → satisfies(canon_of_prop(L, d), s)"), t229))
}

///|
let psatisfies_instances_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PSATISFIES_INSTANCES")

///|
/// `PSATISFIES_INSTANCES`
pub fn psatisfies_instances() -> @kernel.Thm {
  psatisfies_instances_c.get()
}

///|
/// SATISFIES_INSTANCES
fn step_20() -> Unit raise {
  let t249 = @simp.asm_rewrite_tac(@list.List([]))
  let t248 = @tactics.match_mp_tac(stupid_canondom_lemma())
  let t247 = @list.List([@simp.rewrite_tac(@list.List([@fol.language()])), @tactics.all_tac])
  let t246 = @tactics.subgoal_then(@term_syntax.parse_term("functions((t : (Form) -> Bool)) == FST(language(t))"), fn(x243 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s244 = @tactics.subst1_tac(x243)
    fn(x245 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s244(x245)
    }
  })
  let t242 = @tactics.match_mp_tac(@fol.interpretation_sublanguage())
  let t241 = @simp.rewrite_tac(@list.List([@fol.language()]))
  let t240 = @tactics.undisch_tac(@term_syntax.parse_term("interpretation(language((t : (Form) -> Bool)), (M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)))"))
  let t239 = @simp.asm_rewrite_tac(@list.List([]))
  let t238 = @tactics.exists_tac(@term_syntax.parse_term("predicates((t : (Form) -> Bool))"))
  let t237 = @tactics.match_mp_tac(@fol.interpretation_termval())
  let t236 = @simp.rewrite_tac(@list.List([@fol.valuation(), @trivia.o_thm()]))
  let t235 = @simp.asm_rewrite_tac(@list.List([]))
  let t234 = @tactics.first_assum(@tactics.match_mp_tac)
  let t233 = @simp.asm_rewrite_tac(@list.List([@fol.holds_formsubst()]))
  let t232 = @list.List([@meson.asm_meson_tac(@list.List([@fol.formsubst_triv(), terms_rules(), @sets.in_()])), @tactics.all_tac])
  let t231 = @tactics.repeat_tac(@tactics.strip_tac)
  let t230 = @simp.rewrite_tac(@list.List([@fol.satisfies(), @sets.in_elim_thm()]))
  let t250 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t230), @tactics.eq_tac), t231), t232), t233), t234), t235), t236), @tactics.gen_tac), t237), t238), t239), t240), t241), t242), t246), t247), t248), t249)
  satisfies_instances_c.set(@tactics.prove(@term_syntax.parse_term("∀ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), ∀ s : (Form) -> Bool, ∀ t : (Form) -> Bool, interpretation(language(t), M) → satisfies(M, {formsubst((i : (Num) -> Term), (p : Form)) | IN(p, s) && (∀ x : Num, IN(i(x), terms(FST(language(t)))))}) == satisfies(M, s)"), t250))
}

///|
let satisfies_instances_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SATISFIES_INSTANCES")

///|
/// `SATISFIES_INSTANCES`
pub fn satisfies_instances() -> @kernel.Thm {
  satisfies_instances_c.get()
}

///|
/// COMPACT_CANON_QFREE
fn step_21() -> Unit raise {
  let t304 = @simp.asm_rewrite_tac(@list.List([]))
  let t303 = @tactics.match_mp_tac(psatisfies_instances())
  let t302 = @simp.rewrite_tac(@list.List([canonical_canon_of_prop(), interpretation_canon_of_prop()]))
  let t301 = @tactics.exists_tac(@term_syntax.parse_term("canon_of_prop(language((ss : (Form) -> Bool)), (d : (Form) -> Bool))"))
  let t300 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d : (Form) -> Bool)"))(fn(x297 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s298 = @tactics.assume_tac(x297)
    fn(x299 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s298(x299)
    }
  }))
  let t296 = @simp.rewrite_tac(@list.List([@fol_prop.psatisfiable(), @equal.gsym(@fol_prop.psatisfies())]))
  let t292 = @simp.asm_rewrite_tac(@list.List([@theorems.conj_aci()]))
  let t293 = @tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@theorems.conj_aci()]))), t292)
  let t291 = @meson.asm_meson_tac(@list.List([@sets.subset()]))
  let t290 = @simp.asm_rewrite_tac(@list.List([@prenex.qfree_formsubst()]))
  let t289 = @tactics.repeat_tac(@tactics.strip_tac)
  let t294 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_elim_thm()])), t289), t290), t291), t293])
  let t288 = @simp.asm_rewrite_tac(@list.List([]))
  let t287 = @tactics.match_mp_tac(satisfies_psatisfies())
  let t286 = @simp.rewrite_tac(@list.List([@equal.gsym(@fol_prop.psatisfies())]))
  let t285 = @tactics.exists_tac(@term_syntax.parse_term("prop_of_model((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), (v : (Num) -> A))"))
  let t284 = @simp.rewrite_tac(@list.List([@fol_prop.psatisfiable()]))
  let t283 = @list.List([@meson.asm_meson_tac(@list.List([@sets.subset()])), @tactics.all_tac])
  let t282 = @tactics.subgoal_then(@term_syntax.parse_term("∀ p : Form, IN(p, (t : (Form) -> Bool)) → qfree(p)"), fn(x280 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x280
    @simp.rewrite_tac(@list.List([th]))
  })
  let t279 = @simp.asm_rewrite_tac(@list.List([]))
  let t276 = @bool.spec_var(satisfies_instances()).1
  let t277 = @bool.spec(@term_syntax.parse_term("(t : (Form) -> Bool)"), t276)
  let t278 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(ss : (Form) -> Bool)"), t277))
  let t273 = @drule.match_mp(valuation_exists())
  let t275 = @tactics.first_assum(fn(x274 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.choose_tac(t273(x274))
  })
  let t272 = @simp.asm_rewrite_tac(@list.List([]))
  let t268 = @term_syntax.parse_term("(t : (Form) -> Bool)")
  let t271 = @tactics.first_x_assum(fn(x270 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x265 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s266 = @tactics.mp_tac(x265)
      fn(x267 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s266(x267)
      }
    })(((x269 : @kernel.Thm) => @bool.spec(t268, x269))(x270))
  })
  let t264 = @simp.asm_rewrite_tac(@list.List([]))
  let t263 = @tactics.exists_tac(@term_syntax.parse_term("{formsubst((v : (Num) -> Term), (p : Form)) | (∀ x : Num, IN(v(x), terms(FST(language((ss : (Form) -> Bool)))))) && IN(p, (t : (Form) -> Bool))}"))
  let t262 = @tactics.match_mp_tac(@fol_prop.satisfiable_mono())
  let t260 = @simp.asm_rewrite_tac(@list.List([]))
  let t259 = @bool.gen_all(finite_subset_instance())
  let t261 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool) → (c : Bool)) == (a && b → c)"))]))(t259)), t260), @tactics.all_tac])
  let t258 = @tactics.subgoal_then(@term_syntax.parse_term("∃ t : (Form) -> Bool, FINITE(t) && SUBSET(t, (s : (Form) -> Bool)) && SUBSET((u : (Form) -> Bool), {formsubst((v : (Num) -> Term), (p : Form)) | (∀ x : Num, IN(v(x), terms(FST(language((ss : (Form) -> Bool)))))) && IN(p, t)})"), @tactics.strip_assume_tac)
  let t257 = @tactics.x_gen_tac(@term_syntax.parse_term("(u : (Form) -> Bool)"))
  let t256 = @simp.rewrite_tac(@list.List([@equal.gsym(@fol_prop.psatisfiable())]))
  let t255 = @tactics.match_mp_tac(@fol_prop.compact_prop())
  let t295 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol_prop.psatisfiable()])), t255), t256), t257), @tactics.strip_tac), t258), t261), t262), t263), t264), t271), t272), @tactics.strip_tac), t275), t278), t279), t282), t283), @tactics.disch_tac), t284), t285), t286), t287), t288), @tactics.conj_tac), t294), @tactics.all_tac])
  let t254 = @tactics.subgoal_then(@term_syntax.parse_term("psatisfiable({formsubst((v : (Num) -> Term), (p : Form)) | (∀ x : Num, IN(v(x), terms(FST(language((ss : (Form) -> Bool)))))) && IN(p, (s : (Form) -> Bool))})"), fn(x251 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s252 = @tactics.mp_tac(x251)
    fn(x253 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s252(x253)
    }
  })
  let t305 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t254), t295), t296), t300), t301), t302), t303), t304)
  compact_canon_qfree_c.set(@tactics.prove(@term_syntax.parse_term("(∀ p : Form, IN(p, (s : (Form) -> Bool)) → qfree(p)) && (∀ t : (Form) -> Bool, FINITE(t) && SUBSET(t, s) → (∃ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), interpretation(language((ss : (Form) -> Bool)), M) && !(Dom(M) == {}) && satisfies(M, t))) → (∃ C : ((Term) -> Bool, (Num, List[Term]) -> Term, (Num, List[Term]) -> Bool), interpretation(language(ss), C) && canonical(language(ss), C) && satisfies(C, s))"), t305))
}

///|
let compact_canon_qfree_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COMPACT_CANON_QFREE")

///|
/// `COMPACT_CANON_QFREE`
pub fn compact_canon_qfree() -> @kernel.Thm {
  compact_canon_qfree_c.get()
}

///|
/// INTERPRETATION_RESTRICTLANGUAGE
fn step_22() -> Unit raise {
  let t315 = @meson.meson_tac(@list.List([]))
  let t314 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_elim_thm(), @sets.in_unions()]))
  let t313 = @tactics.pop_assum(fn(x310 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s311 = @tactics.mp_tac(x310)
    fn(x312 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s311(x312)
    }
  })
  let t309 = @simp.rewrite_tac(@list.List([@fol.functions()]))
  let t308 = @tactics.match_mp_tac(@fol.interpretation_sublanguage())
  let t307 = @simp.rewrite_tac(@list.List([@fol.language()]))
  let t306 = @simp.rewrite_tac(@list.List([@theorems.imp_conj()]))
  let t316 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t306), @tactics.disch_tac), t307), t308), t309), t313), t314), t315)
  interpretation_restrictlanguage_c.set(@tactics.prove(@term_syntax.parse_term("∀ M : ((_) -> Bool, (Num, List[_]) -> _, (Num, List[_]) -> Bool), ∀ s : (Form) -> Bool, ∀ t : (Form) -> Bool, SUBSET(t, s) && interpretation(language(s), M) → interpretation(language(t), M)"), t316))
}

///|
let interpretation_restrictlanguage_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("INTERPRETATION_RESTRICTLANGUAGE")

///|
/// `INTERPRETATION_RESTRICTLANGUAGE`
pub fn interpretation_restrictlanguage() -> @kernel.Thm {
  interpretation_restrictlanguage_c.get()
}

///|
/// INTERPRETATION_EXTENDLANGUAGE
fn step_23() -> Unit raise {
  let t343 = @meson.asm_meson_tac(@list.List([]))
  let t342 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@fol.functions(), @sets.in_unions(), @sets.in_elim_thm()])))
  let t341 = @simp.asm_rewrite_tac(@list.List([]))
  let t340 = @tactics.repeat_tac(@tactics.strip_tac)
  let t339 = @simp.rewrite_tac(@list.List([@fol.dom_def(), @fol.fun_def(), @fol.pred_def()]))
  let t338 = @tactics.match_mp_tac(@fol.holds_functions())
  let t336 = @term_syntax.parse_term("(v : (Num) -> A)")
  let t337 = @tactics.spec_tac(@term_syntax.parse_term("(v : (Num) -> A)"), t336)
  let t335 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool) == (c : Bool)) → (a → b) == (a → c)")))
  let t334 = @tactics.match_mp_tac(@theorems.eq_imp())
  let t333 = @simp.rewrite_tac(@list.List([@fol.valuation(), @fol.dom_def()]))
  let t332 = @simp.rewrite_tac(@list.List([@fol.satisfies()]))
  let t330 = @simp.gen_rewrite_rule(fn(x329 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x329
  }, @list.List([@fol.satisfies()]))
  let t344 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(fn(x331 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x326 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s327 = @tactics.mp_tac(x326)
      fn(x328 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s327(x328)
      }
    })(t330(x331))
  }), t332), t333), t334), @tactics.ap_term_tac), @tactics.abs_tac), @tactics.ap_term_tac), @tactics.abs_tac), t335), @tactics.strip_tac), t337), t338), t339), t340), @class.cond_cases_tac), t341), t342), t343)
  let t323 = @simp.asm_rewrite_tac(@list.List([@sets.member_not_empty()]))
  let t324 = @tactics.then_tac(@tactics.conv_tac(@class.select_conv), t323)
  let t322 = @simp.asm_rewrite_tac(@list.List([]))
  let t320 = @simp.rewrite_rule(@list.List([@fol.language(), @fol.interpretation()]))
  let t325 = @list.List([@tactics.then_tac(@tactics.first_assum(fn(x321 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t320(x321))
  }), t322), t324])
  let t319 = @simp.asm_rewrite_tac(@list.List([]))
  let t345 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), @class.cond_cases_tac), t319), t325), t344])
  let t318 = @simp.rewrite_tac(@list.List([@fol.dom_def(), @fol.fun_def(), @fol.pred_def(), @fol.interpretation(), @fol.language()]))
  let t317 = @tactics.exists_tac(@term_syntax.parse_term("(Dom((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool))), (g : Num) => (zs : List[A]) => if IN((g, LENGTH(zs)), functions((t : (Form) -> Bool))) { Fun(M, g, zs) } else { select((a : A) => IN(a, Dom(M))) }, Pred(M))"))
  let t346 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t317), t318), @tactics.conj_tac), t345)
  interpretation_extendlanguage_c.set(@tactics.prove(@term_syntax.parse_term("∀ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), ∀ s : (Form) -> Bool, ∀ t : (Form) -> Bool, interpretation(language(t), M) && !(Dom(M) == {}) && satisfies(M, t) → (∃ M' : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), Dom(M') == Dom(M) && Pred(M') == Pred(M) && interpretation(language(s), M') && satisfies(M', t))"), t346))
}

///|
let interpretation_extendlanguage_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("INTERPRETATION_EXTENDLANGUAGE")

///|
/// `INTERPRETATION_EXTENDLANGUAGE`
pub fn interpretation_extendlanguage() -> @kernel.Thm {
  interpretation_extendlanguage_c.get()
}

///|
/// COMPACT_LS
fn step_24() -> Unit raise {
  let t347 = @meson.meson_tac(@list.List([]))
  let lemma = @tactics.prove(@term_syntax.parse_term("(∀ y : _, (p : (_) -> Bool)(y) → (p' : (_) -> Bool)(y)) → (∃ x : _, p(x)) → (∃ x : _, p'(x))"), t347)
  let t426 = @meson.meson_tac(@list.List([terms_rules()]))
  let t425 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.not_in_empty(), @sets.in_()]))
  let t424 = @simp.asm_rewrite_tac(@list.List([]))
  let t423 = @simp.rewrite_tac(@list.List([canonical()]))
  let t422 = @tactics.match_mp_tac(lemma)
  let t421 = @simp.gen_rewrite_tac(fn(x418 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s419 = @equal.rand_conv(x418)
    fn(x420 : @kernel.Term) -> @kernel.Thm raise {
      s419(x420)
    }
  }, @list.List([@skolem.skolem_satisfiable()]))
  let t416 = @term_syntax.parse_term("((a : Bool) && (b : Bool) && (c : Bool)) == (b && a && c)")
  let t417 = @simp.once_rewrite_tac(@list.List([@theorems.ac(@theorems.conj_aci())(t416)]))
  let t414 = @simp.asm_rewrite_tac(@list.List([@skolem.skolem_qfree()]))
  let t413 = @tactics.repeat_tac(@tactics.strip_tac)
  let t415 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_elim_thm()])), t413), t414), @tactics.all_tac])
  let t400 = @simp.asm_rewrite_tac(@list.List([]))
  let t397 = @term_syntax.parse_term("(ss : (Form) -> Bool)")
  let t398 = (@term_syntax.parse_term("{SKOLEM((p : Form)) | IN(p, (s : (Form) -> Bool))}"), t397)
  let t396 = @term_syntax.parse_term("(s : (Form) -> Bool)")
  let t399 = @tactics.mp_tac(@kernel.inst_rule(@list.List([(@term_syntax.parse_term("{SKOLEM((p : Form)) | IN(p, (s : (Form) -> Bool))}"), t396), t398]), compact_canon_qfree()))
  let t394 = @simp.asm_rewrite_tac(@list.List([]))
  let t393 = @tactics.exists_tac(@term_syntax.parse_term("(M1 : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool))"))
  let t392 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(M1 : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool))"))(@tactics.strip_assume_tac))
  let t391 = @simp.asm_rewrite_tac(@list.List([]))
  let t386 = @term_syntax.parse_term("{SKOLEM((p : Form)) | IN(p, (t : (Form) -> Bool))}")
  let t387 = @list.List([@term_syntax.parse_term("{SKOLEM((p : Form)) | IN(p, (s : (Form) -> Bool))}"), t386])
  let t390 = @tactics.disch_then(fn(x389 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x383 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s384 = @tactics.mp_tac(x383)
      fn(x385 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s384(x385)
      }
    })(((x388 : @kernel.Thm) => @bool.specl(t387, x388))(x389))
  })
  let t382 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(M0 : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool))"), interpretation_extendlanguage()))
  let t381 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(M0 : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool))"))(@tactics.strip_assume_tac))
  let t379 = @simp.asm_rewrite_tac(@list.List([]))
  let t378 = @tactics.exists_tac(@term_syntax.parse_term("(s : (Form) -> Bool)"))
  let t377 = @tactics.match_mp_tac(interpretation_restrictlanguage())
  let t376 = @simp.asm_rewrite_tac(@list.List([]))
  let t380 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool))")), t376), t377), t378), t379), @tactics.all_tac])
  let t373 = @simp.gen_rewrite_rule(fn(x372 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x372
  }, @list.List([@skolem.skolem_satisfiable()]))
  let t375 = @tactics.subgoal_then(@term_syntax.parse_term("∃ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), !(Dom(M) == {}) && interpretation(language((t : (Form) -> Bool)), M) && satisfies(M, t)"), fn(x374 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x369 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s370 = @tactics.mp_tac(x369)
      fn(x371 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s370(x371)
      }
    })(t373(x374))
  })
  let t368 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool))"))(@tactics.strip_assume_tac))
  let t367 = @simp.asm_rewrite_tac(@list.List([]))
  let t363 = @term_syntax.parse_term("(t : (Form) -> Bool)")
  let t366 = @tactics.first_x_assum(fn(x365 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x360 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s361 = @tactics.mp_tac(x360)
      fn(x362 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s361(x362)
      }
    })(((x364 : @kernel.Thm) => @bool.spec(t363, x364))(x365))
  })
  let t358 = @simp.asm_rewrite_tac(@list.List([@theorems.conj_aci()]))
  let t357 = @term_syntax.parse_term("(u : (Form) -> Bool)")
  let t359 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(s : (Form) -> Bool)"), t357]), finite_subset_skolem())), t358), @tactics.all_tac])
  let t355 = @tactics.choose_then(@tactics.conjuncts_then2(fn(x352 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s353 = @tactics.subst_all_tac(x352)
    fn(x354 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s353(x354)
    }
  }, @tactics.strip_assume_tac))
  let t356 = @tactics.subgoal_then(@term_syntax.parse_term("∃ t : (Form) -> Bool, (u : (Form) -> Bool) == {SKOLEM((p : Form)) | IN(p, t)} && FINITE(t) && SUBSET(t, (s : (Form) -> Bool))"), t355)
  let t395 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t356), t359), t366), t367), t368), t375), t380), t381), t382), t390), t391), t392), t393), t394), @tactics.all_tac])
  let t351 = @tactics.subgoal_then(@term_syntax.parse_term("∀ u : (Form) -> Bool, FINITE(u) && SUBSET(u, {SKOLEM((p : Form)) | IN(p, (s : (Form) -> Bool))}) → (∃ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), interpretation(language({SKOLEM((p : Form)) | IN(p, s)}), M) && !(Dom(M) == {}) && satisfies(M, u))"), fn(x348 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s349 = @tactics.assume_tac(x348)
    fn(x350 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s349(x350)
    }
  })
  let t427 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t351), t395), t399), t400), fn(x412 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x411 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x409 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x407 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x401 : @kernel.Term) -> (((@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) {
            fn(x402 : (@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
              let s403 = @tactics.subgoal_then(x401, x402)
              fn(x404 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
                s403(x404)
              }
            }
          })(x407)(fn(x405 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            let th = x405
            @simp.rewrite_tac(@list.List([th]))
          })
        })(((x408 : @kernel.Term) => @lib.funpow(2, @equal.lhand, x408))(x409))
      })((fn(x410 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x410.1
      })(x411))
    })(x412)(x412)
  }), t415), t417), t421), t422), t423), @tactics.gen_tac), @tactics.strip_tac), t424), t425), t426)
  compact_ls_c.set(@tactics.prove(@term_syntax.parse_term("(∀ t : (Form) -> Bool, FINITE(t) && SUBSET(t, (s : (Form) -> Bool)) → (∃ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), interpretation(language(s), M) && !(Dom(M) == {}) && satisfies(M, t))) → (∃ C : ((Term) -> Bool, (Num, List[Term]) -> Term, (Num, List[Term]) -> Bool), interpretation(language(s), C) && !(Dom(C) == {}) && satisfies(C, s))"), t427))
}

///|
let compact_ls_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COMPACT_LS")

///|
/// `COMPACT_LS`
pub fn compact_ls() -> @kernel.Thm {
  compact_ls_c.get()
}

///|
/// CANON
fn step_25() -> Unit raise {
  let t429 = @meson.asm_meson_tac(@list.List([@fol.satisfies(), @sets.subset()]))
  let t428 = @tactics.match_mp_tac(compact_ls())
  let t430 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t428), t429)
  canon_c.set(@tactics.prove(@term_syntax.parse_term("∀ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), ∀ s : (Form) -> Bool, interpretation(language(s), M) && !(Dom(M) == {}) && (∀ p : Form, IN(p, s) → qfree(p)) && satisfies(M, s) → (∃ C : ((Term) -> Bool, (Num, List[Term]) -> Term, (Num, List[Term]) -> Bool), interpretation(language(s), C) && !(Dom(C) == {}) && satisfies(C, s))"), t430))
}

///|
let canon_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CANON")

///|
/// `CANON`
pub fn canon() -> @kernel.Thm {
  canon_c.get()
}

///|
/// term_of_num
fn step_26() -> Unit raise {
  term_of_num_c.set(@pair.new_definition(@term_syntax.parse_term("(term_of_num : (Num) -> Term)((n : Num)) == select((t : Term) => num_of_term(t) == n)")))
}

///|
let term_of_num_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("term_of_num")

///|
/// `term_of_num`
pub fn term_of_num() -> @kernel.Thm {
  term_of_num_c.get()
}

///|
/// TERM_OF_NUM
fn step_27() -> Unit raise {
  let t431 = @simp.rewrite_tac(@list.List([term_of_num(), @skolem.num_of_term_inj()]))
  term_of_num_v1_c.set(@tactics.prove(@term_syntax.parse_term("term_of_num(num_of_term((t : Term))) == t"), t431))
}

///|
let term_of_num_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TERM_OF_NUM")

///|
/// `TERM_OF_NUM`
pub fn term_of_num_v1() -> @kernel.Thm {
  term_of_num_v1_c.get()
}

///|
/// LOWMOD
fn step_28() -> Unit raise {
  lowmod_c.set(@pair.new_definition(@term_syntax.parse_term("(LOWMOD : (((Term) -> Bool, (Num, List[Term]) -> Term, (Num, List[Term]) -> Bool)) -> ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool))((M : ((Term) -> Bool, (Num, List[Term]) -> Term, (Num, List[Term]) -> Bool))) == ({num_of_term((t : Term)) | IN(t, Dom(M))}, (g : Num) => (zs : List[Num]) => num_of_term(Fun(M, g, MAP(term_of_num, zs))), (p : Num) => (zs : List[Num]) => Pred(M, p, MAP(term_of_num, zs)))")))
}

///|
let lowmod_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LOWMOD")

///|
/// `LOWMOD`
pub fn lowmod() -> @kernel.Thm {
  lowmod_c.get()
}

///|
/// LOWMOD_DOM_EMPTY
fn step_29() -> Unit raise {
  let t432 = @meson.meson_tac(@list.List([]))
  let t433 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.dom_def(), lowmod(), @sets.extension(), @sets.in_elim_thm(), @sets.not_in_empty()])), t432)
  lowmod_dom_empty_c.set(@tactics.prove(@term_syntax.parse_term("(Dom(LOWMOD((M : ((Term) -> Bool, (Num, List[Term]) -> Term, (Num, List[Term]) -> Bool)))) == {}) == (Dom(M) == {})"), t433))
}

///|
let lowmod_dom_empty_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LOWMOD_DOM_EMPTY")

///|
/// `LOWMOD_DOM_EMPTY`
pub fn lowmod_dom_empty() -> @kernel.Thm {
  lowmod_dom_empty_c.get()
}

///|
/// LOWMOD_TERMVAL
fn step_30() -> Unit raise {
  let t457 = @simp.asm_rewrite_tac(@list.List([@trivia.o_thm(), term_of_num_v1()]))
  let t456 = @tactics.repeat_tac(@tactics.strip_tac)
  let t455 = @simp.asm_rewrite_tac(@list.List([]))
  let t454 = @tactics.first_assum(fn(x453 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x451 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x448 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s449 = @tactics.exists_tac(x448)
        fn(x450 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s449(x450)
        }
      })(@equal.lhand(x451))
    })((fn(x452 : @kernel.Thm) -> @kernel.Term {
      @kernel.concl(x452)
    })(x453))
  })
  let t447 = @tactics.match_mp_tac(@lists.all_imp())
  let t446 = @tactics.match_mp_tac(@lists.map_eq())
  let t445 = @simp.rewrite_tac(@list.List([@equal.gsym(@lists.map_o())]))
  let t444 = @tactics.repeat_tac(@tactics.strip_tac)
  let t443 = @simp.rewrite_tac(@list.List([@equal.gsym(lowmod())]))
  let t442 = @simp.rewrite_tac(@list.List([lowmod(), @fol.fun_def()]))
  let t441 = @list.List([@meson.asm_meson_tac(@list.List([term_of_num_v1()])), @tactics.all_tac])
  let t440 = @simp.rewrite_tac(@list.List([@fol.termval(), @trivia.o_thm()]))
  let t439 = @tactics.match_mp_tac(@fol.term_induct())
  let t437 = @simp.rewrite_rule(@list.List([@fol.valuation(), lowmod(), @fol.dom_def(), @sets.in_elim_thm()]))
  let t458 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then(fn(x438 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x434 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s435 = @tactics.assume_tac(x434)
      fn(x436 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s435(x436)
      }
    })(t437(x438))
  })), t439), t440), @tactics.conj_tac), t441), t442), t443), t444), @tactics.ap_term_tac), @tactics.ap_term_tac), t445), t446), t447), t454), t455), t456), t457)
  lowmod_termval_c.set(@tactics.prove(@term_syntax.parse_term("∀ v : (Num) -> Num, valuation(LOWMOD((M : ((Term) -> Bool, (Num, List[Term]) -> Term, (Num, List[Term]) -> Bool))), v) → (∀ t : Term, termval(LOWMOD(M), v, t) == num_of_term(termval(M, o(term_of_num, v), t)))"), t458))
}

///|
let lowmod_termval_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LOWMOD_TERMVAL")

///|
/// `LOWMOD_TERMVAL`
pub fn lowmod_termval() -> @kernel.Thm {
  lowmod_termval_c.get()
}

///|
/// LOWMOD_HOLDS
fn step_31() -> Unit raise {
  let t487 = @simp.rewrite_tac(@list.List([term_of_num_v1()]))
  let t486 = @simp.rewrite_tac(@list.List([@fol.valmod(), @class.fun_eq_thm(), @trivia.o_thm()]))
  let t485 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool) == (c : Bool)) → (a → b) == (a → c)")))
  let t483 = @meson.meson_tac(@list.List([]))
  let t484 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_elim_thm()])), t483), @tactics.all_tac])
  let t482 = @tactics.subgoal_then(@term_syntax.parse_term("∀ P : (Num) -> Bool, (∀ a : Num, IN(a, {num_of_term((t : Term)) | IN(t, Dom((M : ((Term) -> Bool, (Num, List[Term]) -> Term, (Num, List[Term]) -> Bool))))}) → P(a)) == (∀ a : Term, IN(a, Dom(M)) → P(num_of_term(a)))"), fn(x480 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x480
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t479 = @tactics.disch_then(fn(x477 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x477
    @simp.asm_simp_tac(@list.List([th]))
  })
  let t475 = @meson.asm_meson_tac(@list.List([]))
  let t474 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@fol.valuation(), lowmod(), @fol.dom_def(), @sets.in_elim_thm()])))
  let t473 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t472 = @tactics.conv_tac(@equal.once_depth_conv(@class.cond_elim_conv))
  let t476 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@fol.valuation(), @fol.valmod(), lowmod(), @fol.dom_def()]))), t472), t473), t474), t475), @tactics.all_tac])
  let t471 = @tactics.subgoal_then(@term_syntax.parse_term("∀ a : Num, IN(a, {num_of_term((t : Term)) | IN(t, Dom((M : ((Term) -> Bool, (Num, List[Term]) -> Term, (Num, List[Term]) -> Bool))))}) → valuation(LOWMOD(M), valmod(((a0 : Num), a), (v : (Num) -> Num)))"), fn(x468 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s469 = @tactics.mp_tac(x468)
    fn(x470 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s469(x470)
    }
  })
  let t467 = @simp.rewrite_tac(@list.List([@equal.gsym(lowmod())]))
  let t466 = @simp.rewrite_tac(@list.List([@fol.dom_def(), lowmod()]))
  let t488 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t466), t467), t471), t476), t479), t482), t484), @tactics.ap_term_tac), @tactics.abs_tac), t485), @tactics.disch_tac), @tactics.ap_thm_tac), @tactics.ap_term_tac), t486), @tactics.gen_tac), @class.cond_cases_tac), t487)
  let t489 = @meson.meson_tac(@list.List([]))
  let t465 = @simp.asm_simp_tac(@list.List([lowmod_termval(), term_of_num_v1()]))
  let t464 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm(), @trivia.o_thm()]))
  let t463 = @simp.rewrite_tac(@list.List([@equal.gsym(@lists.map_o())]))
  let t462 = @simp.rewrite_tac(@list.List([@equal.gsym(lowmod())]))
  let t461 = @simp.rewrite_tac(@list.List([lowmod(), @fol.pred_def()]))
  let t490 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t461), t462), @tactics.ap_term_tac), t463), @tactics.ap_thm_tac), @tactics.ap_term_tac), t464), t465), t489, t488])
  let t460 = @tactics.repeat_tac(@tactics.conj_tac)
  let t459 = @simp.rewrite_tac(@list.List([@fol.holds()]))
  let t491 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@fol.form_induction()), t459), t460), t490)
  lowmod_holds_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ v : (Num) -> Num, valuation(LOWMOD((M : ((Term) -> Bool, (Num, List[Term]) -> Term, (Num, List[Term]) -> Bool))), v) → holds(LOWMOD(M), v, p) == holds(M, o(term_of_num, v), p)"), t491))
}

///|
let lowmod_holds_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LOWMOD_HOLDS")

///|
/// `LOWMOD_HOLDS`
pub fn lowmod_holds() -> @kernel.Thm {
  lowmod_holds_c.get()
}

///|
/// LOWMOD_INTERPRETATION
fn step_32() -> Unit raise {
  let t586 = @tactics.conv_tac(@equal.once_depth_conv(@class.eta_conv))
  let t585 = @simp.rewrite_tac(@list.List([@sets.in_()]))
  let t583 = @meson.meson_tac(@list.List([term_of_num_v1()]))
  let t582 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm(), @trivia.o_thm()]))
  let t581 = @simp.asm_rewrite_tac(@list.List([]))
  let t580 = @tactics.first_assum(fn(x579 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x577 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x574 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s575 = @tactics.exists_tac(x574)
        fn(x576 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s575(x576)
        }
      })(@equal.lhand(x577))
    })((fn(x578 : @kernel.Thm) -> @kernel.Term {
      @kernel.concl(x578)
    })(x579))
  })
  let t573 = @tactics.match_mp_tac(@lists.all_imp())
  let t572 = @simp.rewrite_tac(@list.List([@lists.all_map()]))
  let t571 = @meson.asm_meson_tac(@list.List([term_of_num_v1()]))
  let t584 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.in_elim_thm()]))), t571), @tactics.all_tac])), t572), t573), t580), t581), t582), t583), @tactics.all_tac])
  let t558 = @simp.asm_rewrite_tac(@list.List([@lists.all(), @lists.map(), @lists.length(), @lists.length_map()]))
  let t555 = @term_syntax.parse_term("CONS(term_of_num((h : Num)), MAP(term_of_num, (t : List[Num])))")
  let t587 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.first_x_assum(fn(x557 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x552 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s553 = @tactics.mp_tac(x552)
      fn(x554 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s553(x554)
      }
    })(((x556 : @kernel.Thm) => @bool.spec(t555, x556))(x557))
  })), t558), fn(x570 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x569 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x567 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x565 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x559 : @kernel.Term) -> (((@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) {
            fn(x560 : (@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
              let s561 = @tactics.subgoal_then(x559, x560)
              fn(x562 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
                s561(x562)
              }
            }
          })(x565)(fn(x563 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            let th_2 = x563
            @simp.rewrite_tac(@list.List([th_2]))
          })
        })(((x566 : @kernel.Term) => @lib.funpow(2, @equal.lhand, x566))(x567))
      })((fn(x568 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x568.1
      })(x569))
    })(x570)(x570)
  }), t584), t585), t586)
  let t551 = @tactics.conv_tac(@equal.once_depth_conv(@class.eta_conv))
  let t550 = @simp.rewrite_tac(@list.List([@sets.in_()]))
  let t549 = @simp.asm_rewrite_tac(@list.List([@lists.all(), @lists.map(), @lists.length()]))
  let t546 = @term_syntax.parse_term("(NIL : List[Term])")
  let t588 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.first_x_assum(fn(x548 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x543 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s544 = @tactics.mp_tac(x543)
      fn(x545 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s544(x545)
      }
    })(((x547 : @kernel.Thm) => @bool.spec(t546, x547))(x548))
  })), t549), t550), t551)
  let t542 = @simp.simp_tac(@list.List([@lists.map_eq_degen(), @lists.all_t()]))
  let t541 = @simp.rewrite_tac(@list.List([term_of_num_v1(), @equal.gsym(@lists.map_o()), @trivia.o_def()]))
  let t539 = @meson.asm_meson_tac(@list.List([]))
  let t538 = @simp.rewrite_tac(@list.List([@trivia.o_thm(), @skolem.num_of_term_inj()]))
  let t537 = @simp.asm_rewrite_tac(@list.List([]))
  let t536 = @tactics.first_assum(fn(x535 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x533 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x530 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s531 = @tactics.exists_tac(x530)
        fn(x532 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s531(x532)
        }
      })(@equal.lhand(x533))
    })((fn(x534 : @kernel.Thm) -> @kernel.Term {
      @kernel.concl(x534)
    })(x535))
  })
  let t529 = @tactics.match_mp_tac(@lists.all_imp())
  let t540 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])), t529), t536), t537), t538), t539), @tactics.all_tac])
  let t516 = @simp.rewrite_tac(@list.List([@lists.all_map(), @sets.in_elim_thm()]))
  let t515 = @simp.asm_rewrite_tac(@list.List([@lists.all(), @lists.map(), @lists.length(), @lists.length_map()]))
  let t512 = @term_syntax.parse_term("CONS(num_of_term((h : Term)), MAP(num_of_term, (t : List[Term])))")
  let t589 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.first_x_assum(fn(x514 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x509 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s510 = @tactics.mp_tac(x509)
      fn(x511 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s510(x511)
      }
    })(((x513 : @kernel.Thm) => @bool.spec(t512, x513))(x514))
  })), t515), t516), fn(x528 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x527 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x525 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x523 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x517 : @kernel.Term) -> (((@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) {
            fn(x518 : (@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
              let s519 = @tactics.subgoal_then(x517, x518)
              fn(x520 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
                s519(x520)
              }
            }
          })(x523)(fn(x521 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            let th_1 = x521
            @simp.rewrite_tac(@list.List([th_1]))
          })
        })(((x524 : @kernel.Term) => @lib.funpow(2, @equal.lhand, x524))(x525))
      })((fn(x526 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x526.1
      })(x527))
    })(x528)(x528)
  }), t540), t541), t542)
  let t508 = @tactics.conv_tac(@equal.once_depth_conv(@class.eta_conv))
  let t507 = @simp.rewrite_tac(@list.List([@sets.in_()]))
  let t506 = @simp.asm_rewrite_tac(@list.List([@lists.all(), @lists.map(), @lists.length()]))
  let t503 = @term_syntax.parse_term("(NIL : List[Num])")
  let t590 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.first_x_assum(fn(x505 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x500 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s501 = @tactics.mp_tac(x500)
      fn(x502 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s501(x502)
      }
    })(((x504 : @kernel.Thm) => @bool.spec(t503, x504))(x505))
  })), t506), t507), t508), t589, t588, t587])
  let t499 = @simp.rewrite_tac(@list.List([@lists.all(), @lists.map(), @lists.length()]))
  let t498 = @tactics.repeat_tac(@tactics.gen_tac)
  let t496 = @meson.meson_tac(@list.List([]))
  let t497 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_elim_thm(), @sets.in_(), @skolem.num_of_term_inj()])), t496), @tactics.all_tac])
  let t495 = @tactics.subgoal_then(@term_syntax.parse_term("∀ P : (Term) -> Bool, ∀ x : Term, IN(num_of_term(x), {num_of_term((y : Term)) | P(y)}) == IN(x, P)"), fn(x493 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x493
    @simp.rewrite_tac(@list.List([th]))
  })
  let t492 = @simp.rewrite_tac(@list.List([@fol.fun_def(), @fol.dom_def(), lowmod()]))
  let t591 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.forall_pair_thm(), @fol.interpretation()])), t492), t495), t497), t498), @tactics.ap_term_tac), @tactics.abs_tac), @tactics.eq_tac), @tactics.disch_tac), @lists.list_induct_tac), t499), t590)
  lowmod_interpretation_c.set(@tactics.prove(@term_syntax.parse_term("∀ L : (((Num, Num)) -> Bool, ((Num, Num)) -> Bool), ∀ M : ((Term) -> Bool, (Num, List[Term]) -> Term, (Num, List[Term]) -> Bool), interpretation(L, LOWMOD(M)) == interpretation(L, M)"), t591))
}

///|
let lowmod_interpretation_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LOWMOD_INTERPRETATION")

///|
/// `LOWMOD_INTERPRETATION`
pub fn lowmod_interpretation() -> @kernel.Thm {
  lowmod_interpretation_c.get()
}

///|
/// LS
fn step_33() -> Unit raise {
  let t618 = @meson.meson_tac(@list.List([term_of_num_v1()]))
  let t617 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm(), @trivia.o_thm()]))
  let t616 = @simp.rewrite_tac(@list.List([lowmod(), @fol.dom_def()]))
  let t615 = @simp.asm_rewrite_tac(@list.List([@fol.valuation()]))
  let t612 = @simp.gen_rewrite_rule(fn(x611 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x611
  }, @list.List([@fol.valuation()]))
  let t614 = @tactics.first_x_assum(fn(x613 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x608 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s609 = @tactics.mp_tac(x608)
      fn(x610 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s609(x610)
      }
    })(t612(x613))
  })
  let t607 = @tactics.first_assum(@tactics.match_mp_tac)
  let t606 = @tactics.repeat_tac(@tactics.strip_tac)
  let t605 = @simp.simp_tac(@list.List([lowmod_holds()]))
  let t604 = @simp.rewrite_tac(@list.List([@fol.satisfies()]))
  let t601 = @simp.gen_rewrite_rule(fn(x600 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x600
  }, @list.List([@fol.satisfies()]))
  let t603 = @tactics.first_x_assum(fn(x602 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x597 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s598 = @tactics.mp_tac(x597)
      fn(x599 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s598(x599)
      }
    })(t601(x602))
  })
  let t596 = @simp.asm_rewrite_tac(@list.List([lowmod_dom_empty(), lowmod_interpretation()]))
  let t595 = @tactics.exists_tac(@term_syntax.parse_term("LOWMOD((C : ((Term) -> Bool, (Num, List[Term]) -> Term, (Num, List[Term]) -> Bool)))"))
  let t592 = @drule.match_mp(canon())
  let t594 = @tactics.disch_then(fn(x593 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.strip_assume_tac(t592(x593))
  })
  let t619 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t594), t595), t596), t603), t604), t605), t606), t607), t614), t615), t616), t617), t618)
  ls_c.set(@tactics.prove(@term_syntax.parse_term("∀ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), ∀ s : (Form) -> Bool, interpretation(language(s), M) && !(Dom(M) == {}) && (∀ p : Form, IN(p, s) → qfree(p)) && satisfies(M, s) → (∃ N : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool), interpretation(language(s), N) && !(Dom(N) == {}) && satisfies(N, s))"), t619))
}

///|
let ls_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LS")

///|
/// `LS`
pub fn ls() -> @kernel.Thm {
  ls_c.get()
}

///|
/// UNIFORMITY
fn step_34() -> Unit raise {
  let t820 = @meson.meson_tac(@list.List([@lib.el(3, @bool.conjuncts_rule(@fol_prop.pholds_v1()))]))
  let t819 = @simp.rewrite_tac(@list.List([@equal.gsym(@fol.not_def())]))
  let t818 = @simp.rewrite_tac(@list.List([@fol.not_def(), @fol.formsubst()]))
  let t817 = @simp.rewrite_tac(@list.List([@theorems.unwind_thm2()]))
  let t816 = @simp.rewrite_tac(@list.List([@theorems.right_exists_and_thm(), @equal.gsym(@theorems.conj_assoc())]))
  let t815 = @simp.rewrite_tac(@list.List([@fol_prop.psatisfies(), @sets.in_elim_thm(), @sets.in_insert(), @sets.not_in_empty()]))
  let t814 = @simp.asm_rewrite_tac(@list.List([]))
  let t811 = @drule.match_mp(@simp.gen_rewrite_rule(fn(x810 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x810
  }, @list.List([@equal.gsym(@class.contrapos_thm())]))(psatisfies_instances()))
  let t813 = @tactics.first_assum(fn(x812 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x807 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s808 = @tactics.mp_tac(x807)
      fn(x809 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s808(x809)
      }
    })(t811(x812))
  })
  let t805 = @simp.asm_rewrite_tac(@list.List([@prenex.qfree_v1()]))
  let t804 = @tactics.repeat_tac(@tactics.strip_tac)
  let t806 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_insert(), @sets.not_in_empty()])), t804), t805), @tactics.all_tac])
  let t803 = @tactics.subgoal_then(@term_syntax.parse_term("∀ q : Form, IN(q, {Not((p : Form))}) → qfree(q)"), fn(x800 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s801 = @tactics.assume_tac(x800)
    fn(x802 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s801(x802)
    }
  })
  let t798 = @simp.asm_rewrite_tac(@list.List([@sets.in_()]))
  let t797 = @simp.asm_rewrite_tac(@list.List([]))
  let t796 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@fol.valuation()])))
  let t795 = @simp.rewrite_tac(@list.List([@fol.valuation(), @fol.valmod()]))
  let t794 = @tactics.first_assum(@tactics.match_mp_tac)
  let t793 = @tactics.repeat_tac(@tactics.strip_tac)
  let t792 = @tactics.disch_then(@tactics.ante_res_then(fn(x789 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s790 = @tactics.assume_tac(x789)
    fn(x791 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s790(x791)
    }
  }))
  let t788 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x782 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s783 = @tactics.assume_tac(x782)
    fn(x784 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s783(x784)
    }
  }, fn(x785 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s786 = @tactics.mp_tac(x785)
    fn(x787 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s786(x787)
    }
  }))
  let t781 = @tactics.disch_then(@tactics.ante_res_then(fn(x778 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s779 = @tactics.assume_tac(x778)
    fn(x780 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s779(x780)
    }
  }))
  let t777 = @simp.rewrite_tac(@list.List([@nums.suc_inj(), @lists.itlist_extra()]))
  let t775 = @meson.meson_tac(@list.List([]))
  let t776 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.valuation(), @sets.in_()])), t775), @tactics.all_tac])
  let t774 = @simp.rewrite_tac(@list.List([@lists.length(), @nums.not_suc(), @lists.map2(), @lists.reverse(), @lists.itlist(), @lists.all()]))
  let t772 = @term_syntax.parse_term("(xs : List[Num])")
  let t773 = @tactics.spec_tac(@term_syntax.parse_term("(xs : List[Num])"), t772)
  let t770 = @term_syntax.parse_term("(as_ : List[Term])")
  let t771 = @tactics.spec_tac(@term_syntax.parse_term("(as_ : List[Term])"), t770)
  let t769 = @tactics.undisch_tac(@term_syntax.parse_term("LENGTH((as_ : List[Term])) == LENGTH((xs : List[Num]))"))
  let t768 = @tactics.undisch_tac(@term_syntax.parse_term("ALL(Dom(canon_of_prop(language({(p : Form)}), (d : (Form) -> Bool))), (as_ : List[Term]))"))
  let t766 = @term_syntax.parse_term("(v : (Num) -> Term)")
  let t767 = @tactics.spec_tac(@term_syntax.parse_term("(v : (Num) -> Term)"), t766)
  let t765 = @tactics.undisch_tac(@term_syntax.parse_term("valuation(canon_of_prop(language({(p : Form)}), (d : (Form) -> Bool)), (v : (Num) -> Term))"))
  let t764 = @simp.rewrite_tac(@list.List([@fol.valuation(), @sets.in_()]))
  let t763 = @tactics.first_assum(@tactics.match_mp_tac)
  let t762 = @tactics.repeat_tac(@tactics.strip_tac)
  let t761 = @simp.rewrite_tac(@list.List([@equal.gsym(@fol.holds_v1())]))
  let t760 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("!((a : Bool) && (b : Bool) && (c : Bool)) == (a && b → !c)"))]))
  let t759 = @simp.rewrite_tac(@list.List([@class.not_exists_thm()]))
  let t757 = @meson.meson_tac(@list.List([terms_cases()]))
  let t756 = @simp.rewrite_tac(@list.List([@sets.in_()]))
  let t755 = @tactics.exists_tac(@term_syntax.parse_term("V(0)"))
  let t754 = @simp.rewrite_tac(@list.List([@fol.language(), @sets.extension(), @sets.not_in_empty(), @class.not_forall_thm()]))
  let t758 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([canon_of_prop(), @fol.dom_def()])), t754), t755), t756), t757), @tactics.all_tac])
  let t753 = @simp.asm_rewrite_tac(@list.List([]))
  let t752 = @tactics.exists_tac(@term_syntax.parse_term("(v : (Num) -> Term)"))
  let t750 = @meson.meson_tac(@list.List([terms_rules()]))
  let t749 = @simp.rewrite_tac(@list.List([@fol.dom_def(), canon_of_prop(), @sets.in_()]))
  let t748 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.member_not_empty())]))
  let t751 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(valuation_exists()), t748), t749), t750), @tactics.all_tac])
  let t747 = @tactics.subgoal_then(@term_syntax.parse_term("∃ v : (Num) -> Term, valuation(canon_of_prop(language({(p : Form)}), (d : (Form) -> Bool)), v)"), @tactics.choose_tac)
  let t746 = @simp.rewrite_tac(@list.List([holds_itlist_exists(), @class.not_forall_thm(), @class.not_imp()]))
  let t742 = @term_syntax.parse_term("canon_of_prop(language({(p : Form)}), (d : (Form) -> Bool))")
  let t745 = @tactics.first_x_assum(fn(x744 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x739 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s740 = @tactics.mp_tac(x739)
      fn(x741 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s740(x741)
      }
    })(((x743 : @kernel.Thm) => @bool.spec(t742, x743))(x744))
  })
  let t799 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.satisfies(), @sets.in_insert(), @sets.not_in_empty()])), @tactics.strip_tac), t745), t746), t747), t751), t752), t753), @tactics.conj_tac), t758), t759), t760), t761), t762), t763), t764), @tactics.gen_tac), t765), t767), t768), t769), t771), t773), @lists.list_induct_tac), @lists.list_induct_tac), t774), t776), t777), t781), t788), t792), t793), t794), t795), t796), @tactics.gen_tac), @class.cond_cases_tac), t797), t798), @tactics.all_tac])
  let t738 = @tactics.subgoal_then(@term_syntax.parse_term("!satisfies(canon_of_prop(language({(p : Form)}), (d : (Form) -> Bool)), {Not(p)})"), fn(x735 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s736 = @tactics.assume_tac(x735)
    fn(x737 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s736(x737)
    }
  })
  let t734 = @tactics.x_gen_tac(@term_syntax.parse_term("(d : (Form) -> Bool)"))
  let t730 = @tactics.disch_then(fn(x729 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x726 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s727 = @tactics.accept_tac(x726)
      fn(x728 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s727(x728)
      }
    })(@bool.conjunct2(x729))
  })
  let t725 = @tactics.disch_then(fn(x724 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x723 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x720 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s721 = @tactics.mp_tac(x720)
        fn(x722 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s721(x722)
        }
      })(@class.select_rule(x723))
    })(@bool.conjunct2(x724))
  })
  let t719 = @simp.rewrite_tac(@list.List([]))
  let t718 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Form)"))
  let t717 = @tactics.first_assum(fn(x711 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x711
    let t716 = @list.List([@tactics.all_tac, @tactics.first_assum(fn(x713 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s714 = @tactics.accept_tac(x713)
      fn(x715 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s714(x715)
      }
    })])
    @tactics.thenl(@tactics.then_tac(@tactics.exists_tac(@equal.lhand(@kernel.concl(th_1))), @tactics.conj_tac), t716)
  })
  let t710 = @tactics.match_mp_tac(@lists.all_imp())
  let t709 = @list.List([@tactics.first_assum(fn(x708 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x705 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s706 = @tactics.match_accept_tac(x705)
      fn(x707 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s706(x707)
      }
    })(@bool.conjunct2(x708))
  }), @tactics.all_tac])
  let t704 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x700 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x697 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s698 = @tactics.assume_tac(x697)
      fn(x699 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s698(x699)
      }
    })(@class.select_rule(x700))
  }, fn(x701 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s702 = @tactics.assume_tac(x701)
    fn(x703 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s702(x703)
    }
  }))
  let t696 = @simp.rewrite_tac(@list.List([@lists.all(), @lists.map(), @lists.mem()]))
  let t694 = @term_syntax.parse_term("(ps : List[Form])")
  let t695 = @tactics.spec_tac(@term_syntax.parse_term("(ps : List[Form])"), t694)
  let t686 = @term_syntax.parse_term("(ps : List[Form])")
  let t693 = @tactics.first_assum(fn(x692 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x690 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x683 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s684 = @tactics.undisch_tac(x683)
        fn(x685 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s684(x685)
        }
      })(((x689 : @kernel.Term) => @lib.check(fn(x688 : @kernel.Term) -> Bool raise {
        (fn(x687 : @kernel.Term) -> Bool {
          (t686 == x687)
        })(@kernel.rand(x688))
      }, x689))(x690))
    })((fn(x691 : @kernel.Thm) -> @kernel.Term {
      @kernel.concl(x691)
    })(x692))
  })
  let t682 = @tactics.match_mp_tac(@equal.gsym(@lists.map_eq_degen()))
  let t681 = @tactics.match_mp_tac(@theorems.eq_imp())
  let t677 = @term_syntax.parse_term("(d : (Form) -> Bool)")
  let t680 = @tactics.first_assum(fn(x679 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x674 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s675 = @tactics.mp_tac(x674)
      fn(x676 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s675(x676)
      }
    })(((x678 : @kernel.Thm) => @bool.spec(t677, x678))(x679))
  })
  let t731 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(d : (Form) -> Bool)")), t680), t681), @tactics.ap_term_tac), @tactics.ap_thm_tac), @tactics.ap_term_tac), t682), t693), t695), @lists.list_induct_tac), t696), t704), @tactics.conj_tac), t709), t710), t717), t718), t719), t725), t730)
  let t673 = @tactics.first_assum(fn(x672 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x671 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x668 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s669 = @tactics.match_accept_tac(x668)
        fn(x670 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s669(x670)
        }
      })(@bool.conjunct1(x671))
    })(@bool.spec_all(x672))
  })
  let t667 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.in_()])))
  let t666 = @simp.rewrite_tac(@list.List([@sets.in_()]))
  let t665 = @tactics.disch_then(fn(x662 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s663 = @tactics.subst1_tac(x662)
    fn(x664 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s663(x664)
    }
  })
  let t661 = @tactics.first_assum(fn(x660 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x659 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x656 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s657 = @tactics.assume_tac(x656)
        fn(x658 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s657(x658)
        }
      })(@class.select_rule(x659))
    })(@bool.conjunct1(x660))
  })
  let t654 = @simp.asm_rewrite_tac(@list.List([]))
  let t655 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.first_assum(@tactics.match_mp_tac), t654)])
  let t653 = @tactics.disch_then(@tactics.disj_cases_then(fn(x650 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s651 = @tactics.mp_tac(x650)
    fn(x652 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s651(x652)
    }
  }))
  let t649 = @simp.rewrite_tac(@list.List([@lists.all(), @lists.map(), @lists.mem()]))
  let t647 = @term_syntax.parse_term("(ps : List[Form])")
  let t648 = @tactics.spec_tac(@term_syntax.parse_term("(ps : List[Form])"), t647)
  let t639 = @term_syntax.parse_term("(ps : List[Form])")
  let t646 = @tactics.first_assum(fn(x645 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x643 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x636 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s637 = @tactics.undisch_tac(x636)
        fn(x638 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s637(x638)
        }
      })(((x642 : @kernel.Term) => @lib.check(fn(x641 : @kernel.Term) -> Bool raise {
        (fn(x640 : @kernel.Term) -> Bool {
          (t639 == x640)
        })(@kernel.rand(x641))
      }, x642))(x643))
    })((fn(x644 : @kernel.Thm) -> @kernel.Term {
      @kernel.concl(x644)
    })(x645))
  })
  let t732 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t646), t648), @lists.list_induct_tac), t649), @tactics.disch_tac), t653), t655), t661), t665), t666), t667), t673), t731])
  let t635 = @simp.rewrite_tac(@list.List([@equal.gsym(@lists.map_o()), @trivia.o_def()]))
  let t634 = @tactics.exists_tac(@term_syntax.parse_term("MAP((q : Form) => select((i : (Num) -> Term) => (∀ x : Num, IN(i(x), terms(FST(language({(p : Form)}))))) && q == formsubst(i, p)), (ps : List[Form]))"))
  let t633 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(ps : List[Form])"))(@tactics.strip_assume_tac))
  let t632 = @simp.rewrite_tac(@list.List([@theorems.unwind_thm2()]))
  let t733 = @list.List([@tactics.all_tac, @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_insert(), @sets.not_in_empty(), @sets.in_elim_thm(), @equal.gsym(@theorems.conj_assoc())])), t632), t633), t634), t635), @tactics.conj_tac), t732)])
  let t821 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("{formsubst((i : (Num) -> Term), (q : Form)) | IN(q, {(p : Form)}) && (∀ x : Num, IN(i(x), terms(FST(language({p})))))}"), @fol_prop.compact_disj()))), fn(x631 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x630 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x628 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x626 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x620 : @kernel.Term) -> (((@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) {
            fn(x621 : (@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
              let s622 = @tactics.subgoal_then(x620, x621)
              fn(x623 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
                s622(x623)
              }
            }
          })(x626)(fn(x624 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            let th = x624
            @simp.rewrite_tac(@list.List([th]))
          })
        })(((x627 : @kernel.Term) => @lib.funpow(2, @equal.lhand, x627))(x628))
      })((fn(x629 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x629.1
      })(x630))
    })(x631)(x631)
  }), t733), t734), t738), t799), t803), t806), t813), t814), t815), t816), t817), t818), t819), t820)
  uniformity_c.set(@tactics.prove(@term_syntax.parse_term("qfree((p : Form)) && (∀ C : ((Term) -> Bool, (Num, List[Term]) -> Term, (Num, List[Term]) -> Bool), ∀ v : (Num) -> Term, !(Dom(C) == {}) && valuation(C, v) → holds(C, v, ITLIST(op_q_q, (xs : List[Num]), p))) → (∃ is_ : List[(Num) -> Term], (∀ i : (Num) -> Term, ∀ x : Num, MEM(i, is_) → terms(FST(language({p})), i(x))) && (∀ d : (Form) -> Bool, pholds(d, ITLIST(op_bar_bar, MAP((i : (Num) -> Term) => formsubst(i, p), is_), False))))"), t821))
}

///|
let uniformity_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("UNIFORMITY")

///|
/// `UNIFORMITY`
pub fn uniformity() -> @kernel.Thm {
  uniformity_c.get()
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
}
