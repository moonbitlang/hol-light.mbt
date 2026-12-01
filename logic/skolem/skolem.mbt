// Translated from upstream Logic/skolem.ml; edit this file directly.

///|
/// HOLDS_EXISTS_LEMMA
fn step_1() -> Unit raise {
  let t7 = @simp.asm_rewrite_tac(@list.List([]))
  let t6 = @tactics.exists_tac(@term_syntax.parse_term("(preds : ((Num, Num)) -> Bool)"))
  let t5 = @tactics.match_mp_tac(@fol.interpretation_termval())
  let t4 = @simp.asm_rewrite_tac(@list.List([]))
  let t3 = @tactics.exists_tac(@term_syntax.parse_term("termval((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), (v : (Num) -> A), (t : Term))"))
  let t2 = @simp.rewrite_tac(@list.List([@fol.holds_v1()]))
  let t1 = @simp.rewrite_tac(@list.List([@fol.holds_formsubst1()]))
  let t8 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1), t2), @tactics.disch_tac), t3), t4), t5), t6), t7)
  holds_exists_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ t : Term, ∀ x : Num, ∀ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), ∀ v : (Num) -> A, ∀ preds : ((Num, Num)) -> Bool, interpretation((functions_term(t), preds), M) && valuation(M, v) && holds(M, v, formsubst(valmod((x, t), V), p)) → holds(M, v, op_q_q(x, p))"), t8))
}

///|
let holds_exists_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("HOLDS_EXISTS_LEMMA")

///|
/// `HOLDS_EXISTS_LEMMA`
pub fn holds_exists_lemma() -> @kernel.Thm {
  holds_exists_lemma_c.get()
}

///|
/// Skolem1_DEF
fn step_2() -> Unit raise {
  skolem1_def_c.set(@pair.new_definition(@term_syntax.parse_term("(Skolem1 : (Num, Num, Form) -> Form)((f : Num), (x : Num), (p : Form)) == formsubst(valmod((x, Fn(f, MAP(V, list_of_set(FV(op_q_q(x, p)))))), V), p)")))
}

///|
let skolem1_def_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("Skolem1_DEF")

///|
/// `Skolem1_DEF`
pub fn skolem1_def() -> @kernel.Thm {
  skolem1_def_c.get()
}

///|
/// HOLDS_SKOLEM1
fn step_3() -> Unit raise {
  let t9 = @sets.set_tac(@list.List([]))
  let t10 = @tactics.then_tac(@tactics.then_tac(@lists.list_induct_tac, @simp.asm_rewrite_tac(@list.List([@sets.set_of_list(), @fol.list_union(), @lists.map()]))), t9)
  let lemma1 = @tactics.prove(@term_syntax.parse_term("∀ l : List[_], LIST_UNION(MAP((x : _) => {x}, l)) == set_of_list(l)"), t10)
  let t11 = @tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([lemma1, @sets.set_of_list_of_set()])))
  let lemma2 = @tactics.prove(@term_syntax.parse_term("∀ s : (_) -> Bool, FINITE(s) → LIST_UNION(MAP((x : _) => {x}, list_of_set(s))) == s"), t11)
  let t24 = @meson.asm_meson_tac(@list.List([]))
  let t21 = @drule.match_mp(@fol.holds_functions())
  let t23 = @tactics.disch_then(fn(x22 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x18 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s19 = @tactics.mp_tac(x18)
      fn(x20 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s19(x20)
      }
    })(t21(x22))
  })
  let t25 = @tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.conjuncts_then2(fn(x12 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s13 = @tactics.assume_tac(x12)
    fn(x14 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s13(x14)
    }
  }, fn(x15 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s16 = @tactics.mp_tac(x15)
    fn(x17 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s16(x17)
    }
  })), t23), t24)
  let lemma3 = @tactics.prove(@term_syntax.parse_term("holds((M : ((_) -> Bool, (Num, List[_]) -> _, (Num, List[_]) -> Bool)), (v : (Num) -> _), (p : Form)) && Dom(M) == Dom((M' : ((_) -> Bool, (Num, List[_]) -> _, (Num, List[_]) -> Bool))) && (∀ P : Num, ∀ zs : List[_], Pred(M, P, zs) == Pred(M', P, zs)) && (∀ f : Num, ∀ zs : List[_], IN((f, LENGTH(zs)), functions_form(p)) → Fun(M, f, zs) == Fun(M', f, zs)) → holds(M', v, p)"), t25)
  let t314 = @simp.rewrite_tac(@list.List([@sets.subset_union()]))
  let t313 = @tactics.first_assum(fn(x311 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_12 = x311
    @simp.rewrite_tac(@list.List([@drule.match_mp(@fol.formsubst_functions_form_1())(th_12)]))
  })
  let t310 = @tactics.match_mp_tac(@fol.interpretation_sublanguage())
  let t309 = @simp.rewrite_tac(@list.List([@fol.language_1()]))
  let t308 = @tactics.undisch_tac(@term_syntax.parse_term("interpretation(language({formsubst(valmod(((x : Num), Fn((f : Num), MAP(V, list_of_set(FV(op_q_q(x, (p : Form))))))), V), p)}), (N : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)))"))
  let t307 = @simp.asm_rewrite_tac(@list.List([]))
  let t306 = @tactics.exists_tac(@term_syntax.parse_term("predicates_form(formsubst(valmod(((x : Num), Fn((f : Num), MAP(V, list_of_set(FV(op_q_q(x, (p : Form))))))), V), p))"))
  let t305 = @tactics.exists_tac(@term_syntax.parse_term("Fn((f : Num), MAP(V, list_of_set(FV(op_q_q((x : Num), (p : Form))))))"))
  let t315 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(holds_exists_lemma()), t305), t306), t307), t308), t309), t310), t313), t314)
  let t304 = @simp.asm_rewrite_tac(@list.List([]))
  let t303 = @simp.rewrite_tac(@list.List([@lists.itlist(), @lists.map2(), @lists.map(), @fol.valmod()]))
  let t302 = @simp.rewrite_tac(@list.List([@lists.mem()]))
  let t300 = @term_syntax.parse_term("(l : List[Num])")
  let t301 = @tactics.spec_tac(@term_syntax.parse_term("list_of_set(FV(op_q_q((x : Num), (p : Form))))"), t300)
  let t298 = @simp.asm_rewrite_tac(@list.List([@fol.exists_def(), @fol.not_def(), @fol.fv(), @sets.in_delete(), @sets.in_union(), @sets.not_in_empty()]))
  let t299 = @list.List([@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("IN((z : Num), FV(op_q_q((x : Num), (p : Form))))"), fn(x296 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_11 = x296
    @meson.meson_tac(@list.List([th_11, @sets.mem_list_of_set(), @fol.fv_finite()]))
  }), t298), @tactics.all_tac])
  let t295 = @tactics.subgoal_then(@term_syntax.parse_term("MEM((z : Num), list_of_set(FV(op_q_q((x : Num), (p : Form)))))"), fn(x292 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s293 = @tactics.mp_tac(x292)
    fn(x294 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s293(x294)
    }
  })
  let t291 = @simp.asm_rewrite_tac(@list.List([]))
  let t290 = @class.asm_cases_tac(@term_syntax.parse_term("(z : Num) == (x : Num)"))
  let t289 = @simp.rewrite_tac(@list.List([@fol.valmod()]))
  let t288 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Num)"))
  let t287 = @tactics.match_mp_tac(@fol.holds_valuation())
  let t286 = @tactics.x_gen_tac(@term_syntax.parse_term("(a : A)"))
  let t284 = @simp.asm_rewrite_tac(@list.List([@fol.valuation()]))
  let t283 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@fol.valuation(), @fol.dom_def()])))
  let t280 = @simp.rewrite_rule(@list.List([@fol.holds_v1()]))
  let t282 = @tactics.first_assum(fn(x281 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t280(x281))
  })
  let t279 = @tactics.conv_tac(@class.select_conv)
  let t285 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("IN(select((a : A) => IN(a, Dom((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)))) && holds(M, valmod(((x : Num), a), (v : (Num) -> A)), (p : Form))), Dom(M)) && holds(M, valmod((x, select((a : A) => IN(a, Dom(M)) && holds(M, valmod((x, a), v), p))), v), p)"), fn(x278 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x275 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s276 = @tactics.accept_tac(x275)
      fn(x277 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s276(x277)
      }
    })(@bool.conjunct2(x278))
  }), t279), t282), t283), t284)])
  let t274 = @tactics.subgoal_then(@term_syntax.parse_term("∀ a : A, holds((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), valmod(((x : Num), a), ITLIST(valmod, MAP2((x : Num) => (a : A) => (x, a), list_of_set(FV(op_q_q(x, (p : Form)))), MAP((y : Num) => (v : (Num) -> A)(y), list_of_set(FV(op_q_q(x, p))))), (z : Num) => select((c : A) => IN(c, Dom(M))))), p) == holds(M, valmod((x, a), v), p)"), fn(x272 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_10 = x272
    @simp.rewrite_tac(@list.List([th_10]))
  })
  let t270 = @tactics.disch_then(fn(x268 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_9 = x268
    @simp.rewrite_tac(@list.List([th_9]))
  })
  let t267 = @simp.rewrite_tac(@list.List([@fol.exists_def(), @fol.functions_form(), @fol.not_def(), @sets.union_empty()]))
  let t266 = @tactics.undisch_tac(@term_syntax.parse_term("!IN(((f : Num), CARD(FV(op_q_q((x : Num), (p : Form))))), functions_form(op_q_q(x, p)))"))
  let t265 = @simp.asm_rewrite_tac(@list.List([]))
  let t264 = @tactics.undisch_tac(@term_syntax.parse_term("IN(((f' : Num), LENGTH((zs : List[A]))), functions_form((p : Form)))"))
  let t263 = @simp.rewrite_tac(@list.List([]))
  let t271 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), @class.cond_cases_tac), t263), t264), t265), t266), t267), t270)])
  let t262 = @simp.rewrite_tac(@list.List([@fol.dom_def(), @fol.pred_def(), @fol.fun_def()]))
  let t261 = @tactics.match_mp_tac(lemma3)
  let t260 = @simp.rewrite_tac(@list.List([]))
  let t258 = @simp.rewrite_tac(@list.List([@fol.fv_finite()]))
  let t259 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@sets.length_list_of_set()), t258), @tactics.all_tac])
  let t257 = @tactics.subgoal_then(@term_syntax.parse_term("LENGTH(list_of_set(FV(op_q_q((x : Num), (p : Form))))) == CARD(FV(op_q_q(x, p)))"), fn(x254 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s255 = @tactics.subst1_tac(x254)
    fn(x256 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s255(x256)
    }
  })
  let t253 = @simp.rewrite_tac(@list.List([@fol.fun_def(), @lists.length_map()]))
  let t252 = @simp.rewrite_tac(@list.List([@trivia.o_def(), @fol.termval()]))
  let t251 = @simp.rewrite_tac(@list.List([@equal.gsym(@lists.map_o())]))
  let t250 = @simp.rewrite_tac(@list.List([@fol.termval()]))
  let t249 = @tactics.x_gen_tac(@term_syntax.parse_term("(v : (Num) -> A)"))
  let t248 = @simp.rewrite_tac(@list.List([@fol.holds_formsubst1()]))
  let t244 = @meson.meson_tac(@list.List([]))
  let t243 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.extension())]))
  let t242 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_unions(), @sets.in_elim_thm()]))
  let t241 = @tactics.subgoal_then(@term_syntax.parse_term("∀ p : Form, UNIONS({functions_form((q : Form)) | q == p}) == functions_form(p)"), fn(x239 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_8 = x239
    @simp.asm_rewrite_tac(@list.List([th_8]))
  })
  let t238 = @simp.rewrite_tac(@list.List([@fol.functions(), @sets.in_insert(), @sets.not_in_empty()]))
  let t237 = @simp.asm_rewrite_tac(@list.List([]))
  let t236 = @tactics.first_assum(@tactics.match_mp_tac)
  let t245 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@fol.interpretation(), @fol.language()]))), @tactics.strip_tac), t236), t237), t238), t241), @tactics.gen_tac), t242), t243), t244)
  let t235 = @simp.asm_rewrite_tac(@list.List([]))
  let t234 = @simp.rewrite_tac(@list.List([@fol.valmod()]))
  let t233 = @simp.rewrite_tac(@list.List([@lists.map2(), @lists.itlist()]))
  let t232 = @simp.asm_rewrite_tac(@list.List([]))
  let t231 = @tactics.disch_then(fn(x226 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_7 = x226
    @tactics.then_tac(@tactics.disch_tac, @tactics.ante_res_then(fn(x228 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s229 = @tactics.mp_tac(x228)
      fn(x230 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s229(x230)
      }
    })(th_7))
  })
  let t225 = @simp.rewrite_tac(@list.List([@nums.suc_inj()]))
  let t224 = @simp.rewrite_tac(@list.List([@lists.length(), @nums.not_suc()]))
  let t222 = @simp.asm_rewrite_tac(@list.List([@sets.member_not_empty()]))
  let t221 = @tactics.conv_tac(@class.select_conv)
  let t220 = @simp.rewrite_tac(@list.List([@lists.map2(), @lists.itlist()]))
  let t219 = @tactics.disch_then(fn(x216 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s217 = @tactics.subst1_tac(x216)
    fn(x218 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s217(x218)
    }
  })
  let t223 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@lists.length_eq_nil()]))), t219), t220), t221), t222), @tactics.all_tac])
  let t215 = @simp.rewrite_tac(@list.List([@lists.all(), @lists.itlist(), @lists.map2(), @lists.length()]))
  let t213 = @term_syntax.parse_term("(zs : List[A])")
  let t214 = @tactics.spec_tac(@term_syntax.parse_term("(zs : List[A])"), t213)
  let t211 = @term_syntax.parse_term("(xs : List[Num])")
  let t212 = @tactics.spec_tac(@term_syntax.parse_term("list_of_set(FV(op_q_q((x : Num), (p : Form))))"), t211)
  let t209 = @simp.rewrite_tac(@list.List([@fol.fv_finite()]))
  let t208 = @tactics.match_mp_tac(@sets.length_list_of_set())
  let t210 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t208), t209), @tactics.all_tac])
  let t207 = @tactics.subgoal_then(@term_syntax.parse_term("LENGTH(list_of_set(FV(op_q_q((x : Num), (p : Form))))) == LENGTH((zs : List[A]))"), fn(x204 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s205 = @tactics.mp_tac(x204)
    fn(x206 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s205(x206)
    }
  })
  let t203 = @tactics.undisch_tac(@term_syntax.parse_term("ALL((x : A) => IN(x, Dom((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)))), (zs : List[A]))"))
  let t202 = @simp.rewrite_tac(@list.List([@fol.valuation()]))
  let t201 = @tactics.disch_then(@tactics.match_mp_tac)
  let t200 = @simp.rewrite_tac(@list.List([@fol.holds_v1()]))
  let t199 = @tactics.undisch_tac(@term_syntax.parse_term("∀ v : (Num) -> A, valuation((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), v) → holds(M, v, op_q_q((x : Num), (p : Form)))"))
  let t246 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.subgoal_then(@term_syntax.parse_term("∃ a : A, IN(a, Dom((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)))) && holds(M, valmod(((x : Num), a), ITLIST(valmod, MAP2((x : Num) => (a : A) => (x, a), list_of_set(FV(op_q_q(x, (p : Form)))), (zs : List[A])), (z : Num) => select((c : A) => IN(c, Dom(M))))), p)"), fn(x197 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_6 = x197
    @simp.rewrite_tac(@list.List([@class.select_rule(th_6)]))
  })), t199), t200), t201), t202), t203), t207), t210), t212), t214), @lists.list_induct_tac), t215), t223), @lists.list_induct_tac), t224), t225), t231), t232), @tactics.disch_tac), t233), @tactics.gen_tac), t234), @class.cond_cases_tac), t235), t245])
  let t196 = @simp.asm_rewrite_tac(@list.List([]))
  let t195 = @simp.rewrite_tac(@list.List([@sets.in_insert(), @pair.pair_eq()]))
  let t194 = @tactics.x_gen_tac(@term_syntax.parse_term("(zs : List[A])"))
  let t193 = @tactics.x_gen_tac(@term_syntax.parse_term("(g : Num)"))
  let t192 = @simp.rewrite_tac(@list.List([@fol.dom_def(), @fol.fun_def()]))
  let t190 = @simp.rewrite_tac(@list.List([@fol.fv_finite()]))
  let t189 = @tactics.match_mp_tac(@sets.length_list_of_set())
  let t188 = @simp.rewrite_tac(@list.List([@lists.length_map()]))
  let t187 = @simp.rewrite_tac(@list.List([@sets.in_insert(), @sets.not_in_empty()]))
  let t185 = @sets.set_tac(@list.List([]))
  let t186 = @list.List([@tactics.then_tac(@tactics.then_tac(@lists.list_induct_tac, @simp.asm_rewrite_tac(@list.List([@fol.list_union(), @lists.map(), @fol.functions_term()]))), t185), @tactics.all_tac])
  let t184 = @tactics.subgoal_then(@term_syntax.parse_term("∀ l : List[Num], LIST_UNION(MAP(functions_term, MAP(V, l))) == {}"), fn(x182 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_5 = x182
    @simp.rewrite_tac(@list.List([th_5]))
  })
  let t181 = @simp.rewrite_tac(@list.List([@fol.functions_term()]))
  let t180 = @simp.gen_rewrite_tac(fn(x177 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s178 = @equal.rand_conv(x177)
    fn(x179 : @kernel.Term) -> @kernel.Thm raise {
      s178(x179)
    }
  }, @list.List([@theorems.disj_sym()]))
  let t176 = @tactics.x_gen_tac(@term_syntax.parse_term("(fa : (Num, Num))"))
  let t175 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_insert(), @sets.in_union()]))
  let t174 = @tactics.disch_then(fn(x171 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s172 = @tactics.subst1_tac(x171)
    fn(x173 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s172(x173)
    }
  })
  let t169 = @meson.meson_tac(@list.List([]))
  let t168 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.extension())]))
  let t170 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_unions(), @sets.in_elim_thm()]))), t168), t169), @tactics.all_tac])
  let t167 = @tactics.subgoal_then(@term_syntax.parse_term("∀ p : Form, UNIONS({functions_form((q : Form)) | q == p}) == functions_form(p)"), fn(x165 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_4 = x165
    @simp.rewrite_tac(@list.List([th_4]))
  })
  let t164 = @simp.rewrite_tac(@list.List([@fol.functions(), @sets.in_insert(), @sets.not_in_empty()]))
  let t162 = @sets.set_tac(@list.List([]))
  let t161 = @simp.asm_rewrite_tac(@list.List([@fol.list_union(), @lists.map(), @fol.fvt(), @sets.set_of_list()]))
  let t159 = @term_syntax.parse_term("(l : List[Num])")
  let t160 = @tactics.spec_tac(@term_syntax.parse_term("list_of_set(FV(op_q_q((x : Num), (p : Form))))"), t159)
  let t157 = @simp.rewrite_tac(@list.List([@fol.fv_finite()]))
  let t156 = @tactics.match_mp_tac(@sets.set_of_list_of_set())
  let t158 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@equal.sym_conv), t156), t157), @tactics.all_tac])
  let t163 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("FV(op_q_q((x : Num), (p : Form))) == set_of_list(list_of_set(FV(op_q_q(x, p))))"), fn(x151 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_3 = x151
    @simp.gen_rewrite_tac(fn(x153 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s154 = @equal.rand_conv(x153)
      fn(x155 : @kernel.Term) -> @kernel.Thm raise {
        s154(x155)
      }
    }, @list.List([th_3]))
  }), t158), t160), @lists.list_induct_tac), t161), t162), @tactics.all_tac])
  let t150 = @tactics.subgoal_then(@term_syntax.parse_term("LIST_UNION(MAP(FVT, MAP(V, list_of_set(FV(op_q_q((x : Num), (p : Form))))))) == FV(op_q_q(x, p))"), fn(x148 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x148
    @simp.asm_rewrite_tac(@list.List([th_2]))
  })
  let t147 = @simp.asm_rewrite_tac(@list.List([@fol.fvt()]))
  let t145 = @term_syntax.parse_term("(p : Form)")
  let t146 = @term_syntax.parse_term("Fn((f : Num), MAP(V, list_of_set(FV(op_q_q((x : Num), (p : Form))))))")
  let t191 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(x : Num)"), t146, t145]), @fol.formsubst_functions_form_1())), t147), t150), t163), t164), t167), t170), t174), t175), t176), t180), @tactics.ap_term_tac), t181), t184), t186), t187), @tactics.ap_term_tac), @tactics.ap_term_tac), t188), t189), t190), @tactics.all_tac])
  let t144 = @tactics.subgoal_then(@term_syntax.parse_term("functions({formsubst(valmod(((x : Num), Fn((f : Num), MAP(V, list_of_set(FV(op_q_q(x, (p : Form))))))), V), p)}) == INSERT((f, CARD(FV(op_q_q(x, p)))), functions_form(p))"), fn(x141 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s142 = @tactics.subst1_tac(x141)
    fn(x143 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s142(x143)
    }
  })
  let t247 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.language(), @fol.interpretation()])), t144), t191), t192), t193), t194), t195), @class.cond_cases_tac), t196), t246), @tactics.all_tac])
  let t139 = @simp.asm_rewrite_tac(@list.List([]))
  let t140 = @list.List([@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t139), @tactics.all_tac])
  let t138 = @simp.asm_rewrite_tac(@list.List([@fol.dom_def(), @fol.pred_def(), @fol.fun_def()]))
  let t316 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(Dom((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool))), (g : Num) => (zs : List[A]) => if g == (f : Num) && LENGTH(zs) == CARD(FV(op_q_q((x : Num), (p : Form)))) { select((a : A) => IN(a, Dom(M)) && holds(M, valmod((x, a), ITLIST(valmod, MAP2((x : Num) => (a : A) => (x, a), list_of_set(FV(op_q_q(x, p))), zs), (z : Num) => select((c : A) => IN(c, Dom(M))))), p)) } else { Fun(M, g, zs) }, Pred(M))")), t138), @tactics.conj_tac), t140), @tactics.conj_tac), t247), t248), t249), @tactics.disch_tac), t250), t251), t252), t253), t257), t259), t260), t261), t262), @tactics.conj_tac), t271), t274), t285), t286), t287), t288), @tactics.disch_tac), t289), t290), t291), t295), t299), t301), @lists.list_induct_tac), t302), t303), @class.cond_cases_tac), t304), t315])
  let t137 = @tactics.repeat_tac(@tactics.strip_tac)
  let t135 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_insert(), @sets.in_union(), @sets.not_in_empty(), @theorems.disj_aci()]))
  let t134 = @simp.rewrite_tac(@list.List([@fol.exists_def(), @fol.not_def(), @fol.functions_form()]))
  let t132 = @simp.rewrite_tac(@list.List([@fol.fv_finite()]))
  let t133 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@sets.length_list_of_set()), t132), @tactics.all_tac])
  let t131 = @tactics.subgoal_then(@term_syntax.parse_term("LENGTH(list_of_set(FV(op_q_q((x : Num), (p : Form))))) == CARD(FV(op_q_q(x, p)))"), fn(x128 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s129 = @tactics.subst1_tac(x128)
    fn(x130 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s129(x130)
    }
  })
  let t127 = @simp.rewrite_tac(@list.List([@lists.length_map()]))
  let t125 = @sets.set_tac(@list.List([]))
  let t126 = @list.List([@tactics.then_tac(@tactics.then_tac(@lists.list_induct_tac, @simp.asm_rewrite_tac(@list.List([@fol.list_union(), @lists.map(), @fol.functions_term()]))), t125), @tactics.all_tac])
  let t124 = @tactics.subgoal_then(@term_syntax.parse_term("∀ l : List[Num], LIST_UNION(MAP(functions_term, MAP(V, l))) == {}"), fn(x122 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x122
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t136 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.functions_term()])), t124), t126), t127), t131), t133), t134), t135), @tactics.all_tac])
  let t121 = @list.List([@simp.rewrite_tac(@list.List([@fol.exists_def(), @fol.not_def(), @fol.functions_form(), @sets.union_empty(), @sets.subset_union()])), @tactics.all_tac])
  let t120 = @tactics.first_assum(fn(x118 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x118
    @simp.rewrite_tac(@list.List([@drule.match_mp(@fol.formsubst_functions_form_1())(th)]))
  })
  let t117 = @list.List([@simp.rewrite_tac(@list.List([@fol.predicates_form(), @fol.exists_def(), @fol.not_def(), @sets.union_empty()])), @tactics.all_tac])
  let t116 = @simp.rewrite_tac(@list.List([@fol.formsubst_predicates()]))
  let t114 = @meson.meson_tac(@list.List([]))
  let t113 = @simp.rewrite_tac(@list.List([@fol.fv(), @fol.exists_def(), @fol.not_def(), @sets.union_empty(), @sets.in_delete()]))
  let t112 = @tactics.undisch_tac(@term_syntax.parse_term("IN((x : Num), FV((p : Form)))"))
  let t111 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_elim_thm()]))
  let t109 = @bool.spec(@term_syntax.parse_term("op_q_q((x : Num), (p : Form))"), @fol.fv_finite())
  let t110 = @simp.rewrite_tac(@list.List([@drule.match_mp(lemma2)(t109)]))
  let t108 = @simp.rewrite_tac(@list.List([@fol.fvt()]))
  let t107 = @simp.rewrite_tac(@list.List([@equal.gsym(@lists.map_o()), @trivia.o_def()]))
  let t106 = @simp.rewrite_tac(@list.List([@fol.fvt(), @sets.not_in_empty(), @sets.in_insert()]))
  let t105 = @tactics.conv_tac(@equal.once_depth_conv(@class.cond_elim_conv))
  let t104 = @simp.rewrite_tac(@list.List([@fol.valmod()]))
  let t115 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.formsubst_fv()])), t104), t105), t106), t107), t108), t110), t111), t112), t113), t114), @tactics.all_tac])
  let t103 = @simp.asm_rewrite_tac(@list.List([@prenex.size_formsubst(), @prenex.size_v1(), @int.arith_rule(@term_syntax.parse_term("(x : Num) < 3 + x"))]))
  let t102 = @simp.asm_rewrite_tac(@list.List([@prenex.prenex_formsubst()]))
  let t101 = @simp.rewrite_tac(@list.List([skolem1_def()]))
  let t100 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@prenex.prenex()])))
  let t90 = @meson.meson_tac(@list.List([]))
  let t89 = @tactics.conv_tac(@equal.once_depth_conv(@class.cond_elim_conv))
  let t88 = @tactics.undisch_tac(@term_syntax.parse_term("!IN((x : Num), FV((p : Form)))"))
  let t87 = @simp.rewrite_tac(@list.List([@fol.valmod()]))
  let t86 = @tactics.match_mp_tac(@fol.holds_valuation())
  let t85 = @tactics.match_mp_tac(@theorems.eq_imp())
  let t84 = @tactics.undisch_tac(@term_syntax.parse_term("holds((N : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), (v : (Num) -> A), (p : Form))"))
  let t83 = @simp.asm_rewrite_tac(@list.List([]))
  let t82 = @tactics.exists_tac(@term_syntax.parse_term("(a : A)"))
  let t81 = @simp.rewrite_tac(@list.List([@fol.holds_v1()]))
  let t78 = @term_syntax.parse_term("(a : A)")
  let t80 = @tactics.disch_then((x79 : @kernel.Thm) => @tactics.x_choose_tac(t78, x79))
  let t76 = @simp.gen_rewrite_rule(fn(x75 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x75
  }, @list.List([@equal.gsym(@sets.member_not_empty())]))
  let t91 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(fn(x77 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x72 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s73 = @tactics.mp_tac(x72)
      fn(x74 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s73(x74)
      }
    })(t76(x77))
  }), t80), t81), t82), t83), t84), t85), t86), t87), t88), t89), t90)
  let t71 = @meson.meson_tac(@list.List([]))
  let t70 = @tactics.conv_tac(@equal.once_depth_conv(@class.cond_elim_conv))
  let t69 = @tactics.undisch_tac(@term_syntax.parse_term("!IN((x : Num), FV((p : Form)))"))
  let t68 = @simp.rewrite_tac(@list.List([@fol.valmod()]))
  let t67 = @tactics.match_mp_tac(@fol.holds_valuation())
  let t66 = @tactics.match_mp_tac(@theorems.eq_imp())
  let t65 = @tactics.disch_then(@tactics.choose_then(fn(x64 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x61 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s62 = @tactics.mp_tac(x61)
      fn(x63 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s62(x63)
      }
    })(@bool.conjunct2(x64))
  }))
  let t60 = @simp.rewrite_tac(@list.List([@fol.holds_v1()]))
  let t59 = @tactics.disch_then(@tactics.ante_res_then(fn(x56 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s57 = @tactics.mp_tac(x56)
    fn(x58 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s57(x58)
    }
  }))
  let t92 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(fn(x55 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x54 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x52 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x51 : (@kernel.Term, @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x49 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            (fn(x48 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
              (fn(x47 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
                (fn(x44 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
                  let s45 = @tactics.exists_tac(x44)
                  fn(x46 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
                    s45(x46)
                  }
                })(@kernel.rand(x47))
              })(@kernel.rand(x48))
            })(@equal.lhand(x49))
          })((fn(x50 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
            x50.1
          })(x51))
        })(@basics.dest_exists(x52))
      })((fn(x53 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term raise {
        x53.1
      })(x54))
    })(x55)(x55)
  }, @simp.asm_rewrite_tac(@list.List([]))), @tactics.gen_tac), t59), t60), t65), t66), t67), t68), t69), t70), t71)
  let t43 = @sets.set_tac(@list.List([]))
  let t93 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.exists_def(), @fol.not_def(), @fol.functions_form(), @sets.union_empty()])), t43)
  let t94 = @simp.rewrite_tac(@list.List([@fol.exists_def(), @fol.not_def(), @fol.functions_form(), @sets.union_empty(), @sets.subset_refl()]))
  let t95 = @simp.rewrite_tac(@list.List([@fol.exists_def(), @fol.not_def(), @fol.predicates_form(), @sets.union_empty()]))
  let t96 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@prenex.size_v1()])), @int.arith_tac)
  let t42 = @meson.meson_tac(@list.List([]))
  let t41 = @simp.rewrite_tac(@list.List([@fol.fv(), @fol.exists_def(), @fol.not_def(), @sets.extension(), @sets.in_union(), @sets.in_delete(), @sets.not_in_empty()]))
  let t97 = @tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!IN((x : Num), FV((p : Form)))")), t41), t42)
  let t40 = @simp.asm_rewrite_tac(@list.List([]))
  let t98 = @list.List([@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@prenex.prenex()]))), t40), t97, t96, t95, t94, t93, t92, t91])
  let t39 = @tactics.repeat_tac(@tactics.strip_tac)
  let t38 = @simp.asm_rewrite_tac(@list.List([]))
  let t36 = @simp.asm_rewrite_tac(@list.List([]))
  let t35 = @simp.rewrite_tac(@list.List([@fol.valmod()]))
  let t34 = @tactics.match_mp_tac(@fol.formsubst_valuation())
  let t33 = @simp.rewrite_tac(@list.List([skolem1_def()]))
  let t37 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x30 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s31 = @equal.rand_conv(x30)
    fn(x32 : @kernel.Term) -> @kernel.Thm raise {
      s31(x32)
    }
  }, @list.List([@equal.gsym(@fol.formsubst_triv())])), t33), t34), @tactics.gen_tac), t35), @class.cond_cases_tac), t36), @tactics.all_tac])
  let t99 = @list.List([@tactics.all_tac, @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("Skolem1((f : Num), (x : Num), (p : Form)) == p"), fn(x27 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s28 = @tactics.subst1_tac(x27)
    fn(x29 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s28(x29)
    }
  }), t37), t38), t39), t98)])
  let t26 = @class.asm_cases_tac(@term_syntax.parse_term("IN((x : Num), FV((p : Form)))"))
  let t317 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t26), t99), t100), t101), t102), t103), @tactics.conj_tac), t115), t116), @tactics.conj_tac), t117), t120), @tactics.conj_tac), t121), @tactics.conj_tac), t136), t137), t316)
  holds_skolem1_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Num, ∀ x : Num, ∀ p : Form, prenex(op_q_q(x, p)) && !IN((f, CARD(FV(op_q_q(x, p)))), functions_form(op_q_q(x, p))) → prenex(Skolem1(f, x, p)) && FV(Skolem1(f, x, p)) == FV(op_q_q(x, p)) && size(Skolem1(f, x, p)) < size(op_q_q(x, p)) && predicates_form(Skolem1(f, x, p)) == predicates_form(op_q_q(x, p)) && SUBSET(functions_form(op_q_q(x, p)), functions_form(Skolem1(f, x, p))) && SUBSET(functions_form(Skolem1(f, x, p)), INSERT((f, CARD(FV(op_q_q(x, p)))), functions_form(op_q_q(x, p)))) && (∀ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), interpretation(language({p}), M) && !(Dom(M) == {}) && (∀ v : (Num) -> A, valuation(M, v) → holds(M, v, op_q_q(x, p))) → (∃ M' : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), Dom(M') == Dom(M) && Pred(M') == Pred(M) && (∀ g : Num, ∀ zs : List[A], !(g == f) || !(LENGTH(zs) == CARD(FV(op_q_q(x, p)))) → Fun(M', g, zs) == Fun(M, g, zs)) && interpretation(language({Skolem1(f, x, p)}), M') && (∀ v : (Num) -> A, valuation(M', v) → holds(M', v, Skolem1(f, x, p))))) && (∀ N : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), interpretation(language({Skolem1(f, x, p)}), N) && !(Dom(N) == {}) → (∀ v : (Num) -> A, valuation(N, v) && holds(N, v, Skolem1(f, x, p)) → holds(N, v, op_q_q(x, p))))"), t317))
}

///|
let holds_skolem1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("HOLDS_SKOLEM1")

///|
/// `HOLDS_SKOLEM1`
pub fn holds_skolem1() -> @kernel.Thm {
  holds_skolem1_c.get()
}

///|
/// Skolems_EXISTENCE
fn step_4() -> Unit raise {
  let t346 = @simp.rewrite_tac(@list.List([@prenex.size_v1()]))
  let t345 = @simp.rewrite_tac(@list.List([skolem1_def(), @prenex.size_formsubst()]))
  let t344 = @tactics.first_assum(@tactics.match_mp_tac)
  let t341 = @bool.spec_all(@class.select_refl())
  let t342 = @equal.conv_rule(@equal.land_conv(@equal.once_depth_conv(@equal.sym_conv)), t341)
  let t343 = @simp.rewrite_tac(@list.List([@theorems.right_exists_and_thm(), @theorems.exists_refl(), @equal.gsym(@theorems.exists_refl()), @class.select_refl(), t342]))
  let t340 = @simp.rewrite_tac(@list.List([@prenex.prenex_distinct()]))
  let t339 = @tactics.first_x_assum(@tactics.choose_then(@tactics.choose_then(fn(x336 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s337 = @tactics.subst_all_tac(x336)
    fn(x338 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s337(x338)
    }
  })))
  let t335 = @simp.asm_rewrite_tac(@list.List([]))
  let t333 = @simp.rewrite_tac(@list.List([@prenex.size()]))
  let t332 = @tactics.first_assum(@tactics.match_mp_tac)
  let t329 = @bool.spec_all(@class.select_refl())
  let t330 = @equal.conv_rule(@equal.land_conv(@equal.once_depth_conv(@equal.sym_conv)), t329)
  let t331 = @simp.rewrite_tac(@list.List([@theorems.right_exists_and_thm(), @theorems.exists_refl(), @equal.gsym(@theorems.exists_refl()), @class.select_refl(), t330]))
  let t328 = @simp.rewrite_tac(@list.List([@fol.form_distinct(), @fol.form_inj()]))
  let t334 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(@tactics.choose_then(@tactics.choose_then(fn(x325 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s326 = @tactics.subst_all_tac(x325)
    fn(x327 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s326(x327)
    }
  }))), t328), t331), @tactics.ap_thm_tac), t332), t333), @int.arith_tac), @tactics.all_tac])
  let t324 = @simp.asm_rewrite_tac(@list.List([]))
  let t323 = @class.asm_cases_tac(@term_syntax.parse_term("∃ x : Num, ∃ p : Form, (r : Form) == op_bang_bang(x, p)"))
  let t322 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t321 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm()]))
  let t320 = @simp.rewrite_tac(@list.List([@prenex.ppat_def()]))
  let t319 = @tactics.repeat_tac(@tactics.strip_tac)
  let t318 = @simp.rewrite_tac(@list.List([]))
  let t347 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@prenex.size_rec())), t318), t319), t320), t321), t322), t323), t324), t334), @class.cond_cases_tac), t335), t339), t340), t343), @tactics.ap_thm_tac), t344), t345), t346), @int.arith_tac)
  skolems_existence_c.set(@tactics.prove(@term_syntax.parse_term("∀ J : Num, ∃ Skolems : (Form, Num) -> Form, ∀ r : Form, Skolems(r) == ((k : Num) => PPAT((x : Num) => (q : Form) => op_bang_bang(x, Skolems(q, k)), (x : Num) => (q : Form) => Skolems(Skolem1(NUMPAIR(J, k), x, q), SUC(k)), (p : Form) => p, r))"), t347))
}

///|
let skolems_existence_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("Skolems_EXISTENCE")

///|
/// `Skolems_EXISTENCE`
pub fn skolems_existence() -> @kernel.Thm {
  skolems_existence_c.get()
}

///|
/// Skolems_SPECIFICATION
fn step_5() -> Unit raise {
  let t348 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@class.skolem_thm(), @class.fun_eq_thm()]))(skolems_existence())]))
  skolems_specification_c.set(@tactics.prove(@term_syntax.parse_term("∃ Skolems : (Num, Form, Num) -> Form, ∀ J : Num, ∀ r : Form, ∀ k : Num, Skolems(J, r, k) == PPAT((x : Num) => (q : Form) => op_bang_bang(x, Skolems(J, q, k)), (x : Num) => (q : Form) => Skolems(J, Skolem1(NUMPAIR(J, k), x, q), SUC(k)), (p : Form) => p, r)"), t348))
}

///|
let skolems_specification_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("Skolems_SPECIFICATION")

///|
/// `Skolems_SPECIFICATION`
pub fn skolems_specification() -> @kernel.Thm {
  skolems_specification_c.get()
}

///|
/// Skolems_DEF
fn step_6() -> Unit raise {
  skolems_def_c.set(@nums.new_specification(@list.List(["Skolems"]))(skolems_specification()))
}

///|
let skolems_def_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("Skolems_DEF")

///|
/// `Skolems_DEF`
pub fn skolems_def() -> @kernel.Thm {
  skolems_def_c.get()
}

///|
/// HOLDS_SKOLEMS_INDUCTION
fn step_7() -> Unit raise {
  let t658 = @simp.asm_rewrite_tac(@list.List([]))
  let t657 = @tactics.match_mp_tac(@fol.interpretation_sublanguage())
  let t656 = @simp.rewrite_tac(@list.List([@fol.language_1()]))
  let t655 = @tactics.undisch_tac(@term_syntax.parse_term("interpretation(language({(s : Form)}), (N : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)))"))
  let t654 = @simp.asm_rewrite_tac(@list.List([]))
  let t653 = @tactics.first_assum(@tactics.match_mp_tac)
  let t651 = @term_syntax.parse_term("(v : (Num) -> A)")
  let t652 = @tactics.spec_tac(@term_syntax.parse_term("(v : (Num) -> A)"), t651)
  let t650 = @simp.rewrite_tac(@list.List([@theorems.imp_imp()]))
  let t649 = @tactics.mp_tac(@kernel.assume_rule(@term_syntax.parse_term("valuation((N : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), (v : (Num) -> A))")))
  let t648 = @tactics.disch_then(@tactics.ante_res_then(fn(x645 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s646 = @tactics.mp_tac(x645)
    fn(x647 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s646(x647)
    }
  }))
  let t644 = @tactics.disch_then(fn(x641 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_6 = x641
    let t643 = @tactics.mp_tac(th_6)
    @tactics.then_tac(@tactics.strip_assume_tac(th_6), t643)
  })
  let t640 = @tactics.disch_then(@tactics.ante_res_then(fn(x637 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s638 = @tactics.assume_tac(x637)
    fn(x639 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s638(x639)
    }
  }))
  let t659 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then(fn(x634 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_5 = x634
    let t636 = @tactics.mp_tac(th_5)
    @tactics.then_tac(@tactics.strip_assume_tac(th_5), t636)
  })), t640), @tactics.gen_tac), t644), t648), t649), t650), t652), t653), t654), t655), t656), t657), t658)
  let t633 = @meson.meson_tac(@list.List([@arith.le_refl()]))
  let t630 = @simp.gen_rewrite_rule(fn(x629 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x629
  }, @list.List([@class.not_exists_thm()]))
  let t632 = @tactics.first_assum(fn(x631 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x626 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s627 = @tactics.mp_tac(x626)
      fn(x628 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s627(x628)
      }
    })(t630(x631))
  })
  let t625 = @tactics.first_assum(@tactics.match_mp_tac)
  let t624 = @simp.rewrite_tac(@list.List([]))
  let t623 = @tactics.conv_tac(@class.contrapos_conv)
  let t622 = @list.List([@meson.meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("SUC((k : Num)) <= (l : Num) → k <= l"))])), @tactics.all_tac])
  let t621 = @tactics.disch_then(@tactics.disj_cases_then2(@tactics.ante_res_then(fn(x615 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s616 = @tactics.mp_tac(x615)
    fn(x617 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s616(x617)
    }
  }), fn(x618 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s619 = @tactics.mp_tac(x618)
    fn(x620 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s619(x620)
    }
  }))
  let t614 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t613 = @tactics.subgoal_then(@term_syntax.parse_term("!(Fun((M1 : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), (g : Num), (zs : List[A])) == Fun((M0 : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), g, zs)) || !(Fun(M0, g, zs) == Fun((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), g, zs))"), fn(x610 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s611 = @tactics.mp_tac(x610)
    fn(x612 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s611(x612)
    }
  })
  let t609 = @tactics.repeat_tac(@tactics.gen_tac)
  let t608 = @simp.asm_rewrite_tac(@list.List([]))
  let t607 = @tactics.exists_tac(@term_syntax.parse_term("(M1 : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool))"))
  let t606 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(M1 : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool))"))(@tactics.strip_assume_tac))
  let t605 = @list.List([@simp.asm_rewrite_tac(@list.List([])), @tactics.all_tac])
  let t603 = @tactics.ante_res_then(fn(x600 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s601 = @tactics.mp_tac(x600)
    fn(x602 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s601(x602)
    }
  })
  let t604 = @tactics.subgoal_then(@term_syntax.parse_term("interpretation(language({(q : Form)}), (M0 : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool))) && !(Dom(M0) == {}) && (∀ v : (Num) -> A, valuation(M0, v) → holds(M0, v, q))"), t603)
  let t599 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(M0 : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool))"))(@tactics.strip_assume_tac))
  let t597 = @simp.asm_rewrite_tac(@list.List([@fol.language_1()]))
  let t596 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@fol.language_1(), @fol.not_def(), @fol.exists_def(), @fol.functions_form(), @fol.predicates_form(), @sets.union_empty()])))
  let t598 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t596), t597), @tactics.all_tac])
  let t594 = @tactics.ante_res_then(fn(x591 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s592 = @tactics.mp_tac(x591)
    fn(x593 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s592(x593)
    }
  })
  let t595 = @tactics.subgoal_then(@term_syntax.parse_term("interpretation(language({(r : Form)}), (M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool))) && !(Dom(M) == {}) && (∀ v : (Num) -> A, valuation(M, v) → holds(M, v, op_q_q((x : Num), r)))"), t594)
  let t660 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t595), t598), t599), t604), t605), t606), t607), t608), t609), @tactics.disch_tac), t613), t614), t621), t622), t623), t624), @tactics.disch_tac), t625), t632), t633)
  let t590 = @meson.meson_tac(@list.List([@ind_types.numpair_inj(), @int.arith_rule(@term_syntax.parse_term("SUC((k : Num)) <= (l : Num) → k <= l")), @arith.le_refl()]))
  let t589 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_insert(), @sets.in_union(), @sets.in_elim_thm()]))
  let t588 = @tactics.undisch_tac(@term_syntax.parse_term("SUBSET(functions_form((q : Form)), INSERT((NUMPAIR((J : Num), (k : Num)), CARD(FV(op_q_q((x : Num), (r : Form))))), functions_form(op_q_q(x, r))))"))
  let t661 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("SUBSET(functions_form((s : Form)), UNION({(NUMPAIR(j, l), m) | j : Num, l : Num, m : Num | j == (J : Num) && SUC((k : Num)) <= l}, functions_form((q : Form))))")), t588), t589), t590)
  let t662 = @list.List([@meson.asm_meson_tac(@list.List([@sets.subset_trans()])), t661, t660, t659])
  let t587 = @tactics.repeat_tac(@tactics.conj_tac)
  let t586 = @simp.asm_rewrite_tac(@list.List([]))
  let t584 = @simp.abbrev_tac(@term_syntax.parse_term("(s : Form) == Skolems((J : Num), (q : Form), SUC((k : Num)))"))
  let t583 = @simp.rewrite_tac(@list.List([@prenex.ppat()]))
  let t582 = @simp.gen_rewrite_tac(fn(x579 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s580 = @equal.land_conv(x579)
    fn(x581 : @kernel.Term) -> @kernel.Thm raise {
      s580(x581)
    }
  }, @list.List([skolems_def()]))
  let t585 = @list.List([@tactics.then_tac(@tactics.then_tac(@fol.expand_tac("q"), t582), t583), t584])
  let t578 = @tactics.subgoal_then(@term_syntax.parse_term("Skolems((J : Num), op_q_q((x : Num), (r : Form)), (k : Num)) == Skolems(J, (q : Form), SUC(k))"), fn(x575 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s576 = @tactics.subst1_tac(x575)
    fn(x577 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s576(x577)
    }
  })
  let t573 = @meson.asm_meson_tac(@list.List([]))
  let t572 = @simp.rewrite_tac(@list.List([@sets.in_insert(), @ind_types.numpair_inj(), @pair.pair_eq()]))
  let t571 = @tactics.disch_then(@tactics.ante_res_then(fn(x568 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s569 = @tactics.mp_tac(x568)
    fn(x570 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s569(x570)
    }
  }))
  let t567 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.subset()])))
  let t574 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t567), t571), t572), t573), @tactics.all_tac])
  let t554 = @simp.asm_rewrite_tac(@list.List([@arith.lt()]))
  let t548 = @term_syntax.parse_term("(q : Form)")
  let t549 = @term_syntax.parse_term("SUC((k : Num))")
  let t550 = @list.List([@term_syntax.parse_term("(J : Num)"), t549, t548])
  let t553 = @tactics.disch_then(fn(x552 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x545 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s546 = @tactics.mp_tac(x545)
      fn(x547 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s546(x547)
      }
    })(((x551 : @kernel.Thm) => @bool.specl(t550, x551))(x552))
  })
  let t544 = @simp.asm_rewrite_tac(@list.List([]))
  let t543 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@prenex.size_v1()])))
  let t539 = @term_syntax.parse_term("size((q : Form))")
  let t542 = @tactics.first_x_assum(fn(x541 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x538 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x531 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s532 = @tactics.mp_tac(x531)
        fn(x533 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s532(x533)
        }
      })(((x537 : @kernel.Thm) => @lib.check(fn(x536 : @kernel.Thm) -> Bool raise {
        (fn(x534 : @kernel.Term) -> Bool raise {
          @basics.is_imp(x534)
        })((fn(x535 : @kernel.Thm) -> @kernel.Term raise {
          @kernel.concl(x535)
        })(x536))
      }, x537))(x538))
    })(((x540 : @kernel.Thm) => @bool.spec(t539, x540))(x541))
  })
  let t530 = @simp.abbrev_tac(@term_syntax.parse_term("(q : Form) == Skolem1(NUMPAIR((J : Num), (k : Num)), (x : Num), (r : Form))"))
  let t528 = @meson.asm_meson_tac(@list.List([@arith.lt_refl()]))
  let t529 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@prenex.prenex()])), t528), @tactics.all_tac])
  let t513 = @term_syntax.parse_term("(r : Form)")
  let t514 = @term_syntax.parse_term("(x : Num)")
  let t515 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("NUMPAIR((J : Num), (k : Num))"), t514, t513]), holds_skolem1()))
  let t509 = @meson.asm_meson_tac(@list.List([@fol.valuation_valmod()]))
  let t508 = @simp.rewrite_tac(@list.List([@fol.holds_v1()]))
  let t510 = @tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("holds((N : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), (v : (Num) -> A), op_bang_bang((x : Num), (q : Form)))")), t508), t509)
  let t505 = @meson.asm_meson_tac(@list.List([@fol.valuation_valmod()]))
  let t504 = @simp.rewrite_tac(@list.List([@fol.holds()]))
  let t503 = @simp.asm_rewrite_tac(@list.List([]))
  let t502 = @meson.meson_tac(@list.List([]))
  let t506 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@tactics.prove(@term_syntax.parse_term("(∀ x : _, (p : (_) -> Bool)(x) → (q : (_) -> Bool)(x)) → (∃ x : _, p(x)) → (∃ x : _, q(x))"), t502)), @tactics.gen_tac), @tactics.strip_tac), t503), t504), t505)
  let t501 = @simp.asm_rewrite_tac(@list.List([]))
  let t500 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@fol.valuation()])))
  let t499 = @tactics.disch_then(@tactics.match_mp_tac)
  let t498 = @simp.rewrite_tac(@list.List([@fol.valmod_triv()]))
  let t494 = @term_syntax.parse_term("(v : (Num) -> A)((x : Num))")
  let t497 = @tactics.disch_then(fn(x496 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x491 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s492 = @tactics.mp_tac(x491)
      fn(x493 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s492(x493)
      }
    })(((x495 : @kernel.Thm) => @bool.spec(t494, x495))(x496))
  })
  let t490 = @simp.rewrite_tac(@list.List([@fol.holds_v1()]))
  let t489 = @tactics.disch_then(fn(x483 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x483
    let t488 = @tactics.ante_res_then(fn(x485 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s486 = @tactics.mp_tac(x485)
      fn(x487 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s486(x487)
      }
    })(th_2)
    @tactics.then_tac(@tactics.assume_tac(th_2), t488)
  })
  let t507 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @tactics.gen_tac), t489), t490), t497), t498), t499), t500), t501), t506])
  let t482 = @tactics.ante_res_then(fn(x479 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s480 = @tactics.mp_tac(x479)
    fn(x481 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s480(x481)
    }
  })
  let t511 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("interpretation(language({(r : Form)}), (M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool))) && !(Dom(M) == {}) && (∀ v : (Num) -> A, valuation(M, v) → holds(M, v, r))"), t482), t507), t510])
  let t478 = @tactics.repeat_tac(@tactics.strip_tac)
  let t477 = @list.List([@meson.asm_meson_tac(@list.List([@prenex.universal_cases()])), @tactics.all_tac])
  let t476 = @simp.asm_rewrite_tac(@list.List([]))
  let t475 = @simp.rewrite_tac(@list.List([@equal.gsym(@fol.language_1())]))
  let t474 = @simp.rewrite_tac(@list.List([@fol.predicates_form(), @fol.functions_form(), @fol.language_1()]))
  let t473 = @simp.asm_rewrite_tac(@list.List([@fol.functions_form(), @fol.fv()]))
  let t472 = @simp.abbrev_tac(@term_syntax.parse_term("(q : Form) == Skolems((J : Num), (r : Form), (k : Num))"))
  let t470 = @meson.meson_tac(@list.List([]))
  let t469 = @tactics.subgoal_then(@term_syntax.parse_term("∃ z : Num, ∃ s : Form, op_bang_bang((x : Num), (r : Form)) == op_bang_bang(z, s)"), fn(x467 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x467
    @simp.simp_tac(@list.List([th_1, @prenex.ppat()]))
  })
  let t471 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x464 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s465 = @equal.land_conv(x464)
    fn(x466 : @kernel.Term) -> @kernel.Thm raise {
      s465(x466)
    }
  }, @list.List([skolems_def()])), t469), t470), @tactics.all_tac])
  let t463 = @tactics.subgoal_then(@term_syntax.parse_term("Skolems((J : Num), op_bang_bang((x : Num), (r : Form)), (k : Num)) == op_bang_bang(x, Skolems(J, r, k))"), fn(x460 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s461 = @tactics.subst1_tac(x460)
    fn(x462 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s461(x462)
    }
  })
  let t458 = @tactics.disch_then(@tactics.ante_res_then(fn(x455 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s456 = @tactics.mp_tac(x455)
    fn(x457 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s456(x457)
    }
  }))
  let t454 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@fol.functions_form()])))
  let t453 = @tactics.repeat_tac(@tactics.gen_tac)
  let t459 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t453), t454), t458), @int.arith_tac), @tactics.all_tac])
  let t435 = @term_syntax.parse_term("(r : Form)")
  let t436 = @term_syntax.parse_term("(k : Num)")
  let t437 = @list.List([@term_syntax.parse_term("(J : Num)"), t436, t435])
  let t440 = @tactics.disch_then(fn(x439 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x432 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s433 = @tactics.mp_tac(x432)
      fn(x434 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s433(x434)
      }
    })(((x438 : @kernel.Thm) => @bool.specl(t437, x438))(x439))
  })
  let t431 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(r : Num) < 1 + r"))]))
  let t428 = @term_syntax.parse_term("size((r : Form))")
  let t512 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x430 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x427 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x420 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s421 = @tactics.mp_tac(x420)
        fn(x422 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s421(x422)
        }
      })(((x426 : @kernel.Thm) => @lib.check(fn(x425 : @kernel.Thm) -> Bool raise {
        (fn(x423 : @kernel.Term) -> Bool raise {
          @basics.is_imp(x423)
        })((fn(x424 : @kernel.Thm) -> @kernel.Term raise {
          @kernel.concl(x424)
        })(x425))
      }, x426))(x427))
    })(((x429 : @kernel.Thm) => @bool.spec(t428, x429))(x430))
  }), t431), t440), fn(x452 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x451 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x449 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x447 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x441 : @kernel.Term) -> (((@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise {
            fn(x442 : (@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
              let s443 = @tactics.subgoal_then(x441, x442)
              fn(x444 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
                s443(x444)
              }
            }
          })(x447)(fn(x445 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            let th = x445
            @simp.rewrite_tac(@list.List([th]))
          })
        })(((x448 : @kernel.Term) => @lib.funpow(2, @equal.lhand, x448))(x449))
      })((fn(x450 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term raise {
        x450.1
      })(x451))
    })(x452)(x452)
  }), t459), @tactics.strip_tac), t463), t471), t472), t473), t474), t475), t476), @tactics.conj_tac), t477), t478), t511), @tactics.all_tac])
  let t419 = @tactics.disch_then(fn(x418 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x415 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s416 = @tactics.subst_all_tac(x415)
      fn(x417 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s416(x417)
      }
    })(@equal.sym(x418))
  })
  let t414 = @simp.rewrite_tac(@list.List([@prenex.size_v1()]))
  let t411 = @tactics.conjuncts_then2(fn(x405 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s406 = @tactics.subst_all_tac(x405)
    fn(x407 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s406(x407)
    }
  }, fn(x408 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s409 = @tactics.assume_tac(x408)
    fn(x410 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s409(x410)
    }
  })
  let t412 = @tactics.x_choose_then(@term_syntax.parse_term("(r : Form)"))(t411)
  let t413 = @tactics.disch_then(@tactics.disj_cases_then(@tactics.x_choose_then(@term_syntax.parse_term("(x : Num)"))(t412)))
  let t403 = @simp.asm_rewrite_tac(@list.List([]))
  let t391 = @simp.asm_rewrite_tac(@list.List([]))
  let t390 = @tactics.repeat_tac(@tactics.strip_tac)
  let t389 = @simp.asm_rewrite_tac(@list.List([]))
  let t388 = @simp.once_rewrite_tac(@list.List([@prenex.universal_cases()]))
  let t387 = @simp.rewrite_tac(@list.List([@sets.subset_union(), @sets.subset_refl()]))
  let t385 = @simp.simp_tac(@list.List([@prenex.ppat()]))
  let t383 = @simp.asm_rewrite_tac(@list.List([@prenex.qfree_v1()]))
  let t382 = @tactics.undisch_tac(@term_syntax.parse_term("qfree((p : Form))"))
  let t384 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t382), t383), @tactics.all_tac])
  let t381 = @tactics.subgoal_then(@term_syntax.parse_term("!(∃ x : Num, ∃ q : Form, (p : Form) == op_bang_bang(x, q)) && !(∃ x : Num, ∃ q : Form, p == op_q_q(x, q))"), fn(x378 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s379 = @tactics.mp_tac(x378)
    fn(x380 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s379(x380)
    }
  })
  let t386 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([skolems_def()])), t381), t384), t385), @tactics.all_tac])
  let t404 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("Skolems((J : Num), (p : Form), (k : Num)) == p"), fn(x375 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s376 = @tactics.subst1_tac(x375)
    fn(x377 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s376(x377)
    }
  }), t386), t387), t388), t389), t390), t391), fn(x402 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x401 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x399 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x398 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x397 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            (fn(x396 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
              (fn(x395 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
                (fn(x392 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
                  let s393 = @tactics.exists_tac(x392)
                  fn(x394 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
                    s393(x394)
                  }
                })(@kernel.rand(x395))
              })(@kernel.rand(x396))
            })(@equal.lhand(x397))
          })(@basics.body(x398))
        })(@kernel.rand(x399))
      })((fn(x400 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term raise {
        x400.1
      })(x401))
    })(x402)(x402)
  }), t403), @tactics.all_tac])
  let t374 = @tactics.disch_then(@tactics.disj_cases_then2(fn(x368 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s369 = @tactics.assume_tac(x368)
    fn(x370 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s369(x370)
    }
  }, fn(x371 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s372 = @tactics.mp_tac(x371)
    fn(x373 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s372(x373)
    }
  }))
  let t365 = @simp.once_rewrite_rule(@list.List([@prenex.prenex_cases()]))
  let t367 = @tactics.disch_then(fn(x366 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x362 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s363 = @tactics.mp_tac(x362)
      fn(x364 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s363(x364)
      }
    })(t365(x366))
  })
  let t361 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x355 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s356 = @tactics.mp_tac(x355)
    fn(x357 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s356(x357)
    }
  }, fn(x358 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s359 = @tactics.assume_tac(x358)
    fn(x360 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s359(x360)
    }
  }))
  let t354 = @tactics.disch_then(@tactics.conjuncts_then(fn(x351 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s352 = @tactics.mp_tac(x351)
    fn(x353 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s352(x353)
    }
  }))
  let t350 = @tactics.repeat_tac(@tactics.gen_tac)
  let t349 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t663 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@arith.num_wf()), t349), @tactics.disch_tac), t350), t354), t361), t367), t374), t404), t413), t414), t419), t512), t515), fn(x527 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x526 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x524 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x522 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x516 : @kernel.Term) -> (((@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise {
            fn(x517 : (@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
              let s518 = @tactics.subgoal_then(x516, x517)
              fn(x519 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
                s518(x519)
              }
            }
          })(x522)(fn(x520 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            let th_3 = x520
            @simp.rewrite_tac(@list.List([th_3]))
          })
        })(((x523 : @kernel.Term) => @lib.funpow(2, @equal.lhand, x523))(x524))
      })((fn(x525 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term raise {
        x525.1
      })(x526))
    })(x527)(x527)
  }), t529), @tactics.strip_tac), t530), t542), t543), t544), t553), t554), fn(x566 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x565 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x563 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x561 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x555 : @kernel.Term) -> (((@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise {
            fn(x556 : (@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
              let s557 = @tactics.subgoal_then(x555, x556)
              fn(x558 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
                s557(x558)
              }
            }
          })(x561)(fn(x559 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            let th_4 = x559
            @simp.rewrite_tac(@list.List([th_4]))
          })
        })(((x562 : @kernel.Term) => @lib.funpow(2, @equal.lhand, x562))(x563))
      })((fn(x564 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term raise {
        x564.1
      })(x565))
    })(x566)(x566)
  }), t574), @tactics.strip_tac), t578), t585), t586), t587), t662)
  holds_skolems_induction_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ J : Num, ∀ k : Num, ∀ p : Form, size(p) == n && prenex(p) && (∀ l : Num, ∀ m : Num, IN((NUMPAIR(J, l), m), functions_form(p)) → l < k) → universal(Skolems(J, p, k)) && FV(Skolems(J, p, k)) == FV(p) && predicates_form(Skolems(J, p, k)) == predicates_form(p) && SUBSET(functions_form(p), functions_form(Skolems(J, p, k))) && SUBSET(functions_form(Skolems(J, p, k)), UNION({(NUMPAIR(j, l), m) | j : Num, l : Num, m : Num | j == J && k <= l}, functions_form(p))) && (∀ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), interpretation(language({p}), M) && !(Dom(M) == {}) && (∀ v : (Num) -> A, valuation(M, v) → holds(M, v, p)) → (∃ M' : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), Dom(M') == Dom(M) && Pred(M') == Pred(M) && (∀ g : Num, ∀ zs : List[A], !(Fun(M', g, zs) == Fun(M, g, zs)) → (∃ l : Num, k <= l && g == NUMPAIR(J, l))) && interpretation(language({Skolems(J, p, k)}), M') && (∀ v : (Num) -> A, valuation(M', v) → holds(M', v, Skolems(J, p, k))))) && (∀ N : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), interpretation(language({Skolems(J, p, k)}), N) && !(Dom(N) == {}) → (∀ v : (Num) -> A, valuation(N, v) && holds(N, v, Skolems(J, p, k)) → holds(N, v, p)))"), t663))
}

///|
let holds_skolems_induction_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("HOLDS_SKOLEMS_INDUCTION")

///|
/// `HOLDS_SKOLEMS_INDUCTION`
pub fn holds_skolems_induction() -> @kernel.Thm {
  holds_skolems_induction_c.get()
}

///|
/// HOLDS_SKOLEMS_PRENEX
fn step_8() -> Unit raise {
  let t668 = @simp.asm_rewrite_tac(@list.List([@arith.le_0()]))
  let t664 = @term_syntax.parse_term("(p : Form)")
  let t665 = @term_syntax.parse_term("0")
  let t666 = @term_syntax.parse_term("(K : Num)")
  let t667 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("size((p : Form))"), t666, t665, t664]), holds_skolems_induction()))
  let t669 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), @tactics.gen_tac), @tactics.disch_tac), t667), t668)
  holds_skolems_prenex_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, prenex(p) → (∀ K : Num, (∀ l : Num, ∀ m : Num, !IN((NUMPAIR(K, l), m), functions_form(p))) → universal(Skolems(K, p, 0)) && FV(Skolems(K, p, 0)) == FV(p) && predicates_form(Skolems(K, p, 0)) == predicates_form(p) && SUBSET(functions_form(p), functions_form(Skolems(K, p, 0))) && SUBSET(functions_form(Skolems(K, p, 0)), UNION({(NUMPAIR(k, l), m) | k : Num, l : Num, m : Num | k == K}, functions_form(p))) && (∀ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), interpretation(language({p}), M) && !(Dom(M) == {}) && (∀ v : (Num) -> A, valuation(M, v) → holds(M, v, p)) → (∃ M' : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), Dom(M') == Dom(M) && Pred(M') == Pred(M) && (∀ g : Num, ∀ zs : List[A], !(Fun(M', g, zs) == Fun(M, g, zs)) → (∃ l : Num, g == NUMPAIR(K, l))) && interpretation(language({Skolems(K, p, 0)}), M') && (∀ v : (Num) -> A, valuation(M', v) → holds(M', v, Skolems(K, p, 0))))) && (∀ N : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), interpretation(language({Skolems(K, p, 0)}), N) && !(Dom(N) == {}) → (∀ v : (Num) -> A, valuation(N, v) && holds(N, v, Skolems(K, p, 0)) → holds(N, v, p))))"), t669))
}

///|
let holds_skolems_prenex_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("HOLDS_SKOLEMS_PRENEX")

///|
/// `HOLDS_SKOLEMS_PRENEX`
pub fn holds_skolems_prenex() -> @kernel.Thm {
  holds_skolems_prenex_c.get()
}

///|
/// Skopre_DEF
fn step_9() -> Unit raise {
  skopre_def_c.set(@pair.new_definition(@term_syntax.parse_term("(Skopre : (Num, Form) -> Form)((K : Num), (p : Form)) == Skolems(K, Prenex(p), 0)")))
}

///|
let skopre_def_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("Skopre_DEF")

///|
/// `Skopre_DEF`
pub fn skopre_def() -> @kernel.Thm {
  skopre_def_c.get()
}

///|
/// SKOPRE
fn step_10() -> Unit raise {
  let t695 = @simp.asm_rewrite_tac(@list.List([]))
  let t696 = @tactics.then_tac(@tactics.first_assum(fn(x694 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(@equal.gsym(x694))
  }), t695)
  let t693 = @simp.asm_rewrite_tac(@list.List([]))
  let t697 = @tactics.repeat_tac(@tactics.orelse_tac(@tactics.orelse_tac(@tactics.orelse_tac(@tactics.then_tac(@tactics.first_assum(@tactics.match_mp_tac), t693), t696), @tactics.ap_term_tac), @tactics.abs_tac))
  let t692 = @tactics.try_tac(@tactics.binop_tac)
  let t691 = @tactics.repeat_tac(@tactics.then_tac(@tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool) == (c : Bool)) → (a → b) == (a → c)"))), @tactics.disch_tac))
  let t690 = @simp.rewrite_tac(@list.List([@theorems.imp_conj()]))
  let t689 = @tactics.repeat_tac(@tactics.orelse_tac(@tactics.ap_term_tac, @tactics.abs_tac))
  let t688 = @simp.asm_rewrite_tac(@list.List([]))
  let t687 = @tactics.match_mp_tac(@theorems.eq_imp())
  let t685 = @simp.asm_rewrite_tac(@list.List([]))
  let t683 = @drule.match_mp(holds_skolems_prenex())
  let t686 = @list.List([@tactics.then_tac(@tactics.first_assum(fn(x684 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t683(x684))
  }), t685), @tactics.all_tac])
  let t674 = @simp.asm_rewrite_tac(@list.List([]))
  let t675 = @list.List([@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@fol.language_1(), @pair.pair_eq()]))), t674), @tactics.all_tac])
  let t673 = @tactics.subgoal_then(@term_syntax.parse_term("functions_form((r : Form)) == functions_form((p : Form)) && predicates_form(r) == predicates_form(p)"), @tactics.strip_assume_tac)
  let t672 = @simp.abbrev_tac(@term_syntax.parse_term("(r : Form) == Prenex((p : Form))"))
  let t671 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(p : Form)"), @prenex.prenex_thm()))
  let t670 = @simp.rewrite_tac(@list.List([skopre_def()]))
  let t698 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t670), t671), t672), @tactics.strip_tac), t673), t675), fn(x682 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x676 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let (_, w) = x676
      let t678 = @term_syntax.parse_term("(p : Form)")
      @tactics.subgoal_then(@basics.subst(@list.List([(@term_syntax.parse_term("(r : Form)"), t678)]), w), fn(x679 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s680 = @tactics.mp_tac(x679)
        fn(x681 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s680(x681)
        }
      })
    })(x682)(x682)
  }), t686), t687), t688), t689), @tactics.binop_tac), @tactics.ap_term_tac), @tactics.abs_tac), t690), t691), t692), t697), @tactics.refl_tac)
  skopre_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ K : Num, (∀ l : Num, ∀ m : Num, !IN((NUMPAIR(K, l), m), functions_form(p))) → universal(Skopre(K, p)) && FV(Skopre(K, p)) == FV(p) && predicates_form(Skopre(K, p)) == predicates_form(p) && SUBSET(functions_form(p), functions_form(Skopre(K, p))) && SUBSET(functions_form(Skopre(K, p)), UNION({(NUMPAIR(k, l), m) | k : Num, l : Num, m : Num | k == K}, functions_form(p))) && (∀ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), interpretation(language({p}), M) && !(Dom(M) == {}) && (∀ v : (Num) -> A, valuation(M, v) → holds(M, v, p)) → (∃ M' : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), Dom(M') == Dom(M) && Pred(M') == Pred(M) && (∀ g : Num, ∀ zs : List[A], !(Fun(M', g, zs) == Fun(M, g, zs)) → (∃ l : Num, g == NUMPAIR(K, l))) && interpretation(language({Skopre(K, p)}), M') && (∀ v : (Num) -> A, valuation(M', v) → holds(M', v, Skopre(K, p))))) && (∀ N : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), interpretation(language({Skopre(K, p)}), N) && !(Dom(N) == {}) → (∀ v : (Num) -> A, valuation(N, v) && holds(N, v, Skopre(K, p)) → holds(N, v, p)))"), t698))
}

///|
let skopre_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SKOPRE")

///|
/// `SKOPRE`
pub fn skopre() -> @kernel.Thm {
  skopre_c.get()
}

///|
/// bumpmod
fn step_11() -> Unit raise {
  bumpmod_c.set(@pair.new_definition(@term_syntax.parse_term("(bumpmod : (((_) -> Bool, (Num, List[_]) -> _, (Num, List[_]) -> Bool)) -> ((_) -> Bool, (Num, List[_]) -> _, (Num, List[_]) -> Bool))((M : ((_) -> Bool, (Num, List[_]) -> _, (Num, List[_]) -> Bool))) == (Dom(M), (k : Num) => (zs : List[_]) => Fun(M, NUMSND(k), zs), Pred(M))")))
}

///|
let bumpmod_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("bumpmod")

///|
/// `bumpmod`
pub fn bumpmod() -> @kernel.Thm {
  bumpmod_c.get()
}

///|
/// bumpterm
fn step_12() -> Unit raise {
  let t699 = @term_syntax.parse_term("(bumpterm : (Term) -> Term)(V((x : Num))) == V(x) && bumpterm(Fn((k : Num), (l : List[Term]))) == Fn(NUMPAIR(0, k), MAP(bumpterm, l))")
  bumpterm_c.set(@recursion.new_recursive_definition(@fol.term_recursion())(t699))
}

///|
let bumpterm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("bumpterm")

///|
/// `bumpterm`
pub fn bumpterm() -> @kernel.Thm {
  bumpterm_c.get()
}

///|
/// bumpform
fn step_13() -> Unit raise {
  let t700 = @term_syntax.parse_term("(bumpform : (Form) -> Form)(False) == False && bumpform(Atom((p : Num), (l : List[Term]))) == Atom(p, MAP(bumpterm, l)) && bumpform(op_minus_minus_gt((q : Form), (r : Form))) == op_minus_minus_gt(bumpform(q), bumpform(r)) && bumpform(op_bang_bang((x : Num), r)) == op_bang_bang(x, bumpform(r))")
  bumpform_c.set(@recursion.new_recursive_definition(@fol.form_recursion())(t700))
}

///|
let bumpform_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("bumpform")

///|
/// `bumpform`
pub fn bumpform() -> @kernel.Thm {
  bumpform_c.get()
}

///|
/// BUMPTERM
fn step_14() -> Unit raise {
  let t708 = @simp.asm_rewrite_tac(@list.List([@trivia.o_thm()]))
  let t707 = @tactics.match_mp_tac(@lists.map_eq())
  let t706 = @simp.rewrite_tac(@list.List([@equal.gsym(@lists.map_o())]))
  let t705 = @simp.rewrite_tac(@list.List([@equal.gsym(bumpmod())]))
  let t704 = @simp.rewrite_tac(@list.List([bumpmod(), @fol.fun_def(), @ind_types.numpair_dest()]))
  let t703 = @tactics.repeat_tac(@tactics.strip_tac)
  let t702 = @simp.rewrite_tac(@list.List([@fol.termval(), bumpterm()]))
  let t701 = @tactics.match_mp_tac(@fol.term_induct())
  let t709 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), t701), t702), t703), t704), t705), t706), @tactics.ap_term_tac), t707), t708)
  bumpterm_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ M : ((_) -> Bool, (Num, List[_]) -> _, (Num, List[_]) -> Bool), ∀ v : (Num) -> _, ∀ t : Term, termval(M, v, t) == termval(bumpmod(M), v, bumpterm(t))"), t709))
}

///|
let bumpterm_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("BUMPTERM")

///|
/// `BUMPTERM`
pub fn bumpterm_v1() -> @kernel.Thm {
  bumpterm_v1_c.get()
}

///|
/// BUMPFORM
fn step_15() -> Unit raise {
  let t715 = @simp.rewrite_tac(@list.List([@trivia.o_thm(), @equal.gsym(bumpterm_v1()), @lists.all_t()]))
  let t714 = @tactics.match_mp_tac(@lists.map_eq())
  let t712 = @equal.gsym(@lists.map_o())
  let t713 = @simp.rewrite_tac(@list.List([@equal.gsym(bumpmod()), t712]))
  let t711 = @simp.asm_rewrite_tac(@list.List([@fol.dom_def(), bumpmod(), bumpform(), @fol.holds(), @fol.pred_def()]))
  let t710 = @tactics.repeat_tac(@tactics.strip_tac)
  let t716 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@fol.form_induction())), t710), t711), t713), @tactics.ap_term_tac), t714), t715)
  bumpform_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ M : ((_) -> Bool, (Num, List[_]) -> _, (Num, List[_]) -> Bool), ∀ p : Form, ∀ v : (Num) -> _, holds(M, v, p) == holds(bumpmod(M), v, bumpform(p))"), t716))
}

///|
let bumpform_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("BUMPFORM")

///|
/// `BUMPFORM`
pub fn bumpform_v1() -> @kernel.Thm {
  bumpform_v1_c.get()
}

///|
/// FUNCTIONS_FORM_BUMPFORM
fn step_16() -> Unit raise {
  let t754 = @meson.asm_meson_tac(@list.List([]))
  let t753 = @simp.rewrite_tac(@list.List([@sets.in_union(), @lists.all()]))
  let t752 = @simp.rewrite_tac(@list.List([@lists.map(), @fol.list_union(), @sets.not_in_empty()]))
  let t750 = @term_syntax.parse_term("(l : List[Term])")
  let t751 = @tactics.spec_tac(@term_syntax.parse_term("(l : List[Term])"), t750)
  let t749 = @tactics.pop_assum_list(fn(x748 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x744 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s745 = @tactics.mp_tac(x744)
      fn(x746 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s745(x746)
      }
    })(((x747 : @list.List[@kernel.Thm]) => @lib.end_itlist(@bool.conj, x747))(x748))
  })
  let t743 = @simp.rewrite_tac(@list.List([@theorems.exists_or_thm()]))
  let t742 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && ((b : Bool) || (c : Bool))) == (a && b || a && c)"))]))
  let t741 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t740 = @tactics.repeat_tac(@tactics.strip_tac)
  let t739 = @simp.rewrite_tac(@list.List([@sets.in_insert(), @pair.pair_eq(), @lists.length_map()]))
  let t738 = @simp.rewrite_tac(@list.List([bumpterm(), @fol.functions_term(), @sets.not_in_empty()]))
  let t737 = @tactics.match_mp_tac(@fol.term_induct())
  let t735 = @term_syntax.parse_term("(t : Term)")
  let t736 = @tactics.spec_tac(@term_syntax.parse_term("(h : Term)"), t735)
  let t734 = @tactics.pop_assum(fn(x731 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s732 = @tactics.mp_tac(x731)
    fn(x733 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s732(x733)
    }
  })
  let t730 = @tactics.pop_assum(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t728 = @simp.rewrite_tac(@list.List([@theorems.exists_or_thm()]))
  let t727 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && ((b : Bool) || (c : Bool))) == (a && b || a && c)"))]))
  let t726 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([]))])
  let t725 = @tactics.disch_then(@tactics.disj_cases_then(fn(x722 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s723 = @tactics.mp_tac(x722)
    fn(x724 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s723(x724)
    }
  }))
  let t721 = @tactics.repeat_tac(@tactics.gen_tac)
  let t720 = @simp.rewrite_tac(@list.List([@sets.in_union()]))
  let t719 = @simp.rewrite_tac(@list.List([@lists.map(), @fol.list_union(), @sets.not_in_empty()]))
  let t718 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([]))])
  let t717 = @simp.rewrite_tac(@list.List([@fol.functions_form(), bumpform(), @sets.in_union(), @sets.not_in_empty()]))
  let t755 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@fol.form_induction()), t717), @tactics.conj_tac), t718), @lists.list_induct_tac), t719), t720), t721), t725), t726), t727), t728), t730), @tactics.disch_tac), @tactics.disj1_tac), t734), t736), t737), t738), t739), t740), t741), t742), t743), @tactics.disj2_tac), t749), t751), @lists.list_induct_tac), t752), t753), t754)
  functions_form_bumpform_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ f : Num, ∀ m : Num, IN((f, m), functions_form(bumpform(p))) → (∃ k : Num, f == NUMPAIR(0, k) && IN((k, m), functions_form(p)))"), t755))
}

///|
let functions_form_bumpform_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FUNCTIONS_FORM_BUMPFORM")

///|
/// `FUNCTIONS_FORM_BUMPFORM`
pub fn functions_form_bumpform() -> @kernel.Thm {
  functions_form_bumpform_c.get()
}

///|
/// BUMPFORM_INTERPRETATION
fn step_17() -> Unit raise {
  let t760 = @meson.asm_meson_tac(@list.List([functions_form_bumpform(), @ind_types.numpair_dest()]))
  let t759 = @simp.asm_rewrite_tac(@list.List([]))
  let t758 = @tactics.first_assum(@tactics.match_mp_tac)
  let t757 = @tactics.repeat_tac(@tactics.strip_tac)
  let t756 = @simp.rewrite_tac(@list.List([@fol.dom_def(), bumpmod(), @fol.fun_def()]))
  let t761 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.language_1(), @fol.interpretation()])), t756), t757), t758), t759), t760)
  bumpform_interpretation_c.set(@tactics.prove(@term_syntax.parse_term("interpretation(language({(p : Form)}), (M : ((_) -> Bool, (Num, List[_]) -> _, (Num, List[_]) -> Bool))) → interpretation(language({bumpform(p)}), bumpmod(M))"), t761))
}

///|
let bumpform_interpretation_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("BUMPFORM_INTERPRETATION")

///|
/// `BUMPFORM_INTERPRETATION`
pub fn bumpform_interpretation() -> @kernel.Thm {
  bumpform_interpretation_c.get()
}

///|
/// unbumpterm
fn step_18() -> Unit raise {
  let t762 = @term_syntax.parse_term("(unbumpterm : (Term) -> Term)(V((x : Num))) == V(x) && unbumpterm(Fn((k : Num), (l : List[Term]))) == Fn(NUMSND(k), MAP(unbumpterm, l))")
  unbumpterm_c.set(@recursion.new_recursive_definition(@fol.term_recursion())(t762))
}

///|
let unbumpterm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("unbumpterm")

///|
/// `unbumpterm`
pub fn unbumpterm() -> @kernel.Thm {
  unbumpterm_c.get()
}

///|
/// unbumpform
fn step_19() -> Unit raise {
  let t763 = @term_syntax.parse_term("(unbumpform : (Form) -> Form)(False) == False && unbumpform(Atom((p : Num), (l : List[Term]))) == Atom(p, MAP(unbumpterm, l)) && unbumpform(op_minus_minus_gt((q : Form), (r : Form))) == op_minus_minus_gt(unbumpform(q), unbumpform(r)) && unbumpform(op_bang_bang((x : Num), r)) == op_bang_bang(x, unbumpform(r))")
  unbumpform_c.set(@recursion.new_recursive_definition(@fol.form_recursion())(t763))
}

///|
let unbumpform_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("unbumpform")

///|
/// `unbumpform`
pub fn unbumpform() -> @kernel.Thm {
  unbumpform_c.get()
}

///|
/// UNBUMPTERM
fn step_20() -> Unit raise {
  let t768 = @simp.asm_rewrite_tac(@list.List([@trivia.o_thm()]))
  let t767 = @tactics.match_mp_tac(@lists.map_eq_degen())
  let t766 = @simp.rewrite_tac(@list.List([@equal.gsym(@lists.map_o())]))
  let t765 = @tactics.repeat_tac(@tactics.strip_tac)
  let t764 = @simp.rewrite_tac(@list.List([unbumpterm(), bumpterm(), @ind_types.numpair_dest()]))
  let t769 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@fol.term_induct()), t764), t765), @tactics.ap_term_tac), t766), t767), t768)
  unbumpterm_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ t : Term, unbumpterm(bumpterm(t)) == t"), t769))
}

///|
let unbumpterm_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("UNBUMPTERM")

///|
/// `UNBUMPTERM`
pub fn unbumpterm_v1() -> @kernel.Thm {
  unbumpterm_v1_c.get()
}

///|
/// UNBUMPFORM
fn step_21() -> Unit raise {
  let t775 = @simp.rewrite_tac(@list.List([@lists.all_t()]))
  let t774 = @tactics.match_mp_tac(@lists.map_eq_degen())
  let t773 = @simp.rewrite_tac(@list.List([@equal.gsym(@lists.map_o()), @trivia.o_def(), unbumpterm_v1()]))
  let t772 = @simp.asm_rewrite_tac(@list.List([]))
  let t771 = @tactics.repeat_tac(@tactics.strip_tac)
  let t770 = @simp.rewrite_tac(@list.List([unbumpform(), bumpform()]))
  let t776 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@fol.form_induction()), t770), t771), t772), t773), @tactics.ap_term_tac), t774), t775)
  unbumpform_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, unbumpform(bumpform(p)) == p"), t776))
}

///|
let unbumpform_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("UNBUMPFORM")

///|
/// `UNBUMPFORM`
pub fn unbumpform_v1() -> @kernel.Thm {
  unbumpform_v1_c.get()
}

///|
/// unbumpmod
fn step_22() -> Unit raise {
  unbumpmod_c.set(@pair.new_definition(@term_syntax.parse_term("(unbumpmod : (((_) -> Bool, (Num, List[_]) -> _, (Num, List[_]) -> Bool)) -> ((_) -> Bool, (Num, List[_]) -> _, (Num, List[_]) -> Bool))((M : ((_) -> Bool, (Num, List[_]) -> _, (Num, List[_]) -> Bool))) == (Dom(M), (k : Num) => (zs : List[_]) => Fun(M, NUMPAIR(0, k), zs), Pred(M))")))
}

///|
let unbumpmod_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("unbumpmod")

///|
/// `unbumpmod`
pub fn unbumpmod() -> @kernel.Thm {
  unbumpmod_c.get()
}

///|
/// UNBUMPMOD_TERM
fn step_23() -> Unit raise {
  let t784 = @simp.asm_rewrite_tac(@list.List([@trivia.o_thm()]))
  let t783 = @tactics.match_mp_tac(@lists.map_eq())
  let t782 = @simp.rewrite_tac(@list.List([@equal.gsym(@lists.map_o())]))
  let t781 = @simp.rewrite_tac(@list.List([@equal.gsym(unbumpmod())]))
  let t780 = @simp.rewrite_tac(@list.List([unbumpmod(), @fol.fun_def(), @ind_types.numpair_dest()]))
  let t779 = @tactics.repeat_tac(@tactics.strip_tac)
  let t778 = @simp.rewrite_tac(@list.List([@fol.termval(), bumpterm()]))
  let t777 = @tactics.match_mp_tac(@fol.term_induct())
  let t785 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), t777), t778), t779), t780), t781), t782), @tactics.ap_term_tac), t783), t784)
  unbumpmod_term_c.set(@tactics.prove(@term_syntax.parse_term("∀ M : ((_) -> Bool, (Num, List[_]) -> _, (Num, List[_]) -> Bool), ∀ v : (Num) -> _, ∀ t : Term, termval(M, v, bumpterm(t)) == termval(unbumpmod(M), v, t)"), t785))
}

///|
let unbumpmod_term_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("UNBUMPMOD_TERM")

///|
/// `UNBUMPMOD_TERM`
pub fn unbumpmod_term() -> @kernel.Thm {
  unbumpmod_term_c.get()
}

///|
/// UNBUMPMOD
fn step_24() -> Unit raise {
  let t791 = @simp.rewrite_tac(@list.List([@trivia.o_thm(), @equal.gsym(unbumpmod_term()), @lists.all_t()]))
  let t790 = @tactics.match_mp_tac(@lists.map_eq())
  let t788 = @equal.gsym(@lists.map_o())
  let t789 = @simp.rewrite_tac(@list.List([@equal.gsym(unbumpmod()), t788]))
  let t787 = @simp.asm_rewrite_tac(@list.List([@fol.dom_def(), unbumpmod(), bumpform(), @fol.holds(), @fol.pred_def()]))
  let t786 = @tactics.repeat_tac(@tactics.strip_tac)
  let t792 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@fol.form_induction())), t786), t787), t789), @tactics.ap_term_tac), t790), t791)
  unbumpmod_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), ∀ p : Form, ∀ v : (Num) -> A, holds(M, v, bumpform(p)) == holds(unbumpmod(M), v, p)"), t792))
}

///|
let unbumpmod_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("UNBUMPMOD")

///|
/// `UNBUMPMOD`
pub fn unbumpmod_v1() -> @kernel.Thm {
  unbumpmod_v1_c.get()
}

///|
/// NUMLIST
fn step_25() -> Unit raise {
  let t793 = @term_syntax.parse_term("(NUMLIST : (List[Num]) -> Num)(NIL) == 0 && NUMLIST(CONS((h : Num), (t : List[Num]))) == NUMPAIR(h, NUMLIST(t)) + 1")
  numlist_c.set(@recursion.new_recursive_definition(@ind_types.list_recursion())(t793))
}

///|
let numlist_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUMLIST")

///|
/// `NUMLIST`
pub fn numlist() -> @kernel.Thm {
  numlist_c.get()
}

///|
/// NUMLIST_INJ
fn step_26() -> Unit raise {
  let t794 = @simp.asm_rewrite_tac(@list.List([numlist(), @equal.gsym(@arith.add1()), @nums.suc_inj(), @nums.not_suc(), @lists.cons_11(), @lists.not_cons_nil(), @ind_types.numpair_inj()]))
  let t795 = @tactics.then_tac(@tactics.repeat_tac(@tactics.orelse_tac(@lists.list_induct_tac, @tactics.strip_tac)), t794)
  numlist_inj_c.set(@tactics.prove(@term_syntax.parse_term("∀ l1 : List[Num], ∀ l2 : List[Num], (NUMLIST(l1) == NUMLIST(l2)) == (l1 == l2)"), t795))
}

///|
let numlist_inj_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUMLIST_INJ")

///|
/// `NUMLIST_INJ`
pub fn numlist_inj() -> @kernel.Thm {
  numlist_inj_c.get()
}

///|
/// num_of_term
fn step_27() -> Unit raise {
  num_of_term_c.set(@fol.new_nested_recursive_definition(@fol.term_recursion(), @term_syntax.parse_term("(∀ x : Num, (num_of_term : (Term) -> Num)(V(x)) == NUMPAIR(0, x)) && (∀ f : Num, ∀ l : List[Term], num_of_term(Fn(f, l)) == NUMPAIR(1, NUMPAIR(f, NUMLIST(MAP(num_of_term, l)))))")))
}

///|
let num_of_term_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("num_of_term")

///|
/// `num_of_term`
pub fn num_of_term() -> @kernel.Thm {
  num_of_term_c.get()
}

///|
/// NUM_OF_TERM_INJ
fn step_28() -> Unit raise {
  let t810 = @meson.asm_meson_tac(@list.List([]))
  let t809 = @simp.rewrite_tac(@list.List([num_of_term()]))
  let t808 = @simp.rewrite_tac(@list.List([@lists.not_cons_nil(), @lists.map(), numlist(), num_of_term(), @lists.cons_11(), @lists.all()]))
  let t807 = @tactics.repeat_tac(@tactics.orelse_tac(@lists.list_induct_tac, @tactics.gen_tac))
  let t805 = @term_syntax.parse_term("(l : List[Term])")
  let t806 = @tactics.spec_tac(@term_syntax.parse_term("(l : List[Term])"), t805)
  let t803 = @term_syntax.parse_term("(l' : List[Term])")
  let t804 = @tactics.spec_tac(@term_syntax.parse_term("(l' : List[Term])"), t803)
  let t802 = @simp.rewrite_tac(@list.List([@theorems.imp_imp()]))
  let t801 = @tactics.pop_assum(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t799 = @tactics.undisch_tac(@term_syntax.parse_term("ALL((s : Term) => ∀ t : Term, (num_of_term(s) == num_of_term(t)) == (s == t), (l : List[Term]))"))
  let t798 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([]))])
  let t797 = @simp.rewrite_tac(@list.List([@fol.term_inj(), @fol.term_distinct()]))
  let t796 = @simp.asm_rewrite_tac(@list.List([num_of_term(), @ind_types.numpair_inj(), numlist_inj(), @calc_num.arith()]))
  let t811 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.orelse_tac(@tactics.match_mp_tac(@fol.term_induct()), @tactics.strip_tac)), t796), t797), @tactics.ap_term_tac), @tactics.eq_tac), t798), t799), t801), t802), t804), t806), t807), t808), t809), t810)
  num_of_term_inj_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, (num_of_term(s) == num_of_term(t)) == (s == t)"), t811))
}

///|
let num_of_term_inj_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_OF_TERM_INJ")

///|
/// `NUM_OF_TERM_INJ`
pub fn num_of_term_inj() -> @kernel.Thm {
  num_of_term_inj_c.get()
}

///|
/// num_of_form
fn step_29() -> Unit raise {
  let t812 = @term_syntax.parse_term("(num_of_form : (Form) -> Num)(False) == NUMPAIR(0, 0) && num_of_form(Atom((p : Num), (l : List[Term]))) == NUMPAIR(1, NUMPAIR(p, NUMLIST(MAP(num_of_term, l)))) && num_of_form(op_minus_minus_gt((q : Form), (r : Form))) == NUMPAIR(2, NUMPAIR(num_of_form(q), num_of_form(r))) && num_of_form(op_bang_bang((x : Num), q)) == NUMPAIR(3, NUMPAIR(x, num_of_form(q)))")
  num_of_form_c.set(@recursion.new_recursive_definition(@fol.form_recursion())(t812))
}

///|
let num_of_form_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("num_of_form")

///|
/// `num_of_form`
pub fn num_of_form() -> @kernel.Thm {
  num_of_form_c.get()
}

///|
/// NUMLIST_NUM_OF_TERM
fn step_30() -> Unit raise {
  let t814 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@arith.add1()), @nums.not_suc(), @nums.suc_inj(), @ind_types.numpair_inj(), num_of_term_inj()]))
  let t813 = @simp.rewrite_tac(@list.List([@lists.not_cons_nil(), @lists.map(), numlist(), num_of_term(), @lists.cons_11(), @lists.all()]))
  let t815 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.orelse_tac(@lists.list_induct_tac, @tactics.gen_tac)), t813), t814)
  numlist_num_of_term_c.set(@tactics.prove(@term_syntax.parse_term("∀ l1 : List[Term], ∀ l2 : List[Term], (NUMLIST(MAP(num_of_term, l1)) == NUMLIST(MAP(num_of_term, l2))) == (l1 == l2)"), t815))
}

///|
let numlist_num_of_term_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUMLIST_NUM_OF_TERM")

///|
/// `NUMLIST_NUM_OF_TERM`
pub fn numlist_num_of_term() -> @kernel.Thm {
  numlist_num_of_term_c.get()
}

///|
/// NUM_OF_FORM_INJ
fn step_31() -> Unit raise {
  let t821 = @simp.asm_rewrite_tac(@list.List([num_of_form(), @ind_types.numpair_inj(), @calc_num.arith(), @fol.form_distinct(), @fol.form_inj(), numlist_num_of_term()]))
  let t820 = @tactics.match_mp_tac(@fol.form_induction())
  let t817 = @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac)
  let t818 = @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac)
  let t819 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), t818, t817])
  let t816 = @tactics.repeat_tac(@tactics.conj_tac)
  let t822 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@fol.form_induction()), t816), t819), t820), t821)
  num_of_form_inj_c.set(@tactics.prove(@term_syntax.parse_term("∀ q : Form, ∀ r : Form, (num_of_form(q) == num_of_form(r)) == (q == r)"), t822))
}

///|
let num_of_form_inj_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUM_OF_FORM_INJ")

///|
/// `NUM_OF_FORM_INJ`
pub fn num_of_form_inj() -> @kernel.Thm {
  num_of_form_inj_c.get()
}

///|
/// form_of_num
fn step_32() -> Unit raise {
  form_of_num_c.set(@pair.new_definition(@term_syntax.parse_term("(form_of_num : (Num) -> Form)((x : Num)) == select((p : Form) => num_of_form(p) == x)")))
}

///|
let form_of_num_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("form_of_num")

///|
/// `form_of_num`
pub fn form_of_num() -> @kernel.Thm {
  form_of_num_c.get()
}

///|
/// FORM_OF_NUM
fn step_33() -> Unit raise {
  let t823 = @simp.rewrite_tac(@list.List([form_of_num(), num_of_form_inj()]))
  form_of_num_v1_c.set(@tactics.prove(@term_syntax.parse_term("form_of_num(num_of_form((p : Form))) == p"), t823))
}

///|
let form_of_num_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FORM_OF_NUM")

///|
/// `FORM_OF_NUM`
pub fn form_of_num_v1() -> @kernel.Thm {
  form_of_num_v1_c.get()
}

///|
/// SKOLEMIZE
fn step_34() -> Unit raise {
  skolemize_c.set(@pair.new_definition(@term_syntax.parse_term("(SKOLEMIZE : (Form) -> Form)((p : Form)) == Skopre(num_of_form(bumpform(p)) + 1, bumpform(p))")))
}

///|
let skolemize_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SKOLEMIZE")

///|
/// `SKOLEMIZE`
pub fn skolemize() -> @kernel.Thm {
  skolemize_c.get()
}

///|
/// SKOLEMIZE_WORKS
fn step_35() -> Unit raise {
  let t865 = @meson.meson_tac(@list.List([]))
  let t864 = @simp.rewrite_tac(@list.List([@sets.in_insert(), @class.de_morgan_thm()]))
  let t863 = @tactics.first_assum(fn(x856 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x856
    let t861 = @drule.match_mp(th)
    @tactics.first_assum(fn(x862 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x858 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s859 = @tactics.mp_tac(x858)
        fn(x860 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s859(x860)
        }
      })(t861(x862))
    })
  })
  let t855 = @simp.asm_rewrite_tac(@list.List([@sets.in_union(), @class.de_morgan_thm()]))
  let t854 = @tactics.repeat_tac(@tactics.gen_tac)
  let t853 = @simp.rewrite_tac(@list.List([@pair.pair_eq(), @ind_types.numpair_inj(), @int.arith_rule(@term_syntax.parse_term("!((x : Num) + 1 == 0)"))]))
  let t852 = @simp.rewrite_tac(@list.List([@lists.map(), @fol.list_union(), @sets.not_in_empty(), @sets.in_insert(), @lists.all()]))
  let t851 = @simp.rewrite_tac(@list.List([@fol.functions_term(), bumpterm(), @trivia.o_thm(), @sets.not_in_empty()]))
  let t850 = @tactics.match_mp_tac(@fol.term_induct())
  let t849 = @tactics.pop_assum(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t846 = @term_syntax.parse_term("(t : Term)")
  let t847 = @tactics.spec_tac(@term_syntax.parse_term("(h : Term)"), t846)
  let t845 = @simp.asm_rewrite_tac(@list.List([@sets.in_union()]))
  let t844 = @simp.asm_rewrite_tac(@list.List([@fol.list_union(), @sets.not_in_empty(), @lists.map()]))
  let t842 = @term_syntax.parse_term("(l : List[Term])")
  let t843 = @tactics.spec_tac(@term_syntax.parse_term("(a1 : List[Term])"), t842)
  let t840 = @term_syntax.parse_term("(z : Num)")
  let t841 = @tactics.spec_tac(@term_syntax.parse_term("(m : Num)"), t840)
  let t838 = @term_syntax.parse_term("(y : Num)")
  let t839 = @tactics.spec_tac(@term_syntax.parse_term("(l : Num)"), t838)
  let t836 = @term_syntax.parse_term("(x : Num)")
  let t837 = @tactics.spec_tac(@term_syntax.parse_term("(x : Num)"), t836)
  let t835 = @simp.rewrite_tac(@list.List([@equal.gsym(@lists.map_o())]))
  let t834 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.strip_tac, @simp.asm_rewrite_tac(@list.List([])))])
  let t833 = @tactics.repeat_tac(@tactics.gen_tac)
  let t832 = @tactics.repeat_tac(@tactics.conj_tac)
  let t831 = @simp.rewrite_tac(@list.List([@sets.in_union(), @sets.not_in_empty()]))
  let t830 = @simp.rewrite_tac(@list.List([bumpform(), @fol.functions_form()]))
  let t829 = @tactics.match_mp_tac(@fol.form_induction())
  let t827 = @term_syntax.parse_term("(p : Form)")
  let t828 = @tactics.spec_tac(@term_syntax.parse_term("(p : Form)"), t827)
  let t825 = @term_syntax.parse_term("(x : Num)")
  let t826 = @tactics.spec_tac(@term_syntax.parse_term("num_of_form(bumpform((p : Form)))"), t825)
  let t824 = @tactics.match_mp_tac(skopre())
  let t866 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([skolemize()]))), t824), t826), t828), t829), t830), t831), t832), t833), t834), t835), t837), t839), t841), t843), @lists.list_induct_tac), t844), t845), t847), t849), t850), t851), @tactics.gen_tac), @lists.list_induct_tac), t852), t853), @tactics.strip_tac), t854), t855), t863), t864), t865)
  skolemize_works_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, universal(SKOLEMIZE(p)) && FV(SKOLEMIZE(p)) == FV(bumpform(p)) && predicates_form(SKOLEMIZE(p)) == predicates_form(bumpform(p)) && SUBSET(functions_form(bumpform(p)), functions_form(SKOLEMIZE(p))) && SUBSET(functions_form(SKOLEMIZE(p)), UNION({(NUMPAIR(k, l), m) | k : Num, l : Num, m : Num | k == num_of_form(bumpform(p)) + 1}, functions_form(bumpform(p)))) && (∀ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), interpretation(language({bumpform(p)}), M) && !(Dom(M) == {}) && (∀ v : (Num) -> A, valuation(M, v) → holds(M, v, bumpform(p))) → (∃ M' : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), Dom(M') == Dom(M) && Pred(M') == Pred(M) && (∀ g : Num, ∀ zs : List[A], !(Fun(M', g, zs) == Fun(M, g, zs)) → (∃ l : Num, g == NUMPAIR(num_of_form(bumpform(p)) + 1, l))) && interpretation(language({SKOLEMIZE(p)}), M') && (∀ v : (Num) -> A, valuation(M', v) → holds(M', v, SKOLEMIZE(p))))) && (∀ N : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), interpretation(language({SKOLEMIZE(p)}), N) && !(Dom(N) == {}) → (∀ v : (Num) -> A, valuation(N, v) && holds(N, v, SKOLEMIZE(p)) → holds(N, v, bumpform(p))))"), t866))
}

///|
let skolemize_works_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SKOLEMIZE_WORKS")

///|
/// `SKOLEMIZE_WORKS`
pub fn skolemize_works() -> @kernel.Thm {
  skolemize_works_c.get()
}

///|
/// FUNCTIONS_FORM_SKOLEMIZE
fn step_36() -> Unit raise {
  let t928 = @meson.asm_meson_tac(@list.List([]))
  let t927 = @simp.rewrite_tac(@list.List([@sets.in_union(), @lists.all()]))
  let t926 = @simp.rewrite_tac(@list.List([@lists.map(), @fol.list_union(), @sets.not_in_empty()]))
  let t924 = @term_syntax.parse_term("(l : List[Term])")
  let t925 = @tactics.spec_tac(@term_syntax.parse_term("(l : List[Term])"), t924)
  let t923 = @tactics.pop_assum_list(fn(x922 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x918 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s919 = @tactics.mp_tac(x918)
      fn(x920 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s919(x920)
      }
    })(((x921 : @list.List[@kernel.Thm]) => @lib.end_itlist(@bool.conj, x921))(x922))
  })
  let t917 = @simp.rewrite_tac(@list.List([@theorems.exists_or_thm()]))
  let t916 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && ((b : Bool) || (c : Bool))) == (a && b || a && c)"))]))
  let t915 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t914 = @tactics.repeat_tac(@tactics.strip_tac)
  let t913 = @simp.rewrite_tac(@list.List([@sets.in_insert(), @pair.pair_eq(), @lists.length_map()]))
  let t912 = @simp.rewrite_tac(@list.List([bumpterm(), @fol.functions_term(), @sets.not_in_empty()]))
  let t911 = @tactics.match_mp_tac(@fol.term_induct())
  let t909 = @term_syntax.parse_term("(t : Term)")
  let t910 = @tactics.spec_tac(@term_syntax.parse_term("(h : Term)"), t909)
  let t908 = @tactics.pop_assum(fn(x905 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s906 = @tactics.mp_tac(x905)
    fn(x907 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s906(x907)
    }
  })
  let t904 = @tactics.pop_assum(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t902 = @simp.rewrite_tac(@list.List([@theorems.exists_or_thm()]))
  let t901 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && ((b : Bool) || (c : Bool))) == (a && b || a && c)"))]))
  let t900 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([]))])
  let t899 = @tactics.disch_then(@tactics.disj_cases_then(fn(x896 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s897 = @tactics.mp_tac(x896)
    fn(x898 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s897(x898)
    }
  }))
  let t895 = @simp.rewrite_tac(@list.List([@sets.in_union()]))
  let t894 = @simp.rewrite_tac(@list.List([@lists.map(), @fol.list_union(), @sets.not_in_empty()]))
  let t893 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([]))])
  let t892 = @simp.rewrite_tac(@list.List([@fol.functions_form(), bumpform(), @sets.in_union(), @sets.not_in_empty()]))
  let t891 = @tactics.match_mp_tac(@fol.form_induction())
  let t889 = @term_syntax.parse_term("(p : Form)")
  let t890 = @tactics.spec_tac(@term_syntax.parse_term("(p : Form)"), t889)
  let t888 = @tactics.pop_assum(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t885 = @meson.meson_tac(@list.List([]))
  let t886 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_elim_thm(), @ind_types.numpair_inj(), @pair.pair_eq()])), t885), @tactics.all_tac])
  let t884 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) → (a' : Bool)) && ((b : Bool) → (b' : Bool)) → a || b → b' || a'")))
  let t883 = @tactics.disch_then(fn(x876 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let ith = x876
    let t881 = @drule.match_mp(ith)
    @tactics.first_assum(fn(x882 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x878 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s879 = @tactics.mp_tac(x878)
        fn(x880 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s879(x880)
        }
      })(t881(x882))
    })
  })
  let t875 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_union()]))
  let t874 = @tactics.disch_then(fn(x873 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x872 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x868 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s869 = @tactics.mp_tac(x868)
        fn(x870 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s869(x870)
        }
      })(((x871 : @list.List[@kernel.Thm]) => @lib.el(4, x871))(x872))
    })(@bool.conjuncts_rule(x873))
  })
  let t867 = @tactics.mp_tac(@bool.spec_all(skolemize_works()))
  let t929 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t867), t874), t875), t883), t884), @tactics.conj_tac), t886), t888), t890), t891), t892), @tactics.conj_tac), t893), @lists.list_induct_tac), t894), t895), t899), t900), t901), t902), t904), @tactics.disch_tac), @tactics.disj1_tac), t908), t910), t911), t912), t913), t914), t915), t916), t917), @tactics.disj2_tac), t923), t925), @lists.list_induct_tac), t926), t927), t928)
  functions_form_skolemize_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ f : Num, ∀ m : Num, IN((f, m), functions_form(SKOLEMIZE(p))) → (∃ k : Num, f == NUMPAIR(0, k) && IN((k, m), functions_form(p))) || (∃ l : Num, f == NUMPAIR(num_of_form(bumpform(p)) + 1, l))"), t929))
}

///|
let functions_form_skolemize_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FUNCTIONS_FORM_SKOLEMIZE")

///|
/// `FUNCTIONS_FORM_SKOLEMIZE`
pub fn functions_form_skolemize() -> @kernel.Thm {
  functions_form_skolemize_c.get()
}

///|
/// SKOMOD1
fn step_37() -> Unit raise {
  skomod1_c.set(@pair.new_definition(@term_syntax.parse_term("(SKOMOD1 : (Form, ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)) -> ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool))((p : Form), (M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool))) == (if (∀ v : (Num) -> A, valuation(M, v) → holds(M, v, p)) { select((M' : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)) => Dom(M') == Dom(bumpmod(M)) && Pred(M') == Pred(bumpmod(M)) && (∀ g : Num, ∀ zs : List[A], !(Fun(M', g, zs) == Fun(bumpmod(M), g, zs)) → (∃ l : Num, g == NUMPAIR(num_of_form(bumpform(p)) + 1, l))) && interpretation(language({SKOLEMIZE(p)}), M') && (∀ v : (Num) -> A, valuation(M', v) → holds(M', v, SKOLEMIZE(p)))) } else { (Dom(M), (g : Num) => (zs : List[A]) => select((a : A) => IN(a, Dom(M))), Pred(M)) })")))
}

///|
let skomod1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SKOMOD1")

///|
/// `SKOMOD1`
pub fn skomod1() -> @kernel.Thm {
  skomod1_c.get()
}

///|
/// SKOMOD1_WORKS
fn step_38() -> Unit raise {
  let t945 = @simp.asm_rewrite_tac(@list.List([@sets.member_not_empty()]))
  let t944 = @tactics.conv_tac(@class.select_conv)
  let t943 = @tactics.repeat_tac(@tactics.strip_tac)
  let t942 = @simp.rewrite_tac(@list.List([@fol.interpretation(), @fol.dom_def(), @fol.language_1(), @fol.fun_def()]))
  let t946 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.dom_def(), @fol.pred_def(), @fol.fun_def(), bumpmod()])), t942), t943), t944), t945)
  let t938 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@fol.valuation())]))
  let t937 = @simp.rewrite_tac(@list.List([@fol.valuation(), @fol.dom_def(), bumpmod()]))
  let t939 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(bumpform_v1())])), t937), t938)
  let t940 = @simp.asm_rewrite_tac(@list.List([@fol.dom_def(), bumpmod()]))
  let t936 = @simp.asm_rewrite_tac(@list.List([]))
  let t941 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(bumpform_interpretation()), t936), t940, t939])
  let t935 = @tactics.repeat_tac(@tactics.conj_tac)
  let t934 = @tactics.match_mp_tac(@lib.el(5, @bool.conjuncts_rule(@bool.spec_all(skolemize_works()))))
  let t933 = @tactics.conv_tac(@class.select_conv)
  let t932 = @term_syntax.parse_term("((d : Bool) && (p : Bool) && (i : Bool) && (g : Bool) && (v : Bool)) == (d && p && g && i && v)")
  let t947 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@theorems.ac(@theorems.conj_aci())(t932)])), t933), t934), t935), t941), t946])
  let t931 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.conj_assoc())]))
  let t930 = @simp.rewrite_tac(@list.List([skomod1()]))
  let t948 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t930), @class.cond_cases_tac), t931), t947)
  skomod1_works_c.set(@tactics.prove(@term_syntax.parse_term("∀ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), ∀ p : Form, interpretation(language({p}), M) && !(Dom(M) == {}) → Dom(SKOMOD1(p, M)) == Dom(bumpmod(M)) && Pred(SKOMOD1(p, M)) == Pred(bumpmod(M)) && interpretation(language({SKOLEMIZE(p)}), SKOMOD1(p, M)) && ((∀ v : (Num) -> A, valuation(M, v) → holds(M, v, p)) → (∀ g : Num, ∀ zs : List[A], !(Fun(SKOMOD1(p, M), g, zs) == Fun(bumpmod(M), g, zs)) → (∃ l : Num, g == NUMPAIR(num_of_form(bumpform(p)) + 1, l))) && (∀ v : (Num) -> A, valuation(SKOMOD1(p, M), v) → holds(SKOMOD1(p, M), v, SKOLEMIZE(p))))"), t948))
}

///|
let skomod1_works_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SKOMOD1_WORKS")

///|
/// `SKOMOD1_WORKS`
pub fn skomod1_works() -> @kernel.Thm {
  skomod1_works_c.get()
}

///|
/// SKOMOD
fn step_39() -> Unit raise {
  skomod_c.set(@pair.new_definition(@term_syntax.parse_term("(SKOMOD : (((_) -> Bool, (Num, List[_]) -> _, (Num, List[_]) -> Bool)) -> ((_) -> Bool, (Num, List[_]) -> _, (Num, List[_]) -> Bool))((M : ((_) -> Bool, (Num, List[_]) -> _, (Num, List[_]) -> Bool))) == (Dom(M), (g : Num) => (zs : List[_]) => if NUMFST(g) == 0 { Fun(M, NUMSND(g), zs) } else { Fun(SKOMOD1(unbumpform(form_of_num(PRE(NUMFST(g)))), M), g, zs) }, Pred(M))")))
}

///|
let skomod_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SKOMOD")

///|
/// `SKOMOD`
pub fn skomod() -> @kernel.Thm {
  skomod_c.get()
}

///|
/// SKOMOD_INTERPRETATION
fn step_40() -> Unit raise {
  let t993 = @meson.asm_meson_tac(@list.List([]))
  let t992 = @simp.asm_rewrite_tac(@list.List([]))
  let t991 = @tactics.disch_then(@tactics.match_mp_tac)
  let t990 = @simp.asm_rewrite_tac(@list.List([bumpmod(), @fol.dom_def()]))
  let t989 = @simp.rewrite_tac(@list.List([@fol.language_1(), @fol.interpretation()]))
  let t988 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x979 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s980 = @tactics.assume_tac(x979)
    fn(x981 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s980(x981)
    }
  }, fn(x987 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x986 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x982 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s983 = @tactics.mp_tac(x982)
        fn(x984 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s983(x984)
        }
      })(((x985 : @list.List[@kernel.Thm]) => @lib.el(1, x985))(x986))
    })(@bool.conjuncts_rule(x987))
  }))
  let t978 = @simp.asm_rewrite_tac(@list.List([]))
  let t977 = @tactics.mp_tac(@bool.spec_all(skomod1_works()))
  let t976 = @simp.rewrite_tac(@list.List([@arith.add1()]))
  let t975 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.add1()), @arith.pre(), form_of_num_v1(), unbumpform_v1()]))
  let t973 = @simp.asm_rewrite_tac(@list.List([]))
  let t974 = @list.List([@tactics.then_tac(@tactics.first_assum(@tactics.match_mp_tac), t973), @tactics.all_tac])
  let t972 = @simp.asm_rewrite_tac(@list.List([@ind_types.numpair_dest(), @int.arith_rule(@term_syntax.parse_term("!((x : Num) + 1 == 0)"))]))
  let t969 = @drule.match_mp(functions_form_skolemize())
  let t971 = @tactics.disch_then(fn(x970 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x966 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s967 = @tactics.mp_tac(x966)
      fn(x968 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s967(x968)
      }
    })(t969(x970))
  })
  let t965 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x959 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s960 = @tactics.mp_tac(x959)
    fn(x961 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s960(x961)
    }
  }, fn(x962 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s963 = @tactics.assume_tac(x962)
    fn(x964 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s963(x964)
    }
  }))
  let t958 = @tactics.disch_then(fn(x955 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x955
    let t957 = @tactics.mp_tac(th_1)
    @tactics.then_tac(@tactics.strip_assume_tac(th_1), t957)
  })
  let t954 = @tactics.repeat_tac(@tactics.gen_tac)
  let t953 = @simp.rewrite_tac(@list.List([@fol.dom_def(), skomod(), @fol.fun_def()]))
  let t952 = @simp.rewrite_tac(@list.List([@fol.language_1(), @fol.interpretation()]))
  let t994 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x949 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x949
    let t951 = @tactics.mp_tac(@bool.conjunct1(th))
    @tactics.then_tac(@tactics.strip_assume_tac(th), t951)
  }), t952), t953), @tactics.disch_tac), t954), t958), t965), t971), @tactics.strip_tac), t972), t974), t975), t976), t977), t978), t988), t989), t990), t991), t992), t993)
  skomod_interpretation_c.set(@tactics.prove(@term_syntax.parse_term("interpretation(language({(p : Form)}), (M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool))) && !(Dom(M) == {}) → interpretation(language({SKOLEMIZE(p)}), SKOMOD(M))"), t994))
}

///|
let skomod_interpretation_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SKOMOD_INTERPRETATION")

///|
/// `SKOMOD_INTERPRETATION`
pub fn skomod_interpretation() -> @kernel.Thm {
  skomod_interpretation_c.get()
}

///|
/// SKOMOD_WORKS
fn step_41() -> Unit raise {
  let t1099 = @simp.asm_rewrite_tac(@list.List([@ind_types.numpair_dest()]))
  let t1096 = @drule.match_mp(functions_form_bumpform())
  let t1098 = @tactics.disch_then(fn(x1097 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1093 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1094 = @tactics.mp_tac(x1093)
      fn(x1095 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1094(x1095)
      }
    })(t1096(x1097))
  })
  let t1092 = @tactics.repeat_tac(@tactics.gen_tac)
  let t1091 = @simp.rewrite_tac(@list.List([skomod(), @fol.dom_def(), @fol.fun_def(), @fol.pred_def(), bumpmod()]))
  let t1090 = @tactics.match_mp_tac(@fol.holds_functions())
  let t1088 = @term_syntax.parse_term("(v : (Num) -> A)")
  let t1089 = @tactics.spec_tac(@term_syntax.parse_term("(v : (Num) -> A)"), t1088)
  let t1100 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.eq_imp()), t1089), t1090), t1091), t1092), t1098), @tactics.strip_tac), t1099)
  let t1085 = @simp.rewrite_tac(@list.List([bumpmod(), @fol.dom_def(), @fol.valuation()]))
  let t1084 = @tactics.undisch_tac(@term_syntax.parse_term("valuation(bumpmod((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool))), (v : (Num) -> A))"))
  let t1086 = @tactics.then_tac(@tactics.then_tac(@tactics.first_assum(@tactics.match_mp_tac), t1084), t1085)
  let t1083 = @simp.rewrite_tac(@list.List([bumpmod(), @fol.dom_def(), @fol.valuation()]))
  let t1082 = @tactics.undisch_tac(@term_syntax.parse_term("valuation(bumpmod((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool))), (v : (Num) -> A))"))
  let t1081 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@fol.valuation())]))
  let t1087 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([skomod(), @fol.valuation(), @fol.dom_def()])), t1081), t1082), t1083), t1086])
  let t1101 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.first_assum(@tactics.match_mp_tac), @tactics.conj_tac), t1087), t1100])
  let t1080 = @tactics.subgoal_then(@term_syntax.parse_term("holds(SKOMOD((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool))), (v : (Num) -> A), bumpform((p : Form)))"), fn(x1077 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1078 = @tactics.mp_tac(x1077)
    fn(x1079 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1078(x1079)
    }
  })
  let t1075 = @simp.asm_rewrite_tac(@list.List([skomod(), @fol.dom_def()]))
  let t1074 = @simp.asm_rewrite_tac(@list.List([]))
  let t1076 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.match_mp_tac(skomod_interpretation()), t1074), t1075])), @tactics.all_tac])
  let t1058 = @term_syntax.parse_term("SKOMOD((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)))")
  let t1061 = @tactics.disch_then(fn(x1060 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1055 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1056 = @tactics.mp_tac(x1055)
      fn(x1057 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1056(x1057)
      }
    })(((x1059 : @kernel.Thm) => @bool.spec(t1058, x1059))(x1060))
  })
  let t1053 = @lib.last(@bool.conjuncts_rule(@bool.spec_all(skolemize_works())))
  let t1052 = @term_syntax.parse_term("(ty : A)")
  let t1054 = @tactics.mp_tac(@kernel.inst_rule(@list.List([(@term_syntax.parse_term("select((x : A) => true)"), t1052)]), t1053))
  let t1051 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@equal.gsym(skomod())])))
  let t1049 = @simp.rewrite_tac(@list.List([@fol.dom_def(), bumpmod()]))
  let t1050 = @list.List([@tactics.all_tac, @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(bumpform_v1()), @fol.valuation()])), t1049)])
  let t1102 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.disch_tac, @tactics.subgoal_then(@term_syntax.parse_term("∀ v : (Num) -> A, valuation(bumpmod((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool))), v) → holds(bumpmod(M), v, bumpform((p : Form)))"), fn(x1046 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1047 = @tactics.mp_tac(x1046)
    fn(x1048 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1047(x1048)
    }
  })), t1050), t1051), @tactics.gen_tac), @tactics.disch_tac), t1054), t1061), fn(x1073 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x1072 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1070 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x1068 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x1062 : @kernel.Term) -> (((@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise {
            fn(x1063 : (@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
              let s1064 = @tactics.subgoal_then(x1062, x1063)
              fn(x1065 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
                s1064(x1065)
              }
            }
          })(x1068)(fn(x1066 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            let th = x1066
            @simp.rewrite_tac(@list.List([th]))
          })
        })(((x1069 : @kernel.Term) => @lib.funpow(2, @equal.lhand, x1069))(x1070))
      })((fn(x1071 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term raise {
        x1071.1
      })(x1072))
    })(x1073)(x1073)
  }), t1076), @tactics.disch_tac), t1080), t1101)
  let t1043 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.add1()), @arith.pre(), form_of_num_v1(), unbumpform_v1()]))
  let t1044 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((x : Num) + 1 == 0)"))])), t1043)
  let t1042 = @simp.rewrite_tac(@list.List([@ind_types.numpair_inj(), @int.arith_rule(@term_syntax.parse_term("!(0 == (x : Num) + 1)"))]))
  let t1041 = @simp.rewrite_tac(@list.List([bumpmod(), @fol.fun_def(), @ind_types.numpair_dest()]))
  let t1037 = @term_syntax.parse_term("(zs : List[A])")
  let t1038 = @list.List([@term_syntax.parse_term("NUMPAIR(0, (k : Num))"), t1037])
  let t1045 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x1040 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1034 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1035 = @tactics.mp_tac(x1034)
      fn(x1036 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1035(x1036)
      }
    })(((x1039 : @kernel.Thm) => @bool.specl(t1038, x1039))(x1040))
  }), t1041), t1042), t1044])
  let t1033 = @simp.asm_rewrite_tac(@list.List([@ind_types.numpair_dest()]))
  let t1030 = @drule.match_mp(functions_form_skolemize())
  let t1032 = @tactics.disch_then(fn(x1031 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1027 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1028 = @tactics.mp_tac(x1027)
      fn(x1029 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1028(x1029)
      }
    })(t1030(x1031))
  })
  let t1026 = @tactics.repeat_tac(@tactics.gen_tac)
  let t1025 = @simp.rewrite_tac(@list.List([@fol.fun_def()]))
  let t1024 = @simp.asm_rewrite_tac(@list.List([@fol.dom_def(), @fol.pred_def(), bumpmod()]))
  let t1023 = @simp.asm_rewrite_tac(@list.List([]))
  let t1022 = @tactics.mp_tac(@bool.spec_all(skomod1_works()))
  let t1021 = @tactics.match_mp_tac(@fol.holds_functions())
  let t1019 = @term_syntax.parse_term("(v : (Num) -> A)")
  let t1020 = @tactics.spec_tac(@term_syntax.parse_term("(v : (Num) -> A)"), t1019)
  let t1018 = @tactics.match_mp_tac(@theorems.eq_imp())
  let t1016 = @simp.asm_rewrite_tac(@list.List([]))
  let t1015 = @simp.asm_rewrite_tac(@list.List([]))
  let t1014 = @tactics.mp_tac(@bool.spec_all(skomod1_works()))
  let t1012 = @term_syntax.parse_term("(v : (Num) -> A)")
  let t1013 = @tactics.spec_tac(@term_syntax.parse_term("(v : (Num) -> A)"), t1012)
  let t1010 = @simp.asm_rewrite_tac(@list.List([@fol.dom_def(), @fol.valuation(), bumpmod()]))
  let t1009 = @tactics.undisch_tac(@term_syntax.parse_term("valuation((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), (v : (Num) -> A))"))
  let t1008 = @tactics.disch_then(fn(x1007 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1004 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1005 = @tactics.assume_tac(x1004)
      fn(x1006 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1005(x1006)
      }
    })(@bool.conjunct1(x1007))
  })
  let t1003 = @simp.asm_rewrite_tac(@list.List([]))
  let t1011 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.spec_all(skomod1_works())), t1003), t1008), t1009), t1010), @tactics.all_tac])
  let t1017 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("valuation(SKOMOD1((p : Form), (M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool))), (v : (Num) -> A))"), fn(x1000 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1001 = @tactics.mp_tac(x1000)
    fn(x1002 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1001(x1002)
    }
  }), t1011), t1013), t1014), t1015), @tactics.disch_tac), t1016), @tactics.all_tac])
  let t999 = @tactics.subgoal_then(@term_syntax.parse_term("holds(SKOMOD1((p : Form), (M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool))), (v : (Num) -> A), SKOLEMIZE(p))"), fn(x996 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s997 = @tactics.mp_tac(x996)
    fn(x998 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s997(x998)
    }
  })
  let t1103 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.x_gen_tac(@term_syntax.parse_term("(v : (Num) -> A)"))), @tactics.disch_tac), t999), t1017), t1018), t1020), t1021), t1022), t1023), @tactics.strip_tac), t1024), t1025), t1026), t1032), @tactics.strip_tac), t1033), t1045), t1102])
  let t995 = @simp.rewrite_tac(@list.List([@equal.gsym(@fol.valuation())]))
  let t1104 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @simp.rewrite_tac(@list.List([skomod(), @fol.valuation(), @fol.dom_def()]))), t995), @tactics.eq_tac), t1103)
  skomod_works_c.set(@tactics.prove(@term_syntax.parse_term("interpretation(language({(p : Form)}), (M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool))) && !(Dom(M) == {}) → (∀ v : (Num) -> A, valuation(M, v) → holds(M, v, p)) == (∀ v : (Num) -> A, valuation(SKOMOD(M), v) → holds(SKOMOD(M), v, SKOLEMIZE(p)))"), t1104))
}

///|
let skomod_works_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SKOMOD_WORKS")

///|
/// `SKOMOD_WORKS`
pub fn skomod_works() -> @kernel.Thm {
  skomod_works_c.get()
}

///|
/// SKOLEMIZE_SATISFIABLE
fn step_42() -> Unit raise {
  let t1309 = @meson.asm_meson_tac(@list.List([]))
  let t1308 = @simp.asm_rewrite_tac(@list.List([]))
  let t1307 = @tactics.disch_then(@tactics.match_mp_tac)
  let t1306 = @simp.asm_rewrite_tac(@list.List([]))
  let t1302 = @term_syntax.parse_term("(f' : Form)")
  let t1305 = @tactics.disch_then(fn(x1304 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1299 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1300 = @tactics.mp_tac(x1299)
      fn(x1301 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1300(x1301)
      }
    })(((x1303 : @kernel.Thm) => @bool.spec(t1302, x1303))(x1304))
  })
  let t1298 = @simp.rewrite_tac(@list.List([@equal.gsym(unbumpmod())]))
  let t1297 = @simp.rewrite_tac(@list.List([@fol.dom_def(), unbumpmod()]))
  let t1296 = @simp.rewrite_tac(@list.List([@sets.in_insert(), @sets.in_elim_thm(), @sets.not_in_empty(), @sets.in_unions()]))
  let t1310 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.interpretation(), @fol.language(), @fol.functions()])), t1296), t1297), t1298), t1305), t1306), t1307), t1308), t1309)
  let t1293 = @simp.rewrite_tac(@list.List([@sets.in_unions(), @sets.in_insert(), @sets.in_elim_thm(), @sets.not_in_empty()]))
  let t1292 = @simp.rewrite_tac(@list.List([@equal.gsym(unbumpmod())]))
  let t1291 = @simp.rewrite_tac(@list.List([@fol.dom_def(), unbumpmod()]))
  let t1294 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.interpretation(), @fol.language(), @fol.functions()])), t1291), t1292), t1293)
  let t1290 = @meson.asm_meson_tac(@list.List([]))
  let t1289 = @simp.asm_rewrite_tac(@list.List([]))
  let t1288 = @tactics.first_assum(@tactics.match_mp_tac)
  let t1295 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1288), t1289), t1290), t1294])
  let t1272 = @term_syntax.parse_term("(p : Form)")
  let t1275 = @tactics.first_x_assum(fn(x1274 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1269 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1270 = @tactics.mp_tac(x1269)
      fn(x1271 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1270(x1271)
      }
    })(((x1273 : @kernel.Thm) => @bool.spec(t1272, x1273))(x1274))
  })
  let t1311 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1275), fn(x1287 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x1286 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1284 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x1282 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x1276 : @kernel.Term) -> (((@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise {
            fn(x1277 : (@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
              let s1278 = @tactics.subgoal_then(x1276, x1277)
              fn(x1279 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
                s1278(x1279)
              }
            }
          })(x1282)(fn(x1280 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            let t_2 = x1280
            @simp.rewrite_tac(@list.List([t_2]))
          })
        })(((x1283 : @kernel.Term) => @lib.funpow(2, @equal.lhand, x1283))(x1284))
      })((fn(x1285 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term raise {
        x1285.1
      })(x1286))
    })(x1287)(x1287)
  }), t1295), t1310])
  let t1268 = @tactics.subgoal_then(@term_syntax.parse_term("∀ p : Form, IN(p, (s : (Form) -> Bool)) → interpretation(language({p}), unbumpmod((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool))))"), fn(x1265 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1266 = @tactics.mp_tac(x1265)
    fn(x1267 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1266(x1267)
    }
  })
  let t1264 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1263 = @tactics.pop_assum_list(fn(_ : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t1261 = @simp.rewrite_tac(@list.List([@equal.gsym(unbumpmod())]))
  let t1260 = @simp.rewrite_tac(@list.List([@fol.dom_def(), unbumpmod()]))
  let t1259 = @simp.rewrite_tac(@list.List([@sets.in_unions(), @sets.in_elim_thm(), @sets.in_insert(), @sets.not_in_empty()]))
  let t1258 = @simp.rewrite_tac(@list.List([@fol.interpretation(), @fol.language(), @fol.functions()]))
  let t1256 = @meson.meson_tac(@list.List([]))
  let t1247 = @tactics.pop_assum(fn(x1244 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1245 = @tactics.mp_tac(x1244)
    fn(x1246 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1245(x1246)
    }
  })
  let t1243 = @simp.rewrite_tac(@list.List([@lists.all(), @sets.in_union()]))
  let t1242 = @simp.rewrite_tac(@list.List([@lists.map(), @fol.list_union(), @sets.not_in_empty()]))
  let t1240 = @term_syntax.parse_term("(l : List[Term])")
  let t1241 = @tactics.spec_tac(@term_syntax.parse_term("(l : List[Term])"), t1240)
  let t1239 = @tactics.pop_assum_list(fn(x1238 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1234 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1235 = @tactics.mp_tac(x1234)
      fn(x1236 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1235(x1236)
      }
    })(((x1237 : @list.List[@kernel.Thm]) => @lib.end_itlist(@bool.conj, x1237))(x1238))
  })
  let t1233 = @simp.asm_rewrite_tac(@list.List([]))
  let t1232 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1231 = @tactics.pop_assum_list(fn(_ : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t1229 = @simp.rewrite_tac(@list.List([@sets.in_insert(), @ind_types.numpair_inj(), @pair.pair_eq(), @lists.length_map()]))
  let t1228 = @simp.rewrite_tac(@list.List([bumpterm(), @fol.functions_term(), @sets.not_in_empty()]))
  let t1227 = @tactics.match_mp_tac(@fol.term_induct())
  let t1225 = @term_syntax.parse_term("(t : Term)")
  let t1226 = @tactics.spec_tac(@term_syntax.parse_term("(h : Term)"), t1225)
  let t1224 = @tactics.undisch_tac(@term_syntax.parse_term("IN(((f : Num), (k : Num)), functions_term((h : Term)))"))
  let t1223 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([]))])
  let t1222 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1221 = @simp.rewrite_tac(@list.List([@sets.in_union()]))
  let t1220 = @simp.rewrite_tac(@list.List([@lists.map(), @fol.list_union(), @sets.not_in_empty()]))
  let t1218 = @term_syntax.parse_term("(l : List[Term])")
  let t1219 = @tactics.spec_tac(@term_syntax.parse_term("(a1 : List[Term])"), t1218)
  let t1216 = @term_syntax.parse_term("(k : Num)")
  let t1217 = @tactics.spec_tac(@term_syntax.parse_term("LENGTH((l : List[A]))"), t1216)
  let t1215 = @tactics.undisch_tac(@term_syntax.parse_term("IN(((f : Num), LENGTH((l : List[A]))), LIST_UNION(MAP(functions_term, (a1 : List[Term]))))"))
  let t1214 = @simp.asm_rewrite_tac(@list.List([]))
  let t1213 = @tactics.first_assum(@tactics.match_mp_tac)
  let t1212 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1211 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([]))])
  let t1209 = @term_syntax.parse_term("(P : (A) -> Bool)")
  let t1210 = @tactics.spec_tac(@term_syntax.parse_term("(x : A) => IN(x, Dom((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool))))"), t1209)
  let t1208 = @simp.rewrite_tac(@list.List([@sets.in_union()]))
  let t1207 = @simp.rewrite_tac(@list.List([@sets.not_in_empty()]))
  let t1206 = @simp.rewrite_tac(@list.List([@fol.functions_form(), bumpform()]))
  let t1205 = @tactics.match_mp_tac(@fol.form_induction())
  let t1204 = @simp.rewrite_tac(@list.List([@fol.dom_def(), unbumpmod(), @fol.fun_def()]))
  let t1257 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.language_1(), @fol.interpretation()])), t1204), t1205), t1206), t1207), t1208), t1210), @tactics.gen_tac), @tactics.conj_tac), t1211), t1212), t1213), t1214), t1215), t1217), t1219), @lists.list_induct_tac), t1220), t1221), t1222), t1223), @tactics.disj1_tac), t1224), t1226), t1227), t1228), t1229), t1231), t1232), t1233), @tactics.disj2_tac), t1239), t1241), @lists.list_induct_tac), t1242), t1243), t1247), fn(x1255 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x1254 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1252 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x1248 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          let t_1 = x1248
          @tactics.spec_tac(t_1, @term_syntax.parse_term("(P : (Term) -> Bool)"))
        })(((x1251 : @kernel.Term) => @basics.find_term(fn(x1250 : @kernel.Term) -> Bool raise {
          @kernel.is_abs(x1250)
        }, x1251))(x1252))
      })((fn(x1253 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term raise {
        x1253.1
      })(x1254))
    })(x1255)(x1255)
  }), t1256), @tactics.all_tac])
  let t1203 = @tactics.subgoal_then(@term_syntax.parse_term("∀ p : Form, interpretation(language({bumpform(p)}), (M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool))) → interpretation(language({p}), unbumpmod(M))"), fn(x1200 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1201 = @tactics.mp_tac(x1200)
    fn(x1202 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1201(x1202)
    }
  })
  let t1198 = @meson.meson_tac(@list.List([]))
  let t1197 = @simp.rewrite_tac(@list.List([@sets.subset()]))
  let t1193 = @term_syntax.parse_term("(ty : A)")
  let t1194 = @kernel.inst_rule(@list.List([(@term_syntax.parse_term("select((x : A) => true)"), t1193)]), skolemize_works())
  let t1195 = @lib.el(3, @bool.conjuncts_rule(@bool.spec(@term_syntax.parse_term("(p : Form)"), t1194)))
  let t1196 = @tactics.mp_tac(@bool.gen(@term_syntax.parse_term("(p : Form)"), t1195))
  let t1192 = @simp.rewrite_tac(@list.List([@fol.functions(), @sets.subset(), @sets.in_elim_thm(), @sets.in_unions()]))
  let t1199 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(fn(x1188 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x1188
    let t1191 = @tactics.match_mp_tac(@fol.interpretation_sublanguage())
    let t1190 = @simp.rewrite_tac(@list.List([@fol.language()]))
    @tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@kernel.concl(th_1)), t1190), t1191)
  }), t1192), t1196), t1197), t1198), @tactics.all_tac])
  let t1187 = @tactics.subgoal_then(@term_syntax.parse_term("interpretation(language({bumpform((p : Form)) | IN(p, (s : (Form) -> Bool))}), (M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)))"), fn(x1184 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1185 = @tactics.mp_tac(x1184)
    fn(x1186 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1185(x1186)
    }
  })
  let t1178 = @meson.asm_meson_tac(@list.List([]))
  let t1177 = @simp.rewrite_tac(@list.List([@fol.valuation(), @fol.dom_def(), unbumpmod()]))
  let t1176 = @tactics.undisch_tac(@term_syntax.parse_term("valuation(unbumpmod((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool))), (v : (Num) -> A))"))
  let t1175 = @simp.asm_rewrite_tac(@list.List([]))
  let t1179 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(@tactics.match_mp_tac), t1175), t1176), t1177), t1178)
  let t1174 = @simp.rewrite_tac(@list.List([@fol.valuation(), @fol.dom_def(), unbumpmod()]))
  let t1180 = @tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("valuation(unbumpmod((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool))), (v : (Num) -> A))")), t1174), t1179]))
  let t1173 = @meson.asm_meson_tac(@list.List([]))
  let t1172 = @simp.rewrite_tac(@list.List([@sets.in_unions(), @sets.in_insert(), @sets.not_in_empty(), @sets.in_elim_thm()]))
  let t1171 = @simp.rewrite_tac(@list.List([@fol.functions(), @sets.subset(), @sets.in_elim_thm()]))
  let t1170 = @tactics.first_assum(fn(x1166 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1166
    let t1169 = @tactics.match_mp_tac(@fol.interpretation_sublanguage())
    let t1168 = @simp.rewrite_tac(@list.List([@fol.language()]))
    @tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@kernel.concl(th)), t1168), t1169)
  })
  let t1181 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t1170), t1171), t1172), t1173), t1180])
  let t1163 = @drule.match_mp(@lib.last(@bool.conjuncts_rule(@bool.spec_all(skolemize_works()))))
  let t1165 = @tactics.subgoal_then(@term_syntax.parse_term("interpretation(language({SKOLEMIZE((p : Form))}), (M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool))) && !(Dom(M) == {})"), fn(x1164 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t1163(x1164))
  })
  let t1182 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1165), t1181)
  let t1183 = @list.List([@simp.asm_rewrite_tac(@list.List([unbumpmod(), @fol.dom_def()])), @tactics.all_tac, t1182])
  let t1162 = @tactics.repeat_tac(@tactics.conj_tac)
  let t1161 = @simp.rewrite_tac(@list.List([@equal.gsym(unbumpmod_v1())]))
  let t1160 = @tactics.exists_tac(@term_syntax.parse_term("unbumpmod((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)))"))
  let t1155 = @meson.asm_meson_tac(@list.List([]))
  let t1154 = @tactics.undisch_tac(@term_syntax.parse_term("IN((p' : Form), (s : (Form) -> Bool))"))
  let t1153 = @simp.rewrite_tac(@list.List([@sets.in_insert(), @sets.not_in_empty()]))
  let t1152 = @simp.rewrite_tac(@list.List([@fol.functions(), @sets.subset(), @sets.in_unions(), @sets.in_elim_thm()]))
  let t1151 = @tactics.match_mp_tac(@fol.interpretation_sublanguage())
  let t1150 = @simp.rewrite_tac(@list.List([@fol.language()]))
  let t1149 = @tactics.undisch_tac(@term_syntax.parse_term("interpretation(language((s : (Form) -> Bool)), (M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)))"))
  let t1148 = @simp.asm_rewrite_tac(@list.List([]))
  let t1147 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([]))])
  let t1144 = @drule.match_mp(skomod_works())
  let t1146 = @tactics.subgoal_then(@term_syntax.parse_term("interpretation(language({(p' : Form)}), (M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool))) && !(Dom(M) == {})"), fn(x1145 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1141 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1142 = @tactics.mp_tac(x1141)
      fn(x1143 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1142(x1143)
      }
    })(t1144(x1145))
  })
  let t1140 = @simp.asm_rewrite_tac(@list.List([]))
  let t1156 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1140), t1146), t1147), t1148), t1149), t1150), t1151), t1152), t1153), t1154), t1155)
  let t1139 = @meson.asm_meson_tac(@list.List([]))
  let t1138 = @simp.rewrite_tac(@list.List([@sets.in_unions(), @sets.in_elim_thm()]))
  let t1137 = @simp.asm_rewrite_tac(@list.List([@sets.in_insert(), @sets.not_in_empty(), @fol.functions()]))
  let t1136 = @tactics.disch_then(@tactics.match_mp_tac)
  let t1135 = @simp.rewrite_tac(@list.List([@fol.interpretation(), @fol.language()]))
  let t1133 = @meson.meson_tac(@list.List([]))
  let t1132 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_unions(), @sets.in_insert(), @sets.not_in_empty(), @sets.in_elim_thm()]))
  let t1131 = @simp.rewrite_tac(@list.List([@fol.functions()]))
  let t1130 = @tactics.undisch_tac(@term_syntax.parse_term("IN((p : Form), (s : (Form) -> Bool))"))
  let t1129 = @simp.asm_rewrite_tac(@list.List([]))
  let t1126 = @simp.rewrite_rule(@list.List([@sets.subset()]))
  let t1128 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET(functions({(p : Form)}), functions((s : (Form) -> Bool)))"), fn(x1127 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t1126(x1127))
  })
  let t1125 = @simp.asm_rewrite_tac(@list.List([]))
  let t1124 = @tactics.first_assum(@tactics.match_mp_tac)
  let t1123 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1122 = @simp.rewrite_tac(@list.List([@fol.interpretation(), @fol.language()]))
  let t1121 = @tactics.undisch_tac(@term_syntax.parse_term("interpretation(language((s : (Form) -> Bool)), (M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)))"))
  let t1134 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t1121), t1122), t1123), t1124), t1125), t1128), t1129), t1130), t1131), t1132), t1133), @tactics.all_tac])
  let t1108 = @tactics.mp_tac(@bool.spec_all(skomod_interpretation()))
  let t1107 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1106 = @simp.rewrite_tac(@list.List([@sets.in_unions(), @sets.in_elim_thm()]))
  let t1157 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.interpretation(), @fol.language(), @fol.functions()])), t1106), t1107), t1108), fn(x1120 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x1119 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1117 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x1115 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x1109 : @kernel.Term) -> (((@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise {
            fn(x1110 : (@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
              let s1111 = @tactics.subgoal_then(x1109, x1110)
              fn(x1112 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
                s1111(x1112)
              }
            }
          })(x1115)(fn(x1113 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            let t = x1113
            @simp.rewrite_tac(@list.List([t]))
          })
        })(((x1116 : @kernel.Term) => @lib.funpow(2, @equal.lhand, x1116))(x1117))
      })((fn(x1118 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term raise {
        x1118.1
      })(x1119))
    })(x1120)(x1120)
  }), t1134), t1135), t1136), t1137), t1138), t1139)
  let t1158 = @list.List([@simp.asm_rewrite_tac(@list.List([@fol.dom_def(), skomod()])), t1157, t1156])
  let t1105 = @tactics.repeat_tac(@tactics.conj_tac)
  let t1159 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("SKOMOD((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)))")), t1105), t1158), @tactics.all_tac])
  let t1312 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.satisfies(), @sets.in_elim_thm()])), @tactics.eq_tac), @tactics.strip_tac), t1159), t1160), t1161), t1162), t1183), t1187), t1199), t1203), t1257), t1258), t1259), t1260), t1261), t1263), t1264), t1268), t1311)
  skolemize_satisfiable_c.set(@tactics.prove(@term_syntax.parse_term("(∃ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), !(Dom(M) == {}) && interpretation(language((s : (Form) -> Bool)), M) && satisfies(M, s)) == (∃ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), !(Dom(M) == {}) && interpretation(language({SKOLEMIZE((p : Form)) | IN(p, s)}), M) && satisfies(M, {SKOLEMIZE((p : Form)) | IN(p, s)}))"), t1312))
}

///|
let skolemize_satisfiable_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SKOLEMIZE_SATISFIABLE")

///|
/// `SKOLEMIZE_SATISFIABLE`
pub fn skolemize_satisfiable() -> @kernel.Thm {
  skolemize_satisfiable_c.get()
}

///|
/// specialize
fn step_43() -> Unit raise {
  let t1313 = @term_syntax.parse_term("(specialize : (Form) -> Form)(False) == False && specialize(Atom((p : Num), (l : List[Term]))) == Atom(p, l) && specialize(op_minus_minus_gt((q : Form), (r : Form))) == op_minus_minus_gt(q, r) && specialize(op_bang_bang((x : Num), r)) == specialize(r)")
  specialize_c.set(@recursion.new_recursive_definition(@fol.form_recursion())(t1313))
}

///|
let specialize_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("specialize")

///|
/// `specialize`
pub fn specialize() -> @kernel.Thm {
  specialize_c.get()
}

///|
/// SPECIALIZE_SATISFIES
fn step_44() -> Unit raise {
  let t1320 = @simp.asm_rewrite_tac(@list.List([@fol.holds_uclose()]))
  let t1319 = @simp.rewrite_tac(@list.List([specialize()]))
  let t1318 = @tactics.match_mp_tac(@fol.form_induction())
  let t1317 = @tactics.subgoal_then(@term_syntax.parse_term("∀ p : Form, (∀ v : (Num) -> A, valuation((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), v) → holds(M, v, p)) == (∀ v : (Num) -> A, valuation(M, v) → holds(M, v, specialize(p)))"), fn(x1315 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1315
    @meson.meson_tac(@list.List([th]))
  })
  let t1314 = @simp.rewrite_tac(@list.List([@fol.satisfies(), @sets.in_elim_thm()]))
  let t1321 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1314), t1317), t1318), t1319), t1320)
  specialize_satisfies_c.set(@tactics.prove(@term_syntax.parse_term("∀ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), ∀ s : (Form) -> Bool, !(Dom(M) == {}) → satisfies(M, s) == satisfies(M, {specialize((p : Form)) | IN(p, s)})"), t1321))
}

///|
let specialize_satisfies_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SPECIALIZE_SATISFIES")

///|
/// `SPECIALIZE_SATISFIES`
pub fn specialize_satisfies() -> @kernel.Thm {
  specialize_satisfies_c.get()
}

///|
/// SPECIALIZE_QFREE
fn step_45() -> Unit raise {
  let t1324 = @simp.rewrite_tac(@list.List([@prenex.qfree(), specialize()]))
  let t1323 = @tactics.match_mp_tac(@fol.form_induction())
  let t1322 = @simp.rewrite_tac(@list.List([specialize()]))
  let t1325 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@prenex.universal_induct()), t1322), t1323), t1324)
  specialize_qfree_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, universal(p) → qfree(specialize(p))"), t1325))
}

///|
let specialize_qfree_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SPECIALIZE_QFREE")

///|
/// `SPECIALIZE_QFREE`
pub fn specialize_qfree() -> @kernel.Thm {
  specialize_qfree_c.get()
}

///|
/// SPECIALIZE_LANGUAGE
fn step_46() -> Unit raise {
  let t1331 = @simp.rewrite_tac(@list.List([specialize(), @fol.predicates_form(), @fol.functions_form()]))
  let t1330 = @tactics.match_mp_tac(@fol.form_induction())
  let t1329 = @tactics.subgoal_then(@term_syntax.parse_term("(∀ p : Form, functions_form(specialize(p)) == functions_form(p)) && (∀ p : Form, predicates_form(specialize(p)) == predicates_form(p))"), fn(x1327 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1327
    @meson.gen_meson_tac(16L, 40L, 1L, @list.List([th]))
  })
  let t1326 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_unions(), @sets.in_elim_thm()]))
  let t1332 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.language(), @fol.functions(), @fol.predicates(), @pair.pair_eq()])), t1326), t1329), @tactics.conj_tac), t1330), t1331)
  specialize_language_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (Form) -> Bool, language({specialize((p : Form)) | IN(p, s)}) == language(s)"), t1332))
}

///|
let specialize_language_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SPECIALIZE_LANGUAGE")

///|
/// `SPECIALIZE_LANGUAGE`
pub fn specialize_language() -> @kernel.Thm {
  specialize_language_c.get()
}

///|
/// SKOLEM
fn step_47() -> Unit raise {
  skolem_c.set(@pair.new_definition(@term_syntax.parse_term("(SKOLEM : (Form) -> Form)((p : Form)) == specialize(SKOLEMIZE(p))")))
}

///|
let skolem_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SKOLEM")

///|
/// `SKOLEM`
pub fn skolem() -> @kernel.Thm {
  skolem_c.get()
}

///|
/// SKOLEM_QFREE
fn step_48() -> Unit raise {
  let t1335 = @simp.rewrite_tac(@list.List([skolemize_works()]))
  let t1334 = @tactics.match_mp_tac(specialize_qfree())
  let t1333 = @simp.rewrite_tac(@list.List([skolem()]))
  let t1336 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1333), t1334), t1335)
  skolem_qfree_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, qfree(SKOLEM(p))"), t1336))
}

///|
let skolem_qfree_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SKOLEM_QFREE")

///|
/// `SKOLEM_QFREE`
pub fn skolem_qfree() -> @kernel.Thm {
  skolem_qfree_c.get()
}

///|
/// SKOLEM_SATISFIABLE
fn step_49() -> Unit raise {
  let t1356 = @meson.meson_tac(@list.List([]))
  let t1355 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t1354 = @simp.rewrite_tac(@list.List([@sets.extension(), skolem()]))
  let t1353 = @tactics.first_assum(fn(x1348 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1348
    @simp.gen_rewrite_tac(fn(x1350 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s1351 = @equal.land_conv(x1350)
      fn(x1352 : @kernel.Term) -> @kernel.Thm raise {
        s1351(x1352)
      }
    }, @list.List([@drule.match_mp(specialize_satisfies())(th)]))
  })
  let t1357 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([skolem()])), t1353), @tactics.ap_term_tac), t1354), t1355), t1356)
  let t1347 = @meson.meson_tac(@list.List([]))
  let t1346 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t1345 = @simp.rewrite_tac(@list.List([@sets.extension(), skolem()]))
  let t1344 = @simp.gen_rewrite_tac(fn(x1341 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s1342 = @equal.land_conv(x1341)
    fn(x1343 : @kernel.Term) -> @kernel.Thm raise {
      s1342(x1343)
    }
  }, @list.List([@equal.gsym(specialize_language())]))
  let t1358 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.ap_thm_tac, @tactics.ap_term_tac), t1344), @tactics.ap_term_tac), t1345), t1346), t1347), t1357])
  let t1340 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool) == (c : Bool)) → (a && b) == (a && c)")))
  let t1359 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x1337 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s1338 = @equal.land_conv(x1337)
    fn(x1339 : @kernel.Term) -> @kernel.Thm raise {
      s1338(x1339)
    }
  }, @list.List([skolemize_satisfiable()])), @tactics.ap_term_tac), @tactics.abs_tac), t1340), @tactics.disch_tac), @tactics.binop_tac), t1358)
  skolem_satisfiable_c.set(@tactics.prove(@term_syntax.parse_term("(∃ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), !(Dom(M) == {}) && interpretation(language((s : (Form) -> Bool)), M) && satisfies(M, s)) == (∃ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), !(Dom(M) == {}) && interpretation(language({SKOLEM((p : Form)) | IN(p, s)}), M) && satisfies(M, {SKOLEM((p : Form)) | IN(p, s)}))"), t1359))
}

///|
let skolem_satisfiable_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SKOLEM_SATISFIABLE")

///|
/// `SKOLEM_SATISFIABLE`
pub fn skolem_satisfiable() -> @kernel.Thm {
  skolem_satisfiable_c.get()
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
}
