// Translated from upstream Logic/fole.ml; edit this file directly.

///|
/// Logic/fole.ml:5
fn step_1() -> Unit raise {
  @printer.parse_as_infix("===", (18L, "right"))
}

///|
/// Equal_DEF
fn step_2() -> Unit raise {
  equal_def_c.set(@pair.new_definition(@term_syntax.parse_term("(op_eq_eq_eq : (Term, Term) -> Form)((s : Term), (t : Term)) == Atom(0, [s, t])")))
}

///|
let equal_def_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("Equal_DEF")

///|
/// `Equal_DEF`
pub fn equal_def() -> @kernel.Thm {
  equal_def_c.get()
}

///|
/// uclose
fn step_3() -> Unit raise {
  uclose_c.set(@pair.new_definition(@term_syntax.parse_term("(uclose : (Form) -> Form)((p : Form)) == ITLIST(op_bang_bang, list_of_set(FV(p)), p)")))
}

///|
let uclose_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("uclose")

///|
/// `uclose`
pub fn uclose() -> @kernel.Thm {
  uclose_c.get()
}

///|
/// normal
fn step_4() -> Unit raise {
  normal_c.set(@pair.new_definition(@term_syntax.parse_term("(normal : (((Num, Num)) -> Bool, ((_) -> Bool, (Num, List[_]) -> _, (Num, List[_]) -> Bool)) -> Bool)((fns : ((Num, Num)) -> Bool), (M : ((_) -> Bool, (Num, List[_]) -> _, (Num, List[_]) -> Bool))) == (∀ s : Term, ∀ t : Term, ∀ v : (Num) -> _, valuation(M, v) && IN(s, terms(fns)) && IN(t, terms(fns)) → holds(M, v, op_eq_eq_eq(s, t)) == (termval(M, v, s) == termval(M, v, t)))")))
}

///|
let normal_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("normal")

///|
/// `normal`
pub fn normal() -> @kernel.Thm {
  normal_c.get()
}

///|
/// Varpairs_DEF
fn step_5() -> Unit raise {
  let t1 = @term_syntax.parse_term("(Varpairs : (Num) -> List[(Term, Term)])(0) == NIL && Varpairs(SUC((n : Num))) == CONS((V(2 * n), V(2 * n + 1)), Varpairs(n))")
  varpairs_def_c.set(@recursion.new_recursive_definition(@nums.num_recursion())(t1))
}

///|
let varpairs_def_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("Varpairs_DEF")

///|
/// `Varpairs_DEF`
pub fn varpairs_def() -> @kernel.Thm {
  varpairs_def_c.get()
}

///|
/// Eqaxiom_Func
fn step_6() -> Unit raise {
  eqaxiom_func_c.set(@pair.new_definition(@term_syntax.parse_term("(Eqaxiom_Func : ((Num, Num)) -> Form)(((f : Num), (n : Num))) == uclose(op_minus_minus_gt(ITLIST(op_amp_amp, MAP(GABS((f : ((Term, Term)) -> Form) => ∀ s : Term, ∀ t : Term, GEQ(f((s, t)), op_eq_eq_eq(s, t))), Varpairs(n)), True), op_eq_eq_eq(Fn(f, MAP(FST, Varpairs(n))), Fn(f, MAP(SND, Varpairs(n))))))")))
}

///|
let eqaxiom_func_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("Eqaxiom_Func")

///|
/// `Eqaxiom_Func`
pub fn eqaxiom_func() -> @kernel.Thm {
  eqaxiom_func_c.get()
}

///|
/// Eqaxiom_Pred
fn step_7() -> Unit raise {
  eqaxiom_pred_c.set(@pair.new_definition(@term_syntax.parse_term("(Eqaxiom_Pred : ((Num, Num)) -> Form)(((p : Num), (n : Num))) == uclose(op_minus_minus_gt(ITLIST(op_amp_amp, MAP(GABS((f : ((Term, Term)) -> Form) => ∀ s : Term, ∀ t : Term, GEQ(f((s, t)), op_eq_eq_eq(s, t))), Varpairs(n)), True), op_lt_minus_gt(Atom(p, MAP(FST, Varpairs(n))), Atom(p, MAP(SND, Varpairs(n))))))")))
}

///|
let eqaxiom_pred_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("Eqaxiom_Pred")

///|
/// `Eqaxiom_Pred`
pub fn eqaxiom_pred() -> @kernel.Thm {
  eqaxiom_pred_c.get()
}

///|
/// Eqaxioms_DEF
fn step_8() -> Unit raise {
  eqaxioms_def_c.set(@pair.new_definition(@term_syntax.parse_term("(Eqaxioms : ((((Num, Num)) -> Bool, ((Num, Num)) -> Bool), Form) -> Bool)((L : (((Num, Num)) -> Bool, ((Num, Num)) -> Bool))) == UNION({op_bang_bang(0, op_eq_eq_eq(V(0), V(0)))}, UNION({op_bang_bang(0, op_bang_bang(1, op_bang_bang(2, op_minus_minus_gt(op_eq_eq_eq(V(0), V(1)), op_minus_minus_gt(op_eq_eq_eq(V(2), V(1)), op_eq_eq_eq(V(0), V(2)))))))}, UNION({Eqaxiom_Func((fa : (Num, Num))) | IN(fa, FST(L))}, {Eqaxiom_Pred((pa : (Num, Num))) | IN(pa, SND(L))})))")))
}

///|
let eqaxioms_def_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("Eqaxioms_DEF")

///|
/// `Eqaxioms_DEF`
pub fn eqaxioms_def() -> @kernel.Thm {
  eqaxioms_def_c.get()
}

///|
/// DOWNFROM
fn step_9() -> Unit raise {
  let t2 = @term_syntax.parse_term("(DOWNFROM : (Num) -> List[Num])(0) == NIL && DOWNFROM(SUC((n : Num))) == CONS(n, DOWNFROM(n))")
  downfrom_c.set(@recursion.new_recursive_definition(@nums.num_recursion())(t2))
}

///|
let downfrom_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DOWNFROM")

///|
/// `DOWNFROM`
pub fn downfrom() -> @kernel.Thm {
  downfrom_c.get()
}

///|
/// SATISFIES_UNION
fn step_10() -> Unit raise {
  let t3 = @meson.meson_tac(@list.List([]))
  let t4 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.satisfies(), @sets.in_union()])), t3)
  satisfies_union_c.set(@tactics.prove(@term_syntax.parse_term("∀ M : ((_) -> Bool, (Num, List[_]) -> _, (Num, List[_]) -> Bool), ∀ s : (Form) -> Bool, ∀ t : (Form) -> Bool, satisfies(M, UNION(s, t)) == (satisfies(M, s) && satisfies(M, t))"), t4))
}

///|
let satisfies_union_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SATISFIES_UNION")

///|
/// `SATISFIES_UNION`
pub fn satisfies_union() -> @kernel.Thm {
  satisfies_union_c.get()
}

///|
/// HOLDS_UCLOSE_ALL
fn step_11() -> Unit raise {
  let t10 = @simp.asm_simp_tac(@list.List([@fol.valuation_valmod()]))
  let t9 = @simp.rewrite_tac(@list.List([@fol.holds()]))
  let t8 = @simp.rewrite_tac(@list.List([uclose(), @lists.itlist()]))
  let t6 = @term_syntax.parse_term("(l : List[Num])")
  let t7 = @tactics.spec_tac(@term_syntax.parse_term("list_of_set(FV((p : Form)))"), t6)
  let t5 = @simp.rewrite_tac(@list.List([uclose()]))
  let t11 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5), t7), @lists.list_induct_tac), t8), t9), t10)
  holds_uclose_all_c.set(@tactics.prove(@term_syntax.parse_term("∀ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), ∀ x : _, ∀ p : Form, (∀ v : (Num) -> A, valuation(M, v) → holds(M, v, p)) → (∀ v : (Num) -> A, valuation(M, v) → holds(M, v, uclose(p)))"), t11))
}

///|
let holds_uclose_all_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("HOLDS_UCLOSE_ALL")

///|
/// `HOLDS_UCLOSE_ALL`
pub fn holds_uclose_all() -> @kernel.Thm {
  holds_uclose_all_c.get()
}

///|
/// HOLDS_UCLOSE_ALL_EQ
fn step_12() -> Unit raise {
  let t16 = @simp.asm_rewrite_tac(@list.List([@fol.holds_uclose()]))
  let t15 = @simp.rewrite_tac(@list.List([uclose(), @lists.itlist()]))
  let t13 = @term_syntax.parse_term("(l : List[Num])")
  let t14 = @tactics.spec_tac(@term_syntax.parse_term("list_of_set(FV((p : Form)))"), t13)
  let t12 = @simp.rewrite_tac(@list.List([uclose()]))
  let t17 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t12), t14), @lists.list_induct_tac), t15), t16)
  holds_uclose_all_eq_c.set(@tactics.prove(@term_syntax.parse_term("∀ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), !(Dom(M) == {}) → (∀ p : Form, (∀ v : (Num) -> A, valuation(M, v) → holds(M, v, uclose(p))) == (∀ v : (Num) -> A, valuation(M, v) → holds(M, v, p)))"), t17))
}

///|
let holds_uclose_all_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("HOLDS_UCLOSE_ALL_EQ")

///|
/// `HOLDS_UCLOSE_ALL_EQ`
pub fn holds_uclose_all_eq() -> @kernel.Thm {
  holds_uclose_all_eq_c.get()
}

///|
/// UCLOSE_FV_LEMMA
fn step_13() -> Unit raise {
  let t18 = @sets.set_tac(@list.List([]))
  let t19 = @tactics.then_tac(@tactics.then_tac(@lists.list_induct_tac, @simp.asm_rewrite_tac(@list.List([@lists.itlist(), @fol.fv(), @sets.set_of_list()]))), t18)
  uclose_fv_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ l : List[Num], ∀ p : Form, FV(ITLIST(op_bang_bang, l, p)) == DIFF(FV(p), set_of_list(l))"), t19))
}

///|
let uclose_fv_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("UCLOSE_FV_LEMMA")

///|
/// `UCLOSE_FV_LEMMA`
pub fn uclose_fv_lemma() -> @kernel.Thm {
  uclose_fv_lemma_c.get()
}

///|
/// UCLOSE_CLOSED
fn step_14() -> Unit raise {
  let t21 = @sets.set_tac(@list.List([]))
  let t20 = @simp.simp_tac(@list.List([@sets.set_of_list_of_set(), @fol.fv_finite()]))
  let t22 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([uclose(), uclose_fv_lemma()]))), t20), t21)
  uclose_closed_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, FV(uclose(p)) == {}"), t22))
}

///|
let uclose_closed_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("UCLOSE_CLOSED")

///|
/// `UCLOSE_CLOSED`
pub fn uclose_closed() -> @kernel.Thm {
  uclose_closed_c.get()
}

///|
/// HOLDS_UCLOSE_ANY
fn step_15() -> Unit raise {
  let t34 = @simp.asm_rewrite_tac(@list.List([@fol.holds_uclose()]))
  let t33 = @simp.rewrite_tac(@list.List([@lists.itlist()]))
  let t31 = @term_syntax.parse_term("(l : List[Num])")
  let t32 = @tactics.spec_tac(@term_syntax.parse_term("list_of_set(FV((p : Form)))"), t31)
  let t35 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([uclose()])), t32), @lists.list_induct_tac), t33), t34)
  let t30 = @simp.rewrite_tac(@list.List([uclose_closed(), @sets.not_in_empty()]))
  let t29 = @tactics.match_mp_tac(@fol.holds_valuation())
  let t28 = @tactics.match_mp_tac(@theorems.eq_imp())
  let t27 = @tactics.undisch_tac(@term_syntax.parse_term("holds((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), (v : (Num) -> A), uclose((p : Form)))"))
  let t36 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t27), t28), t29), t30), t35])
  let t26 = @tactics.subgoal_then(@term_syntax.parse_term("∀ w : (Num) -> A, valuation((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), w) → holds(M, w, uclose((p : Form)))"), fn(x23 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s24 = @tactics.mp_tac(x23)
    fn(x25 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s24(x25)
    }
  })
  let t37 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), @tactics.disch_tac), t26), t36)
  holds_uclose_any_c.set(@tactics.prove(@term_syntax.parse_term("∀ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), ∀ v : (Num) -> A, ∀ p : Form, holds(M, v, uclose(p)) → !(Dom(M) == {}) → (∀ w : (Num) -> A, valuation(M, w) → holds(M, w, p))"), t37))
}

///|
let holds_uclose_any_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("HOLDS_UCLOSE_ANY")

///|
/// `HOLDS_UCLOSE_ANY`
pub fn holds_uclose_any() -> @kernel.Thm {
  holds_uclose_any_c.get()
}

///|
/// SATISFIES_NOT
fn step_16() -> Unit raise {
  let t58 = @meson.asm_meson_tac(@list.List([@logic_canon.valuation_exists(), @fol.holds_valuation(), uclose_closed(), @sets.not_in_empty()]))
  let t57 = @simp.rewrite_tac(@list.List([@fol.holds_v1()]))
  let t56 = @tactics.first_assum(fn(x43 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x43
    @simp.gen_rewrite_tac(fn(x55 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x51 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        (fn(x45 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let s46 = @equal.land_conv(x45)
          fn(x47 : @kernel.Term) -> @kernel.Thm raise {
            s46(x47)
          }
        })((fn(x48 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let s49 = @equal.rand_conv(x48)
          fn(x50 : @kernel.Term) -> @kernel.Thm raise {
            s49(x50)
          }
        })(x51))
      })((fn(x52 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s53 = @equal.rand_conv(x52)
        fn(x54 : @kernel.Term) -> @kernel.Thm raise {
          s53(x54)
        }
      })(x55))
    }, @list.List([@equal.gsym(@drule.match_mp(holds_uclose_all_eq())(th))]))
  })
  let t42 = @simp.rewrite_tac(@list.List([@theorems.exists_refl()]))
  let t41 = @simp.simp_tac(@list.List([@theorems.left_forall_imp_thm(), @theorems.right_exists_and_thm()]))
  let t40 = @simp.rewrite_tac(@list.List([@theorems.forall_and_thm()]))
  let t39 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && ((b : Bool) || (c : Bool)) → (d : Bool)) == ((a && c → d) && (a && b → d))"))]))
  let t38 = @simp.rewrite_tac(@list.List([@fol.satisfies(), @sets.in_insert(), @sets.not_in_empty()]))
  let t59 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t38), t39), t40), t41), t42), t56), t57), t58)
  satisfies_not_c.set(@tactics.prove(@term_syntax.parse_term("!(Dom((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool))) == {}) → (satisfies(M, (E : (Form) -> Bool)) && !satisfies(M, {(p : Form)})) == satisfies(M, INSERT(Not(uclose(p)), E))"), t59))
}

///|
let satisfies_not_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SATISFIES_NOT")

///|
/// `SATISFIES_NOT`
pub fn satisfies_not() -> @kernel.Thm {
  satisfies_not_c.get()
}

///|
/// FUNCTIONS_FORM_UCLOSE
fn step_17() -> Unit raise {
  let t62 = @simp.asm_rewrite_tac(@list.List([@lists.itlist(), @fol.functions_form()]))
  let t60 = @term_syntax.parse_term("(l : List[Num])")
  let t61 = @tactics.spec_tac(@term_syntax.parse_term("list_of_set(FV((p : Form)))"), t60)
  let t63 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([uclose()])), t61), @lists.list_induct_tac), t62)
  functions_form_uclose_v1_c.set(@tactics.prove(@term_syntax.parse_term("functions_form(uclose((p : Form))) == functions_form(p)"), t63))
}

///|
let functions_form_uclose_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FUNCTIONS_FORM_UCLOSE")

///|
/// `FUNCTIONS_FORM_UCLOSE`
pub fn functions_form_uclose_v1() -> @kernel.Thm {
  functions_form_uclose_v1_c.get()
}

///|
/// PREDICATES_FORM_UCLOSE
fn step_18() -> Unit raise {
  let t66 = @simp.asm_rewrite_tac(@list.List([@lists.itlist(), @fol.predicates_form()]))
  let t64 = @term_syntax.parse_term("(l : List[Num])")
  let t65 = @tactics.spec_tac(@term_syntax.parse_term("list_of_set(FV((p : Form)))"), t64)
  let t67 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([uclose()])), t65), @lists.list_induct_tac), t66)
  predicates_form_uclose_c.set(@tactics.prove(@term_syntax.parse_term("predicates_form(uclose((p : Form))) == predicates_form(p)"), t67))
}

///|
let predicates_form_uclose_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PREDICATES_FORM_UCLOSE")

///|
/// `PREDICATES_FORM_UCLOSE`
pub fn predicates_form_uclose() -> @kernel.Thm {
  predicates_form_uclose_c.get()
}

///|
/// HOLDS_ANDS
fn step_19() -> Unit raise {
  let t68 = @tactics.then_tac(@lists.list_induct_tac, @simp.asm_rewrite_tac(@list.List([@lists.itlist(), @lists.all(), @fol.holds_v1()])))
  holds_ands_c.set(@tactics.prove(@term_syntax.parse_term("∀ l : List[Form], holds((M : ((_) -> Bool, (Num, List[_]) -> _, (Num, List[_]) -> Bool)), (v : (Num) -> _), ITLIST(op_amp_amp, l, True)) == ALL(holds(M, v), l)"), t68))
}

///|
let holds_ands_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("HOLDS_ANDS")

///|
/// `HOLDS_ANDS`
pub fn holds_ands() -> @kernel.Thm {
  holds_ands_c.get()
}

///|
/// LENGTH_VARPAIRS
fn step_20() -> Unit raise {
  let t69 = @tactics.then_tac(@nums.induct_tac, @simp.asm_rewrite_tac(@list.List([varpairs_def(), @lists.length()])))
  length_varpairs_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, LENGTH(Varpairs(n)) == n"), t69))
}

///|
let length_varpairs_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LENGTH_VARPAIRS")

///|
/// `LENGTH_VARPAIRS`
pub fn length_varpairs() -> @kernel.Thm {
  length_varpairs_c.get()
}

///|
/// MAP_FST_VARPAIRS
fn step_21() -> Unit raise {
  let t70 = @tactics.then_tac(@nums.induct_tac, @simp.asm_rewrite_tac(@list.List([varpairs_def(), downfrom(), @lists.map()])))
  map_fst_varpairs_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, MAP(FST, Varpairs(n)) == MAP((n : Num) => V(2 * n), DOWNFROM(n))"), t70))
}

///|
let map_fst_varpairs_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MAP_FST_VARPAIRS")

///|
/// `MAP_FST_VARPAIRS`
pub fn map_fst_varpairs() -> @kernel.Thm {
  map_fst_varpairs_c.get()
}

///|
/// MAP_SND_VARPAIRS
fn step_22() -> Unit raise {
  let t71 = @tactics.then_tac(@nums.induct_tac, @simp.asm_rewrite_tac(@list.List([varpairs_def(), downfrom(), @lists.map()])))
  map_snd_varpairs_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, MAP(SND, Varpairs(n)) == MAP((n : Num) => V(2 * n + 1), DOWNFROM(n))"), t71))
}

///|
let map_snd_varpairs_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MAP_SND_VARPAIRS")

///|
/// `MAP_SND_VARPAIRS`
pub fn map_snd_varpairs() -> @kernel.Thm {
  map_snd_varpairs_c.get()
}

///|
/// MULT_DIV_LEMMA
fn step_23() -> Unit raise {
  let t74 = @simp.rewrite_tac(@list.List([@arith.mult_ac(), @calc_num.arith()]))
  let t73 = @tactics.exists_tac(@term_syntax.parse_term("1"))
  let t72 = @tactics.match_mp_tac(@arith.div_uniq())
  let t75 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@arith.div_mult(), @calc_num.arith_eq()])), @tactics.gen_tac), t72), t73), t74)
  mult_div_lemma_c.set(@tactics.prove(@term_syntax.parse_term("(∀ n : Num, DIV(2 * n, 2) == n) && (∀ n : Num, DIV(2 * n + 1, 2) == n)"), t75))
}

///|
let mult_div_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MULT_DIV_LEMMA")

///|
/// `MULT_DIV_LEMMA`
pub fn mult_div_lemma() -> @kernel.Thm {
  mult_div_lemma_c.get()
}

///|
/// PAIR_LEMMA
fn step_24() -> Unit raise {
  let t76 = @simp.rewrite_tac(@list.List([@pair.forall_pair_thm()]))
  pair_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ z : (_, _), GABS((f : ((_, _)) -> _) => ∀ x : _, ∀ y : _, GEQ(f((x, y)), (P : (_, _) -> _)(x, y)), z) == P(FST(z), SND(z))"), t76))
}

///|
let pair_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PAIR_LEMMA")

///|
/// `PAIR_LEMMA`
pub fn pair_lemma() -> @kernel.Thm {
  pair_lemma_c.get()
}

///|
/// FORALL_VARPAIRS
fn step_25() -> Unit raise {
  let t77 = @tactics.then_tac(@nums.induct_tac, @simp.asm_rewrite_tac(@list.List([@lists.all(), varpairs_def(), downfrom()])))
  forall_varpairs_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ALL((P : ((Term, Term)) -> Bool), Varpairs(n)) == ALL((n : Num) => P((V(2 * n), V(2 * n + 1))), DOWNFROM(n))"), t77))
}

///|
let forall_varpairs_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FORALL_VARPAIRS")

///|
/// `FORALL_VARPAIRS`
pub fn forall_varpairs() -> @kernel.Thm {
  forall_varpairs_c.get()
}

///|
/// FORALL2_VARPAIRS
fn step_26() -> Unit raise {
  let t78 = @tactics.then_tac(@nums.induct_tac, @simp.asm_rewrite_tac(@list.List([varpairs_def(), @lists.all(), @lists.all2(), @lists.map()])))
  forall2_varpairs_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ALL((p : (Term, Term)) => Pred((M : ((_) -> Bool, (Num, List[_]) -> _, (Num, List[_]) -> Bool)), (a : Num), [termval(M, (v : (Num) -> _), FST(p)), termval(M, v, SND(p))]), Varpairs(n)) == ALL2((x : _) => (y : _) => Pred(M, a, [x, y]), MAP(termval(M, v), MAP(FST, Varpairs(n))), MAP(termval(M, v), MAP(SND, Varpairs(n))))"), t78))
}

///|
let forall2_varpairs_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FORALL2_VARPAIRS")

///|
/// `FORALL2_VARPAIRS`
pub fn forall2_varpairs() -> @kernel.Thm {
  forall2_varpairs_c.get()
}

///|
/// FORALL2_FORALL
fn step_27() -> Unit raise {
  let t79 = @tactics.then_tac(@lists.list_induct_tac, @simp.asm_rewrite_tac(@list.List([@lists.all(), @lists.map(), @lists.all2()])))
  forall2_forall_c.set(@tactics.prove(@term_syntax.parse_term("∀ l : List[_], ALL2((x : _) => (y : _) => (P : (_, _) -> Bool)(x, y), MAP((f : (_) -> _), l), MAP((g : (_) -> _), l)) == ALL((x : _) => P(f(x), g(x)), l)"), t79))
}

///|
let forall2_forall_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FORALL2_FORALL")

///|
/// `FORALL2_FORALL`
pub fn forall2_forall() -> @kernel.Thm {
  forall2_forall_c.get()
}

///|
/// FORALL_DOWNFROM
fn step_28() -> Unit raise {
  let t80 = @meson.meson_tac(@list.List([]))
  let t81 = @tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.asm_rewrite_tac(@list.List([downfrom(), @lists.all(), @arith.lt()]))), t80)
  forall_downfrom_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ALL((P : (Num) -> Bool), DOWNFROM(n)) == (∀ k : Num, k < n → P(k))"), t81))
}

///|
let forall_downfrom_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FORALL_DOWNFROM")

///|
/// `FORALL_DOWNFROM`
pub fn forall_downfrom() -> @kernel.Thm {
  forall_downfrom_c.get()
}

///|
/// MAP_INDEXED
fn step_29() -> Unit raise {
  let t84 = @simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(m : Num) + SUC((n : Num)) - 1 == m + n")), @arith.add_sub2()]))
  let t83 = @simp.rewrite_tac(@list.List([@arith.lt_exists()]))
  let t82 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("SUC((n : Num)) - 1 == n"))]))
  let t85 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t82), t83), @tactics.strip_tac), t84)
  let lemma = @tactics.prove(@term_syntax.parse_term("∀ k : Num, ∀ n : Num, k < n → SUC(n) - 1 - k == SUC(n - 1 - k)"), t85)
  let t98 = @meson.meson_tac(@list.List([@lists.el(), @lists.tl(), lemma]))
  let t96 = @term_syntax.parse_term("(n : Num)")
  let t97 = @tactics.spec_tac(@term_syntax.parse_term("LENGTH((t : List[A]))"), t96)
  let t95 = @simp.rewrite_tac(@list.List([forall_downfrom()]))
  let t94 = @tactics.match_mp_tac(@lists.map_eq())
  let t93 = @tactics.pop_assum(fn(x88 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x88
    @simp.gen_rewrite_tac(fn(x90 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s91 = @equal.rand_conv(x90)
      fn(x92 : @kernel.Term) -> @kernel.Thm raise {
        s91(x92)
      }
    }, @list.List([@equal.gsym(th)]))
  })
  let t87 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("SUC((n : Num)) - 1 - n == 0")), @lists.el(), @lists.hd()]))
  let t86 = @simp.rewrite_tac(@list.List([@lists.map(), @lists.length(), downfrom(), @lists.el()]))
  let t99 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([lemma])), @lists.list_induct_tac), t86), t87), @tactics.ap_term_tac), t93), t94), t95), @tactics.gen_tac), t97), t98)
  map_indexed_c.set(@tactics.prove(@term_syntax.parse_term("∀ l : List[A], MAP((n : Num) => EL(LENGTH(l) - 1 - n, l), DOWNFROM(LENGTH(l))) == l"), t99))
}

///|
let map_indexed_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MAP_INDEXED")

///|
/// `MAP_INDEXED`
pub fn map_indexed() -> @kernel.Thm {
  map_indexed_c.get()
}

///|
/// RECONSTRUCT_TERMVAL
fn step_30() -> Unit raise {
  let t113 = @simp.asm_rewrite_tac(@list.List([]))
  let t112 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.ante_res_then(fn(x106 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s107 = @tactics.subst1_tac(x106)
    fn(x108 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s107(x108)
    }
  }), fn(x109 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s110 = @tactics.assume_tac(x109)
    fn(x111 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s110(x111)
    }
  }))
  let t103 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("SUC((L : Num)) <= (K : Num) → L <= K && !(K <= L)")))
  let t105 = @tactics.disch_then(fn(x104 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x100 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s101 = @tactics.mp_tac(x100)
      fn(x102 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s101(x102)
      }
    })(t103(x104))
  })
  let t114 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([@lists.map(), downfrom()]))), @tactics.gen_tac), t105), t112), t113)
  let lemma = @tactics.prove(@term_syntax.parse_term("∀ L : Num, ∀ K : Num, L <= K → MAP((n : Num) => if K <= n { (a : _) } else { (f : (Num) -> _)(n) }, DOWNFROM(L)) == MAP(f, DOWNFROM(L))"), t114)
  let t122 = @simp.rewrite_tac(@list.List([@lists.map_o(), map_indexed()]))
  let t121 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@trivia.o_def())]))
  let t120 = @simp.simp_tac(@list.List([lemma, @arith.le_refl()]))
  let t119 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(2 * (x : Num) <= 2 * (y : Num) + 1) == (x <= y)"))]))
  let t118 = @simp.rewrite_tac(@list.List([@arith.even_mult(), @arith.even_add(), mult_div_lemma(), @calc_num.arith()]))
  let t117 = @simp.rewrite_tac(@list.List([@arith.le_mult_lcancel(), @calc_num.arith()]))
  let t116 = @simp.rewrite_tac(@list.List([@equal.gsym(@lists.map_o()), @trivia.o_def(), @fol.termval()]))
  let t115 = @simp.rewrite_tac(@list.List([map_fst_varpairs(), map_snd_varpairs()]))
  let t123 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t115), t116), t117), t118), t119), t120), t121), t122)
  reconstruct_termval_c.set(@tactics.prove(@term_syntax.parse_term("∀ M : ((_) -> Bool, (Num, List[_]) -> _, (Num, List[_]) -> Bool), ∀ a : _, ∀ f1 : (_) -> _, ∀ f2 : (_) -> _, MAP(termval(M, (n : Num) => if 2 * LENGTH((l : List[_])) <= n { a } else { if EVEN(n) { f1(EL(LENGTH(l) - 1 - DIV(n, 2), l)) } else { f2(EL(LENGTH(l) - 1 - DIV(n, 2), l)) } }), MAP(FST, Varpairs(LENGTH(l)))) == MAP(f1, l) && MAP(termval(M, (n : Num) => if 2 * LENGTH(l) <= n { a } else { if EVEN(n) { f1(EL(LENGTH(l) - 1 - DIV(n, 2), l)) } else { f2(EL(LENGTH(l) - 1 - DIV(n, 2), l)) } }), MAP(SND, Varpairs(LENGTH(l)))) == MAP(f2, l)"), t123))
}

///|
let reconstruct_termval_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("RECONSTRUCT_TERMVAL")

///|
/// `RECONSTRUCT_TERMVAL`
pub fn reconstruct_termval() -> @kernel.Thm {
  reconstruct_termval_c.get()
}

///|
/// FORALL_TERMS_STRONG
fn step_31() -> Unit raise {
  let t124 = @sets.set_tac(@list.List([]))
  let lemma0 = @tactics.prove(@term_syntax.parse_term("SUBSET(INSERT((a : _), (b : (_) -> Bool)), (s : (_) -> Bool)) == (IN(a, s) && SUBSET(b, s))"), t124)
  let t125 = @sets.set_tac(@list.List([]))
  let lemma1 = @tactics.prove(@term_syntax.parse_term("SUBSET(UNION((s : (_) -> Bool), (t : (_) -> Bool)), (u : (_) -> Bool)) == (SUBSET(s, u) && SUBSET(t, u))"), t125)
  let t127 = @simp.asm_rewrite_tac(@list.List([lemma1]))
  let t126 = @tactics.repeat_tac(@tactics.strip_tac)
  let t128 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@lists.list_induct_tac, @simp.rewrite_tac(@list.List([@lists.all(), @fol.list_union(), @sets.empty_subset()]))), t126), t127)
  let lemma2 = @tactics.prove(@term_syntax.parse_term("∀ l : List[(_) -> Bool], SUBSET(LIST_UNION(l), (s : (_) -> Bool)) == ALL((x : (_) -> Bool) => SUBSET(x, s), l)"), t128)
  let t147 = @meson.asm_meson_tac(@list.List([]))
  let t146 = @simp.rewrite_tac(@list.List([@lists.all()]))
  let t144 = @term_syntax.parse_term("(l : List[Term])")
  let t145 = @tactics.spec_tac(@term_syntax.parse_term("(l : List[Term])"), t144)
  let t143 = @tactics.pop_assum(fn(x140 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s141 = @tactics.mp_tac(x140)
    fn(x142 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s141(x142)
    }
  })
  let t139 = @simp.rewrite_tac(@list.List([@lists.all_map(), @trivia.o_def()]))
  let t138 = @simp.rewrite_tac(@list.List([lemma2]))
  let t137 = @simp.rewrite_tac(@list.List([@theorems.unwind_thm1(), lemma0]))
  let t136 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.conj_assoc()), @theorems.right_exists_and_thm()]))
  let t135 = @simp.rewrite_tac(@list.List([@fol.term_inj(), @fol.term_distinct()]))
  let t134 = @simp.once_rewrite_tac(@list.List([@logic_canon.terms_cases()]))
  let t133 = @tactics.repeat_tac(@tactics.strip_tac)
  let t131 = @meson.meson_tac(@list.List([]))
  let t130 = @simp.rewrite_tac(@list.List([@fol.term_inj(), @fol.term_distinct()]))
  let t132 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@logic_canon.terms_cases()])), t130), t131), @tactics.all_tac])
  let t129 = @simp.rewrite_tac(@list.List([@sets.empty_subset(), @fol.functions_term()]))
  let t148 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@fol.term_induct())), t129), @tactics.conj_tac), t132), t133), t134), t135), t136), t137), @tactics.ap_term_tac), t138), t139), t143), t145), @lists.list_induct_tac), t146), t147)
  forall_terms_strong_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (Form) -> Bool, ∀ t : Term, terms(functions(s), t) == SUBSET(functions_term(t), functions(s))"), t148))
}

///|
let forall_terms_strong_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FORALL_TERMS_STRONG")

///|
/// `FORALL_TERMS_STRONG`
pub fn forall_terms_strong() -> @kernel.Thm {
  forall_terms_strong_c.get()
}

///|
/// FORALL_TERMS_RAW
fn step_32() -> Unit raise {
  let t149 = @simp.rewrite_tac(@list.List([forall_terms_strong()]))
  forall_terms_raw_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (Form) -> Bool, ∀ t : Term, terms(functions(s), t) → SUBSET(functions_term(t), functions(s))"), t149))
}

///|
let forall_terms_raw_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FORALL_TERMS_RAW")

///|
/// `FORALL_TERMS_RAW`
pub fn forall_terms_raw() -> @kernel.Thm {
  forall_terms_raw_c.get()
}

///|
/// FORALL_TERMS_INDEXED
fn step_33() -> Unit raise {
  let t151 = @meson.asm_meson_tac(@list.List([]))
  let t152 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@lists.tl()])), t151)
  let t153 = @list.List([@meson.meson_tac(@list.List([forall_terms_raw()])), t152])
  let t150 = @simp.rewrite_tac(@list.List([@arith.lt_suc(), @arith.lt_0(), @lists.el(), @lists.hd()]))
  let t154 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@lists.list_induct_tac, @simp.rewrite_tac(@list.List([@lists.all(), @lists.length(), @bool.conjunct1(@arith.lt())]))), @nums.induct_tac), t150), t153)
  forall_terms_indexed_c.set(@tactics.prove(@term_syntax.parse_term("∀ l : List[Term], ∀ n : Num, ALL(terms(functions((s : (Form) -> Bool))), l) && n < LENGTH(l) → SUBSET(functions_term(EL(n, l)), functions(s))"), t154))
}

///|
let forall_terms_indexed_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FORALL_TERMS_INDEXED")

///|
/// `FORALL_TERMS_INDEXED`
pub fn forall_terms_indexed() -> @kernel.Thm {
  forall_terms_indexed_c.get()
}

///|
/// NORMAL_THM
fn step_34() -> Unit raise {
  let t155 = @sets.set_tac(@list.List([]))
  let lemma0 = @tactics.prove(@term_syntax.parse_term("SUBSET((a : (_) -> Bool), (s : (_) -> Bool)) && SUBSET((b : (_) -> Bool), s) → SUBSET(UNION(a, b), s)"), t155)
  let t156 = @sets.set_tac(@list.List([]))
  let lemma1 = @tactics.prove(@term_syntax.parse_term("IN((a : _), (s : (_) -> Bool)) && SUBSET((b : (_) -> Bool), s) → SUBSET(INSERT(a, b), s)"), t156)
  let t159 = @meson.asm_meson_tac(@list.List([]))
  let t158 = @tactics.match_mp_tac(lemma0)
  let t157 = @tactics.repeat_tac(@tactics.strip_tac)
  let t160 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@lists.list_induct_tac, @simp.rewrite_tac(@list.List([@lists.all(), @fol.list_union(), @sets.empty_subset()]))), t157), t158), t159)
  let lemma2 = @tactics.prove(@term_syntax.parse_term("∀ l : List[(_) -> Bool], ALL((x : (_) -> Bool) => SUBSET(x, (s : (_) -> Bool)), l) → SUBSET(LIST_UNION(l), s)"), t160)
  let t161 = @sets.set_tac(@list.List([]))
  let lemma3 = @tactics.prove(@term_syntax.parse_term("SUBSET({(x : _)}, (s : (_) -> Bool)) == IN(x, s)"), t161)
  let t162 = @sets.set_tac(@list.List([]))
  let lemma4a = @tactics.prove(@term_syntax.parse_term("SUBSET(UNION((s : (_) -> Bool), (t : (_) -> Bool)), (u : (_) -> Bool)) == (SUBSET(s, u) && SUBSET(t, u))"), t162)
  let t164 = @simp.asm_rewrite_tac(@list.List([lemma4a]))
  let t163 = @tactics.repeat_tac(@tactics.strip_tac)
  let t165 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@lists.list_induct_tac, @simp.rewrite_tac(@list.List([@lists.all(), @fol.list_union(), @sets.empty_subset()]))), t163), t164)
  let lemma4 = @tactics.prove(@term_syntax.parse_term("∀ l : List[(_) -> Bool], SUBSET(LIST_UNION(l), (s : (_) -> Bool)) == ALL((x : (_) -> Bool) => SUBSET(x, s), l)"), t165)
  let t166 = @sets.set_tac(@list.List([]))
  let slemma1 = @tactics.prove(@term_syntax.parse_term("SUBSET(UNION((s : (_) -> Bool), (t : (_) -> Bool)), (u : (_) -> Bool)) == (SUBSET(s, u) && SUBSET(t, u))"), t166)
  let t167 = @simp.asm_rewrite_tac(@list.List([]))
  let t168 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.fun_eq_thm(), @trivia.o_thm(), @fol.valmod()])), @tactics.gen_tac), @class.cond_cases_tac), t167)
  let clemma1 = @tactics.prove(@term_syntax.parse_term("o((canonize : (_) -> _), valmod(((x : _), (a : _)), (v : (_) -> _))) == valmod((x, canonize(a)), o(canonize, v))"), t168)
  let t933 = @simp.asm_simp_tac(@list.List([]))
  let t934 = @tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@fol.satisfies()]))), t933)
  let t932 = @meson.meson_tac(@list.List([]))
  let t931 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_unions(), @sets.in_elim_thm()]))
  let t930 = @tactics.undisch_tac(@term_syntax.parse_term("IN((p : Form), (s : (Form) -> Bool))"))
  let t935 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.functions(), @fol.predicates()])), t930), t931), t932), t934])
  let t929 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET(functions_form((p : Form)), functions((s : (Form) -> Bool))) && SUBSET(predicates_form(p), predicates(s))"), @tactics.strip_assume_tac)
  let t927 = @simp.simp_tac(@list.List([]))
  let t926 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t925 = @simp.rewrite_tac(@list.List([@fol.dom_def()]))
  let t924 = @fol.expand_tac("M'")
  let t923 = @simp.rewrite_tac(@list.List([@fol.valuation()]))
  let t928 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("valuation((M' : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), (v : (Num) -> A))")), t923), t924), t925), t926), t927), @tactics.all_tac])
  let t922 = @tactics.subgoal_then(@term_syntax.parse_term("valuation((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), (v : (Num) -> A))"), fn(x919 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s920 = @tactics.assume_tac(x919)
    fn(x921 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s920(x921)
    }
  })
  let t917 = @meson.meson_tac(@list.List([]))
  let t916 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t915 = @simp.rewrite_tac(@list.List([@fol.dom_def()]))
  let t914 = @fol.expand_tac("M'")
  let t913 = @simp.rewrite_tac(@list.List([@fol.valuation()]))
  let t912 = @tactics.undisch_tac(@term_syntax.parse_term("valuation((M' : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), (v : (Num) -> A))"))
  let t911 = @simp.rewrite_tac(@list.List([@trivia.o_thm()]))
  let t910 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Num)"))
  let t918 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.fun_eq_thm()])), t910), t911), t912), t913), t914), t915), t916), t917), @tactics.all_tac])
  let t909 = @tactics.subgoal_then(@term_syntax.parse_term("o((canonize : (A) -> A), (v : (Num) -> A)) == v"), fn(x907 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_15 = x907
    @simp.once_rewrite_tac(@list.List([@equal.gsym(th_15)]))
  })
  let t906 = @tactics.repeat_tac(@tactics.strip_tac)
  let t905 = @simp.rewrite_tac(@list.List([@fol.satisfies()]))
  let t903 = @meson.asm_meson_tac(@list.List([]))
  let t902 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([]))])
  let t901 = @tactics.exists_tac(@term_syntax.parse_term("(equiv : (A, A) -> Bool)(termval((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), (v : (Num) -> A), (t : Term)), termval(M, v, (u : Term)))"))
  let t900 = @tactics.match_mp_tac(@theorems.eq_trans())
  let t898 = @meson.asm_meson_tac(@list.List([]))
  let t897 = @simp.asm_rewrite_tac(@list.List([]))
  let t899 = @list.List([@tactics.then_tac(@tactics.then_tac(@fol.expand_tac("equiv"), t897), t898), @tactics.all_tac])
  let t896 = @tactics.exists_tac(@term_syntax.parse_term("(equiv : (A, A) -> Bool)((canonize : (A) -> A)(termval((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), (v : (Num) -> A), (t : Term))), canonize(termval(M, v, (u : Term))))"))
  let t895 = @tactics.match_mp_tac(@theorems.eq_trans())
  let t894 = @simp.asm_simp_tac(@list.List([]))
  let t892 = @simp.simp_tac(@list.List([]))
  let t891 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t890 = @simp.rewrite_tac(@list.List([@fol.dom_def()]))
  let t889 = @fol.expand_tac("M'")
  let t888 = @simp.rewrite_tac(@list.List([@fol.valuation()]))
  let t893 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("valuation((M' : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), (v : (Num) -> A))")), t888), t889), t890), t891), t892), @tactics.all_tac])
  let t887 = @tactics.subgoal_then(@term_syntax.parse_term("valuation((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), (v : (Num) -> A))"), fn(x884 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s885 = @tactics.assume_tac(x884)
    fn(x886 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s885(x886)
    }
  })
  let t882 = @meson.meson_tac(@list.List([]))
  let t881 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t880 = @simp.rewrite_tac(@list.List([@fol.dom_def()]))
  let t879 = @fol.expand_tac("M'")
  let t878 = @simp.rewrite_tac(@list.List([@fol.valuation()]))
  let t877 = @tactics.undisch_tac(@term_syntax.parse_term("valuation((M' : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), (v : (Num) -> A))"))
  let t876 = @simp.rewrite_tac(@list.List([@trivia.o_thm()]))
  let t875 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Num)"))
  let t883 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.fun_eq_thm()])), t875), t876), t877), t878), t879), t880), t881), t882), @tactics.all_tac])
  let t874 = @tactics.subgoal_then(@term_syntax.parse_term("o((canonize : (A) -> A), (v : (Num) -> A)) == v"), fn(x872 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_14 = x872
    @simp.once_rewrite_tac(@list.List([@equal.gsym(th_14)]))
  })
  let t870 = @simp.asm_simp_tac(@list.List([]))
  let t869 = @simp.asm_rewrite_tac(@list.List([]))
  let t868 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.in_()])))
  let t867 = @tactics.match_mp_tac(forall_terms_raw())
  let t866 = @tactics.match_mp_tac(@fol.interpretation_sublanguage())
  let t865 = @simp.rewrite_tac(@list.List([@fol.language()]))
  let t864 = @tactics.undisch_tac(@term_syntax.parse_term("interpretation(language((s : (Form) -> Bool)), (M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)))"))
  let t863 = @simp.asm_rewrite_tac(@list.List([]))
  let t862 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t861 = @simp.asm_rewrite_tac(@list.List([]))
  let t860 = @simp.rewrite_tac(@list.List([@fol.valuation(), @fol.dom_def()]))
  let t859 = @fol.expand_tac("M'")
  let t858 = @tactics.undisch_tac(@term_syntax.parse_term("valuation((M' : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), (v : (Num) -> A))"))
  let t857 = @tactics.exists_tac(@term_syntax.parse_term("(ppp : ((Num, Num)) -> Bool)"))
  let t871 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @tactics.match_mp_tac(@fol.interpretation_termval())), t857), t858), t859), t860), t861), t862), @tactics.strip_tac), t863), t864), t865), t866), t867), t868), t869), t870])
  let t856 = @tactics.subgoal_then(@term_syntax.parse_term("IN(termval((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), (v : (Num) -> A), (t : Term)), Dom(M)) && IN(termval(M, v, (u : Term)), Dom(M))"), fn(x853 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s854 = @tactics.assume_tac(x853)
    fn(x855 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s854(x855)
    }
  })
  let t852 = @simp.rewrite_tac(@list.List([@fol.pred_def()]))
  let t851 = @fol.expand_tac("M'")
  let t850 = @simp.asm_simp_tac(@list.List([]))
  let t849 = @simp.rewrite_tac(@list.List([equal_def(), @fol.holds(), @lists.map()]))
  let t848 = @tactics.x_gen_tac(@term_syntax.parse_term("(v : (Num) -> A)"))
  let t847 = @tactics.x_gen_tac(@term_syntax.parse_term("(u : Term)"))
  let t904 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(t : Term)")), t847), t848), @tactics.strip_tac), t849), t850), t851), t852), t856), t871), t874), t883), t887), t893), t894), t895), t896), @tactics.conj_tac), t899), t900), t901), @tactics.conj_tac), t902), t903), @tactics.all_tac])
  let t841 = @simp.simp_tac(@list.List([]))
  let t842 = @tactics.then_tac(@fol.expand_tac("equiv"), t841)
  let t840 = @simp.asm_rewrite_tac(@list.List([]))
  let t839 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.in_()])))
  let t838 = @tactics.match_mp_tac(forall_terms_raw())
  let t837 = @tactics.match_mp_tac(@fol.interpretation_sublanguage())
  let t836 = @simp.rewrite_tac(@list.List([@fol.language()]))
  let t835 = @tactics.undisch_tac(@term_syntax.parse_term("interpretation(language((s : (Form) -> Bool)), (M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)))"))
  let t834 = @simp.asm_rewrite_tac(@list.List([@fol.valuation()]))
  let t833 = @tactics.exists_tac(@term_syntax.parse_term("functions((s : (Form) -> Bool))"))
  let t832 = @tactics.match_mp_tac(@fol.interpretation_termval())
  let t843 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("IN(termval((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), (v : (Num) -> A), (t : Term)), Dom(M))"), fn(x830 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_13 = x830
    @meson.asm_meson_tac(@list.List([th_13]))
  }), t832), t833), t834), t835), t836), t837), t838), t839), t840), t842])
  let t829 = @tactics.subgoal_then(@term_syntax.parse_term("(equiv : (A, A) -> Bool)(termval((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), (v : (Num) -> A), (t : Term)), (canonize : (A) -> A)(termval(M, v, t)))"), fn(x826 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s827 = @tactics.mp_tac(x826)
    fn(x828 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s827(x828)
    }
  })
  let t825 = @simp.asm_simp_tac(@list.List([@sets.in_()]))
  let t824 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : Term)"))
  let t823 = @simp.rewrite_tac(@list.List([@equal.gsym(forall_terms_strong())]))
  let t822 = @simp.asm_rewrite_tac(@list.List([]))
  let t821 = @tactics.exists_tac(@term_syntax.parse_term("(x : Term) => SUBSET(functions_term(x), functions((s : (Form) -> Bool)))"))
  let t820 = @tactics.match_mp_tac(@lists.all_imp())
  let t819 = @simp.rewrite_tac(@list.List([]))
  let t818 = @simp.once_rewrite_tac(@list.List([@trivia.o_def()]))
  let t817 = @simp.rewrite_tac(@list.List([@equal.gsym(@trivia.o_def())]))
  let t816 = @simp.rewrite_tac(@list.List([forall2_forall()]))
  let t815 = @tactics.conv_tac(@equal.once_depth_conv(@class.eta_conv))
  let t814 = @simp.rewrite_tac(@list.List([reconstruct_termval()]))
  let t813 = @simp.rewrite_tac(@list.List([@trivia.o_def(), forall2_varpairs()]))
  let t812 = @simp.rewrite_tac(@list.List([forall2_forall()]))
  let t811 = @simp.rewrite_tac(@list.List([@equal.gsym(@lists.map_o())]))
  let t810 = @simp.rewrite_tac(@list.List([forall2_varpairs()]))
  let t809 = @simp.rewrite_tac(@list.List([@fol.holds(), @lists.map(), @fol.termval()]))
  let t808 = @simp.rewrite_tac(@list.List([pair_lemma(), @trivia.o_def()]))
  let t844 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@lists.all_map()])), t808), t809), t810), t811), t812), t813), t814), t815), t816), t817), t818), t819), t820), t821), t822), t823), t824), @tactics.strip_tac), t825), t829), t843)
  let t803 = @simp.simp_tac(@list.List([]))
  let t802 = @simp.asm_rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t801 = @simp.rewrite_tac(@list.List([@fol.dom_def()]))
  let t804 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@fol.expand_tac("M'"), t801), t802), t803)
  let t798 = @meson.asm_meson_tac(@list.List([]))
  let t797 = @simp.asm_rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t796 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@fol.valuation()])))
  let t795 = @simp.rewrite_tac(@list.List([@fol.dom_def(), @trivia.o_thm()]))
  let t799 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@fol.expand_tac("M'"), t795), t796), t797), t798)
  let t794 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!(2 * (n : Num) <= (k : Num)) → n - 1 - (m : Num) < n"))]))
  let t793 = @tactics.undisch_tac(@term_syntax.parse_term("!(2 * LENGTH((l : List[Term])) <= (k : Num))"))
  let t792 = @simp.asm_rewrite_tac(@list.List([]))
  let t789 = @equal.once_depth_conv(@class.eta_conv)
  let t791 = @tactics.rule_assum_tac((x790 : @kernel.Thm) => @equal.conv_rule(t789, x790))
  let t788 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@equal.gsym(forall_terms_strong())])))
  let t787 = @simp.asm_rewrite_tac(@list.List([]))
  let t786 = @tactics.match_mp_tac(forall_terms_indexed())
  let t785 = @tactics.match_mp_tac(@fol.interpretation_sublanguage())
  let t784 = @simp.rewrite_tac(@list.List([@fol.language()]))
  let t800 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("interpretation(language((s : (Form) -> Bool)), (M' : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)))")), t784), t785), t786), t787), t788), t791), t792), t793), t794), t799])
  let t783 = @simp.asm_rewrite_tac(@list.List([@fol.valuation()]))
  let t782 = @tactics.exists_tac(@term_syntax.parse_term("(ppp : ((Num, Num)) -> Bool)"))
  let t805 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@fol.interpretation_termval()), t782), t783), @tactics.conj_tac), t800), t804])
  let t806 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("IN(termval((M' : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), o((canonize : (A) -> A), (v : (Num) -> A)), EL(LENGTH((l : List[Term])) - 1 - DIV((k : Num), 2), l)), Dom(M'))"), fn(x779 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s780 = @tactics.mp_tac(x779)
    fn(x781 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s780(x781)
    }
  }), t805)
  let t776 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!(2 * (n : Num) <= (k : Num)) → n - 1 - (m : Num) < n"))]))
  let t777 = @tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!(2 * LENGTH((l : List[Term])) <= (k : Num))")), t776)
  let t775 = @simp.simp_tac(@list.List([forall_terms_strong()]))
  let t774 = @simp.asm_rewrite_tac(@list.List([]))
  let t773 = @tactics.exists_tac(@term_syntax.parse_term("(x : Term) => SUBSET(functions_term(x), functions((s : (Form) -> Bool)))"))
  let t778 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@lists.all_imp()), t773), t774), t775), t777])
  let t772 = @simp.asm_rewrite_tac(@list.List([]))
  let t771 = @tactics.match_mp_tac(forall_terms_indexed())
  let t770 = @tactics.match_mp_tac(@fol.interpretation_sublanguage())
  let t769 = @simp.rewrite_tac(@list.List([@fol.language()]))
  let t768 = @tactics.undisch_tac(@term_syntax.parse_term("interpretation(language((s : (Form) -> Bool)), (M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)))"))
  let t767 = @simp.asm_rewrite_tac(@list.List([@fol.valuation()]))
  let t766 = @tactics.exists_tac(@term_syntax.parse_term("(ppp : ((Num, Num)) -> Bool)"))
  let t807 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@fol.interpretation_termval()), t766), t767), t768), t769), t770), t771), t772), @tactics.conj_tac), t778), t806])
  let t765 = @simp.asm_rewrite_tac(@list.List([]))
  let t764 = @class.asm_cases_tac(@term_syntax.parse_term("2 * LENGTH((l : List[Term])) <= (k : Num)"))
  let t763 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t845 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.valuation()])), t763), t764), t765), @class.cond_cases_tac), t807), t844])
  let t762 = @simp.rewrite_tac(@list.List([forall2_forall()]))
  let t761 = @tactics.disch_then(fn(x758 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_12 = x758
    let t760 = @tactics.match_mp_tac(th_12)
    @tactics.then_tac(@tactics.conv_tac(@equal.sym_conv), t760)
  })
  let t757 = @simp.rewrite_tac(@list.List([@theorems.imp_imp()]))
  let t756 = @tactics.conv_tac(@equal.once_depth_conv(@class.eta_conv))
  let t755 = @simp.rewrite_tac(@list.List([reconstruct_termval()]))
  let t751 = @term_syntax.parse_term("(n : Num) => if 2 * LENGTH((l : List[Term])) <= n { (a : A) } else { if EVEN(n) { termval((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), (v : (Num) -> A), EL(LENGTH(l) - 1 - DIV(n, 2), l)) } else { termval((M' : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), o((canonize : (A) -> A), v), EL(LENGTH(l) - 1 - DIV(n, 2), l)) } }")
  let t754 = @tactics.disch_then(fn(x753 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x748 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s749 = @tactics.mp_tac(x748)
      fn(x750 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s749(x750)
      }
    })(((x752 : @kernel.Thm) => @bool.spec(t751, x752))(x753))
  })
  let t747 = @simp.rewrite_tac(@list.List([@lists.map_o()]))
  let t746 = @simp.rewrite_tac(@list.List([@fol.holds_v1(), holds_ands(), equal_def(), @lists.map(), @equal.gsym(@lists.map_o())]))
  let t745 = @simp.asm_rewrite_tac(@list.List([]))
  let t742 = @drule.match_mp(holds_uclose_any())
  let t744 = @tactics.disch_then(fn(x743 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x739 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s740 = @tactics.mp_tac(x739)
      fn(x741 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s740(x741)
      }
    })(t742(x743))
  })
  let t738 = @simp.asm_rewrite_tac(@list.List([@fol.language()]))
  let t737 = @simp.asm_rewrite_tac(@list.List([@fol.valuation()]))
  let t733 = @term_syntax.parse_term("(n : Num) => (a : A)")
  let t736 = @tactics.disch_then(fn(x735 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x730 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s731 = @tactics.mp_tac(x730)
      fn(x732 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s731(x732)
      }
    })(((x734 : @kernel.Thm) => @bool.spec(t733, x734))(x735))
  })
  let t729 = @list.List([@simp.asm_rewrite_tac(@list.List([@sets.member_not_empty()])), @tactics.all_tac])
  let t728 = @tactics.subgoal_then(@term_syntax.parse_term("∃ a : A, IN(a, Dom((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool))))"), @tactics.choose_tac)
  let t727 = @simp.rewrite_tac(@list.List([eqaxiom_pred()]))
  let t726 = @simp.rewrite_tac(@list.List([]))
  let t722 = @term_syntax.parse_term("((p : Num), LENGTH((l : List[Term])))")
  let t725 = @tactics.disch_then(fn(x724 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x719 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s720 = @tactics.mp_tac(x719)
      fn(x721 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s720(x721)
      }
    })(((x723 : @kernel.Thm) => @bool.spec(t722, x723))(x724))
  })
  let t718 = @simp.once_rewrite_tac(@list.List([@theorems.swap_forall_thm()]))
  let t717 = @simp.rewrite_tac(@list.List([@theorems.right_and_exists_thm(), @theorems.left_imp_exists_thm()]))
  let t713 = @term_syntax.parse_term("Eqaxiom_Pred(((p : Num), LENGTH((l : List[Term]))))")
  let t716 = @tactics.disch_then(fn(x715 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x710 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s711 = @tactics.mp_tac(x710)
      fn(x712 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s711(x712)
      }
    })(((x714 : @kernel.Thm) => @bool.spec(t713, x714))(x715))
  })
  let t709 = @simp.once_rewrite_tac(@list.List([@theorems.swap_forall_thm()]))
  let t708 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t707 = @simp.rewrite_tac(@list.List([@fol.satisfies(), @sets.in_insert(), @sets.not_in_empty()]))
  let t706 = @tactics.undisch_tac(@term_syntax.parse_term("satisfies((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), {Eqaxiom_Pred((pa : (Num, Num))) | IN(pa, SND(language((s : (Form) -> Bool))))})"))
  let t705 = @simp.asm_rewrite_tac(@list.List([]))
  let t704 = @simp.rewrite_tac(@list.List([@fol.pred_def()]))
  let t703 = @fol.expand_tac("M'")
  let t700 = @simp.rewrite_rule(@list.List([@trivia.o_def()]))
  let t702 = @tactics.disch_then(fn(x701 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.strip_assume_tac(t700(x701))
  })
  let t699 = @simp.rewrite_tac(@list.List([lemma3, lemma4, @lists.all_map()]))
  let t698 = @tactics.x_gen_tac(@term_syntax.parse_term("(l : List[Term])"))
  let t697 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : Num)"))
  let t694 = @meson.asm_meson_tac(@list.List([]))
  let t693 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t692 = @simp.rewrite_tac(@list.List([@fol.dom_def()]))
  let t691 = @fol.expand_tac("M'")
  let t690 = @tactics.subgoal_then(@term_syntax.parse_term("∀ P : (A) -> Bool, (∀ a : A, IN(a, Dom((M' : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)))) → P(a)) == (∀ a : A, IN(a, Dom((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)))) → P((canonize : (A) -> A)(a)))"), fn(x688 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_11 = x688
    @simp.rewrite_tac(@list.List([th_11]))
  })
  let t687 = @simp.rewrite_tac(@list.List([clemma1]))
  let t686 = @tactics.disch_then(fn(x684 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_10 = x684
    @simp.simp_tac(@list.List([@equal.gsym(th_10), @fol.valuation_valmod()]))
  })
  let t695 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t686), t687), @tactics.gen_tac), @tactics.strip_tac), t690), @tactics.gen_tac), t691), t692), t693), t694)
  let t696 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([])), t695])
  let t683 = @tactics.repeat_tac(@tactics.conj_tac)
  let t682 = @simp.rewrite_tac(@list.List([slemma1]))
  let t681 = @simp.rewrite_tac(@list.List([@fol.holds(), @fol.functions_form(), @fol.predicates_form()]))
  let t846 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@fol.form_induction()), t681), t682), t683), t696), t697), t698), @tactics.gen_tac), t699), t702), t703), t704), t705), t706), t707), t708), t709), t716), t717), t718), t725), t726), t727), t728), t729), t736), t737), t738), t744), t745), t746), t747), t754), t755), t756), t757), t761), t762), @tactics.conj_tac), t845), @tactics.all_tac])
  let t680 = @tactics.subgoal_then(@term_syntax.parse_term("∀ p : Form, ∀ v : (Num) -> A, valuation((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), v) && SUBSET(functions_form(p), functions((s : (Form) -> Bool))) && SUBSET(predicates_form(p), predicates(s)) → holds((M' : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), o((canonize : (A) -> A), v), p) == holds(M, v, p)"), fn(x677 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s678 = @tactics.assume_tac(x677)
    fn(x679 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s678(x679)
    }
  })
  let t670 = @simp.asm_rewrite_tac(@list.List([]))
  let t669 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.in_()])))
  let t668 = @tactics.match_mp_tac(forall_terms_raw())
  let t667 = @tactics.match_mp_tac(@fol.interpretation_sublanguage())
  let t666 = @simp.rewrite_tac(@list.List([@fol.language()]))
  let t665 = @tactics.undisch_tac(@term_syntax.parse_term("interpretation(language((s : (Form) -> Bool)), (M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)))"))
  let t664 = @simp.asm_rewrite_tac(@list.List([@fol.valuation()]))
  let t663 = @tactics.exists_tac(@term_syntax.parse_term("functions((s : (Form) -> Bool))"))
  let t662 = @tactics.match_mp_tac(@fol.interpretation_termval())
  let t661 = @list.List([@simp.asm_simp_tac(@list.List([@sets.in_()])), @tactics.all_tac])
  let t660 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t659 = @tactics.subgoal_then(@term_syntax.parse_term("∀ a : A, ∀ b : A, a == (canonize : (A) -> A)(b) && IN(b, Dom((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)))) → (equiv : (A, A) -> Bool)(b, a)"), @tactics.match_mp_tac)
  let t657 = @simp.simp_tac(@list.List([]))
  let t658 = @list.List([@tactics.all_tac, @tactics.then_tac(@fol.expand_tac("equiv"), t657)])
  let t656 = @tactics.subgoal_then(@term_syntax.parse_term("(equiv : (A, A) -> Bool)(termval((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), (v : (Num) -> A), (x : Term)), termval((M' : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), o((canonize : (A) -> A), v), x))"), fn(x653 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s654 = @tactics.mp_tac(x653)
    fn(x655 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s654(x655)
    }
  })
  let t652 = @tactics.repeat_tac(@tactics.strip_tac)
  let t651 = @simp.asm_rewrite_tac(@list.List([]))
  let t650 = @tactics.conv_tac(@equal.once_depth_conv(@class.eta_conv))
  let t649 = @simp.rewrite_tac(@list.List([@equal.gsym(@lists.and_all())]))
  let t648 = @tactics.exists_tac(@term_syntax.parse_term("(t : Term) => terms(functions((s : (Form) -> Bool)), t) && (IN(t, terms(functions(s))) → termval((M' : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), o((canonize : (A) -> A), (v : (Num) -> A)), t) == canonize(termval((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), v, t)))"))
  let t671 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@lists.all_imp()), t648), t649), t650), t651), t652), t656), t658), t659), t660), @tactics.conj_tac), t661), t662), t663), t664), t665), t666), t667), t668), t669), t670)
  let t643 = @meson.meson_tac(@list.List([]))
  let t642 = @simp.asm_rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t641 = @simp.rewrite_tac(@list.List([@fol.dom_def()]))
  let t644 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@fol.expand_tac("M'"), t641), t642), t643)
  let t638 = @meson.asm_meson_tac(@list.List([]))
  let t637 = @simp.asm_rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t636 = @simp.rewrite_tac(@list.List([@fol.dom_def(), @trivia.o_thm()]))
  let t639 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@fol.expand_tac("M'"), t636), t637), t638)
  let t635 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!(2 * (n : Num) <= (k : Num)) → n - 1 - (m : Num) < n"))]))
  let t634 = @tactics.undisch_tac(@term_syntax.parse_term("!(2 * LENGTH((l : List[Term])) <= (k : Num))"))
  let t633 = @simp.asm_rewrite_tac(@list.List([]))
  let t632 = @tactics.match_mp_tac(forall_terms_indexed())
  let t631 = @tactics.match_mp_tac(@fol.interpretation_sublanguage())
  let t630 = @simp.rewrite_tac(@list.List([@fol.language()]))
  let t640 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("interpretation(language((s : (Form) -> Bool)), (M' : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)))")), t630), t631), t632), t633), t634), t635), t639])
  let t629 = @simp.asm_rewrite_tac(@list.List([@fol.valuation()]))
  let t628 = @tactics.exists_tac(@term_syntax.parse_term("(ppp : ((Num, Num)) -> Bool)"))
  let t645 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@fol.interpretation_termval()), t628), t629), @tactics.conj_tac), t640), t644])
  let t646 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("IN(termval((M' : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), o((canonize : (A) -> A), (v : (Num) -> A)), EL(LENGTH((l : List[Term])) - 1 - DIV((k : Num), 2), l)), Dom(M'))"), fn(x625 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s626 = @tactics.mp_tac(x625)
    fn(x627 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s626(x627)
    }
  }), t645)
  let t624 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!(2 * (n : Num) <= (k : Num)) → n - 1 - (m : Num) < n"))]))
  let t623 = @tactics.undisch_tac(@term_syntax.parse_term("!(2 * LENGTH((l : List[Term])) <= (k : Num))"))
  let t622 = @simp.asm_rewrite_tac(@list.List([]))
  let t621 = @tactics.match_mp_tac(forall_terms_indexed())
  let t620 = @tactics.match_mp_tac(@fol.interpretation_sublanguage())
  let t619 = @simp.rewrite_tac(@list.List([@fol.language()]))
  let t618 = @tactics.undisch_tac(@term_syntax.parse_term("interpretation(language((s : (Form) -> Bool)), (M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)))"))
  let t617 = @simp.asm_rewrite_tac(@list.List([@fol.valuation()]))
  let t616 = @tactics.exists_tac(@term_syntax.parse_term("(ppp : ((Num, Num)) -> Bool)"))
  let t647 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@fol.interpretation_termval()), t616), t617), t618), t619), t620), t621), t622), t623), t624), t646])
  let t615 = @simp.asm_rewrite_tac(@list.List([]))
  let t614 = @class.asm_cases_tac(@term_syntax.parse_term("2 * LENGTH((l : List[Term])) <= (k : Num)"))
  let t613 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t672 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.valuation()])), t613), t614), t615), @class.cond_cases_tac), t647), t671])
  let t612 = @simp.rewrite_tac(@list.List([forall2_forall()]))
  let t611 = @tactics.disch_then(@tactics.match_mp_tac)
  let t610 = @simp.gen_rewrite_tac(fn(x609 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x605 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x599 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s600 = @equal.land_conv(x599)
        fn(x601 : @kernel.Term) -> @kernel.Thm raise {
          s600(x601)
        }
      })((fn(x602 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s603 = @equal.rand_conv(x602)
        fn(x604 : @kernel.Term) -> @kernel.Thm raise {
          s603(x604)
        }
      })(x605))
    })((fn(x606 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s607 = @equal.once_depth_conv(x606)
      fn(x608 : @kernel.Term) -> @kernel.Thm raise {
        s607(x608)
      }
    })(x609))
  }, @list.List([@trivia.o_def()]))
  let t598 = @simp.rewrite_tac(@list.List([@theorems.imp_imp()]))
  let t597 = @tactics.conv_tac(@equal.once_depth_conv(@class.eta_conv))
  let t596 = @simp.rewrite_tac(@list.List([reconstruct_termval()]))
  let t592 = @term_syntax.parse_term("(n : Num) => if 2 * LENGTH((l : List[Term])) <= n { (a : A) } else { if EVEN(n) { termval((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), (v : (Num) -> A), EL(LENGTH(l) - 1 - DIV(n, 2), l)) } else { termval((M' : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), o((canonize : (A) -> A), v), EL(LENGTH(l) - 1 - DIV(n, 2), l)) } }")
  let t595 = @tactics.disch_then(fn(x594 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x589 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s590 = @tactics.mp_tac(x589)
      fn(x591 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s590(x591)
      }
    })(((x593 : @kernel.Thm) => @bool.spec(t592, x593))(x594))
  })
  let t588 = @simp.rewrite_tac(@list.List([forall2_varpairs()]))
  let t587 = @simp.rewrite_tac(@list.List([@lists.map()]))
  let t586 = @simp.rewrite_tac(@list.List([@lists.all_map(), @trivia.o_def(), pair_lemma(), @fol.holds()]))
  let t585 = @simp.rewrite_tac(@list.List([@fol.termval()]))
  let t584 = @simp.rewrite_tac(@list.List([@fol.holds(), holds_ands(), equal_def(), @lists.map(), @equal.gsym(@lists.map_o())]))
  let t583 = @simp.asm_rewrite_tac(@list.List([]))
  let t580 = @drule.match_mp(holds_uclose_any())
  let t582 = @tactics.disch_then(fn(x581 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x577 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s578 = @tactics.mp_tac(x577)
      fn(x579 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s578(x579)
      }
    })(t580(x581))
  })
  let t576 = @simp.asm_rewrite_tac(@list.List([]))
  let t575 = @simp.rewrite_tac(@list.List([@fol.language(), @sets.in_()]))
  let t574 = @tactics.disch_then(fn(x571 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_9 = x571
    let t573 = @simp.rewrite_tac(@list.List([@equal.gsym(@bool.conjunct1(th_9))]))
    @tactics.then_tac(@tactics.mp_tac(@bool.conjunct2(th_9)), t573)
  })
  let t570 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(L : List[Term])"))(fn(x567 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s568 = @tactics.mp_tac(x567)
    fn(x569 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s568(x569)
    }
  }))
  let t566 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(g : Num)"))(fn(x563 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s564 = @tactics.mp_tac(x563)
    fn(x565 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s564(x565)
    }
  }))
  let t562 = @simp.rewrite_tac(@list.List([@fol.term_inj(), @fol.term_distinct()]))
  let t561 = @simp.once_rewrite_tac(@list.List([@logic_canon.terms_cases()]))
  let t560 = @simp.rewrite_tac(@list.List([@sets.in_()]))
  let t559 = @tactics.undisch_tac(@term_syntax.parse_term("IN(Fn((f : Num), (l : List[Term])), terms(functions((s : (Form) -> Bool))))"))
  let t558 = @simp.asm_rewrite_tac(@list.List([@fol.valuation()]))
  let t554 = @term_syntax.parse_term("(n : Num) => (a : A)")
  let t557 = @tactics.disch_then(fn(x556 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x551 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s552 = @tactics.mp_tac(x551)
      fn(x553 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s552(x553)
      }
    })(((x555 : @kernel.Thm) => @bool.spec(t554, x555))(x556))
  })
  let t550 = @list.List([@simp.asm_rewrite_tac(@list.List([@sets.member_not_empty()])), @tactics.all_tac])
  let t549 = @tactics.subgoal_then(@term_syntax.parse_term("∃ a : A, IN(a, Dom((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool))))"), @tactics.choose_tac)
  let t548 = @simp.rewrite_tac(@list.List([eqaxiom_func()]))
  let t547 = @simp.rewrite_tac(@list.List([]))
  let t543 = @term_syntax.parse_term("((f : Num), LENGTH((l : List[Term])))")
  let t546 = @tactics.disch_then(fn(x545 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x540 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s541 = @tactics.mp_tac(x540)
      fn(x542 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s541(x542)
      }
    })(((x544 : @kernel.Thm) => @bool.spec(t543, x544))(x545))
  })
  let t539 = @simp.once_rewrite_tac(@list.List([@theorems.swap_forall_thm()]))
  let t538 = @simp.rewrite_tac(@list.List([@theorems.right_and_exists_thm(), @theorems.left_imp_exists_thm()]))
  let t534 = @term_syntax.parse_term("Eqaxiom_Func(((f : Num), LENGTH((l : List[Term]))))")
  let t537 = @tactics.disch_then(fn(x536 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x531 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s532 = @tactics.mp_tac(x531)
      fn(x533 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s532(x533)
      }
    })(((x535 : @kernel.Thm) => @bool.spec(t534, x535))(x536))
  })
  let t530 = @simp.once_rewrite_tac(@list.List([@theorems.swap_forall_thm()]))
  let t529 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t528 = @simp.rewrite_tac(@list.List([@fol.satisfies(), @sets.in_insert(), @sets.not_in_empty()]))
  let t673 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("satisfies((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), {Eqaxiom_Func((fa : (Num, Num))) | IN(fa, FST(language((s : (Form) -> Bool))))})")), t528), t529), t530), t537), t538), t539), t546), t547), t548), t549), t550), t557), t558), t559), t560), t561), t562), t566), t570), t574), t575), @tactics.strip_tac), t576), t582), t583), t584), t585), t586), t587), t588), t595), t596), t597), t598), t610), t611), t612), @tactics.conj_tac), t672)
  let t525 = @simp.simp_tac(@list.List([@sets.in_()]))
  let t524 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t523 = @simp.asm_rewrite_tac(@list.List([]))
  let t522 = @simp.rewrite_tac(@list.List([@fol.dom_def()]))
  let t521 = @fol.expand_tac("M'")
  let t526 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_()])), t521), t522), t523), t524), t525)
  let t518 = @meson.asm_meson_tac(@list.List([]))
  let t517 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t516 = @simp.rewrite_tac(@list.List([@fol.dom_def()]))
  let t515 = @fol.expand_tac("M'")
  let t514 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Num)"))
  let t519 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.valuation(), @trivia.o_thm()])), t514), t515), t516), t517), t518)
  let t513 = @meson.asm_meson_tac(@list.List([]))
  let t512 = @simp.rewrite_tac(@list.List([@lists.all(), @lists.mem()]))
  let t510 = @term_syntax.parse_term("(ll : List[Term])")
  let t511 = @tactics.spec_tac(@term_syntax.parse_term("(l' : List[Term])"), t510)
  let t509 = @tactics.undisch_tac(@term_syntax.parse_term("ALL(terms((fns : ((Num, Num)) -> Bool)), (l' : List[Term]))"))
  let t508 = @tactics.undisch_tac(@term_syntax.parse_term("MEM((tt : Term), (l' : List[Term]))"))
  let t507 = @tactics.first_assum(@tactics.match_mp_tac)
  let t506 = @tactics.x_gen_tac(@term_syntax.parse_term("(tt : Term)"))
  let t505 = @simp.rewrite_tac(@list.List([@trivia.o_thm()]))
  let t504 = @simp.asm_rewrite_tac(@list.List([]))
  let t503 = @tactics.exists_tac(@term_syntax.parse_term("(u : Term) => ∀ fns : ((Num, Num)) -> Bool, terms(fns, u) → SUBSET(functions_term(u), fns)"))
  let t502 = @tactics.match_mp_tac(@lists.all_imp())
  let t501 = @simp.rewrite_tac(@list.List([@lists.all_map()]))
  let t500 = @tactics.match_mp_tac(lemma2)
  let t499 = @simp.asm_rewrite_tac(@list.List([]))
  let t498 = @tactics.match_mp_tac(lemma1)
  let t497 = @tactics.disch_then(fn(x494 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_8 = x494
    let t496 = @simp.rewrite_tac(@list.List([@equal.gsym(@bool.conjunct1(th_8))]))
    @tactics.then_tac(@tactics.mp_tac(@bool.conjunct2(th_8)), t496)
  })
  let t493 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(L : List[Term])"))(fn(x490 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s491 = @tactics.mp_tac(x490)
    fn(x492 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s491(x492)
    }
  }))
  let t489 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(g : Num)"))(fn(x486 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s487 = @tactics.mp_tac(x486)
    fn(x488 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s487(x488)
    }
  }))
  let t485 = @simp.rewrite_tac(@list.List([@fol.term_inj(), @fol.term_distinct()]))
  let t484 = @simp.gen_rewrite_tac(fn(x481 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s482 = @equal.land_conv(x481)
    fn(x483 : @kernel.Term) -> @kernel.Thm raise {
      s482(x483)
    }
  }, @list.List([@logic_canon.terms_cases()]))
  let t480 = @tactics.repeat_tac(@tactics.gen_tac)
  let t479 = @simp.rewrite_tac(@list.List([@fol.functions_term(), @sets.empty_subset()]))
  let t478 = @tactics.match_mp_tac(@fol.term_induct())
  let t476 = @term_syntax.parse_term("(u : Term)")
  let t477 = @tactics.spec_tac(@term_syntax.parse_term("(u : Term)"), t476)
  let t474 = @term_syntax.parse_term("(fns : ((Num, Num)) -> Bool)")
  let t475 = @tactics.spec_tac(@term_syntax.parse_term("functions((s : (Form) -> Bool))"), t474)
  let t473 = @tactics.undisch_tac(@term_syntax.parse_term("terms(functions((s : (Form) -> Bool)), (u : Term))"))
  let t472 = @tactics.match_mp_tac(@fol.interpretation_sublanguage())
  let t471 = @simp.rewrite_tac(@list.List([@fol.language()]))
  let t520 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("interpretation(language((s : (Form) -> Bool)), (M' : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)))")), t471), t472), t473), t475), t477), t478), t479), t480), @tactics.disch_tac), @tactics.gen_tac), t484), t485), t489), t493), t497), @tactics.strip_tac), t498), t499), t500), t501), t502), t503), t504), t505), t506), @tactics.strip_tac), t507), t508), t509), t511), @lists.list_induct_tac), t512), t513), t519])
  let t470 = @tactics.exists_tac(@term_syntax.parse_term("(ppp : ((Num, Num)) -> Bool)"))
  let t527 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@fol.interpretation_termval()), t470), @tactics.conj_tac), t520), t526])
  let t469 = @tactics.subgoal_then(@term_syntax.parse_term("IN(termval((M' : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), o((canonize : (A) -> A), (v : (Num) -> A)), (u : Term)), Dom(M'))"), fn(x466 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s467 = @tactics.mp_tac(x466)
    fn(x468 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s467(x468)
    }
  })
  let t465 = @simp.rewrite_tac(@list.List([@trivia.o_thm()]))
  let t464 = @tactics.x_gen_tac(@term_syntax.parse_term("(u : Term)"))
  let t463 = @tactics.first_assum(fn(x457 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_7 = x457
    let t462 = @list.List([@tactics.all_tac, @tactics.first_assum(fn(x459 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s460 = @tactics.accept_tac(x459)
      fn(x461 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s460(x461)
      }
    })])
    @tactics.thenl(@tactics.then_tac(@tactics.exists_tac(@equal.lhand(@kernel.concl(th_7))), @tactics.conj_tac), t462)
  })
  let t456 = @tactics.match_mp_tac(@lists.all_imp())
  let t455 = @simp.rewrite_tac(@list.List([@lists.all_map()]))
  let t454 = @simp.asm_rewrite_tac(@list.List([]))
  let t453 = @simp.rewrite_tac(@list.List([@sets.in_()]))
  let t452 = @tactics.disch_then(fn(x449 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_6 = x449
    let t451 = @simp.rewrite_tac(@list.List([@equal.gsym(@bool.conjunct1(th_6))]))
    @tactics.then_tac(@tactics.mp_tac(@bool.conjunct2(th_6)), t451)
  })
  let t448 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(L : List[Term])"))(fn(x445 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s446 = @tactics.mp_tac(x445)
    fn(x447 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s446(x447)
    }
  }))
  let t444 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(g : Num)"))(fn(x441 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s442 = @tactics.mp_tac(x441)
    fn(x443 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s442(x443)
    }
  }))
  let t440 = @simp.rewrite_tac(@list.List([@fol.term_inj(), @fol.term_distinct()]))
  let t439 = @simp.once_rewrite_tac(@list.List([@logic_canon.terms_cases()]))
  let t438 = @simp.rewrite_tac(@list.List([@sets.in_(), @lists.length_map()]))
  let t437 = @tactics.undisch_tac(@term_syntax.parse_term("IN(Fn((f : Num), (l : List[Term])), terms(functions((s : (Form) -> Bool))))"))
  let t435 = @simp.rewrite_rule(@list.List([@fol.interpretation(), @fol.language()]))
  let t674 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(fn(x436 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t435(x436))
  }), t437), t438), t439), t440), t444), t448), t452), t453), @tactics.strip_tac), t454), t455), t456), t463), t464), t465), @tactics.strip_tac), t469), t527)
  let t434 = @simp.asm_rewrite_tac(@list.List([]))
  let t433 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.in_()])))
  let t432 = @tactics.match_mp_tac(forall_terms_raw())
  let t431 = @tactics.match_mp_tac(@fol.interpretation_sublanguage())
  let t430 = @simp.rewrite_tac(@list.List([@fol.language()]))
  let t429 = @tactics.undisch_tac(@term_syntax.parse_term("interpretation(language((s : (Form) -> Bool)), (M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)))"))
  let t428 = @simp.asm_rewrite_tac(@list.List([@fol.valuation()]))
  let t427 = @tactics.exists_tac(@term_syntax.parse_term("functions((s : (Form) -> Bool))"))
  let t426 = @tactics.match_mp_tac(@fol.interpretation_termval())
  let t675 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@bool.conjunct2(@fol.termval()))])), t426), t427), t428), t429), t430), t431), t432), t433), t434), t674, t673])
  let t425 = @tactics.repeat_tac(@tactics.conj_tac)
  let t424 = @fol.expand_tac("equiv")
  let t423 = @tactics.first_assum(@tactics.match_mp_tac)
  let t422 = @tactics.first_assum(@tactics.match_mp_tac)
  let t421 = @tactics.repeat_tac(@tactics.strip_tac)
  let t420 = @tactics.x_gen_tac(@term_syntax.parse_term("(f : Num)"))
  let t419 = @simp.rewrite_tac(@list.List([@trivia.o_thm()]))
  let t418 = @simp.asm_rewrite_tac(@list.List([@fol.termval(), @fol.fun_def()]))
  let t417 = @tactics.match_mp_tac(@fol.term_induct())
  let t414 = @simp.rewrite_rule(@list.List([@fol.valuation(), @fol.dom_def(), @sets.in_elim_thm()]))
  let t416 = @tactics.disch_then(fn(x415 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x413 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x410 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s411 = @tactics.assume_tac(x410)
        fn(x412 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s411(x412)
        }
      })(@equal.gsym(x413))
    })(t414(x415))
  })
  let t409 = @fol.expand_tac("M'")
  let t408 = @simp.rewrite_tac(@list.List([@theorems.right_forall_imp_thm()]))
  let t407 = @simp.rewrite_tac(@list.List([@theorems.imp_conj()]))
  let t676 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@theorems.swap_forall_thm()])), t407), t408), @tactics.gen_tac), t409), t416), t417), t418), t419), t420), t421), t422), t423), t424), t425), t675), @tactics.all_tac])
  let t406 = @tactics.subgoal_then(@term_syntax.parse_term("∀ t : Term, ∀ v : (Num) -> A, valuation((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), v) && IN(t, terms(functions((s : (Form) -> Bool)))) → termval((M' : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), o((canonize : (A) -> A), v), t) == canonize(termval(M, v, t))"), fn(x403 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s404 = @tactics.assume_tac(x403)
    fn(x405 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s404(x405)
    }
  })
  let t401 = @simp.simp_tac(@list.List([]))
  let t400 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t399 = @tactics.first_assum(fn(x393 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_5 = x393
    let t398 = @list.List([@tactics.all_tac, @tactics.first_assum(fn(x395 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s396 = @tactics.accept_tac(x395)
      fn(x397 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s396(x397)
      }
    })])
    @tactics.thenl(@tactics.then_tac(@tactics.exists_tac(@equal.lhand(@kernel.concl(th_5))), @tactics.conj_tac), t398)
  })
  let t392 = @tactics.match_mp_tac(@lists.all_imp())
  let t391 = @simp.asm_rewrite_tac(@list.List([]))
  let t388 = @simp.rewrite_rule(@list.List([@fol.language(), @fol.interpretation()]))
  let t390 = @tactics.first_assum(fn(x389 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t388(x389))
  })
  let t387 = @simp.asm_rewrite_tac(@list.List([]))
  let t386 = @tactics.subgoal_then(@term_syntax.parse_term("(equiv : (A, A) -> Bool)(Fun((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), (f : Num), (l : List[A])), (canonize : (A) -> A)(Fun(M, f, l)))"), fn(x384 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_4 = x384
    @meson.asm_meson_tac(@list.List([th_4]))
  })
  let t383 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t382 = @tactics.repeat_tac(@tactics.strip_tac)
  let t381 = @simp.rewrite_tac(@list.List([@fol.fun_def(), @fol.dom_def()]))
  let t380 = @fol.expand_tac("M'")
  let t402 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.interpretation(), @fol.language()])), t380), t381), t382), t383), t386), t387), t390), t391), t392), t399), t400), t401), @tactics.disch_tac])
  let t379 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(a : Bool) && (a → (b : Bool)) → a && b")))
  let t378 = @simp.asm_rewrite_tac(@list.List([]))
  let t376 = @simp.asm_rewrite_tac(@list.List([]))
  let t375 = @tactics.disch_then(@tactics.match_mp_tac)
  let t374 = @simp.rewrite_tac(@list.List([@fol.holds(), equal_def(), @lists.map(), @fol.termval(), @fol.valmod()]))
  let t373 = @simp.asm_rewrite_tac(@list.List([@fol.valuation()]))
  let t368 = @term_syntax.parse_term("op_bang_bang(0, op_eq_eq_eq(V(0), V(0)))")
  let t369 = @list.List([@term_syntax.parse_term("(n : Num) => (a : A)"), t368])
  let t372 = @tactics.disch_then(fn(x371 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x365 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s366 = @tactics.mp_tac(x365)
      fn(x367 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s366(x367)
      }
    })(((x370 : @kernel.Thm) => @bool.specl(t369, x370))(x371))
  })
  let t364 = @simp.rewrite_tac(@list.List([@fol.satisfies(), @sets.in_insert(), @sets.not_in_empty()]))
  let t363 = @tactics.undisch_tac(@term_syntax.parse_term("satisfies((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), {op_bang_bang(0, op_eq_eq_eq(V(0), V(0)))})"))
  let t362 = @simp.asm_rewrite_tac(@list.List([]))
  let t361 = @fol.expand_tac("equiv")
  let t360 = @tactics.exists_tac(@term_syntax.parse_term("(a : A)"))
  let t359 = @tactics.conv_tac(@class.select_conv)
  let t358 = @fol.expand_tac("canonize")
  let t357 = @tactics.subgoal_then(@term_syntax.parse_term("(equiv : (A, A) -> Bool)((a : A), (canonize : (A) -> A)(a))"), fn(x355 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_3 = x355
    @meson.asm_meson_tac(@list.List([th_3]))
  })
  let t354 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t353 = @tactics.exists_tac(@term_syntax.parse_term("(canonize : (A) -> A)((a : A))"))
  let t350 = @term_syntax.parse_term("(a : A)")
  let t352 = @tactics.disch_then((x351 : @kernel.Thm) => @tactics.x_choose_tac(t350, x351))
  let t349 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.not_in_empty(), @class.not_forall_thm()]))
  let t348 = @tactics.undisch_tac(@term_syntax.parse_term("!(Dom((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool))) == {})"))
  let t347 = @simp.rewrite_tac(@list.List([@fol.dom_def()]))
  let t377 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@fol.expand_tac("M'"), t347), t348), t349), t352), t353), t354), t357), t358), t359), t360), t361), t362), t363), t364), t372), t373), t374), t375), t376), @tactics.all_tac])
  let t346 = @tactics.subgoal_then(@term_syntax.parse_term("!(Dom((M' : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool))) == {})"), fn(x343 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s344 = @tactics.assume_tac(x343)
    fn(x345 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s344(x345)
    }
  })
  let t341 = @meson.asm_meson_tac(@list.List([]))
  let t340 = @fol.expand_tac("canonize")
  let t342 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t340), @tactics.ap_term_tac), @tactics.abs_tac), t341), @tactics.all_tac])
  let t339 = @tactics.subgoal_then(@term_syntax.parse_term("∀ a : A, ∀ b : A, (equiv : (A, A) -> Bool)(a, b) → (canonize : (A) -> A)(a) == canonize(b)"), fn(x336 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s337 = @tactics.assume_tac(x336)
    fn(x338 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s337(x338)
    }
  })
  let t335 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t334 = @tactics.subgoal_then(@term_syntax.parse_term("∀ a : A, ∀ b : A, (equiv : (A, A) -> Bool)(a, b) → equiv(b, a)"), fn(x331 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s332 = @tactics.assume_tac(x331)
    fn(x333 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s332(x333)
    }
  })
  let t329 = @meson.asm_meson_tac(@list.List([]))
  let t328 = @simp.rewrite_tac(@list.List([@fol.holds(), @fol.valmod(), equal_def(), @lists.map(), @fol.termval(), @calc_num.arith_eq()]))
  let t324 = @term_syntax.parse_term("op_bang_bang(0, op_bang_bang(1, op_bang_bang(2, op_minus_minus_gt(op_eq_eq_eq(V(0), V(1)), op_minus_minus_gt(op_eq_eq_eq(V(2), V(1)), op_eq_eq_eq(V(0), V(2)))))))")
  let t327 = @tactics.disch_then(fn(x326 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x321 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s322 = @tactics.mp_tac(x321)
      fn(x323 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s322(x323)
      }
    })(((x325 : @kernel.Thm) => @bool.spec(t324, x325))(x326))
  })
  let t320 = @simp.asm_simp_tac(@list.List([@fol.valuation_valmod(), @fol.valuation()]))
  let t316 = @term_syntax.parse_term("valmod((0, (a : A)), valmod((1, (b : A)), (n : Num) => (c : A)))")
  let t319 = @tactics.disch_then(fn(x318 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x313 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s314 = @tactics.mp_tac(x313)
      fn(x315 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s314(x315)
      }
    })(((x317 : @kernel.Thm) => @bool.spec(t316, x317))(x318))
  })
  let t312 = @simp.rewrite_tac(@list.List([@fol.satisfies(), @sets.in_insert(), @sets.not_in_empty()]))
  let t311 = @tactics.undisch_tac(@term_syntax.parse_term("satisfies((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), {op_bang_bang(0, op_bang_bang(1, op_bang_bang(2, op_minus_minus_gt(op_eq_eq_eq(V(0), V(1)), op_minus_minus_gt(op_eq_eq_eq(V(2), V(1)), op_eq_eq_eq(V(0), V(2)))))))})"))
  let t310 = @fol.expand_tac("equiv")
  let t330 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t310), @tactics.strip_tac), @tactics.strip_tac), t311), t312), t319), t320), t327), t328), t329), @tactics.all_tac])
  let t309 = @tactics.subgoal_then(@term_syntax.parse_term("∀ a : A, ∀ b : A, ∀ c : A, (equiv : (A, A) -> Bool)(a, b) → equiv(c, b) → equiv(a, c)"), fn(x306 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s307 = @tactics.assume_tac(x306)
    fn(x308 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s307(x308)
    }
  })
  let t304 = @meson.asm_meson_tac(@list.List([]))
  let t303 = @tactics.conv_tac(@equal.land_conv(@class.select_conv))
  let t305 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@fol.expand_tac("canonize"), @tactics.gen_tac), t303), t304), @tactics.all_tac])
  let t302 = @tactics.subgoal_then(@term_syntax.parse_term("∀ a : A, (equiv : (A, A) -> Bool)(a, (canonize : (A) -> A)(a)) == IN(a, Dom((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool))))"), fn(x299 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s300 = @tactics.assume_tac(x299)
    fn(x301 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s300(x301)
    }
  })
  let t297 = @simp.asm_rewrite_tac(@list.List([@lists.map(), @fol.termval(), @fol.valmod()]))
  let t293 = @term_syntax.parse_term("(a : A)")
  let t296 = @tactics.disch_then(fn(x295 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x290 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s291 = @tactics.mp_tac(x290)
      fn(x292 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s291(x292)
      }
    })(((x294 : @kernel.Thm) => @bool.spec(t293, x294))(x295))
  })
  let t289 = @simp.asm_rewrite_tac(@list.List([]))
  let t288 = @class.asm_cases_tac(@term_syntax.parse_term("IN((a : A), Dom((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool))))"))
  let t287 = @simp.rewrite_tac(@list.List([]))
  let t283 = @term_syntax.parse_term("op_bang_bang(0, Atom(0, [V(0), V(0)]))")
  let t286 = @tactics.disch_then(fn(x285 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x280 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s281 = @tactics.mp_tac(x280)
      fn(x282 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s281(x282)
      }
    })(((x284 : @kernel.Thm) => @bool.spec(t283, x284))(x285))
  })
  let t279 = @simp.rewrite_tac(@list.List([equal_def(), @fol.holds()]))
  let t278 = @simp.simp_tac(@list.List([@fol.holds()]))
  let t277 = @simp.asm_rewrite_tac(@list.List([@fol.valuation()]))
  let t273 = @term_syntax.parse_term("(x : Num) => (a : A)")
  let t276 = @tactics.disch_then(fn(x275 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x270 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s271 = @tactics.mp_tac(x270)
      fn(x272 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s271(x272)
      }
    })(((x274 : @kernel.Thm) => @bool.spec(t273, x274))(x275))
  })
  let t269 = @simp.rewrite_tac(@list.List([@fol.satisfies(), @sets.in_insert(), @sets.not_in_empty()]))
  let t268 = @tactics.undisch_tac(@term_syntax.parse_term("satisfies((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), {op_bang_bang(0, op_eq_eq_eq(V(0), V(0)))})"))
  let t298 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @fol.expand_tac("equiv")), t268), t269), t276), t277), t278), t279), t286), t287), t288), t289), t296), t297), @tactics.all_tac])
  let t267 = @tactics.subgoal_then(@term_syntax.parse_term("∀ a : A, (equiv : (A, A) -> Bool)(a, a) == IN(a, Dom((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool))))"), fn(x264 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s265 = @tactics.assume_tac(x264)
    fn(x266 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s265(x266)
    }
  })
  let t263 = @simp.rewrite_tac(@list.List([normal()]))
  let t262 = @tactics.exists_tac(@term_syntax.parse_term("(M' : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool))"))
  let t261 = @simp.abbrev_tac(@term_syntax.parse_term("(M' : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)) == ({(a : A) | IN(a, Dom((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)))) && a == (canonize : (A) -> A)(a)}, (f : Num) => (l : List[A]) => canonize(Fun(M, f, l)), Pred(M))"))
  let t260 = @simp.abbrev_tac(@term_syntax.parse_term("(canonize : (A) -> A) == ((a : A) => select((b : A) => (equiv : (A, A) -> Bool)(a, b)))"))
  let t259 = @simp.abbrev_tac(@term_syntax.parse_term("(equiv : (A, A) -> Bool) == ((a : A) => (b : A) => IN(a, Dom((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)))) && IN(b, Dom(M)) && Pred(M, 0, [a, b]))"))
  let t253 = @simp.asm_simp_tac(@list.List([@logic_canon.terms_rules(), @sets.in_()]))
  let t252 = @tactics.conv_tac(@equal.once_depth_conv(@pair.gen_beta_conv))
  let t251 = @simp.rewrite_tac(@list.List([@trivia.o_thm()]))
  let t250 = @simp.rewrite_tac(@list.List([varpairs_def(), @lists.all(), @lists.map()]))
  let t248 = @term_syntax.parse_term("(n : Num)")
  let t249 = @tactics.spec_tac(@term_syntax.parse_term("SND((pa : (Num, Num)))"), t248)
  let t247 = @tactics.disch_then(fn(x245 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x245
    @tactics.then_tac(@tactics.ap_term_tac, @tactics.mp_tac(th_2))
  })
  let t244 = @simp.rewrite_tac(@list.List([@equal.gsym(@lists.map_o())]))
  let t243 = @simp.rewrite_tac(@list.List([@fol.termval()]))
  let t242 = @simp.rewrite_tac(@list.List([@lists.all_map()]))
  let t241 = @simp.rewrite_tac(@list.List([holds_ands()]))
  let t240 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@fol.language(), normal()])))
  let t239 = @simp.rewrite_tac(@list.List([@fol.holds_v1()]))
  let t238 = @tactics.match_mp_tac(holds_uclose_all())
  let t237 = @simp.pure_rewrite_tac(@list.List([eqaxiom_pred()]))
  let t236 = @tactics.subst_all_tac(@equal.sym(@bool.ispec(@term_syntax.parse_term("(pa : (Num, Num))"), @pair.pair())))
  let t234 = @term_syntax.parse_term("(v : (Num) -> A)")
  let t235 = @tactics.spec_tac(@term_syntax.parse_term("(v : (Num) -> A)"), t234)
  let t254 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("valuation((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), (v : (Num) -> A))")), t235), t236), t237), t238), t239), t240), @tactics.gen_tac), @tactics.disch_tac), t241), t242), t243), t244), t247), t249), @nums.induct_tac), t250), t251), t252), t253)
  let t233 = @simp.asm_simp_tac(@list.List([@logic_canon.terms_rules(), @sets.in_()]))
  let t232 = @tactics.conv_tac(@equal.once_depth_conv(@pair.gen_beta_conv))
  let t231 = @simp.rewrite_tac(@list.List([@trivia.o_thm()]))
  let t230 = @simp.rewrite_tac(@list.List([varpairs_def(), @lists.all(), @lists.map()]))
  let t228 = @term_syntax.parse_term("(n : Num)")
  let t229 = @tactics.spec_tac(@term_syntax.parse_term("SND((fa : (Num, Num)))"), t228)
  let t227 = @tactics.disch_then(fn(x225 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x225
    @tactics.then_tac(@tactics.ap_term_tac, @tactics.mp_tac(th_1))
  })
  let t224 = @simp.rewrite_tac(@list.List([@equal.gsym(@lists.map_o())]))
  let t223 = @simp.rewrite_tac(@list.List([@fol.termval()]))
  let t221 = @tactics.disch_then(fn(x219 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x219
    @simp.rewrite_tac(@list.List([th]))
  })
  let t218 = @meson.meson_tac(@list.List([@logic_canon.terms_rules()]))
  let t217 = @simp.asm_rewrite_tac(@list.List([@lists.all(), varpairs_def(), @lists.map()]))
  let t215 = @term_syntax.parse_term("(n : Num)")
  let t216 = @tactics.spec_tac(@term_syntax.parse_term("SND((fa : (Num, Num)))"), t215)
  let t214 = @simp.asm_rewrite_tac(@list.List([@lists.length_map(), length_varpairs()]))
  let t213 = @tactics.match_mp_tac(@bool.conjunct2(@bool.spec_all(@logic_canon.terms_rules())))
  let t222 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@sets.in_()])), @tactics.conj_tac), t213), t214), t216), @nums.induct_tac), t217), t218), t221])
  let t195 = @term_syntax.parse_term("(v : (Num) -> A)")
  let t196 = @term_syntax.parse_term("Fn(FST((fa : (Num, Num))), MAP(SND, Varpairs(SND(fa))))")
  let t197 = @list.List([@term_syntax.parse_term("Fn(FST((fa : (Num, Num))), MAP(FST, Varpairs(SND(fa))))"), t196, t195])
  let t200 = @tactics.first_assum(fn(x199 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x192 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s193 = @tactics.mp_tac(x192)
      fn(x194 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s193(x194)
      }
    })(((x198 : @kernel.Thm) => @bool.specl(t197, x198))(x199))
  })
  let t191 = @simp.rewrite_tac(@list.List([@lists.all_map()]))
  let t190 = @simp.rewrite_tac(@list.List([holds_ands()]))
  let t189 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@fol.language(), normal()])))
  let t188 = @simp.rewrite_tac(@list.List([@fol.holds()]))
  let t187 = @tactics.match_mp_tac(holds_uclose_all())
  let t186 = @simp.pure_rewrite_tac(@list.List([eqaxiom_func()]))
  let t185 = @tactics.subst_all_tac(@equal.sym(@bool.ispec(@term_syntax.parse_term("(fa : (Num, Num))"), @pair.pair())))
  let t183 = @term_syntax.parse_term("(v : (Num) -> A)")
  let t184 = @tactics.spec_tac(@term_syntax.parse_term("(v : (Num) -> A)"), t183)
  let t255 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("valuation((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), (v : (Num) -> A))")), t184), t185), t186), t187), t188), t189), @tactics.gen_tac), @tactics.disch_tac), t190), t191), t200), fn(x212 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x211 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x209 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x207 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x201 : @kernel.Term) -> (((@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise {
            fn(x202 : (@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
              let s203 = @tactics.subgoal_then(x201, x202)
              fn(x204 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
                s203(x204)
              }
            }
          })(x207)(fn(x205 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            let t = x205
            @simp.rewrite_tac(@list.List([t]))
          })
        })(((x208 : @kernel.Term) => @lib.funpow(2, @equal.lhand, x208))(x209))
      })((fn(x210 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term raise {
        x210.1
      })(x211))
    })(x212)(x212)
  }), t222), t223), t224), t227), t229), @nums.induct_tac), t230), t231), t232), t233)
  let t179 = @simp.basic_ss(@list.List([]))
  let t182 = @tactics.asm_tac(fn(x181 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x176 : (@kernel.Term) -> @kernel.Thm raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s177 = @tactics.conv_tac(x176)
      fn(x178 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s177(x178)
      }
    })(((x180 : @list.List[@kernel.Thm]) => @simp.gen_simplify_conv(@simp.top_depth_sqconv, t179, 4, x180))(x181))
  })(@list.List([@sets.in_(), @logic_canon.terms_rules(), @fol.valuation_valmod()]))
  let t175 = @simp.rewrite_tac(@list.List([@fol.holds(), @sets.in_()]))
  let t256 = @tactics.then_tac(@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([normal()]))), t175), t182)
  let t174 = @simp.asm_simp_tac(@list.List([@fol.holds(), @sets.in_(), @logic_canon.terms_rules(), @fol.valuation_valmod()]))
  let t257 = @list.List([@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([normal()]))), t174), t256, t255, t254])
  let t173 = @simp.asm_rewrite_tac(@list.List([]))
  let t172 = @tactics.repeat_tac(@tactics.strip_tac)
  let t171 = @simp.rewrite_tac(@list.List([@sets.in_insert(), @sets.not_in_empty(), @sets.in_elim_thm()]))
  let t170 = @simp.rewrite_tac(@list.List([@fol.satisfies()]))
  let t169 = @simp.asm_rewrite_tac(@list.List([]))
  let t258 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool))")), t169), t170), t171), t172), t173), t257), @tactics.all_tac])
  let t936 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([eqaxioms_def(), satisfies_union()])), @tactics.eq_tac), @tactics.strip_tac), t258), t259), t260), t261), t262), t263), t267), t298), t302), t305), t309), t330), t334), t335), t339), t342), t346), t377), t378), t379), @tactics.conj_tac), t402), t406), t676), t680), t846), @tactics.conj_tac), t904), t905), t906), t909), t918), t922), t928), t929), t935)
  normal_thm_c.set(@tactics.prove(@term_syntax.parse_term("(∃ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), interpretation(language((s : (Form) -> Bool)), M) && !(Dom(M) == {}) && normal(functions(s), M) && satisfies(M, s)) == (∃ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), interpretation(language(s), M) && !(Dom(M) == {}) && satisfies(M, UNION(s, Eqaxioms(language(s)))))"), t936))
}

///|
let normal_thm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NORMAL_THM")

///|
/// `NORMAL_THM`
pub fn normal_thm() -> @kernel.Thm {
  normal_thm_c.get()
}

///|
/// FUNCTIONS_SUBSET
fn step_35() -> Unit raise {
  let t937 = @meson.meson_tac(@list.List([]))
  let t938 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @fol.functions(), @sets.in_elim_thm(), @sets.in_unions()])), t937)
  functions_subset_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (Form) -> Bool, ∀ t : (Form) -> Bool, SUBSET(t, s) → SUBSET(functions(t), functions(s))"), t938))
}

///|
let functions_subset_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FUNCTIONS_SUBSET")

///|
/// `FUNCTIONS_SUBSET`
pub fn functions_subset() -> @kernel.Thm {
  functions_subset_c.get()
}

///|
/// INTERPRETATION_MODIFY_LANGUAGE
fn step_36() -> Unit raise {
  let t965 = @meson.asm_meson_tac(@list.List([]))
  let t964 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.in_unions(), @fol.functions(), @sets.subset(), @sets.in_elim_thm()])))
  let t963 = @simp.asm_rewrite_tac(@list.List([]))
  let t962 = @tactics.repeat_tac(@tactics.strip_tac)
  let t961 = @simp.rewrite_tac(@list.List([@fol.dom_def(), @fol.fun_def(), @fol.pred_def()]))
  let t960 = @tactics.match_mp_tac(@fol.holds_functions())
  let t958 = @term_syntax.parse_term("(v : (Num) -> A)")
  let t959 = @tactics.spec_tac(@term_syntax.parse_term("(v : (Num) -> A)"), t958)
  let t957 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool) == (c : Bool)) → (a → b) == (a → c)")))
  let t956 = @tactics.match_mp_tac(@theorems.eq_imp())
  let t955 = @simp.asm_rewrite_tac(@list.List([@fol.valuation(), @fol.dom_def()]))
  let t954 = @simp.rewrite_tac(@list.List([@fol.satisfies()]))
  let t952 = @simp.gen_rewrite_rule(fn(x951 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x951
  }, @list.List([@fol.satisfies()]))
  let t966 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(fn(x953 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x948 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s949 = @tactics.mp_tac(x948)
      fn(x950 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s949(x950)
      }
    })(t952(x953))
  }), t954), t955), t956), @tactics.ap_term_tac), @tactics.abs_tac), @tactics.ap_term_tac), @tactics.abs_tac), t957), @tactics.strip_tac), t959), t960), t961), t962), @class.cond_cases_tac), t963), t964), t965)
  let t945 = @simp.asm_rewrite_tac(@list.List([@sets.member_not_empty()]))
  let t946 = @tactics.then_tac(@tactics.conv_tac(@class.select_conv), t945)
  let t944 = @simp.asm_rewrite_tac(@list.List([]))
  let t942 = @simp.rewrite_rule(@list.List([@fol.language(), @fol.interpretation()]))
  let t947 = @list.List([@tactics.then_tac(@tactics.first_assum(fn(x943 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t942(x943))
  }), t944), t946])
  let t941 = @simp.asm_rewrite_tac(@list.List([]))
  let t967 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), @class.cond_cases_tac), t941), t947), t966])
  let t940 = @simp.rewrite_tac(@list.List([@fol.dom_def(), @fol.fun_def(), @fol.pred_def(), @fol.interpretation(), @fol.language()]))
  let t939 = @tactics.exists_tac(@term_syntax.parse_term("(Dom((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool))), (g : Num) => (zs : List[A]) => if IN((g, LENGTH(zs)), functions((s : (Form) -> Bool))) { Fun(M, g, zs) } else { select((a : A) => IN(a, Dom(M))) }, Pred(M))"))
  let t968 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t939), t940), @tactics.conj_tac), t967)
  interpretation_modify_language_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (Form) -> Bool, ∀ s' : (Form) -> Bool, ∀ t : (Form) -> Bool, SUBSET(t, s) && (∃ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), interpretation(language(s), M) && !(Dom(M) == {}) && satisfies(M, t)) → (∃ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), interpretation(language(s'), M) && !(Dom(M) == {}) && satisfies(M, t))"), t968))
}

///|
let interpretation_modify_language_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("INTERPRETATION_MODIFY_LANGUAGE")

///|
/// `INTERPRETATION_MODIFY_LANGUAGE`
pub fn interpretation_modify_language() -> @kernel.Thm {
  interpretation_modify_language_c.get()
}

///|
/// INTERPRETATION_RESTRICT_LANGUAGE
fn step_37() -> Unit raise {
  let t982 = @meson.asm_meson_tac(@list.List([functions_subset(), @sets.subset()]))
  let t981 = @simp.asm_rewrite_tac(@list.List([]))
  let t980 = @tactics.first_assum(@tactics.match_mp_tac)
  let t979 = @tactics.repeat_tac(@tactics.strip_tac)
  let t978 = @simp.asm_rewrite_tac(@list.List([]))
  let t977 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t976 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x970 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s971 = @tactics.assume_tac(x970)
    fn(x972 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s971(x972)
    }
  }, fn(x973 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s974 = @tactics.mp_tac(x973)
    fn(x975 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s974(x975)
    }
  }))
  let t969 = @simp.rewrite_tac(@list.List([@sets.subset(), @fol.language(), @fol.interpretation()]))
  let t983 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t969), t976), t977), @tactics.gen_tac), @tactics.strip_tac), t978), t979), t980), t981), t982)
  interpretation_restrict_language_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (Form) -> Bool, ∀ s' : (Form) -> Bool, ∀ t : (Form) -> Bool, SUBSET(s', s) && (∃ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), interpretation(language(s), M) && !(Dom(M) == {}) && satisfies(M, t)) → (∃ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), interpretation(language(s'), M) && !(Dom(M) == {}) && satisfies(M, t))"), t983))
}

///|
let interpretation_restrict_language_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("INTERPRETATION_RESTRICT_LANGUAGE")

///|
/// `INTERPRETATION_RESTRICT_LANGUAGE`
pub fn interpretation_restrict_language() -> @kernel.Thm {
  interpretation_restrict_language_c.get()
}

///|
/// FUNCTIONS_INSERT
fn step_38() -> Unit raise {
  let t984 = @meson.meson_tac(@list.List([]))
  let t985 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @fol.functions(), @sets.in_union(), @sets.in_insert(), @sets.in_unions(), @sets.in_elim_thm()])), t984)
  functions_insert_c.set(@tactics.prove(@term_syntax.parse_term("functions(INSERT((p : Form), (s : (Form) -> Bool))) == UNION(functions_form(p), functions(s))"), t985))
}

///|
let functions_insert_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FUNCTIONS_INSERT")

///|
/// `FUNCTIONS_INSERT`
pub fn functions_insert() -> @kernel.Thm {
  functions_insert_c.get()
}

///|
/// FUNCTIONS_UNION
fn step_39() -> Unit raise {
  let t986 = @meson.meson_tac(@list.List([]))
  let t987 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @fol.functions(), @sets.in_union(), @sets.in_unions(), @sets.in_elim_thm()])), t986)
  functions_union_c.set(@tactics.prove(@term_syntax.parse_term("functions(UNION((s : (Form) -> Bool), (t : (Form) -> Bool))) == UNION(functions(s), functions(t))"), t987))
}

///|
let functions_union_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FUNCTIONS_UNION")

///|
/// `FUNCTIONS_UNION`
pub fn functions_union() -> @kernel.Thm {
  functions_union_c.get()
}

///|
/// PREDICATES_UNION
fn step_40() -> Unit raise {
  let t988 = @meson.meson_tac(@list.List([]))
  let t989 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @fol.predicates(), @sets.in_union(), @sets.in_unions(), @sets.in_elim_thm()])), t988)
  predicates_union_c.set(@tactics.prove(@term_syntax.parse_term("predicates(UNION((s : (Form) -> Bool), (t : (Form) -> Bool))) == UNION(predicates(s), predicates(t))"), t989))
}

///|
let predicates_union_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PREDICATES_UNION")

///|
/// `PREDICATES_UNION`
pub fn predicates_union() -> @kernel.Thm {
  predicates_union_c.get()
}

///|
/// FUNCTIONS_FORM_UCLOSE
fn step_41() -> Unit raise {
  let t992 = @simp.asm_rewrite_tac(@list.List([@lists.itlist(), @fol.functions_form()]))
  let t990 = @term_syntax.parse_term("(l : List[Num])")
  let t991 = @tactics.spec_tac(@term_syntax.parse_term("list_of_set(FV((p : Form)))"), t990)
  let t993 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([uclose()])), t991), @lists.list_induct_tac), t992)
  functions_form_uclose_c.set(@tactics.prove(@term_syntax.parse_term("functions_form(uclose((p : Form))) == functions_form(p)"), t993))
}

///|
let functions_form_uclose_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FUNCTIONS_FORM_UCLOSE")

///|
/// `FUNCTIONS_FORM_UCLOSE`
pub fn functions_form_uclose() -> @kernel.Thm {
  functions_form_uclose_c.get()
}

///|
/// FUNCTIONS_TERM_FNV1
fn step_42() -> Unit raise {
  let t997 = @simp.asm_rewrite_tac(@list.List([@sets.union_empty()]))
  let t996 = @simp.rewrite_tac(@list.List([@lists.map(), varpairs_def(), @fol.functions_term(), @fol.list_union()]))
  let t994 = @term_syntax.parse_term("(n : Num)")
  let t995 = @tactics.spec_tac(@term_syntax.parse_term("(n : Num)"), t994)
  let t998 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.functions_term(), @lists.length_map(), length_varpairs()])), @tactics.ap_term_tac), t995), @nums.induct_tac), t996), t997)
  functions_term_fnv1_c.set(@tactics.prove(@term_syntax.parse_term("functions_term(Fn((p : Num), MAP(FST, Varpairs((n : Num))))) == {(p, n)}"), t998))
}

///|
let functions_term_fnv1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FUNCTIONS_TERM_FNV1")

///|
/// `FUNCTIONS_TERM_FNV1`
pub fn functions_term_fnv1() -> @kernel.Thm {
  functions_term_fnv1_c.get()
}

///|
/// FUNCTIONS_FORM_FNV1
fn step_43() -> Unit raise {
  let t999 = @simp.asm_rewrite_tac(@list.List([@sets.union_empty()]))
  let t1000 = @tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([@lists.map(), varpairs_def(), @fol.functions_term(), @fol.list_union()]))), t999)
  functions_form_fnv1_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, LIST_UNION(MAP(functions_term, MAP(FST, Varpairs(n)))) == {}"), t1000))
}

///|
let functions_form_fnv1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FUNCTIONS_FORM_FNV1")

///|
/// `FUNCTIONS_FORM_FNV1`
pub fn functions_form_fnv1() -> @kernel.Thm {
  functions_form_fnv1_c.get()
}

///|
/// FUNCTIONS_FORM_FNV2
fn step_44() -> Unit raise {
  let t1001 = @simp.asm_rewrite_tac(@list.List([@sets.union_empty()]))
  let t1002 = @tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([@lists.map(), varpairs_def(), @fol.functions_term(), @fol.list_union()]))), t1001)
  functions_form_fnv2_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, LIST_UNION(MAP(functions_term, MAP(SND, Varpairs(n)))) == {}"), t1002))
}

///|
let functions_form_fnv2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FUNCTIONS_FORM_FNV2")

///|
/// `FUNCTIONS_FORM_FNV2`
pub fn functions_form_fnv2() -> @kernel.Thm {
  functions_form_fnv2_c.get()
}

///|
/// FUNCTIONS_TERM_FNV2
fn step_45() -> Unit raise {
  let t1006 = @simp.asm_rewrite_tac(@list.List([@sets.union_empty()]))
  let t1005 = @simp.rewrite_tac(@list.List([@lists.map(), varpairs_def(), @fol.functions_term(), @fol.list_union()]))
  let t1003 = @term_syntax.parse_term("(n : Num)")
  let t1004 = @tactics.spec_tac(@term_syntax.parse_term("(n : Num)"), t1003)
  let t1007 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.functions_term(), @lists.length_map(), length_varpairs()])), @tactics.ap_term_tac), t1004), @nums.induct_tac), t1005), t1006)
  functions_term_fnv2_c.set(@tactics.prove(@term_syntax.parse_term("functions_term(Fn((p : Num), MAP(SND, Varpairs((n : Num))))) == {(p, n)}"), t1007))
}

///|
let functions_term_fnv2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FUNCTIONS_TERM_FNV2")

///|
/// `FUNCTIONS_TERM_FNV2`
pub fn functions_term_fnv2() -> @kernel.Thm {
  functions_term_fnv2_c.get()
}

///|
/// FUNCTIONS_EQCONJ
fn step_46() -> Unit raise {
  let t1009 = @simp.asm_rewrite_tac(@list.List([@fol.list_union(), @fol.functions_term(), @sets.union_empty()]))
  let t1008 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@fol.true_def(), @fol.not_def()])))
  let t1010 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([varpairs_def(), @lists.itlist(), @lists.map(), @fol.true_def(), @fol.not_def(), @fol.functions_form(), @sets.union_empty(), pair_lemma(), @fol.and_def(), @fol.or_def()]))), t1008), t1009)
  functions_eqconj_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, functions_form(ITLIST(op_amp_amp, MAP(GABS((f : ((Term, Term)) -> Form) => ∀ s : Term, ∀ t : Term, GEQ(f((s, t)), Atom(0, [s, t]))), Varpairs(n)), True)) == {}"), t1010))
}

///|
let functions_eqconj_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FUNCTIONS_EQCONJ")

///|
/// `FUNCTIONS_EQCONJ`
pub fn functions_eqconj() -> @kernel.Thm {
  functions_eqconj_c.get()
}

///|
/// FUNCTIONS_EQAXIOM_FUNC
fn step_47() -> Unit raise {
  let t1015 = @simp.rewrite_tac(@list.List([@sets.union_empty(), @sets.union_idempot()]))
  let t1014 = @simp.rewrite_tac(@list.List([functions_eqconj()]))
  let t1013 = @simp.rewrite_tac(@list.List([functions_term_fnv1(), functions_term_fnv2()]))
  let t1012 = @simp.rewrite_tac(@list.List([@fol.functions_form(), equal_def(), @lists.map(), @fol.list_union()]))
  let t1011 = @simp.rewrite_tac(@list.List([functions_form_uclose()]))
  let t1016 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.forall_pair_thm(), eqaxiom_func()])), t1011), t1012), t1013), t1014), t1015)
  functions_eqaxiom_func_c.set(@tactics.prove(@term_syntax.parse_term("∀ fa : (Num, Num), functions_form(Eqaxiom_Func(fa)) == {fa}"), t1016))
}

///|
let functions_eqaxiom_func_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FUNCTIONS_EQAXIOM_FUNC")

///|
/// `FUNCTIONS_EQAXIOM_FUNC`
pub fn functions_eqaxiom_func() -> @kernel.Thm {
  functions_eqaxiom_func_c.get()
}

///|
/// FUNCTIONS_EQAXIOM_PRED
fn step_48() -> Unit raise {
  let t1023 = @simp.rewrite_tac(@list.List([@sets.union_empty(), @sets.union_idempot()]))
  let t1022 = @simp.rewrite_tac(@list.List([functions_form_fnv1(), functions_form_fnv2()]))
  let t1021 = @simp.rewrite_tac(@list.List([@fol.functions_form(), @fol.iff_def(), @fol.and_def(), @fol.not_def(), @fol.or_def()]))
  let t1020 = @simp.rewrite_tac(@list.List([functions_eqconj()]))
  let t1019 = @simp.rewrite_tac(@list.List([functions_term_fnv1(), functions_term_fnv2()]))
  let t1018 = @simp.rewrite_tac(@list.List([@fol.functions_form(), equal_def(), @lists.map(), @fol.list_union()]))
  let t1017 = @simp.rewrite_tac(@list.List([functions_form_uclose()]))
  let t1024 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.forall_pair_thm(), eqaxiom_pred()])), t1017), t1018), t1019), t1020), t1021), t1022), t1023)
  functions_eqaxiom_pred_c.set(@tactics.prove(@term_syntax.parse_term("∀ pa : (Num, Num), functions_form(Eqaxiom_Pred(pa)) == {}"), t1024))
}

///|
let functions_eqaxiom_pred_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FUNCTIONS_EQAXIOM_PRED")

///|
/// `FUNCTIONS_EQAXIOM_PRED`
pub fn functions_eqaxiom_pred() -> @kernel.Thm {
  functions_eqaxiom_pred_c.get()
}

///|
/// FUNCTIONS_EQAXIOM
fn step_49() -> Unit raise {
  let t1073 = @meson.meson_tac(@list.List([]))
  let t1072 = @simp.rewrite_tac(@list.List([@fol.functions(), @sets.in_unions(), @sets.in_elim_thm()]))
  let t1071 = @simp.rewrite_tac(@list.List([@sets.in_insert(), @sets.not_in_empty()]))
  let t1070 = @simp.rewrite_tac(@list.List([functions_eqaxiom_func(), functions_eqaxiom_pred()]))
  let t1069 = @simp.rewrite_tac(@list.List([@fol.functions_term(), @sets.in_union(), @sets.not_in_empty()]))
  let t1068 = @simp.rewrite_tac(@list.List([@fol.functions_form(), equal_def(), @fol.list_union(), @lists.map()]))
  let t1067 = @simp.rewrite_tac(@list.List([@theorems.unwind_thm2()]))
  let t1066 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.conj_assoc()), @theorems.right_exists_and_thm()]))
  let t1065 = @simp.once_rewrite_tac(@list.List([@theorems.swap_exists_thm()]))
  let t1064 = @simp.rewrite_tac(@list.List([@theorems.exists_or_thm(), @equal.gsym(@theorems.conj_assoc()), @theorems.unwind_thm2()]))
  let t1063 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) || (b : Bool)) && (c : Bool)) == (a && c || b && c)"))]))
  let t1062 = @simp.gen_rewrite_tac(fn(x1061 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x1055 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s1056 = @equal.land_conv(x1055)
      fn(x1057 : @kernel.Term) -> @kernel.Thm raise {
        s1056(x1057)
      }
    })((fn(x1058 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s1059 = @equal.binder_conv(x1058)
      fn(x1060 : @kernel.Term) -> @kernel.Thm raise {
        s1059(x1060)
      }
    })(x1061))
  }, @list.List([@theorems.swap_exists_thm()]))
  let t1054 = @simp.rewrite_tac(@list.List([@theorems.left_and_exists_thm()]))
  let t1053 = @simp.rewrite_tac(@list.List([@theorems.right_or_exists_thm()]))
  let t1052 = @simp.rewrite_tac(@list.List([@theorems.or_exists_thm()]))
  let t1051 = @simp.gen_rewrite_tac(fn(x1050 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x1046 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x1042 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        (fn(x1038 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          (fn(x1034 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
            (fn(x1028 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
              let s1029 = @equal.land_conv(x1028)
              fn(x1030 : @kernel.Term) -> @kernel.Thm raise {
                s1029(x1030)
              }
            })((fn(x1031 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
              let s1032 = @equal.binder_conv(x1031)
              fn(x1033 : @kernel.Term) -> @kernel.Thm raise {
                s1032(x1033)
              }
            })(x1034))
          })((fn(x1035 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
            let s1036 = @equal.land_conv(x1035)
            fn(x1037 : @kernel.Term) -> @kernel.Thm raise {
              s1036(x1037)
            }
          })(x1038))
        })((fn(x1039 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let s1040 = @equal.binder_conv(x1039)
          fn(x1041 : @kernel.Term) -> @kernel.Thm raise {
            s1040(x1041)
          }
        })(x1042))
      })((fn(x1043 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s1044 = @equal.land_conv(x1043)
        fn(x1045 : @kernel.Term) -> @kernel.Thm raise {
          s1044(x1045)
        }
      })(x1046))
    })((fn(x1047 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s1048 = @equal.once_depth_conv(x1047)
      fn(x1049 : @kernel.Term) -> @kernel.Thm raise {
        s1048(x1049)
      }
    })(x1050))
  }, @list.List([@theorems.conj_sym()]))
  let t1027 = @simp.rewrite_tac(@list.List([@sets.in_unions(), @sets.in_elim_thm()]))
  let t1026 = @simp.rewrite_tac(@list.List([@fol.language()]))
  let t1025 = @simp.rewrite_tac(@list.List([@fol.functions(), eqaxioms_def(), @sets.in_union(), @sets.in_insert(), @sets.not_in_empty()]))
  let t1074 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@sets.extension()])), t1025), t1026), @tactics.gen_tac), t1027), t1051), t1052), t1053), t1054), t1062), t1063), t1064), t1065), t1066), t1067), t1068), t1069), t1070), t1071), t1072), t1073)
  functions_eqaxiom_c.set(@tactics.prove(@term_syntax.parse_term("functions(Eqaxioms(language((s : (Form) -> Bool)))) == functions(s)"), t1074))
}

///|
let functions_eqaxiom_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FUNCTIONS_EQAXIOM")

///|
/// `FUNCTIONS_EQAXIOM`
pub fn functions_eqaxiom() -> @kernel.Thm {
  functions_eqaxiom_c.get()
}

///|
/// INTERPRETATION_EQAXIOMS
fn step_50() -> Unit raise {
  let t1077 = @simp.rewrite_tac(@list.List([@sets.union_idempot()]))
  let t1076 = @simp.rewrite_tac(@list.List([@equal.gsym(@fol.language()), functions_eqaxiom()]))
  let t1075 = @simp.rewrite_tac(@list.List([functions_union()]))
  let t1078 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.interpretation(), @fol.language()])), t1075), t1076), t1077)
  interpretation_eqaxioms_c.set(@tactics.prove(@term_syntax.parse_term("interpretation(language((s : (Form) -> Bool)), (M : ((_) -> Bool, (Num, List[_]) -> _, (Num, List[_]) -> Bool))) == interpretation(language(UNION(s, Eqaxioms(language(s)))), M)"), t1078))
}

///|
let interpretation_eqaxioms_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("INTERPRETATION_EQAXIOMS")

///|
/// `INTERPRETATION_EQAXIOMS`
pub fn interpretation_eqaxioms() -> @kernel.Thm {
  interpretation_eqaxioms_c.get()
}

///|
/// TERMS_SUBSET
fn step_51() -> Unit raise {
  let t1086 = @meson.asm_meson_tac(@list.List([@sets.subset()]))
  let t1083 = @equal.once_depth_conv(@class.eta_conv)
  let t1085 = @tactics.rule_assum_tac((x1084 : @kernel.Thm) => @equal.conv_rule(t1083, x1084))
  let t1082 = @simp.once_rewrite_tac(@list.List([@logic_canon.terms_cases()]))
  let t1087 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1082), @tactics.disj2_tac), t1085), t1086)
  let t1081 = @meson.meson_tac(@list.List([]))
  let t1088 = @list.List([@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@logic_canon.terms_cases()])), t1081), t1087])
  let t1080 = @tactics.match_mp_tac(@logic_canon.terms_induct())
  let t1079 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_()]))
  let t1089 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1079), t1080), @tactics.conj_tac), t1088)
  terms_subset_c.set(@tactics.prove(@term_syntax.parse_term("∀ f1 : ((Num, Num)) -> Bool, ∀ f2 : ((Num, Num)) -> Bool, SUBSET(f1, f2) → SUBSET(terms(f1), terms(f2))"), t1089))
}

///|
let terms_subset_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TERMS_SUBSET")

///|
/// `TERMS_SUBSET`
pub fn terms_subset() -> @kernel.Thm {
  terms_subset_c.get()
}

///|
/// EQAXIOMS_UNION
fn step_52() -> Unit raise {
  let t1092 = @meson.meson_tac(@list.List([]))
  let t1091 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t1090 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_insert(), @sets.in_union(), @sets.not_in_empty()]))
  let t1093 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([eqaxioms_def(), @fol.language(), functions_union(), predicates_union()])), t1090), t1091), t1092)
  eqaxioms_union_c.set(@tactics.prove(@term_syntax.parse_term("Eqaxioms(language(UNION((s : (Form) -> Bool), (t : (Form) -> Bool)))) == UNION(Eqaxioms(language(s)), Eqaxioms(language(t)))"), t1093))
}

///|
let eqaxioms_union_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EQAXIOMS_UNION")

///|
/// `EQAXIOMS_UNION`
pub fn eqaxioms_union() -> @kernel.Thm {
  eqaxioms_union_c.get()
}

///|
/// EQAXIOMS_SUBSET
fn step_53() -> Unit raise {
  let t1094 = @simp.simp_tac(@list.List([]))
  let t1095 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset_union_absorption(), @equal.gsym(eqaxioms_union())])), t1094)
  eqaxioms_subset_c.set(@tactics.prove(@term_syntax.parse_term("SUBSET((s : (Form) -> Bool), (t : (Form) -> Bool)) → SUBSET(Eqaxioms(language(s)), Eqaxioms(language(t)))"), t1095))
}

///|
let eqaxioms_subset_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EQAXIOMS_SUBSET")

///|
/// `EQAXIOMS_SUBSET`
pub fn eqaxioms_subset() -> @kernel.Thm {
  eqaxioms_subset_c.get()
}

///|
/// IN_EQAXIOMS
fn step_54() -> Unit raise {
  let t1102 = @meson.meson_tac(@list.List([]))
  let t1101 = @simp.rewrite_tac(@list.List([@sets.in_insert(), @sets.not_in_empty()]))
  let t1100 = @simp.rewrite_tac(@list.List([@fol.functions(), @fol.predicates(), @sets.in_unions(), @sets.in_elim_thm()]))
  let t1099 = @simp.rewrite_tac(@list.List([@sets.not_in_empty()]))
  let t1098 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t1097 = @simp.rewrite_tac(@list.List([@sets.extension()]))
  let t1096 = @simp.rewrite_tac(@list.List([@sets.in_insert(), @sets.in_union(), @sets.not_in_empty()]))
  let t1103 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([eqaxioms_def(), @fol.language()])), t1096), t1097), t1098), t1099), t1100), t1101), t1102)
  in_eqaxioms_c.set(@tactics.prove(@term_syntax.parse_term("IN((p : Form), Eqaxioms(language((s : (Form) -> Bool)))) → s == {} || (∃ q : Form, IN(q, s) && IN(p, Eqaxioms(language({q}))))"), t1103))
}

///|
let in_eqaxioms_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IN_EQAXIOMS")

///|
/// `IN_EQAXIOMS`
pub fn in_eqaxioms() -> @kernel.Thm {
  in_eqaxioms_c.get()
}

///|
/// COMPACT_LS_NORM_LEMMA1
fn step_55() -> Unit raise {
  let t1104 = @meson.meson_tac(@list.List([]))
  let lemma = @tactics.prove(@term_syntax.parse_term("(∀ t : _, (P : (_) -> Bool)(t) → (∀ M : _, (Q : (_, _) -> Bool)(t, M) → (R : (_, _) -> Bool)(t, M))) → (∀ t : _, P(t) → (∃ M : _, Q(t, M))) → (∀ t : _, P(t) → (∃ M : _, R(t, M)))"), t1104)
  let t1110 = @meson.asm_meson_tac(@list.List([@sets.subset(), functions_subset(), terms_subset()]))
  let t1109 = @simp.asm_rewrite_tac(@list.List([]))
  let t1108 = @tactics.first_assum(@tactics.match_mp_tac)
  let t1107 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1106 = @simp.asm_rewrite_tac(@list.List([]))
  let t1105 = @simp.rewrite_tac(@list.List([@fol.interpretation(), normal(), @fol.language()]))
  let t1111 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(lemma), @tactics.gen_tac), @tactics.strip_tac), @tactics.gen_tac), t1105), @tactics.strip_tac), t1106), t1107), t1108), t1109), t1110)
  compact_ls_norm_lemma1_c.set(@tactics.prove(@term_syntax.parse_term("(∀ t : (Form) -> Bool, FINITE(t) && SUBSET(t, (s : (Form) -> Bool)) → (∃ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), interpretation(language(s), M) && !(Dom(M) == {}) && normal(functions(s), M) && satisfies(M, t))) → (∀ t : (Form) -> Bool, FINITE(t) && SUBSET(t, s) → (∃ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), interpretation(language(t), M) && !(Dom(M) == {}) && normal(functions(t), M) && satisfies(M, t)))"), t1111))
}

///|
let compact_ls_norm_lemma1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COMPACT_LS_NORM_LEMMA1")

///|
/// `COMPACT_LS_NORM_LEMMA1`
pub fn compact_ls_norm_lemma1() -> @kernel.Thm {
  compact_ls_norm_lemma1_c.get()
}

///|
/// COMPACT_LS_NORM_LEMMA2a
fn step_56() -> Unit raise {
  let t1112 = @sets.set_tac(@list.List([]))
  let lemma = @tactics.prove(@term_syntax.parse_term("SUBSET(INSERT((x : _), (s : (_) -> Bool)), (t : (_) -> Bool)) == (IN(x, t) && SUBSET(s, t)) && SUBSET(UNION((u : (_) -> Bool), s), t) == (SUBSET(u, t) && SUBSET(s, t))"), t1112)
  let t1150 = @sets.set_tac(@list.List([]))
  let t1149 = @tactics.undisch_tac(@term_syntax.parse_term("SUBSET((t : (Form) -> Bool), Eqaxioms(language((s0 : (Form) -> Bool))))"))
  let t1148 = @simp.asm_rewrite_tac(@list.List([eqaxioms_union(), @sets.in_union()]))
  let t1147 = @simp.rewrite_tac(@list.List([@sets.finite_rules(), @sets.empty_subset()]))
  let t1146 = @simp.asm_rewrite_tac(@list.List([@sets.finite_insert(), @sets.finite_union(), lemma]))
  let t1145 = @tactics.exists_tac(@term_syntax.parse_term("UNION({(q : Form)}, (s0 : (Form) -> Bool))"))
  let t1144 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(q : Form)"))(@tactics.strip_assume_tac))
  let t1143 = @simp.asm_rewrite_tac(@list.List([]))
  let t1140 = @drule.match_mp(in_eqaxioms())
  let t1142 = @tactics.disch_then(fn(x1141 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1137 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1138 = @tactics.mp_tac(x1137)
      fn(x1139 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1138(x1139)
      }
    })(t1140(x1141))
  })
  let t1135 = @meson.asm_meson_tac(@list.List([eqaxioms_subset(), @sets.subset(), @sets.empty_subset()]))
  let t1134 = @simp.asm_rewrite_tac(@list.List([]))
  let t1136 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.exists_tac(@term_syntax.parse_term("(s0 : (Form) -> Bool)"))), t1134), t1135), @tactics.all_tac])
  let t1133 = @simp.asm_rewrite_tac(@list.List([]))
  let t1132 = @class.asm_cases_tac(@term_syntax.parse_term("(s : (Form) -> Bool) == {}"))
  let t1131 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(s0 : (Form) -> Bool)"))(@tactics.strip_assume_tac))
  let t1130 = @tactics.pop_assum(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t1128 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x1122 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1123 = @tactics.mp_tac(x1122)
    fn(x1124 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1123(x1124)
    }
  }, @tactics.ante_res_then(fn(x1125 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1126 = @tactics.mp_tac(x1125)
    fn(x1127 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1126(x1127)
    }
  })))
  let t1121 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : (Form) -> Bool)"))
  let t1120 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : Form)"))
  let t1119 = @simp.rewrite_tac(@list.List([lemma]))
  let t1117 = @simp.rewrite_tac(@list.List([@sets.empty_subset(), @sets.finite_rules()]))
  let t1118 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("({} : (Form) -> Bool)")), t1117), @tactics.all_tac])
  let t1116 = @simp.rewrite_tac(@list.List([@sets.empty_subset()]))
  let t1115 = @tactics.match_mp_tac(@sets.finite_induct())
  let t1113 = @term_syntax.parse_term("(t : (Form) -> Bool)")
  let t1114 = @tactics.spec_tac(@term_syntax.parse_term("(t : (Form) -> Bool)"), t1113)
  let t1151 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.imp_conj()])), t1114), t1115), t1116), @tactics.conj_tac), t1118), t1119), t1120), t1121), @tactics.disch_tac), t1128), t1130), t1131), t1132), t1133), t1136), t1142), t1143), t1144), t1145), t1146), t1147), t1148), t1149), t1150)
  compact_ls_norm_lemma2a_c.set(@tactics.prove(@term_syntax.parse_term("FINITE((t : (Form) -> Bool)) && SUBSET(t, Eqaxioms(language((s : (Form) -> Bool)))) → (∃ s0 : (Form) -> Bool, FINITE(s0) && SUBSET(s0, s) && SUBSET(t, Eqaxioms(language(s0))))"), t1151))
}

///|
let compact_ls_norm_lemma2a_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COMPACT_LS_NORM_LEMMA2a")

///|
/// `COMPACT_LS_NORM_LEMMA2a`
pub fn compact_ls_norm_lemma2a() -> @kernel.Thm {
  compact_ls_norm_lemma2a_c.get()
}

///|
/// COMPACT_LS_NORM_LEMMA2
fn step_57() -> Unit raise {
  let t1156 = @sets.set_tac(@list.List([]))
  let t1157 = @tactics.then_tac(@tactics.disch_then(fn(x1152 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1152
    let t1155 = @tactics.mp_tac(th)
    let t1154 = @tactics.exists_tac(@term_syntax.parse_term("INTER((s : (A) -> Bool), (u : (A) -> Bool))"))
    @tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("INTER((s : (A) -> Bool), (t : (A) -> Bool))")), t1154), t1155)
  }), t1156)
  let lemma = @tactics.prove(@term_syntax.parse_term("SUBSET((s : (A) -> Bool), UNION((t : (A) -> Bool), (u : (A) -> Bool))) → (∃ s0 : (A) -> Bool, ∃ s1 : (A) -> Bool, s == UNION(s0, s1) && SUBSET(s0, t) && SUBSET(s1, u))"), t1157)
  let t1158 = @sets.set_tac(@list.List([]))
  let slemma1 = @tactics.prove(@term_syntax.parse_term("SUBSET(UNION((s : (_) -> Bool), (t : (_) -> Bool)), (u : (_) -> Bool)) == (SUBSET(s, u) && SUBSET(t, u))"), t1158)
  let t1211 = @sets.set_tac(@list.List([]))
  let t1210 = @tactics.undisch_tac(@term_syntax.parse_term("SUBSET((e : (Form) -> Bool), Eqaxioms(language((s0 : (Form) -> Bool))))"))
  let t1209 = @simp.rewrite_tac(@list.List([eqaxioms_union()]))
  let t1208 = @list.List([@sets.set_tac(@list.List([])), @tactics.all_tac])
  let t1207 = @simp.asm_rewrite_tac(@list.List([slemma1, @sets.finite_union()]))
  let t1206 = @tactics.exists_tac(@term_syntax.parse_term("UNION((b : (Form) -> Bool), (s0 : (Form) -> Bool))"))
  let t1205 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(s0 : (Form) -> Bool)"))(@tactics.strip_assume_tac))
  let t1202 = @drule.match_mp(compact_ls_norm_lemma2a())
  let t1204 = @tactics.disch_then(fn(x1203 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1199 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1200 = @tactics.mp_tac(x1199)
      fn(x1201 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1200(x1201)
      }
    })(t1202(x1203))
  })
  let t1198 = @tactics.disch_then(fn(x1191 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th1 = x1191
    @tactics.disch_then(fn(x1193 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let th2 = x1193
      let t1196 = @bool.conjunct2(th2)
      let t1197 = @tactics.mp_tac(@bool.conj(@bool.conjunct2(th1), t1196))
      let t1195 = @tactics.assume_tac(@bool.conjunct1(th2))
      @tactics.then_tac(@tactics.then_tac(@tactics.assume_tac(@bool.conjunct1(th1)), t1195), t1197)
    })
  })
  let t1190 = @simp.rewrite_tac(@list.List([@sets.finite_union()]))
  let t1189 = @tactics.pop_assum(fn(x1186 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1187 = @tactics.mp_tac(x1186)
    fn(x1188 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1187(x1188)
    }
  })
  let t1185 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x1179 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1180 = @tactics.subst_all_tac(x1179)
    fn(x1181 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1180(x1181)
    }
  }, fn(x1182 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1183 = @tactics.mp_tac(x1182)
    fn(x1184 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1183(x1184)
    }
  }))
  let t1178 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(e : (Form) -> Bool)"))(fn(x1175 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1176 = @tactics.mp_tac(x1175)
    fn(x1177 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1176(x1177)
    }
  }))
  let t1174 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(b : (Form) -> Bool)"))(fn(x1171 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1172 = @tactics.mp_tac(x1171)
    fn(x1173 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1172(x1173)
    }
  }))
  let t1168 = @drule.match_mp(lemma)
  let t1170 = @tactics.disch_then(fn(x1169 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1165 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1166 = @tactics.mp_tac(x1165)
      fn(x1167 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1166(x1167)
      }
    })(t1168(x1169))
  })
  let t1212 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then(@tactics.conjuncts_then2(fn(x1159 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1160 = @tactics.assume_tac(x1159)
    fn(x1161 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1160(x1161)
    }
  }, fn(x1162 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1163 = @tactics.mp_tac(x1162)
    fn(x1164 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1163(x1164)
    }
  }))), t1170), t1174), t1178), t1185), t1189), t1190), t1198), t1204), t1205), t1206), t1207), @tactics.conj_tac), t1208), t1209), t1210), t1211)
  compact_ls_norm_lemma2_c.set(@tactics.prove(@term_syntax.parse_term("∀ t : (Form) -> Bool, FINITE(t) && SUBSET(t, UNION((s : (Form) -> Bool), Eqaxioms(language(s)))) → (∃ u : (Form) -> Bool, SUBSET(t, UNION(u, Eqaxioms(language(u)))) && FINITE(u) && SUBSET(u, s))"), t1212))
}

///|
let compact_ls_norm_lemma2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COMPACT_LS_NORM_LEMMA2")

///|
/// `COMPACT_LS_NORM_LEMMA2`
pub fn compact_ls_norm_lemma2() -> @kernel.Thm {
  compact_ls_norm_lemma2_c.get()
}

///|
/// COMPACT_LS_NORM
fn step_58() -> Unit raise {
  let t1272 = @meson.asm_meson_tac(@list.List([@sets.subset()]))
  let t1271 = @simp.rewrite_tac(@list.List([@fol.satisfies()]))
  let t1270 = @simp.rewrite_tac(@list.List([@equal.gsym(interpretation_eqaxioms())]))
  let t1269 = @simp.rewrite_tac(@list.List([@sets.subset_refl()]))
  let t1265 = @term_syntax.parse_term("(s : (Form) -> Bool)")
  let t1268 = @tactics.disch_then(fn(x1267 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1262 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1263 = @tactics.mp_tac(x1262)
      fn(x1264 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1263(x1264)
      }
    })(((x1266 : @kernel.Thm) => @bool.spec(t1265, x1266))(x1267))
  })
  let t1259 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.imp_conj_alt()]))(interpretation_modify_language()))
  let t1261 = @tactics.disch_then(fn(x1260 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1256 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1257 = @tactics.mp_tac(x1256)
      fn(x1258 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1257(x1258)
      }
    })(t1259(x1260))
  })
  let t1255 = @simp.gen_rewrite_tac(fn(x1254 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x1248 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s1249 = @equal.land_conv(x1248)
      fn(x1250 : @kernel.Term) -> @kernel.Thm raise {
        s1249(x1250)
      }
    })((fn(x1251 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s1252 = @equal.once_depth_conv(x1251)
      fn(x1253 : @kernel.Term) -> @kernel.Thm raise {
        s1252(x1253)
      }
    })(x1254))
  }, @list.List([interpretation_eqaxioms()]))
  let t1247 = @tactics.disch_then(fn(x1240 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x1240
    @tactics.first_x_assum(fn(x1246 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1242 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s1243 = @tactics.mp_tac(x1242)
        fn(x1244 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1243(x1244)
        }
      })((fn(x1245 : @kernel.Thm) -> @kernel.Thm raise {
        @drule.match_mp(x1245)(th_1)
      })(x1246))
    })
  })
  let t1239 = @tactics.disch_then(fn(x1236 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1236
    let t1238 = @tactics.mp_tac(th)
    @tactics.then_tac(@tactics.strip_assume_tac(th), t1238)
  })
  let t1235 = @tactics.disch_then(@tactics.choose_then(@tactics.conjuncts_then2(fn(x1229 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1230 = @tactics.assume_tac(x1229)
    fn(x1231 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1230(x1231)
    }
  }, fn(x1232 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1233 = @tactics.mp_tac(x1232)
    fn(x1234 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1233(x1234)
    }
  })))
  let t1226 = @drule.match_mp(compact_ls_norm_lemma2())
  let t1228 = @tactics.disch_then(fn(x1227 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1223 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1224 = @tactics.mp_tac(x1223)
      fn(x1225 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1224(x1225)
      }
    })(t1226(x1227))
  })
  let t1222 = @tactics.match_mp_tac(@logic_canon.compact_ls())
  let t1221 = @simp.rewrite_tac(@list.List([@sets.subset_union()]))
  let t1220 = @tactics.exists_tac(@term_syntax.parse_term("UNION((s : (Form) -> Bool), Eqaxioms(language(s)))"))
  let t1219 = @tactics.match_mp_tac(interpretation_restrict_language())
  let t1218 = @simp.rewrite_tac(@list.List([normal_thm()]))
  let t1216 = @drule.match_mp(compact_ls_norm_lemma1())
  let t1273 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x1217 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1213 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1214 = @tactics.mp_tac(x1213)
      fn(x1215 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1214(x1215)
      }
    })(t1216(x1217))
  }), t1218), @tactics.disch_tac), t1219), t1220), t1221), t1222), @tactics.gen_tac), t1228), t1235), t1239), t1247), t1255), t1261), t1268), t1269), t1270), t1271), t1272)
  compact_ls_norm_c.set(@tactics.prove(@term_syntax.parse_term("(∀ t : (Form) -> Bool, FINITE(t) && SUBSET(t, (s : (Form) -> Bool)) → (∃ M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool), interpretation(language(s), M) && !(Dom(M) == {}) && normal(functions(s), M) && satisfies(M, t))) → (∃ C : ((Term) -> Bool, (Num, List[Term]) -> Term, (Num, List[Term]) -> Bool), interpretation(language(s), C) && !(Dom(C) == {}) && normal(functions(s), C) && satisfies(C, s))"), t1273))
}

///|
let compact_ls_norm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COMPACT_LS_NORM")

///|
/// `COMPACT_LS_NORM`
pub fn compact_ls_norm() -> @kernel.Thm {
  compact_ls_norm_c.get()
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
}
