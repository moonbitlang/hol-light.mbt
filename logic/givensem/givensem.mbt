// Translated from upstream Logic/givensem.ml; edit this file directly.

///|
/// HOLDS_INTERP_SUBSUME
fn step_1() -> Unit raise {
  let t14 = @meson.meson_tac(@list.List([@sets.in_image(), @sets.subset(), @fol.holds_formsubst()]))
  let t13 = @simp.asm_simp_tac(@list.List([@positive.clause_finite(), @resolution.holds_interp()]))
  let t12 = @tactics.undisch_tac(@term_syntax.parse_term("∀ v : (Num) -> A, holds((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), v, interp((cl : (Form) -> Bool)))"))
  let t11 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(i : (Num) -> Term)"))(fn(x8 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s9 = @tactics.mp_tac(x8)
    fn(x10 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s9(x10)
    }
  }))
  let t5 = @simp.gen_rewrite_rule(fn(x4 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x4
  }, @list.List([@given.subsumes()]))
  let t7 = @tactics.first_x_assum(fn(x6 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s2 = @tactics.mp_tac(x1)
      fn(x3 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2(x3)
      }
    })(t5(x6))
  })
  let t15 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t7), t11), t12), t13), t14)
  holds_interp_subsume_c.set(@tactics.prove(@term_syntax.parse_term("clause((cl : (Form) -> Bool)) && clause((cl' : (Form) -> Bool)) && (∀ v : (Num) -> A, holds((M : ((A) -> Bool, (Num, List[A]) -> A, (Num, List[A]) -> Bool)), v, interp(cl))) && subsumes(cl, cl') → (∀ v : (Num) -> A, holds(M, v, interp(cl')))"), t15))
}

///|
let holds_interp_subsume_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("HOLDS_INTERP_SUBSUME")

///|
/// `HOLDS_INTERP_SUBSUME`
pub fn holds_interp_subsume() -> @kernel.Thm {
  holds_interp_subsume_c.get()
}

///|
/// isaresolvent_sem
fn step_2() -> Unit raise {
  isaresolvent_sem_c.set(@pair.new_definition(@term_syntax.parse_term("(isaresolvent_sem : (((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool), (Form) -> Bool, ((Form) -> Bool, (Form) -> Bool)) -> Bool)((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (cl : (Form) -> Bool), ((c1 : (Form) -> Bool), (c2 : (Form) -> Bool))) == (isaresolvent(cl, (c1, c2)) && (!(∀ v : (Num) -> Num, holds(M, v, interp(c1))) || !(∀ v : (Num) -> Num, holds(M, v, interp(c2)))))")))
}

///|
let isaresolvent_sem_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("isaresolvent_sem")

///|
/// `isaresolvent_sem`
pub fn isaresolvent_sem() -> @kernel.Thm {
  isaresolvent_sem_c.get()
}

///|
/// allresolvents_sem
fn step_3() -> Unit raise {
  allresolvents_sem_c.set(@pair.new_definition(@term_syntax.parse_term("(allresolvents_sem : (((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool), ((Form) -> Bool) -> Bool, ((Form) -> Bool) -> Bool, (Form) -> Bool) -> Bool)((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (s1 : ((Form) -> Bool) -> Bool), (s2 : ((Form) -> Bool) -> Bool)) == {(c : (Form) -> Bool) | ∃ c1 : (Form) -> Bool, ∃ c2 : (Form) -> Bool, IN(c1, s1) && IN(c2, s2) && isaresolvent_sem(M, c, (c1, c2))}")))
}

///|
let allresolvents_sem_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("allresolvents_sem")

///|
/// `allresolvents_sem`
pub fn allresolvents_sem() -> @kernel.Thm {
  allresolvents_sem_c.get()
}

///|
/// allntresolvents_sem
fn step_4() -> Unit raise {
  allntresolvents_sem_c.set(@pair.new_definition(@term_syntax.parse_term("(allntresolvents_sem : (((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool), ((Form) -> Bool) -> Bool, ((Form) -> Bool) -> Bool, (Form) -> Bool) -> Bool)((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (s1 : ((Form) -> Bool) -> Bool), (s2 : ((Form) -> Bool) -> Bool)) == {(r : (Form) -> Bool) | IN(r, allresolvents_sem(M, s1, s2)) && !tautologous(r)}")))
}

///|
let allntresolvents_sem_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("allntresolvents_sem")

///|
/// `allntresolvents_sem`
pub fn allntresolvents_sem() -> @kernel.Thm {
  allntresolvents_sem_c.get()
}

///|
/// ISARESOLVENT_SEM_SYM
fn step_5() -> Unit raise {
  let t16 = @meson.meson_tac(@list.List([@given.isaresolvent_sym()]))
  let t17 = @tactics.then_tac(@simp.rewrite_tac(@list.List([isaresolvent_sem()])), t16)
  isaresolvent_sem_sym_c.set(@tactics.prove(@term_syntax.parse_term("∀ c1 : (Form) -> Bool, ∀ c2 : (Form) -> Bool, ∀ cl : (Form) -> Bool, clause(c1) && clause(c2) && isaresolvent_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), cl, (c2, c1)) → (∃ cl' : (Form) -> Bool, isaresolvent_sem(M, cl', (c1, c2)) && subsumes(cl', cl))"), t17))
}

///|
let isaresolvent_sem_sym_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ISARESOLVENT_SEM_SYM")

///|
/// `ISARESOLVENT_SEM_SYM`
pub fn isaresolvent_sem_sym() -> @kernel.Thm {
  isaresolvent_sem_sym_c.get()
}

///|
/// ALLRESOLVENTS_SEM_SYM
fn step_6() -> Unit raise {
  let t28 = @simp.asm_simp_tac(@list.List([isaresolvent_sem_sym()]))
  let t27 = @tactics.exists_tac(@term_syntax.parse_term("(c2 : (Form) -> Bool)"))
  let t26 = @simp.once_rewrite_tac(@list.List([@theorems.swap_exists_thm()]))
  let t25 = @simp.asm_rewrite_tac(@list.List([]))
  let t24 = @tactics.exists_tac(@term_syntax.parse_term("(c1 : (Form) -> Bool)"))
  let t23 = @simp.once_rewrite_tac(@list.List([@theorems.swap_exists_thm()]))
  let t22 = @simp.rewrite_tac(@list.List([@theorems.left_and_exists_thm()]))
  let t20 = @tactics.x_choose_then(@term_syntax.parse_term("(c1 : (Form) -> Bool)"))(@tactics.strip_assume_tac)
  let t21 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(c2 : (Form) -> Bool)"))(t20))
  let t19 = @tactics.x_gen_tac(@term_syntax.parse_term("(cl : (Form) -> Bool)"))
  let t18 = @simp.rewrite_tac(@list.List([@given.subsumes_v1(), allresolvents_sem(), @sets.in_elim_thm()]))
  let t29 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t18), t19), t21), t22), t23), t24), t25), t26), t27), t28)
  allresolvents_sem_sym_c.set(@tactics.prove(@term_syntax.parse_term("(∀ c : (Form) -> Bool, IN(c, (A : ((Form) -> Bool) -> Bool)) → clause(c)) && (∀ c : (Form) -> Bool, IN(c, (B : ((Form) -> Bool) -> Bool)) → clause(c)) → SUBSUMES(allresolvents_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), A, B), allresolvents_sem(M, B, A))"), t29))
}

///|
let allresolvents_sem_sym_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ALLRESOLVENTS_SEM_SYM")

///|
/// `ALLRESOLVENTS_SEM_SYM`
pub fn allresolvents_sem_sym() -> @kernel.Thm {
  allresolvents_sem_sym_c.get()
}

///|
/// ALLRESOLVENTS_SEM_UNION
fn step_7() -> Unit raise {
  let t30 = @meson.meson_tac(@list.List([]))
  let t31 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), allresolvents_sem(), @sets.in_elim_thm(), @sets.in_union()])), t30)
  allresolvents_sem_union_c.set(@tactics.prove(@term_syntax.parse_term("allresolvents_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), UNION((A : ((Form) -> Bool) -> Bool), (B : ((Form) -> Bool) -> Bool)), (C : ((Form) -> Bool) -> Bool)) == UNION(allresolvents_sem(M, A, C), allresolvents_sem(M, B, C)) && allresolvents_sem(M, A, UNION(B, C)) == UNION(allresolvents_sem(M, A, B), allresolvents_sem(M, A, C))"), t31))
}

///|
let allresolvents_sem_union_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ALLRESOLVENTS_SEM_UNION")

///|
/// `ALLRESOLVENTS_SEM_UNION`
pub fn allresolvents_sem_union() -> @kernel.Thm {
  allresolvents_sem_union_c.get()
}

///|
/// ALLRESOLVENTS_SEM_STEP
fn step_8() -> Unit raise {
  let t47 = @simp.asm_simp_tac(@list.List([allresolvents_sem_sym()]))
  let t45 = @simp.asm_rewrite_tac(@list.List([@given.subsumes_refl_v1()]))
  let t46 = @tactics.repeat_tac(@tactics.then_tac(@tactics.match_mp_tac(@given.subsumes_union()), t45))
  let t43 = @term_syntax.parse_term("UNION((A : (_) -> Bool), (B : (_) -> Bool)) == UNION(UNION(A, A), B)")
  let t44 = @simp.gen_rewrite_tac(fn(x42 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x35 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s36 = @equal.land_conv(x35)
      fn(x37 : @kernel.Term) -> @kernel.Thm raise {
        s36(x37)
      }
    })(((x41 : (@kernel.Term) -> @kernel.Thm raise) => @lib.funpow(3, fn(x38 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s39 = @equal.rand_conv(x38)
      fn(x40 : @kernel.Term) -> @kernel.Thm raise {
        s39(x40)
      }
    }, x41))(x42))
  }, @list.List([@theorems.ac(@sets.union_aci())(t43)]))
  let t33 = @term_syntax.parse_term("UNION((a : (_) -> Bool), UNION((b : (_) -> Bool), UNION((c : (_) -> Bool), UNION((d : (_) -> Bool), UNION((e : (_) -> Bool), (f : (_) -> Bool)))))) == UNION(a, UNION(b, UNION(d, UNION(UNION(c, e), f))))")
  let t34 = @simp.once_rewrite_tac(@list.List([@theorems.ac(@sets.union_aci())(t33)]))
  let t32 = @simp.rewrite_tac(@list.List([allresolvents_sem_union(), @sets.union_assoc()]))
  let t48 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t32), t34), t44), t46), t47)
  allresolvents_sem_step_c.set(@tactics.prove(@term_syntax.parse_term("(∀ c : (Form) -> Bool, IN(c, (B : ((Form) -> Bool) -> Bool)) → clause(c)) && (∀ c : (Form) -> Bool, IN(c, (C : ((Form) -> Bool) -> Bool)) → clause(c)) → SUBSUMES(UNION(allresolvents_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), B, UNION((A : ((Form) -> Bool) -> Bool), B)), allresolvents_sem(M, C, UNION(A, UNION(B, C)))), allresolvents_sem(M, UNION(B, C), UNION(A, UNION(B, C))))"), t48))
}

///|
let allresolvents_sem_step_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ALLRESOLVENTS_SEM_STEP")

///|
/// `ALLRESOLVENTS_SEM_STEP`
pub fn allresolvents_sem_step() -> @kernel.Thm {
  allresolvents_sem_step_c.get()
}

///|
/// resolvents_sem
fn step_9() -> Unit raise {
  resolvents_sem_c.set(@pair.new_definition(@term_syntax.parse_term("(resolvents_sem : (((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool), (Form) -> Bool, List[(Form) -> Bool]) -> List[(Form) -> Bool])((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (cl : (Form) -> Bool), (cls : List[(Form) -> Bool])) == list_of_set(allresolvents_sem(M, {cl}, set_of_list(cls)))")))
}

///|
let resolvents_sem_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("resolvents_sem")

///|
/// `resolvents_sem`
pub fn resolvents_sem() -> @kernel.Thm {
  resolvents_sem_c.get()
}

///|
/// ISARESOLVENT_SEM_CLAUSE
fn step_10() -> Unit raise {
  let t49 = @meson.meson_tac(@list.List([isaresolvent_sem(), @given.isaresolvent_clause()]))
  isaresolvent_sem_clause_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : (Form) -> Bool, ∀ q : (Form) -> Bool, ∀ r : (Form) -> Bool, clause(p) && clause(q) && isaresolvent_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), r, (p, q)) → clause(r)"), t49))
}

///|
let isaresolvent_sem_clause_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ISARESOLVENT_SEM_CLAUSE")

///|
/// `ISARESOLVENT_SEM_CLAUSE`
pub fn isaresolvent_sem_clause() -> @kernel.Thm {
  isaresolvent_sem_clause_c.get()
}

///|
/// ALLRESOLVENTS_SEM_CLAUSE
fn step_11() -> Unit raise {
  let t50 = @meson.meson_tac(@list.List([isaresolvent_sem_clause()]))
  let t51 = @tactics.then_tac(@simp.rewrite_tac(@list.List([allresolvents_sem(), @sets.in_elim_thm()])), t50)
  allresolvents_sem_clause_c.set(@tactics.prove(@term_syntax.parse_term("(∀ c : (Form) -> Bool, IN(c, (s : ((Form) -> Bool) -> Bool)) → clause(c)) && (∀ c : (Form) -> Bool, IN(c, (t : ((Form) -> Bool) -> Bool)) → clause(c)) → (∀ c : (Form) -> Bool, IN(c, allresolvents_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), s, t)) → clause(c))"), t51))
}

///|
let allresolvents_sem_clause_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ALLRESOLVENTS_SEM_CLAUSE")

///|
/// `ALLRESOLVENTS_SEM_CLAUSE`
pub fn allresolvents_sem_clause() -> @kernel.Thm {
  allresolvents_sem_clause_c.get()
}

///|
/// ISARESOLVENT_SEM_FINITE
fn step_12() -> Unit raise {
  let t55 = @simp.simp_tac(@list.List([@sets.subset(), @sets.in_elim_thm(), isaresolvent_sem()]))
  let t54 = @simp.asm_simp_tac(@list.List([@given.isaresolvent_finite()]))
  let t53 = @tactics.exists_tac(@term_syntax.parse_term("{(c : (Form) -> Bool) | isaresolvent(c, ((c1 : (Form) -> Bool), (c2 : (Form) -> Bool)))}"))
  let t52 = @tactics.match_mp_tac(@sets.finite_subset())
  let t56 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t52), t53), t54), t55)
  isaresolvent_sem_finite_c.set(@tactics.prove(@term_syntax.parse_term("∀ c1 : (Form) -> Bool, ∀ c2 : (Form) -> Bool, clause(c1) && clause(c2) → FINITE({(c : (Form) -> Bool) | isaresolvent_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), c, (c1, c2))})"), t56))
}

///|
let isaresolvent_sem_finite_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ISARESOLVENT_SEM_FINITE")

///|
/// `ISARESOLVENT_SEM_FINITE`
pub fn isaresolvent_sem_finite() -> @kernel.Thm {
  isaresolvent_sem_finite_c.get()
}

///|
/// ALLRESOLVENTS_SEM_FINITE
fn step_13() -> Unit raise {
  let t61 = @meson.meson_tac(@list.List([]))
  let t60 = @simp.simp_tac(@list.List([@sets.subset(), @sets.in_elim_thm(), isaresolvent_sem(), allresolvents_sem(), @given.allresolvents()]))
  let t59 = @simp.asm_simp_tac(@list.List([@given.allresolvents_finite()]))
  let t58 = @tactics.exists_tac(@term_syntax.parse_term("allresolvents((s : ((Form) -> Bool) -> Bool), (t : ((Form) -> Bool) -> Bool))"))
  let t57 = @tactics.match_mp_tac(@sets.finite_subset())
  let t62 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t57), t58), t59), t60), t61)
  allresolvents_sem_finite_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : ((Form) -> Bool) -> Bool, ∀ t : ((Form) -> Bool) -> Bool, FINITE(s) && FINITE(t) && (∀ c : (Form) -> Bool, IN(c, s) → clause(c)) && (∀ c : (Form) -> Bool, IN(c, t) → clause(c)) → FINITE(allresolvents_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), s, t))"), t62))
}

///|
let allresolvents_sem_finite_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ALLRESOLVENTS_SEM_FINITE")

///|
/// `ALLRESOLVENTS_SEM_FINITE`
pub fn allresolvents_sem_finite() -> @kernel.Thm {
  allresolvents_sem_finite_c.get()
}

///|
/// step_sem
fn step_14() -> Unit raise {
  step_sem_c.set(@pair.new_definition(@term_syntax.parse_term("(step_sem : (((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool), (List[(Form) -> Bool], List[(Form) -> Bool])) -> (List[(Form) -> Bool], List[(Form) -> Bool]))((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))) == (if unused == NIL { (used, unused) } else { LET((new : List[(Form) -> Bool]) => LET_END((insert(HD(unused), used), ITLIST(incorporate(HD(unused)), new, TL(unused)))), resolvents_sem(M, HD(unused), CONS(HD(unused), used))) })")))
}

///|
let step_sem_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("step_sem")

///|
/// `step_sem`
pub fn step_sem() -> @kernel.Thm {
  step_sem_c.get()
}

///|
/// STEP_SEM
fn step_15() -> Unit raise {
  let t67 = @simp.rewrite_tac(@list.List([@lists.not_cons_nil(), @lists.hd(), @lists.tl()]))
  let t66 = @simp.gen_rewrite_tac(fn(x63 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s64 = @equal.land_conv(x63)
    fn(x65 : @kernel.Term) -> @kernel.Thm raise {
      s64(x65)
    }
  }, @list.List([step_sem()]))
  let t68 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t66), t67)
  step_sem_v1_c.set(@tactics.prove(@term_syntax.parse_term("step_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), ((used : List[(Form) -> Bool]), NIL)) == (used, NIL) && step_sem(M, (used, CONS((cl : (Form) -> Bool), (cls : List[(Form) -> Bool])))) == LET((new : List[(Form) -> Bool]) => LET_END((insert(cl, used), ITLIST(incorporate(cl), new, cls))), resolvents_sem(M, cl, CONS(cl, used)))"), t68))
}

///|
let step_sem_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("STEP_SEM")

///|
/// `STEP_SEM`
pub fn step_sem_v1() -> @kernel.Thm {
  step_sem_v1_c.get()
}

///|
/// given_sem
fn step_16() -> Unit raise {
  let t69 = @term_syntax.parse_term("(given_sem : (((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool), Num, (List[(Form) -> Bool], List[(Form) -> Bool])) -> (List[(Form) -> Bool], List[(Form) -> Bool]))((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), 0, (p : (List[(Form) -> Bool], List[(Form) -> Bool]))) == p && given_sem(M, SUC((n : Num)), p) == step_sem(M, given_sem(M, n, p))")
  given_sem_c.set(@recursion.new_recursive_definition(@nums.num_recursion())(t69))
}

///|
let given_sem_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("given_sem")

///|
/// `given_sem`
pub fn given_sem() -> @kernel.Thm {
  given_sem_c.get()
}

///|
/// Used_SEM
fn step_17() -> Unit raise {
  used_sem_c.set(@pair.new_definition(@term_syntax.parse_term("(Used_SEM : (((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool), (List[(Form) -> Bool], List[(Form) -> Bool]), Num, (Form) -> Bool) -> Bool)((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (init : (List[(Form) -> Bool], List[(Form) -> Bool])), (n : Num)) == set_of_list(FST(given_sem(M, n, init)))")))
}

///|
let used_sem_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("Used_SEM")

///|
/// `Used_SEM`
pub fn used_sem() -> @kernel.Thm {
  used_sem_c.get()
}

///|
/// Unused_SEM
fn step_18() -> Unit raise {
  unused_sem_c.set(@pair.new_definition(@term_syntax.parse_term("(Unused_SEM : (((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool), (List[(Form) -> Bool], List[(Form) -> Bool]), Num, (Form) -> Bool) -> Bool)((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (init : (List[(Form) -> Bool], List[(Form) -> Bool])), (n : Num)) == set_of_list(SND(given_sem(M, n, init)))")))
}

///|
let unused_sem_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("Unused_SEM")

///|
/// `Unused_SEM`
pub fn unused_sem() -> @kernel.Thm {
  unused_sem_c.get()
}

///|
/// Sub_SEM
fn step_19() -> Unit raise {
  let t70 = @term_syntax.parse_term("(Sub_SEM : (((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool), (List[(Form) -> Bool], List[(Form) -> Bool]), Num, (Form) -> Bool) -> Bool)((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (init : (List[(Form) -> Bool], List[(Form) -> Bool])), 0) == {} && Sub_SEM(M, init, SUC((n : Num))) == (if SND(given_sem(M, n, init)) == NIL { Sub_SEM(M, init, n) } else { INSERT(HD(SND(given_sem(M, n, init))), Sub_SEM(M, init, n)) })")
  sub_sem_c.set(@recursion.new_recursive_definition(@nums.num_recursion())(t70))
}

///|
let sub_sem_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("Sub_SEM")

///|
/// `Sub_SEM`
pub fn sub_sem() -> @kernel.Thm {
  sub_sem_c.get()
}

///|
/// ALLNTRESOLVENTS_SEM_STEP
fn step_20() -> Unit raise {
  let t73 = @meson.meson_tac(@list.List([@given.nontautologous_subsumes()]))
  let t72 = @simp.rewrite_tac(@list.List([@given.subsumes_v1(), allntresolvents_sem(), @sets.in_elim_thm(), @sets.in_union()]))
  let t71 = @simp.asm_rewrite_tac(@list.List([]))
  let t74 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.mp_tac(allresolvents_sem_step())), t71), t72), t73)
  allntresolvents_sem_step_c.set(@tactics.prove(@term_syntax.parse_term("(∀ c : (Form) -> Bool, IN(c, (B : ((Form) -> Bool) -> Bool)) → clause(c)) && (∀ c : (Form) -> Bool, IN(c, (C : ((Form) -> Bool) -> Bool)) → clause(c)) → SUBSUMES(UNION(allntresolvents_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), B, UNION((A : ((Form) -> Bool) -> Bool), B)), allntresolvents_sem(M, C, UNION(A, UNION(B, C)))), allntresolvents_sem(M, UNION(B, C), UNION(A, UNION(B, C))))"), t74))
}

///|
let allntresolvents_sem_step_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ALLNTRESOLVENTS_SEM_STEP")

///|
/// `ALLNTRESOLVENTS_SEM_STEP`
pub fn allntresolvents_sem_step() -> @kernel.Thm {
  allntresolvents_sem_step_c.get()
}

///|
/// ALLNTRESOLVENTS_SEM_UNION
fn step_21() -> Unit raise {
  let t75 = @meson.meson_tac(@list.List([]))
  let t76 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), allntresolvents_sem(), allresolvents_sem(), @sets.in_elim_thm(), @sets.in_union()])), t75)
  allntresolvents_sem_union_c.set(@tactics.prove(@term_syntax.parse_term("allntresolvents_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), UNION((A : ((Form) -> Bool) -> Bool), (B : ((Form) -> Bool) -> Bool)), (C : ((Form) -> Bool) -> Bool)) == UNION(allntresolvents_sem(M, A, C), allntresolvents_sem(M, B, C)) && allntresolvents_sem(M, A, UNION(B, C)) == UNION(allntresolvents_sem(M, A, B), allntresolvents_sem(M, A, C))"), t76))
}

///|
let allntresolvents_sem_union_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ALLNTRESOLVENTS_SEM_UNION")

///|
/// `ALLNTRESOLVENTS_SEM_UNION`
pub fn allntresolvents_sem_union() -> @kernel.Thm {
  allntresolvents_sem_union_c.get()
}

///|
/// USED_SUB
fn step_22() -> Unit raise {
  let t87 = @sets.set_tac(@list.List([]))
  let t86 = @simp.asm_rewrite_tac(@list.List([]))
  let t85 = @simp.rewrite_tac(@list.List([@pair.fst(), @given.set_of_list_insert()]))
  let t84 = @tactics.conv_tac(@equal.once_depth_conv(@pair.let_conv))
  let t83 = @simp.asm_rewrite_tac(@list.List([]))
  let t82 = @simp.asm_rewrite_tac(@list.List([]))
  let t81 = @simp.pure_rewrite_tac(@list.List([step_sem()]))
  let t80 = @tactics.subst1_tac(@equal.sym(@bool.ispec(@term_syntax.parse_term("(ppp : (List[(Form) -> Bool], List[(Form) -> Bool]))"), @pair.pair())))
  let t79 = @simp.abbrev_tac(@term_syntax.parse_term("(ppp : (List[(Form) -> Bool], List[(Form) -> Bool])) == given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])))"))
  let t78 = @simp.rewrite_tac(@list.List([sub_sem(), given_sem(), @sets.union_empty()]))
  let t77 = @simp.rewrite_tac(@list.List([used_sem(), unused_sem()]))
  let t88 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), t77), @nums.induct_tac), t78), t79), t80), t81), t82), @class.cond_cases_tac), t83), t84), t85), t86), t87)
  used_sub_c.set(@tactics.prove(@term_syntax.parse_term("∀ used : List[(Form) -> Bool], ∀ unused : List[(Form) -> Bool], ∀ n : Num, Used_SEM((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (used, unused), n) == UNION(set_of_list(used), Sub_SEM(M, (used, unused), n))"), t88))
}

///|
let used_sub_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("USED_SUB")

///|
/// `USED_SUB`
pub fn used_sub() -> @kernel.Thm {
  used_sub_c.get()
}

///|
/// GIVEN_INVARIANT
fn step_23() -> Unit raise {
  let t89 = @sets.set_tac(@list.List([]))
  let lemma1 = @tactics.prove(@term_syntax.parse_term("INSERT((x : _), (s : (_) -> Bool)) == UNION(s, {x})"), t89)
  let t90 = @sets.set_tac(@list.List([]))
  let lemma2 = @tactics.prove(@term_syntax.parse_term("UNION(INSERT((x : _), (s : (_) -> Bool)), (t : (_) -> Bool)) == UNION(UNION(s, UNION(t, {x})), UNION(t, {x}))"), t90)
  let t91 = @sets.set_tac(@list.List([]))
  let _ = @tactics.prove(@term_syntax.parse_term("UNION((s : (_) -> Bool), (t : (_) -> Bool)) == UNION(UNION(s, t), t)"), t91)
  let t92 = @sets.set_tac(@list.List([]))
  let lemma4 = @tactics.prove(@term_syntax.parse_term("UNION((s : (_) -> Bool), {(x : _)}) == UNION(INSERT(x, s), {x})"), t92)
  let t93 = @sets.set_tac(@list.List([]))
  let lemma5 = @tactics.prove(@term_syntax.parse_term("UNION(INSERT((h : _), (s : (_) -> Bool)), (t : (_) -> Bool)) == UNION(UNION(s, t), {h})"), t93)
  let t318 = @simp.asm_simp_tac(@list.List([]))
  let t317 = @simp.rewrite_tac(@list.List([@given.subsumes_refl_v1()]))
  let t316 = @tactics.match_mp_tac(@given.subsumes_union())
  let t315 = @simp.gen_rewrite_tac(fn(x312 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s313 = @equal.rand_conv(x312)
    fn(x314 : @kernel.Term) -> @kernel.Thm raise {
      s313(x314)
    }
  }, @list.List([lemma1]))
  let t311 = @simp.once_rewrite_tac(@list.List([lemma5]))
  let t319 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.set_of_list()])), t311), t315), t316), t317), t318)
  let t310 = @simp.asm_simp_tac(@list.List([@given.subsumes_union(), @given.subsumes_refl_v1()]))
  let t320 = @tactics.then_tac(@simp.gen_rewrite_tac(fn(x307 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s308 = @equal.land_conv(x307)
    fn(x309 : @kernel.Term) -> @kernel.Thm raise {
      s308(x309)
    }
  }, @list.List([lemma4])), t310)
  let t306 = @meson.asm_meson_tac(@list.List([@sets.in_set_of_list()]))
  let t305 = @simp.asm_simp_tac(@list.List([]))
  let t304 = @tactics.repeat_tac(@tactics.strip_tac)
  let t321 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_insert(), @sets.not_in_empty(), @sets.in_union()])), t304), t305), t306), t320, t319])
  let t303 = @tactics.repeat_tac(@tactics.conj_tac)
  let t302 = @tactics.exists_tac(@term_syntax.parse_term("UNION(set_of_list(CONS((h : (Form) -> Bool), ITLIST(incorporate((cl : (Form) -> Bool)), (t : List[(Form) -> Bool]), (cls : List[(Form) -> Bool])))), {cl})"))
  let t301 = @tactics.match_mp_tac(@given.subsumes_trans_v1())
  let t300 = @simp.asm_rewrite_tac(@list.List([@sets.in_set_of_list()]))
  let t299 = @simp.asm_rewrite_tac(@list.List([]))
  let t298 = @list.List([@simp.asm_simp_tac(@list.List([@equal.gsym(@sets.in_set_of_list())])), @tactics.all_tac])
  let t295 = @term_syntax.parse_term("ITLIST(incorporate((cl : (Form) -> Bool)), (t : List[(Form) -> Bool]), (cls : List[(Form) -> Bool]))")
  let t296 = @term_syntax.parse_term("(h : (Form) -> Bool)")
  let t297 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(cl : (Form) -> Bool)"), t296, t295]), @given.incorporate_v1()))
  let t293 = @meson.asm_meson_tac(@list.List([]))
  let t292 = @simp.rewrite_tac(@list.List([@sets.in_union(), @sets.not_in_empty(), @sets.in_insert(), @sets.in_elim_thm(), @sets.in_set_of_list()]))
  let t291 = @simp.asm_simp_tac(@list.List([@given.subsumes_union(), @given.subsumes_refl_v1()]))
  let t290 = @tactics.exists_tac(@term_syntax.parse_term("UNION(set_of_list(ITLIST(incorporate((cl : (Form) -> Bool)), (t : List[(Form) -> Bool]), (cls : List[(Form) -> Bool]))), {cl})"))
  let t289 = @tactics.match_mp_tac(@given.subsumes_trans_v1())
  let t288 = @simp.asm_rewrite_tac(@list.List([@sets.in_set_of_list()]))
  let t287 = @simp.asm_rewrite_tac(@list.List([]))
  let t286 = @list.List([@simp.asm_simp_tac(@list.List([@equal.gsym(@sets.in_set_of_list())])), @tactics.all_tac])
  let t284 = @term_syntax.parse_term("ITLIST(incorporate((cl : (Form) -> Bool)), (t : List[(Form) -> Bool]), (cls : List[(Form) -> Bool]))")
  let t285 = @term_syntax.parse_term("(h : (Form) -> Bool)")
  let t294 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(cl : (Form) -> Bool)"), t285, t284]), @given.incorporate_v1())), @tactics.ants_tac), t286), t287), @tactics.strip_tac), t288), t289), t290), t291), t292), t293), @tactics.all_tac])
  let t283 = @simp.asm_simp_tac(@list.List([]))
  let t282 = @class.asm_cases_tac(@term_syntax.parse_term("tautologous((h : (Form) -> Bool))"))
  let t280 = @meson.asm_meson_tac(@list.List([]))
  let t279 = @simp.rewrite_tac(@list.List([@sets.set_of_list(), @sets.in_insert()]))
  let t278 = @tactics.undisch_tac(@term_syntax.parse_term("∀ c : (Form) -> Bool, IN(c, set_of_list(CONS((cl : (Form) -> Bool), (cls : List[(Form) -> Bool])))) → clause(c)"))
  let t281 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.set_of_list(), @given.subsumes_v1(), @sets.not_in_empty()])), t278), t279), t280), @tactics.all_tac])
  let t277 = @simp.rewrite_tac(@list.List([@lists.itlist(), @lists.mem(), @lists.filter()]))
  let t275 = @term_syntax.parse_term("(added : List[(Form) -> Bool])")
  let t276 = @tactics.spec_tac(@term_syntax.parse_term("(new : List[(Form) -> Bool])"), t275)
  let t274 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((b : Bool) → (a : Bool) && (c : Bool)) → a → b → c")))
  let t273 = @tactics.undisch_tac(@term_syntax.parse_term("∀ c : (Form) -> Bool, IN(c, set_of_list(ITLIST(incorporate((cl : (Form) -> Bool)), (new : List[(Form) -> Bool]), (cls : List[(Form) -> Bool])))) → clause(c)"))
  let t272 = @tactics.undisch_tac(@term_syntax.parse_term("∀ c : (Form) -> Bool, MEM(c, (new : List[(Form) -> Bool])) → clause(c)"))
  let t270 = @simp.rewrite_tac(@list.List([@equal.gsym(lemma1)]))
  let t269 = @simp.rewrite_tac(@list.List([@sets.extension(), allntresolvents_sem(), @sets.in_elim_thm(), @sets.set_of_list()]))
  let t267 = @meson.asm_meson_tac(@list.List([]))
  let t266 = @simp.asm_simp_tac(@list.List([@sets.in_insert(), @sets.not_in_empty()]))
  let t265 = @simp.simp_tac(@list.List([@sets.finite_rules(), @sets.finite_set_of_list()]))
  let t264 = @tactics.match_mp_tac(allresolvents_sem_finite())
  let t263 = @tactics.match_mp_tac(@sets.set_of_list_of_set())
  let t268 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.set_of_list()])), t263), t264), t265), t266), t267), @tactics.all_tac])
  let t262 = @tactics.subgoal_then(@term_syntax.parse_term("set_of_list(list_of_set(allresolvents_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), {(cl : (Form) -> Bool)}, set_of_list(CONS(cl, (used0 : List[(Form) -> Bool])))))) == allresolvents_sem(M, {cl}, set_of_list(CONS(cl, used0)))"), fn(x259 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s260 = @tactics.subst1_tac(x259)
    fn(x261 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s260(x261)
    }
  })
  let t258 = @simp.rewrite_tac(@list.List([resolvents_sem()]))
  let t257 = @fol.expand_tac("new")
  let t271 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@given.set_of_list_filter()])), t257), t258), t262), t268), t269), t270), @tactics.all_tac])
  let t256 = @tactics.subgoal_then(@term_syntax.parse_term("allntresolvents_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), {(cl : (Form) -> Bool)}, UNION(set_of_list((used0 : List[(Form) -> Bool])), {cl})) == set_of_list(FILTER((c : (Form) -> Bool) => !tautologous(c), (new : List[(Form) -> Bool])))"), fn(x253 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s254 = @tactics.subst1_tac(x253)
    fn(x255 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s254(x255)
    }
  })
  let t251 = @simp.rewrite_tac(@list.List([used_sub()]))
  let t250 = @simp.rewrite_tac(@list.List([@equal.gsym(used_sem())]))
  let t252 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@fol.expand_tac, @list.List(["sub0", "used0", "ppp"])), t250), t251), @tactics.all_tac])
  let t249 = @tactics.subgoal_then(@term_syntax.parse_term("UNION(set_of_list((used : List[(Form) -> Bool])), (sub0 : ((Form) -> Bool) -> Bool)) == set_of_list((used0 : List[(Form) -> Bool]))"), fn(x246 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s247 = @tactics.subst1_tac(x246)
    fn(x248 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s247(x248)
    }
  })
  let t245 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.union_assoc())]))
  let t243 = @simp.asm_rewrite_tac(@list.List([@sets.in_set_of_list()]))
  let t242 = @simp.asm_simp_tac(@list.List([]))
  let t241 = @tactics.exists_tac(@term_syntax.parse_term("set_of_list(ITLIST(incorporate((cl : (Form) -> Bool)), (t : List[(Form) -> Bool]), (cls : List[(Form) -> Bool])))"))
  let t240 = @tactics.match_mp_tac(@given.subsumes_trans_v1())
  let t239 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x235 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s236 = @tactics.assume_tac(x235)
    fn(x237 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s236(x237)
    }
  }, fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  }))
  let t234 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x228 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s229 = @tactics.assume_tac(x228)
    fn(x230 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s229(x230)
    }
  }, fn(x231 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s232 = @tactics.mp_tac(x231)
    fn(x233 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s232(x233)
    }
  }))
  let t227 = @simp.simp_tac(@list.List([@sets.in_set_of_list()]))
  let t226 = @list.List([@simp.asm_simp_tac(@list.List([@equal.gsym(@sets.in_set_of_list())])), @tactics.all_tac])
  let t223 = @term_syntax.parse_term("ITLIST(incorporate((cl : (Form) -> Bool)), (t : List[(Form) -> Bool]), (cls : List[(Form) -> Bool]))")
  let t224 = @term_syntax.parse_term("(h : (Form) -> Bool)")
  let t225 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(cl : (Form) -> Bool)"), t224, t223]), @given.incorporate_v1()))
  let t221 = @meson.asm_meson_tac(@list.List([]))
  let t220 = @simp.rewrite_tac(@list.List([@sets.set_of_list(), @sets.in_insert()]))
  let t222 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("∀ c : (Form) -> Bool, IN(c, set_of_list(CONS((cl : (Form) -> Bool), (cls : List[(Form) -> Bool])))) → clause(c)")), t220), t221), @tactics.all_tac])
  let t219 = @simp.rewrite_tac(@list.List([@lists.itlist(), @lists.mem(), @given.subsumes_refl_v1()]))
  let t217 = @term_syntax.parse_term("(added : List[(Form) -> Bool])")
  let t218 = @tactics.spec_tac(@term_syntax.parse_term("(new : List[(Form) -> Bool])"), t217)
  let t216 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((b : Bool) → (a : Bool) && (c : Bool)) → a → b → c")))
  let t215 = @tactics.undisch_tac(@term_syntax.parse_term("∀ c : (Form) -> Bool, IN(c, set_of_list(ITLIST(incorporate((cl : (Form) -> Bool)), (new : List[(Form) -> Bool]), (cls : List[(Form) -> Bool])))) → clause(c)"))
  let t214 = @tactics.undisch_tac(@term_syntax.parse_term("∀ c : (Form) -> Bool, MEM(c, (new : List[(Form) -> Bool])) → clause(c)"))
  let t213 = @simp.rewrite_tac(@list.List([@given.subsumes_refl_v1()]))
  let t212 = @tactics.match_mp_tac(@given.subsumes_union())
  let t211 = @simp.once_rewrite_tac(@list.List([lemma1]))
  let t210 = @simp.rewrite_tac(@list.List([@sets.set_of_list()]))
  let t209 = @simp.rewrite_tac(@list.List([@given.subsumes_refl_v1()]))
  let t208 = @tactics.match_mp_tac(@given.subsumes_union())
  let t206 = @meson.asm_meson_tac(@list.List([]))
  let t207 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_union(), @sets.in_insert()])), t206), @tactics.all_tac])
  let t205 = @simp.asm_rewrite_tac(@list.List([]))
  let t204 = @tactics.exists_tac(@term_syntax.parse_term("UNION((sub0 : ((Form) -> Bool) -> Bool), set_of_list(CONS((cl : (Form) -> Bool), (cls : List[(Form) -> Bool]))))"))
  let t203 = @tactics.match_mp_tac(@given.subsumes_trans_v1())
  let t244 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(lemma1)])), t203), t204), t205), @tactics.conj_tac), t207), t208), t209), t210), t211), t212), t213), t214), t215), t216), t218), @lists.list_induct_tac), t219), t222), @tactics.disch_tac), t225), @tactics.ants_tac), t226), t227), t234), t239), t240), t241), t242), t243), @tactics.all_tac])
  let t202 = @tactics.match_mp_tac(@given.subsumes_union())
  let t201 = @simp.gen_rewrite_tac(fn(x198 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s199 = @equal.land_conv(x198)
    fn(x200 : @kernel.Term) -> @kernel.Thm raise {
      s199(x200)
    }
  }, @list.List([lemma2]))
  let t195 = @simp.asm_simp_tac(@list.List([@sets.in_insert(), @sets.not_in_empty()]))
  let t194 = @tactics.match_mp_tac(allntresolvents_sem_step())
  let t196 = @tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x193 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x187 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s188 = @equal.rand_conv(x187)
      fn(x189 : @kernel.Term) -> @kernel.Thm raise {
        s188(x189)
      }
    })((fn(x190 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s191 = @equal.once_depth_conv(x190)
      fn(x192 : @kernel.Term) -> @kernel.Thm raise {
        s191(x192)
      }
    })(x193))
  }, @list.List([lemma1])), t194), t195)
  let t186 = @meson.asm_meson_tac(@list.List([]))
  let t197 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_union(), @sets.in_insert(), @sets.not_in_empty()])), t186), @tactics.all_tac, t196])
  let t185 = @tactics.repeat_tac(@tactics.conj_tac)
  let t184 = @tactics.exists_tac(@term_syntax.parse_term("UNION(allntresolvents_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (sub0 : ((Form) -> Bool) -> Bool), UNION(set_of_list((used : List[(Form) -> Bool])), sub0)), allntresolvents_sem(M, {(cl : (Form) -> Bool)}, UNION(set_of_list(used), UNION(sub0, {cl}))))"))
  let t183 = @tactics.match_mp_tac(@given.subsumes_trans_v1())
  let t181 = @meson.asm_meson_tac(@list.List([@given.incorporate_v1()]))
  let t179 = @meson.meson_tac(@list.List([]))
  let t178 = @simp.rewrite_tac(@list.List([@sets.in_set_of_list(), @lists.mem()]))
  let t180 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("∀ c : (Form) -> Bool, IN(c, set_of_list(CONS((cl : (Form) -> Bool), (cls : List[(Form) -> Bool])))) → clause(c)")), t178), t179), @tactics.all_tac])
  let t177 = @simp.rewrite_tac(@list.List([@lists.itlist(), @lists.mem()]))
  let t175 = @term_syntax.parse_term("(more : List[(Form) -> Bool])")
  let t176 = @tactics.spec_tac(@term_syntax.parse_term("(new : List[(Form) -> Bool])"), t175)
  let t174 = @tactics.undisch_tac(@term_syntax.parse_term("∀ c : (Form) -> Bool, MEM(c, (new : List[(Form) -> Bool])) → clause(c)"))
  let t182 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_set_of_list()])), t174), t176), @lists.list_induct_tac), t177), t180), t181), @tactics.all_tac])
  let t173 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(a : Bool) && (a → (b : Bool)) → a && b")))
  let t171 = @meson.asm_meson_tac(@list.List([]))
  let t170 = @simp.asm_simp_tac(@list.List([@sets.in_insert(), @sets.not_in_empty()]))
  let t168 = @tactics.match_mp_tac(allresolvents_sem_clause())
  let t167 = @simp.simp_tac(@list.List([@sets.finite_rules(), @sets.finite_set_of_list()]))
  let t166 = @tactics.match_mp_tac(allresolvents_sem_finite())
  let t169 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.mem_list_of_set()), t166), t167), t168])
  let t165 = @tactics.subgoal_then(@term_syntax.parse_term("∀ c : (Form) -> Bool, MEM(c, list_of_set(allresolvents_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), {(cl : (Form) -> Bool)}, INSERT(cl, set_of_list((used0 : List[(Form) -> Bool])))))) == IN(c, allresolvents_sem(M, {cl}, INSERT(cl, set_of_list(used0))))"), fn(x163 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x163
    @simp.rewrite_tac(@list.List([th]))
  })
  let t162 = @simp.rewrite_tac(@list.List([resolvents_sem(), @sets.set_of_list()]))
  let t172 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@fol.expand_tac("new"), t162), t165), t169), t170), t171), @tactics.all_tac])
  let t161 = @tactics.subgoal_then(@term_syntax.parse_term("∀ c : (Form) -> Bool, MEM(c, (new : List[(Form) -> Bool])) → clause(c)"), fn(x158 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s159 = @tactics.assume_tac(x158)
    fn(x160 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s159(x160)
    }
  })
  let t156 = @meson.asm_meson_tac(@list.List([]))
  let t157 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.set_of_list(), @sets.in_insert()])), t156), @tactics.all_tac])
  let t155 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(b : Bool) && (a : Bool) && (c : Bool) → a && b && c")))
  let t153 = @meson.asm_meson_tac(@list.List([]))
  let t152 = @simp.rewrite_tac(@list.List([@sets.set_of_list(), @sets.in_insert()]))
  let t151 = @simp.asm_rewrite_tac(@list.List([]))
  let t154 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@given.insert_def()]))), @class.cond_cases_tac), t151), t152), t153), @tactics.all_tac])
  let t149 = @meson.meson_tac(@list.List([]))
  let t148 = @simp.rewrite_tac(@list.List([@sets.set_of_list(), @sets.in_insert()]))
  let t150 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("∀ c : (Form) -> Bool, IN(c, set_of_list(CONS((cl : (Form) -> Bool), (cls : List[(Form) -> Bool])))) → clause(c)")), t148), t149), @tactics.all_tac])
  let t147 = @tactics.subgoal_then(@term_syntax.parse_term("clause((cl : (Form) -> Bool))"), fn(x144 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s145 = @tactics.assume_tac(x144)
    fn(x146 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s145(x146)
    }
  })
  let t143 = @simp.rewrite_tac(@list.List([@pair.fst(), @pair.snd()]))
  let t142 = @tactics.conv_tac(@equal.once_depth_conv(@pair.let_conv))
  let t141 = @simp.rewrite_tac(@list.List([@lists.not_cons_nil(), @lists.hd(), @lists.tl()]))
  let t139 = @tactics.x_choose_then(@term_syntax.parse_term("(cls : List[(Form) -> Bool])"))(fn(x136 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s137 = @tactics.subst_all_tac(x136)
    fn(x138 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s137(x138)
    }
  })
  let t140 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(cl : (Form) -> Bool)"))(t139))
  let t134 = @simp.asm_rewrite_tac(@list.List([@sets.set_of_list(), @sets.not_in_empty()]))
  let t135 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([])), t134), @tactics.all_tac])
  let t132 = @bool.ispec(@term_syntax.parse_term("(unused0 : List[(Form) -> Bool])"), @lists.list_cases())
  let t133 = @tactics.disj_cases_then2(fn(x126 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s127 = @tactics.subst_all_tac(x126)
    fn(x128 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s127(x128)
    }
  }, fn(x129 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s130 = @tactics.mp_tac(x129)
    fn(x131 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s130(x131)
    }
  })(t132)
  let t125 = @simp.rewrite_tac(@list.List([step_sem()]))
  let t124 = @simp.abbrev_tac(@term_syntax.parse_term("(sub0 : ((Form) -> Bool) -> Bool) == Sub_SEM((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])), (n : Num))"))
  let t123 = @simp.rewrite_tac(@list.List([@pair.fst(), @pair.snd()]))
  let t122 = @simp.abbrev_tac(@term_syntax.parse_term("(unused0 : List[(Form) -> Bool]) == SND((ppp : (List[(Form) -> Bool], List[(Form) -> Bool])))"))
  let t121 = @simp.abbrev_tac(@term_syntax.parse_term("(used0 : List[(Form) -> Bool]) == FST((ppp : (List[(Form) -> Bool], List[(Form) -> Bool])))"))
  let t120 = @tactics.subst1_tac(@equal.sym(@bool.ispec(@term_syntax.parse_term("(ppp : (List[(Form) -> Bool], List[(Form) -> Bool]))"), @pair.pair())))
  let t119 = @simp.abbrev_tac(@term_syntax.parse_term("(ppp : (List[(Form) -> Bool], List[(Form) -> Bool])) == given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])))"))
  let t118 = @simp.rewrite_tac(@list.List([sub_sem(), unused_sem(), used_sem(), given_sem()]))
  let t117 = @tactics.first_assum(fn(x116 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x114 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x109 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s110 = @tactics.undisch_tac(x109)
        fn(x111 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s110(x111)
        }
      })(((x113 : @kernel.Term) => @lib.check(fn(x112 : @kernel.Term) -> Bool raise {
        @basics.is_conj(x112)
      }, x113))(x114))
    })((fn(x115 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x115)
    })(x116))
  })
  let t105 = @simp.simp_tac(@list.List([@sets.subset(), allntresolvents_sem(), @sets.in_elim_thm()]))
  let t104 = @simp.rewrite_tac(@list.List([@given.subsumes_refl_v1()]))
  let t103 = @tactics.exists_tac(@term_syntax.parse_term("allntresolvents_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), {}, set_of_list((used : List[(Form) -> Bool])))"))
  let t106 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@given.subsumes_subset()), t103), t104), t105)
  let t101 = @simp.rewrite_tac(@list.List([@given.subsumes_v1(), @sets.not_in_empty()]))
  let t102 = @list.List([@simp.rewrite_tac(@list.List([allresolvents_sem(), @sets.extension(), @sets.in_elim_thm(), @sets.not_in_empty()])), t101])
  let t107 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("allresolvents_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), {}, set_of_list((used : List[(Form) -> Bool]))) == {}"), fn(x98 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s99 = @tactics.subst1_tac(x98)
    fn(x100 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s99(x100)
    }
  }), t102), t106])
  let t97 = @simp.asm_rewrite_tac(@list.List([unused_sem(), given_sem(), used_sem(), @sets.in_set_of_list()]))
  let t96 = @tactics.exists_tac(@term_syntax.parse_term("allresolvents_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), {}, Used_SEM(M, ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])), 0))"))
  let t95 = @tactics.match_mp_tac(@given.subsumes_trans_v1())
  let t94 = @simp.asm_rewrite_tac(@list.List([unused_sem(), given_sem(), used_sem(), @sets.in_set_of_list(), @sets.not_in_empty()]))
  let t108 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([sub_sem(), @sets.union_empty()])), t94), t95), t96), t97), @tactics.conj_tac), t107), @tactics.all_tac])
  let t322 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), @nums.induct_tac), t108), t117), t118), t119), t120), t121), t122), t123), t124), @tactics.strip_tac), t125), t133), t135), t140), t141), @pair.let_tac), t142), t143), t147), t150), @tactics.conj_tac), t154), t155), @tactics.conj_tac), t157), t161), t172), t173), @tactics.conj_tac), t182), @tactics.disch_tac), t183), t184), t185), t197), t201), t202), @tactics.conj_tac), t244), t245), t249), t252), t256), t271), t272), t273), t274), t276), @lists.list_induct_tac), t277), t281), @tactics.disch_tac), t282), t283), t294), t297), @tactics.ants_tac), t298), t299), @tactics.strip_tac), t300), t301), t302), t303), t321)
  given_invariant_c.set(@tactics.prove(@term_syntax.parse_term("∀ used : List[(Form) -> Bool], ∀ unused : List[(Form) -> Bool], (∀ c : (Form) -> Bool, MEM(c, used) → clause(c)) && (∀ c : (Form) -> Bool, MEM(c, unused) → clause(c)) → (∀ n : Num, (∀ c : (Form) -> Bool, IN(c, Used_SEM((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (used, unused), n)) → clause(c)) && (∀ c : (Form) -> Bool, IN(c, Unused_SEM(M, (used, unused), n)) → clause(c)) && (∀ c : (Form) -> Bool, IN(c, Sub_SEM(M, (used, unused), n)) → clause(c)) && SUBSUMES(UNION(Sub_SEM(M, (used, unused), n), Unused_SEM(M, (used, unused), n)), allntresolvents_sem(M, Sub_SEM(M, (used, unused), n), UNION(set_of_list(used), Sub_SEM(M, (used, unused), n)))))"), t322))
}

///|
let given_invariant_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GIVEN_INVARIANT")

///|
/// `GIVEN_INVARIANT`
pub fn given_invariant() -> @kernel.Thm {
  given_invariant_c.get()
}

///|
/// SUB_MONO_SUBSET
fn step_24() -> Unit raise {
  let t332 = @meson.asm_meson_tac(@list.List([@sets.subset_trans(), @sets.subset(), @sets.in_insert()]))
  let t331 = @simp.asm_rewrite_tac(@list.List([]))
  let t330 = @simp.rewrite_tac(@list.List([sub_sem()]))
  let t329 = @simp.rewrite_tac(@list.List([@arith.add_clauses(), @sets.subset_refl()]))
  let t327 = @term_syntax.parse_term("(d : Num)")
  let t328 = @tactics.spec_tac(@term_syntax.parse_term("(d : Num)"), t327)
  let t326 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t324 = @tactics.x_gen_tac(@term_syntax.parse_term("(d : Num)"))
  let t323 = @simp.simp_tac(@list.List([@arith.le_exists(), @theorems.left_imp_exists_thm()]))
  let t333 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t323), t324), t326), t328), @nums.induct_tac), t329), t330), @class.cond_cases_tac), t331), t332)
  sub_mono_subset_c.set(@tactics.prove(@term_syntax.parse_term("∀ init : (List[(Form) -> Bool], List[(Form) -> Bool]), ∀ m : Num, ∀ n : Num, m <= n → SUBSET(Sub_SEM((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), init, m), Sub_SEM(M, init, n))"), t333))
}

///|
let sub_mono_subset_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SUB_MONO_SUBSET")

///|
/// `SUB_MONO_SUBSET`
pub fn sub_mono_subset() -> @kernel.Thm {
  sub_mono_subset_c.get()
}

///|
/// SUB_MONO
fn step_25() -> Unit raise {
  let t334 = @meson.meson_tac(@list.List([@given.subsumes_subset_refl(), sub_mono_subset()]))
  sub_mono_c.set(@tactics.prove(@term_syntax.parse_term("∀ init : (List[(Form) -> Bool], List[(Form) -> Bool]), ∀ m : Num, ∀ n : Num, m <= n → SUBSUMES(Sub_SEM((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), init, n), Sub_SEM(M, init, m))"), t334))
}

///|
let sub_mono_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SUB_MONO")

///|
/// `SUB_MONO`
pub fn sub_mono() -> @kernel.Thm {
  sub_mono_c.get()
}

///|
/// LENGTH_REPLACE
fn step_26() -> Unit raise {
  let t337 = @simp.asm_rewrite_tac(@list.List([@lists.length(), @arith.le_suc(), @arith.le_refl()]))
  let t336 = @simp.rewrite_tac(@list.List([@lists.length(), @arith.le_0()]))
  let t335 = @simp.rewrite_tac(@list.List([@given.replace()]))
  let t338 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @lists.list_induct_tac), t335), t336), @class.cond_cases_tac), t337)
  length_replace_c.set(@tactics.prove(@term_syntax.parse_term("∀ cl : (Form) -> Bool, ∀ current : List[(Form) -> Bool], LENGTH(current) <= LENGTH(replace(cl, current))"), t338))
}

///|
let length_replace_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LENGTH_REPLACE")

///|
/// `LENGTH_REPLACE`
pub fn length_replace() -> @kernel.Thm {
  length_replace_c.get()
}

///|
/// LENGTH_INCORPORATE
fn step_27() -> Unit raise {
  let t340 = @simp.rewrite_tac(@list.List([@arith.le_refl(), length_replace()]))
  let t339 = @simp.rewrite_tac(@list.List([@given.incorporate()]))
  let t341 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t339), @class.cond_cases_tac), t340)
  length_incorporate_c.set(@tactics.prove(@term_syntax.parse_term("∀ gcl : (Form) -> Bool, ∀ cl : (Form) -> Bool, ∀ current : List[(Form) -> Bool], LENGTH(current) <= LENGTH(incorporate(gcl, cl, current))"), t341))
}

///|
let length_incorporate_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LENGTH_INCORPORATE")

///|
/// `LENGTH_INCORPORATE`
pub fn length_incorporate() -> @kernel.Thm {
  length_incorporate_c.get()
}

///|
/// LENGTH_UNUSED_CHANGE
fn step_28() -> Unit raise {
  let t364 = @meson.asm_meson_tac(@list.List([length_incorporate(), @arith.le_trans()]))
  let t363 = @simp.rewrite_tac(@list.List([@lists.itlist(), @arith.le_refl()]))
  let t362 = @simp.rewrite_tac(@list.List([@lists.hd()]))
  let t360 = @term_syntax.parse_term("(k : List[(Form) -> Bool])")
  let t361 = @tactics.spec_tac(@term_syntax.parse_term("resolvents_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), HD(CONS((h : (Form) -> Bool), (t : List[(Form) -> Bool]))), CONS(HD(CONS(h, t)), FST(given_sem(M, (m : Num) + (n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))))"), t360)
  let t359 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(x : Num) <= (y : Num) → SUC(x) + (n : Num) <= SUC(y + n)")))
  let t358 = @simp.rewrite_tac(@list.List([@lists.not_cons_nil(), @lists.tl(), @lists.length()]))
  let t356 = @term_syntax.parse_term("(l : List[(Form) -> Bool])")
  let t357 = @tactics.spec_tac(@term_syntax.parse_term("SND(given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (m : Num) + (n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))"), t356)
  let t355 = @tactics.undisch_tac(@term_syntax.parse_term("!(SND(given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (m : Num) + (n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])))) == NIL)"))
  let t354 = @simp.asm_rewrite_tac(@list.List([]))
  let t353 = @tactics.exists_tac(@term_syntax.parse_term("LENGTH(SND(given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (m : Num) + (n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))) + n"))
  let t352 = @tactics.match_mp_tac(@arith.le_trans())
  let t351 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(m : Num) <= (n : Num) → m <= SUC(n)"))]))
  let t350 = @simp.rewrite_tac(@list.List([@pair.snd()]))
  let t349 = @tactics.conv_tac(@equal.once_depth_conv(@pair.let_conv))
  let t348 = @simp.pure_rewrite_tac(@list.List([step_sem()]))
  let t347 = @tactics.subst1_tac(@equal.sym(@bool.ispec(@term_syntax.parse_term("given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (m : Num) + (n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])))"), @pair.pair())))
  let t346 = @simp.rewrite_tac(@list.List([given_sem()]))
  let t345 = @simp.rewrite_tac(@list.List([@arith.add_clauses(), @arith.le_refl()]))
  let t343 = @term_syntax.parse_term("(unused : List[(Form) -> Bool])")
  let t344 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(used : List[(Form) -> Bool])"), t343]))
  let t365 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x342 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x342
  }, @list.List([@pair.forall_pair_thm()])), t344), @tactics.gen_tac), @nums.induct_tac), t345), t346), t347), t348), t349), @class.cond_cases_tac), t350), t351), t352), t353), t354), t355), t357), @lists.list_induct_tac), t358), t359), t361), t362), @lists.list_induct_tac), t363), t364)
  length_unused_change_c.set(@tactics.prove(@term_syntax.parse_term("∀ init : (List[(Form) -> Bool], List[(Form) -> Bool]), ∀ m : Num, ∀ n : Num, LENGTH(SND(given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), m, init))) <= LENGTH(SND(given_sem(M, m + n, init))) + n"), t365))
}

///|
let length_unused_change_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LENGTH_UNUSED_CHANGE")

///|
/// `LENGTH_UNUSED_CHANGE`
pub fn length_unused_change() -> @kernel.Thm {
  length_unused_change_c.get()
}

///|
/// LENGTH_UNUSED_ZERO
fn step_29() -> Unit raise {
  let t370 = @simp.asm_simp_tac(@list.List([]))
  let t369 = @simp.pure_rewrite_tac(@list.List([step_sem()]))
  let t368 = @tactics.subst1_tac(@equal.sym(@bool.ispec(@term_syntax.parse_term("given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (m : Num) + (n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])))"), @pair.pair())))
  let t367 = @simp.rewrite_tac(@list.List([given_sem()]))
  let t366 = @simp.simp_tac(@list.List([@arith.add_clauses()]))
  let t371 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), @tactics.gen_tac), @nums.induct_tac), t366), t367), t368), t369), t370)
  length_unused_zero_c.set(@tactics.prove(@term_syntax.parse_term("∀ used : List[(Form) -> Bool], ∀ unused : List[(Form) -> Bool], ∀ m : Num, ∀ n : Num, SND(given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), m, (used, unused))) == NIL → SND(given_sem(M, m + n, (used, unused))) == NIL"), t371))
}

///|
let length_unused_zero_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LENGTH_UNUSED_ZERO")

///|
/// `LENGTH_UNUSED_ZERO`
pub fn length_unused_zero() -> @kernel.Thm {
  length_unused_zero_c.get()
}

///|
/// REPLACE_SUBSUMES_SELF
fn step_30() -> Unit raise {
  let t374 = @simp.asm_rewrite_tac(@list.List([@lists.hd(), @lists.tl(), @lists.el(), @given.subsumes_refl(), @arith.lt_suc()]))
  let t373 = @simp.rewrite_tac(@list.List([@lists.el()]))
  let t372 = @simp.rewrite_tac(@list.List([@given.replace(), @lists.length(), @bool.conjunct1(@arith.lt())]))
  let t375 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @lists.list_induct_tac), t372), @nums.induct_tac), t373), @class.cond_cases_tac), t374)
  replace_subsumes_self_c.set(@tactics.prove(@term_syntax.parse_term("∀ cl : (Form) -> Bool, ∀ current : List[(Form) -> Bool], ∀ n : Num, n < LENGTH(current) → subsumes(EL(n, replace(cl, current)), EL(n, current))"), t375))
}

///|
let replace_subsumes_self_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REPLACE_SUBSUMES_SELF")

///|
/// `REPLACE_SUBSUMES_SELF`
pub fn replace_subsumes_self() -> @kernel.Thm {
  replace_subsumes_self_c.get()
}

///|
/// INCORPORATE_SUBSUMES_SELF
fn step_31() -> Unit raise {
  let t377 = @simp.rewrite_tac(@list.List([@given.subsumes_refl(), replace_subsumes_self()]))
  let t376 = @simp.rewrite_tac(@list.List([@given.incorporate()]))
  let t378 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t376), @class.cond_cases_tac), t377)
  incorporate_subsumes_self_c.set(@tactics.prove(@term_syntax.parse_term("∀ gcl : (Form) -> Bool, ∀ cl : (Form) -> Bool, ∀ current : List[(Form) -> Bool], ∀ n : Num, n < LENGTH(current) → subsumes(EL(n, incorporate(gcl, cl, current)), EL(n, current))"), t378))
}

///|
let incorporate_subsumes_self_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("INCORPORATE_SUBSUMES_SELF")

///|
/// `INCORPORATE_SUBSUMES_SELF`
pub fn incorporate_subsumes_self() -> @kernel.Thm {
  incorporate_subsumes_self_c.get()
}

///|
/// REPLACE_CLAUSE
fn step_32() -> Unit raise {
  let t381 = @meson.asm_meson_tac(@list.List([]))
  let t380 = @simp.rewrite_tac(@list.List([@lists.mem()]))
  let t379 = @simp.simp_tac(@list.List([@given.replace(), @lists.mem()]))
  let t382 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @lists.list_induct_tac), t379), @tactics.strip_tac), @tactics.gen_tac), @class.cond_cases_tac), t380), t381)
  replace_clause_c.set(@tactics.prove(@term_syntax.parse_term("∀ cl : (Form) -> Bool, ∀ current : List[(Form) -> Bool], (∀ c : (Form) -> Bool, MEM(c, current) → clause(c)) && clause(cl) → (∀ c : (Form) -> Bool, MEM(c, replace(cl, current)) → clause(c))"), t382))
}

///|
let replace_clause_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REPLACE_CLAUSE")

///|
/// `REPLACE_CLAUSE`
pub fn replace_clause() -> @kernel.Thm {
  replace_clause_c.get()
}

///|
/// INCORPORATE_CLAUSE
fn step_33() -> Unit raise {
  let t385 = @meson.asm_meson_tac(@list.List([replace_clause()]))
  let t384 = @simp.asm_rewrite_tac(@list.List([]))
  let t383 = @simp.rewrite_tac(@list.List([@given.incorporate()]))
  let t386 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), @tactics.gen_tac), t383), @class.cond_cases_tac), t384), t385)
  incorporate_clause_c.set(@tactics.prove(@term_syntax.parse_term("(∀ c : (Form) -> Bool, MEM(c, (current : List[(Form) -> Bool])) → clause(c)) && clause((cl : (Form) -> Bool)) → (∀ c : (Form) -> Bool, MEM(c, incorporate((gcl : (Form) -> Bool), cl, current)) → clause(c))"), t386))
}

///|
let incorporate_clause_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("INCORPORATE_CLAUSE")

///|
/// `INCORPORATE_CLAUSE`
pub fn incorporate_clause() -> @kernel.Thm {
  incorporate_clause_c.get()
}

///|
/// INCORPORATE_CLAUSE_EL
fn step_34() -> Unit raise {
  let t387 = @meson.meson_tac(@list.List([@lists.mem_el(), incorporate_clause(), length_incorporate(), @arith.lte_trans()]))
  incorporate_clause_el_c.set(@tactics.prove(@term_syntax.parse_term("(∀ c : (Form) -> Bool, MEM(c, (current : List[(Form) -> Bool])) → clause(c)) && clause((cl : (Form) -> Bool)) && (p : Num) < LENGTH(current) → clause(EL(p, incorporate((gcl : (Form) -> Bool), cl, current)))"), t387))
}

///|
let incorporate_clause_el_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("INCORPORATE_CLAUSE_EL")

///|
/// `INCORPORATE_CLAUSE_EL`
pub fn incorporate_clause_el() -> @kernel.Thm {
  incorporate_clause_el_c.get()
}

///|
/// UNUSED_SUBSUMES_SELF
fn step_35() -> Unit raise {
  let t505 = @meson.asm_meson_tac(@list.List([incorporate_clause()]))
  let t504 = @simp.asm_rewrite_tac(@list.List([]))
  let t503 = @tactics.repeat_tac(@tactics.strip_tac)
  let t502 = @simp.rewrite_tac(@list.List([@lists.itlist(), @lists.mem()]))
  let t501 = @tactics.pop_assum_list(fn(_ : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t499 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([@lists.mem()]))])
  let t498 = @tactics.subgoal_then(@term_syntax.parse_term("∀ current : List[(Form) -> Bool], ∀ gcl : (Form) -> Bool, ∀ new : List[(Form) -> Bool], (∀ c : (Form) -> Bool, MEM(c, current) → clause(c)) && (∀ c : (Form) -> Bool, MEM(c, new) → clause(c)) → (∀ c : (Form) -> Bool, MEM(c, ITLIST(incorporate(gcl), new, current)) → clause(c))"), @tactics.match_mp_tac)
  let t496 = @meson.asm_meson_tac(@list.List([@arith.le_trans(), length_incorporate()]))
  let t495 = @simp.rewrite_tac(@list.List([@lists.itlist(), @arith.le_refl()]))
  let t494 = @tactics.subgoal_then(@term_syntax.parse_term("∀ gcl : (Form) -> Bool, ∀ current : List[(Form) -> Bool], ∀ lis : List[(Form) -> Bool], LENGTH(current) <= LENGTH(ITLIST(incorporate(gcl), lis, current))"), fn(x492 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_4 = x492
    @meson.asm_meson_tac(@list.List([@arith.lte_trans(), th_4]))
  })
  let t497 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@meson.asm_meson_tac(@list.List([@lists.mem()])), @tactics.all_tac])), t494), @tactics.gen_tac), @tactics.gen_tac), @lists.list_induct_tac), t495), t496)])
  let t491 = @tactics.match_mp_tac(incorporate_clause_el())
  let t489 = @meson.asm_meson_tac(@list.List([length_incorporate(), @arith.lte_trans()]))
  let t488 = @simp.rewrite_tac(@list.List([@lists.itlist()]))
  let t486 = @term_syntax.parse_term("(k : List[(Form) -> Bool])")
  let t487 = @tactics.spec_tac(@term_syntax.parse_term("(t' : List[(Form) -> Bool])"), t486)
  let t485 = @tactics.undisch_tac(@term_syntax.parse_term("(p : Num) < LENGTH((t : List[(Form) -> Bool]))"))
  let t490 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(incorporate_subsumes_self()), t485), t487), @lists.list_induct_tac), t488), t489)])
  let t484 = @tactics.match_mp_tac(@simp.once_rewrite_rule(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) && (c : Bool) → (d : Bool)) == (a && b → c → d)"))]))(@given.subsumes_trans()))
  let t483 = @list.List([@meson.asm_meson_tac(@list.List([@lists.mem()])), @tactics.all_tac])
  let t482 = @simp.asm_rewrite_tac(@list.List([]))
  let t478 = @term_syntax.parse_term("(p : Num)")
  let t481 = @tactics.first_x_assum(fn(x480 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x475 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s476 = @tactics.mp_tac(x475)
      fn(x477 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s476(x477)
      }
    })(((x479 : @kernel.Thm) => @bool.spec(t478, x479))(x480))
  })
  let t474 = @tactics.repeat_tac(@tactics.strip_tac)
  let t473 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : Num)"))
  let t472 = @simp.rewrite_tac(@list.List([@lists.itlist(), @given.subsumes_refl()]))
  let t470 = @term_syntax.parse_term("(new : List[(Form) -> Bool])")
  let t471 = @tactics.spec_tac(@term_syntax.parse_term("(new : List[(Form) -> Bool])"), t470)
  let t468 = @term_syntax.parse_term("(p : Num)")
  let t469 = @tactics.spec_tac(@term_syntax.parse_term("(n : Num) + (k : Num)"), t468)
  let t467 = @tactics.undisch_tac(@term_syntax.parse_term("∀ c : (Form) -> Bool, MEM(c, (new : List[(Form) -> Bool])) → clause(c)"))
  let t466 = @simp.rewrite_tac(@list.List([@lists.length(), @arith.lt_suc()]))
  let t465 = @simp.rewrite_tac(@list.List([@lists.not_cons_nil(), @lists.el(), @lists.hd(), @lists.tl()]))
  let t463 = @term_syntax.parse_term("(l : List[(Form) -> Bool])")
  let t464 = @tactics.spec_tac(@term_syntax.parse_term("SND(given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (m : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))"), t463)
  let t462 = @tactics.undisch_tac(@term_syntax.parse_term("!(SND(given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (m : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])))) == NIL)"))
  let t460 = @simp.rewrite_tac(@list.List([@lists.mem(), @lists.hd()]))
  let t458 = @term_syntax.parse_term("(l : List[(Form) -> Bool])")
  let t459 = @tactics.spec_tac(@term_syntax.parse_term("SND(given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (m : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))"), t458)
  let t457 = @tactics.undisch_tac(@term_syntax.parse_term("!(SND(given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (m : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])))) == NIL)"))
  let t456 = @fol.expand_tac("gcl")
  let t455 = @simp.rewrite_tac(@list.List([unused_sem(), @sets.in_set_of_list()]))
  let t454 = @tactics.subgoal_then(@term_syntax.parse_term("IN((gcl : (Form) -> Bool), Unused_SEM((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])), (m : Num)))"), fn(x452 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_3 = x452
    @meson.asm_meson_tac(@list.List([th_3, given_invariant()]))
  })
  let t451 = @tactics.subgoal_then(@term_syntax.parse_term("clause((gcl : (Form) -> Bool))"), fn(x449 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x449
    @meson.asm_meson_tac(@list.List([th_2, given_invariant()]))
  })
  let t446 = @simp.asm_simp_tac(@list.List([@sets.in_insert(), @sets.not_in_empty()]))
  let t447 = @tactics.then_tac(@tactics.match_mp_tac(allresolvents_sem_clause()), t446)
  let t445 = @simp.rewrite_tac(@list.List([@equal.gsym(used_sem())]))
  let t444 = @simp.rewrite_tac(@list.List([used_sem(), @sets.finite_set_of_list()]))
  let t443 = @simp.rewrite_tac(@list.List([@sets.finite_insert()]))
  let t442 = @simp.asm_simp_tac(@list.List([@sets.in_insert(), @sets.not_in_empty()]))
  let t441 = @simp.simp_tac(@list.List([@sets.finite_rules(), @sets.finite_set_of_list()]))
  let t440 = @tactics.match_mp_tac(allresolvents_sem_finite())
  let t448 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.mem_list_of_set()), t440), t441), t442), t443), t444), t445), t447])
  let t439 = @tactics.subgoal_then(@term_syntax.parse_term("∀ c : (Form) -> Bool, MEM(c, list_of_set(allresolvents_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), {(gcl : (Form) -> Bool)}, INSERT(gcl, Used_SEM(M, ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])), (m : Num)))))) == IN(c, allresolvents_sem(M, {gcl}, INSERT(gcl, Used_SEM(M, (used, unused), m))))"), fn(x437 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x437
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t436 = @simp.rewrite_tac(@list.List([@equal.gsym(used_sem())]))
  let t435 = @simp.abbrev_tac(@term_syntax.parse_term("(gcl : (Form) -> Bool) == HD(SND(given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (m : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])))))"))
  let t434 = @simp.rewrite_tac(@list.List([resolvents_sem(), @sets.set_of_list()]))
  let t461 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@fol.expand_tac("new"), t434), t435), t436), t439), t448), t451), t454), t455), t456), t457), t459), @lists.list_induct_tac), t460), @tactics.all_tac])
  let t433 = @tactics.subgoal_then(@term_syntax.parse_term("∀ c : (Form) -> Bool, MEM(c, (new : List[(Form) -> Bool])) → clause(c)"), fn(x430 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s431 = @tactics.mp_tac(x430)
    fn(x432 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s431(x432)
    }
  })
  let t428 = @meson.asm_meson_tac(@list.List([given_invariant()]))
  let t427 = @equal.gsym(unused_sem())
  let t429 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@sets.in_set_of_list()), t427])), t428), @tactics.all_tac])
  let t426 = @tactics.subgoal_then(@term_syntax.parse_term("∀ c : (Form) -> Bool, MEM(c, SND(given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (m : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))) → clause(c)"), fn(x423 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s424 = @tactics.mp_tac(x423)
    fn(x425 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s424(x425)
    }
  })
  let t422 = @tactics.undisch_tac(@term_syntax.parse_term("SUC((n : Num) + (k : Num)) < LENGTH(SND(given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (m : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])))))"))
  let t420 = @simp.asm_rewrite_tac(@list.List([@lists.length(), @arith.lt()]))
  let t421 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("SUC((n : Num) + (k : Num)) < LENGTH(SND(given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (m : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])))))")), t420), @tactics.all_tac])
  let t419 = @simp.rewrite_tac(@list.List([@pair.snd()]))
  let t418 = @simp.pure_rewrite_tac(@list.List([step_sem()]))
  let t417 = @tactics.subst1_tac(@equal.sym(@bool.ispec(@term_syntax.parse_term("given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (m : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])))"), @pair.pair())))
  let t416 = @simp.rewrite_tac(@list.List([given_sem()]))
  let t414 = @simp.rewrite_tac(@list.List([@arith.add_clauses()]))
  let t413 = @tactics.undisch_tac(@term_syntax.parse_term("SUC((n : Num) + (k : Num)) < LENGTH(SND(given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (m : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])))))"))
  let t410 = @term_syntax.parse_term("SUC((k : Num))")
  let t411 = @term_syntax.parse_term("(m : Num)")
  let t412 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))"), t411, t410]), length_unused_change()))
  let t409 = @tactics.match_mp_tac(@lists.mem_el())
  let t408 = @simp.rewrite_tac(@list.List([unused_sem(), @sets.in_set_of_list()]))
  let t415 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("IN(EL((n : Num), SND(given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), SUC((m : Num) + (k : Num)), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))), Unused_SEM(M, (used, unused), SUC(m + k)))"), fn(x406 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x406
    @meson.asm_meson_tac(@list.List([th, given_invariant()]))
  }), t408), t409), t412), t413), t414), @int.arith_tac), @tactics.all_tac])
  let t405 = @tactics.match_mp_tac(@simp.once_rewrite_rule(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) && (c : Bool) → (d : Bool)) == (a && c → b → d)"))]))(@given.subsumes_trans()))
  let t403 = @simp.asm_rewrite_tac(@list.List([]))
  let t402 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("SUC((x : Num)) < (lm : Num) → lm <= (lm1 : Num) + 1 → x < lm1")))
  let t401 = @simp.rewrite_tac(@list.List([@arith.add1()]))
  let t399 = @term_syntax.parse_term("1")
  let t400 = @term_syntax.parse_term("(m : Num)")
  let t404 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))"), t400, t399]), length_unused_change())), t401), t402), t403), @tactics.all_tac])
  let t398 = @simp.rewrite_tac(@list.List([@arith.add_clauses()]))
  let t393 = @term_syntax.parse_term("(n : Num)")
  let t394 = @list.List([@term_syntax.parse_term("SUC((m : Num))"), t393])
  let t397 = @tactics.first_x_assum(fn(x396 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x390 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s391 = @tactics.mp_tac(x390)
      fn(x392 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s391(x392)
      }
    })(((x395 : @kernel.Thm) => @bool.specl(t394, x395))(x396))
  })
  let t389 = @tactics.repeat_tac(@tactics.strip_tac)
  let t388 = @simp.rewrite_tac(@list.List([@arith.add_clauses(), @given.subsumes_refl()]))
  let t506 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), @nums.induct_tac), t388), t389), t397), t398), @tactics.ants_tac), t404), t405), @tactics.conj_tac), t415), t416), t417), t418), @pair.let_tac), @class.cond_cases_tac), t419), t421), t422), t426), t429), t433), t461), @tactics.disch_tac), t462), t464), @lists.list_induct_tac), t465), t466), t467), t469), t471), @lists.list_induct_tac), t472), t473), t474), t481), t482), @tactics.ants_tac), t483), t484), @tactics.conj_tac), t490), t491), @tactics.conj_tac), t497), t498), t499), t501), @tactics.gen_tac), @tactics.gen_tac), @lists.list_induct_tac), t502), t503), t504), t505)
  unused_subsumes_self_c.set(@tactics.prove(@term_syntax.parse_term("∀ used : List[(Form) -> Bool], ∀ unused : List[(Form) -> Bool], (∀ c : (Form) -> Bool, MEM(c, used) → clause(c)) && (∀ c : (Form) -> Bool, MEM(c, unused) → clause(c)) → (∀ k : Num, ∀ m : Num, ∀ n : Num, n + k < LENGTH(SND(given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), m, (used, unused)))) → subsumes(EL(n, SND(given_sem(M, m + k, (used, unused)))), EL(n + k, SND(given_sem(M, m, (used, unused))))))"), t506))
}

///|
let unused_subsumes_self_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("UNUSED_SUBSUMES_SELF")

///|
/// `UNUSED_SUBSUMES_SELF`
pub fn unused_subsumes_self() -> @kernel.Thm {
  unused_subsumes_self_c.get()
}

///|
/// SUB_SUBSUMES_UNUSED
fn step_36() -> Unit raise {
  let t507 = @sets.set_tac(@list.List([]))
  let lemma = @tactics.prove(@term_syntax.parse_term("INSERT((x : _), (s : (_) -> Bool)) == UNION({x}, s)"), t507)
  let t628 = @tactics.undisch_tac(@term_syntax.parse_term("!(LENGTH(SND(given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (m : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))) <= (n : Num))"))
  let t627 = @tactics.disch_then(@tactics.match_mp_tac)
  let t626 = @simp.asm_rewrite_tac(@list.List([]))
  let t624 = @term_syntax.parse_term("(unused : List[(Form) -> Bool])")
  let t625 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(used : List[(Form) -> Bool])"), t624]), unused_subsumes_self()))
  let t623 = @simp.gen_rewrite_tac(fn(x622 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x616 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s617 = @equal.rand_conv(x616)
      fn(x618 : @kernel.Term) -> @kernel.Thm raise {
        s617(x618)
      }
    })((fn(x619 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s620 = @equal.land_conv(x619)
      fn(x621 : @kernel.Term) -> @kernel.Thm raise {
        s620(x621)
      }
    })(x622))
  }, @list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) == 0 + n"))]))
  let t615 = @simp.gen_rewrite_tac(fn(x612 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s613 = @equal.land_conv(x612)
    fn(x614 : @kernel.Term) -> @kernel.Thm raise {
      s613(x614)
    }
  }, @list.List([@equal.gsym(@bool.conjunct1(@lists.el()))]))
  let t611 = @tactics.subgoal_then(@term_syntax.parse_term("subsumes(HD(SND(given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (m : Num) + (n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))), EL(n, SND(given_sem(M, m, (used, unused)))))"), fn(x609 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_3 = x609
    @meson.meson_tac(@list.List([th_3]))
  })
  let t608 = @simp.rewrite_tac(@list.List([@given.subsumes_v1(), @sets.in_insert(), @sets.not_in_empty()]))
  let t607 = @simp.rewrite_tac(@list.List([@given.subsumes_refl_v1()]))
  let t606 = @tactics.match_mp_tac(@given.subsumes_union())
  let t604 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_union(), @sets.in_insert(), @sets.not_in_empty()]))
  let t603 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.in_set_of_list()), @sets.set_of_list_append(), @sets.set_of_list()]))
  let t599 = @term_syntax.parse_term("SND(given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (m : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))")
  let t600 = @term_syntax.parse_term("(n : Num)")
  let t601 = @bool.ispecl(@list.List([@term_syntax.parse_term("(x : (Form) -> Bool)"), t600, t599]), @given.firstn_suc())
  let t602 = @tactics.mp_tac(@bool.gen(@term_syntax.parse_term("(x : (Form) -> Bool)"), t601))
  let t598 = @simp.rewrite_tac(@list.List([@given.subsumes_refl_v1()]))
  let t597 = @tactics.exists_tac(@term_syntax.parse_term("set_of_list(FIRSTN(SUC((n : Num)), SND(given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (m : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))))"))
  let t605 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@given.subsumes_subset()), t597), t598), t602), t603), t604)])
  let t595 = @simp.rewrite_tac(@list.List([@lists.mem(), @lists.hd()]))
  let t593 = @term_syntax.parse_term("(l : List[(Form) -> Bool])")
  let t594 = @tactics.spec_tac(@term_syntax.parse_term("SND(given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (m : Num) + (n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))"), t593)
  let t592 = @tactics.undisch_tac(@term_syntax.parse_term("!(SND(given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (m : Num) + (n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])))) == NIL)"))
  let t591 = @simp.rewrite_tac(@list.List([unused_sem(), @sets.in_set_of_list()]))
  let t590 = @tactics.subgoal_then(@term_syntax.parse_term("IN(HD(SND(given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (m : Num) + (n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))), Unused_SEM(M, (used, unused), m + n))"), fn(x588 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x588
    @meson.asm_meson_tac(@list.List([th_2, given_invariant()]))
  })
  let t587 = @tactics.disch_then(fn(x584 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s585 = @tactics.subst1_tac(x584)
    fn(x586 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s585(x586)
    }
  })
  let t582 = @meson.asm_meson_tac(@list.List([given_invariant()]))
  let t580 = @equal.gsym(unused_sem())
  let t581 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.in_set_of_list()), t580]))
  let t578 = @drule.match_mp(@given.firstn_sublist())
  let t583 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x579 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x575 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s576 = @tactics.mp_tac(x575)
      fn(x577 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s576(x577)
      }
    })(t578(x579))
  }), t581), t582), @tactics.all_tac])
  let t574 = @tactics.disch_then(@tactics.disj_cases_then(fn(x571 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s572 = @tactics.mp_tac(x571)
    fn(x573 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s572(x573)
    }
  }))
  let t570 = @tactics.x_gen_tac(@term_syntax.parse_term("(c : (Form) -> Bool)"))
  let t569 = @simp.rewrite_tac(@list.List([@sets.in_set_of_list()]))
  let t568 = @simp.rewrite_tac(@list.List([@equal.gsym(unused_sem())]))
  let t596 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_union(), @sets.in_insert(), @sets.not_in_empty()])), t568), t569), t570), t574), t583), t587), t590), t591), t592), t594), @lists.list_induct_tac), t595), @tactics.all_tac])
  let t567 = @tactics.exists_tac(@term_syntax.parse_term("UNION(set_of_list(FIRSTN((n : Num), SND(given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (m : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])))))), {EL(n, SND(given_sem(M, m, (used, unused))))})"))
  let t566 = @tactics.match_mp_tac(@given.subsumes_trans_v1())
  let t564 = @simp.simp_tac(@list.List([@sets.subset(), @sets.in_union()]))
  let t563 = @simp.rewrite_tac(@list.List([@given.subsumes_refl_v1()]))
  let t562 = @tactics.exists_tac(@term_syntax.parse_term("set_of_list(FIRSTN((n : Num), SND(given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (m : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))))"))
  let t561 = @tactics.match_mp_tac(@given.subsumes_subset())
  let t565 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@given.firstn_short()])), t561), t562), t563), t564), @tactics.all_tac])
  let t560 = @class.asm_cases_tac(@term_syntax.parse_term("LENGTH(SND(given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (m : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))) <= (n : Num)"))
  let t558 = @sets.set_tac(@list.List([]))
  let t557 = @simp.rewrite_tac(@list.List([@sets.set_of_list()]))
  let t556 = @tactics.undisch_tac(@term_syntax.parse_term("!(SND(given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (m : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])))) == NIL)"))
  let t559 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@given.firstn()])), t556), t557), t558), @tactics.all_tac])
  let t555 = @tactics.subgoal_then(@term_syntax.parse_term("UNION({HD(SND(given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (m : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])))))}, set_of_list(FIRSTN((n : Num), TL(SND(given_sem(M, m, (used, unused))))))) == set_of_list(FIRSTN(SUC(n), SND(given_sem(M, m, (used, unused)))))"), fn(x552 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s553 = @tactics.subst1_tac(x552)
    fn(x554 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s553(x554)
    }
  })
  let t551 = @simp.asm_rewrite_tac(@list.List([@given.subsumes_refl_v1()]))
  let t550 = @tactics.match_mp_tac(@given.subsumes_union())
  let t548 = @term_syntax.parse_term("UNION((s : (_) -> Bool), UNION((t : (_) -> Bool), (u : (_) -> Bool))) == UNION(t, UNION(u, s))")
  let t549 = @simp.gen_rewrite_tac(fn(x545 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s546 = @equal.land_conv(x545)
    fn(x547 : @kernel.Term) -> @kernel.Thm raise {
      s546(x547)
    }
  }, @list.List([@theorems.ac(@sets.union_aci())(t548)]))
  let t544 = @simp.once_rewrite_tac(@list.List([lemma]))
  let t543 = @simp.rewrite_tac(@list.List([@sets.set_of_list()]))
  let t541 = @simp.asm_rewrite_tac(@list.List([@given.subsumes_refl_v1()]))
  let t540 = @tactics.match_mp_tac(@given.subsumes_union())
  let t542 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([lemma])), t540), t541), @tactics.all_tac])
  let t538 = @simp.rewrite_tac(@list.List([@lists.mem(), @lists.hd()]))
  let t536 = @term_syntax.parse_term("(l : List[(Form) -> Bool])")
  let t537 = @tactics.spec_tac(@term_syntax.parse_term("SND(given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (m : Num) + (n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))"), t536)
  let t535 = @simp.rewrite_tac(@list.List([unused_sem(), @sets.in_set_of_list()]))
  let t534 = @tactics.undisch_tac(@term_syntax.parse_term("!(SND(given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (m : Num) + (n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])))) == NIL)"))
  let t533 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([given_invariant()]))])
  let t532 = @tactics.subgoal_then(@term_syntax.parse_term("IN(HD(SND(given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (m : Num) + (n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))), Unused_SEM(M, (used, unused), m + n))"), fn(x529 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s530 = @tactics.mp_tac(x529)
    fn(x531 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s530(x531)
    }
  })
  let t539 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_insert()])), t532), t533), t534), t535), t537), @lists.list_induct_tac), t538), @tactics.all_tac])
  let t528 = @tactics.exists_tac(@term_syntax.parse_term("INSERT(HD(SND(given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (m : Num) + (n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))), UNION(Sub_SEM(M, (used, unused), m), set_of_list(FIRSTN(n, SND(given_sem(M, m, (used, unused)))))))"))
  let t527 = @tactics.match_mp_tac(@given.subsumes_trans_v1())
  let t526 = @list.List([@meson.asm_meson_tac(@list.List([length_unused_zero()])), @tactics.all_tac])
  let t525 = @simp.rewrite_tac(@list.List([@given.firstn()]))
  let t523 = @simp.asm_rewrite_tac(@list.List([length_unused_change(), @lists.length(), @arith.add_clauses(), @arith.le_refl()]))
  let t522 = @tactics.exists_tac(@term_syntax.parse_term("LENGTH(SND(given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (m : Num) + (n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))) + n"))
  let t521 = @tactics.match_mp_tac(@arith.le_trans())
  let t520 = @tactics.subgoal_then(@term_syntax.parse_term("LENGTH(SND(given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (m : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))) <= (n : Num)"), fn(x518 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x518
    @meson.meson_tac(@list.List([th_1, @given.firstn_trivial(), @arith.le_refl(), @int.arith_rule(@term_syntax.parse_term("(x : Num) <= (n : Num) → x <= SUC(n)"))]))
  })
  let t524 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("FIRSTN(SUC((n : Num)), SND(given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (m : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))) == FIRSTN(n, SND(given_sem(M, m, (used, unused))))"), fn(x516 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x516
    @simp.asm_rewrite_tac(@list.List([th]))
  }), t520), t521), t522), t523), @tactics.all_tac])
  let t515 = @simp.rewrite_tac(@list.List([sub_sem()]))
  let t514 = @list.List([@simp.rewrite_tac(@list.List([@given.firstn(), @sets.set_of_list(), @sets.union_empty(), @given.subsumes_refl_v1()])), @tactics.all_tac])
  let t513 = @simp.rewrite_tac(@list.List([@arith.add_clauses()]))
  let t512 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([@arith.le_refl(), @given.firstn_trivial(), unused_sem()]))])
  let t511 = @tactics.subgoal_then(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, SUBSUMES(Sub_SEM((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])), m + n), UNION(Sub_SEM(M, (used, unused), m), set_of_list(FIRSTN(n, SND(given_sem(M, m, (used, unused)))))))"), fn(x508 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s509 = @tactics.mp_tac(x508)
    fn(x510 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s509(x510)
    }
  })
  let t629 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t511), t512), @tactics.gen_tac), @nums.induct_tac), t513), t514), t515), @class.cond_cases_tac), t524), t525), @class.cond_cases_tac), t526), t527), t528), @tactics.conj_tac), t539), @tactics.conj_tac), t542), t543), t544), t549), t550), t551), t555), t559), t560), t565), t566), t567), @tactics.conj_tac), t596), @tactics.conj_tac), t605), t606), t607), t608), t611), t615), t623), t625), t626), t627), t628), @int.arith_tac)
  sub_subsumes_unused_c.set(@tactics.prove(@term_syntax.parse_term("(∀ c : (Form) -> Bool, MEM(c, (used : List[(Form) -> Bool])) → clause(c)) && (∀ c : (Form) -> Bool, MEM(c, (unused : List[(Form) -> Bool])) → clause(c)) → (∀ n : Num, SUBSUMES(Sub_SEM((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (used, unused), n + LENGTH(SND(given_sem(M, n, (used, unused))))), UNION(Sub_SEM(M, (used, unused), n), Unused_SEM(M, (used, unused), n))))"), t629))
}

///|
let sub_subsumes_unused_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SUB_SUBSUMES_UNUSED")

///|
/// `SUB_SUBSUMES_UNUSED`
pub fn sub_subsumes_unused() -> @kernel.Thm {
  sub_subsumes_unused_c.get()
}

///|
/// break_sem
fn step_37() -> Unit raise {
  let t630 = @term_syntax.parse_term("(break_sem : (((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool), (List[(Form) -> Bool], List[(Form) -> Bool]), Num) -> Num)((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (init : (List[(Form) -> Bool], List[(Form) -> Bool])), 0) == LENGTH(SND(given_sem(M, 0, init))) && break_sem(M, init, SUC((n : Num))) == break_sem(M, init, n) + LENGTH(SND(given_sem(M, break_sem(M, init, n), init)))")
  break_sem_c.set(@recursion.new_recursive_definition(@nums.num_recursion())(t630))
}

///|
let break_sem_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("break_sem")

///|
/// `break_sem`
pub fn break_sem() -> @kernel.Thm {
  break_sem_c.get()
}

///|
/// level_sem
fn step_38() -> Unit raise {
  level_sem_c.set(@pair.new_definition(@term_syntax.parse_term("(level_sem : (((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool), (List[(Form) -> Bool], List[(Form) -> Bool]), Num, (Form) -> Bool) -> Bool)((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (init : (List[(Form) -> Bool], List[(Form) -> Bool])), (n : Num)) == Sub_SEM(M, init, break_sem(M, init, n))")))
}

///|
let level_sem_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("level_sem")

///|
/// `level_sem`
pub fn level_sem() -> @kernel.Thm {
  level_sem_c.get()
}

///|
/// LEVEL_0
fn step_39() -> Unit raise {
  let t645 = @simp.rewrite_tac(@list.List([unused_sem(), given_sem(), level_sem(), sub_sem(), break_sem()]))
  let t644 = @simp.rewrite_tac(@list.List([@arith.add_clauses(), sub_sem(), @sets.union_empty()]))
  let t640 = @term_syntax.parse_term("0")
  let t643 = @tactics.disch_then(fn(x642 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x637 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s638 = @tactics.mp_tac(x637)
      fn(x639 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s638(x639)
      }
    })(((x641 : @kernel.Thm) => @bool.spec(t640, x641))(x642))
  })
  let t634 = @drule.match_mp(sub_subsumes_unused())
  let t636 = @tactics.first_assum(fn(x635 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x631 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s632 = @tactics.mp_tac(x631)
      fn(x633 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s632(x633)
      }
    })(t634(x635))
  })
  let t646 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t636), t643), t644), t645)
  level_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ used : List[(Form) -> Bool], ∀ unused : List[(Form) -> Bool], (∀ c : (Form) -> Bool, MEM(c, used) → clause(c)) && (∀ c : (Form) -> Bool, MEM(c, unused) → clause(c)) → SUBSUMES(level_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (used, unused), 0), set_of_list(unused))"), t646))
}

///|
let level_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LEVEL_0")

///|
/// `LEVEL_0`
pub fn level_0() -> @kernel.Thm {
  level_0_c.get()
}

///|
/// LEVEL_STEP
fn step_40() -> Unit raise {
  let t654 = @simp.asm_simp_tac(@list.List([sub_subsumes_unused()]))
  let t653 = @simp.rewrite_tac(@list.List([break_sem()]))
  let t651 = @meson.asm_meson_tac(@list.List([given_invariant()]))
  let t652 = @list.List([@meson.asm_meson_tac(@list.List([given_invariant()])), @tactics.all_tac, t651])
  let t650 = @tactics.repeat_tac(@tactics.conj_tac)
  let t649 = @simp.rewrite_tac(@list.List([level_sem()]))
  let t648 = @tactics.exists_tac(@term_syntax.parse_term("UNION(Sub_SEM((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])), break_sem(M, (used, unused), (n : Num))), Unused_SEM(M, (used, unused), break_sem(M, (used, unused), n)))"))
  let t647 = @tactics.match_mp_tac(@given.subsumes_trans_v1())
  let t655 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t647), t648), t649), t650), t652), t653), t654)
  level_step_c.set(@tactics.prove(@term_syntax.parse_term("∀ used : List[(Form) -> Bool], ∀ unused : List[(Form) -> Bool], (∀ c : (Form) -> Bool, MEM(c, used) → clause(c)) && (∀ c : (Form) -> Bool, MEM(c, unused) → clause(c)) → (∀ n : Num, SUBSUMES(level_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (used, unused), SUC(n)), allntresolvents_sem(M, level_sem(M, (used, unused), n), UNION(set_of_list(used), level_sem(M, (used, unused), n)))))"), t655))
}

///|
let level_step_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LEVEL_STEP")

///|
/// `LEVEL_STEP`
pub fn level_step() -> @kernel.Thm {
  level_step_c.get()
}

///|
/// level_CLAUSE
fn step_41() -> Unit raise {
  let t656 = @meson.meson_tac(@list.List([given_invariant()]))
  let t657 = @tactics.then_tac(@simp.rewrite_tac(@list.List([level_sem()])), t656)
  level_clause_c.set(@tactics.prove(@term_syntax.parse_term("∀ used : List[(Form) -> Bool], ∀ unused : List[(Form) -> Bool], (∀ c : (Form) -> Bool, MEM(c, used) → clause(c)) && (∀ c : (Form) -> Bool, MEM(c, unused) → clause(c)) → (∀ n : Num, ∀ c : (Form) -> Bool, IN(c, level_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (used, unused), n)) → clause(c))"), t657))
}

///|
let level_clause_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("level_CLAUSE")

///|
/// `level_CLAUSE`
pub fn level_clause() -> @kernel.Thm {
  level_clause_c.get()
}

///|
/// BREAK_MONO
fn step_42() -> Unit raise {
  let t661 = @meson.asm_meson_tac(@list.List([@arith.le_trans(), @arith.le_add()]))
  let t660 = @simp.rewrite_tac(@list.List([@arith.add_clauses(), break_sem(), @arith.le_refl()]))
  let t662 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("∀ init : (List[(Form) -> Bool], List[(Form) -> Bool]), ∀ m : Num, ∀ d : Num, break_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), init, m) <= break_sem(M, init, m + d)"), fn(x658 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x658
    @meson.meson_tac(@list.List([th, @arith.le_exists()]))
  }), @tactics.gen_tac), @tactics.gen_tac), @nums.induct_tac), t660), t661)
  break_mono_c.set(@tactics.prove(@term_syntax.parse_term("∀ init : (List[(Form) -> Bool], List[(Form) -> Bool]), ∀ m : Num, ∀ n : Num, m <= n → break_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), init, m) <= break_sem(M, init, n)"), t662))
}

///|
let break_mono_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("BREAK_MONO")

///|
/// `BREAK_MONO`
pub fn break_mono() -> @kernel.Thm {
  break_mono_c.get()
}

///|
/// level_MONO_SUBSET
fn step_43() -> Unit raise {
  let t663 = @meson.meson_tac(@list.List([sub_mono_subset(), break_mono()]))
  let t664 = @tactics.then_tac(@simp.rewrite_tac(@list.List([level_sem()])), t663)
  level_mono_subset_c.set(@tactics.prove(@term_syntax.parse_term("∀ used : List[(Form) -> Bool], ∀ unused : List[(Form) -> Bool], (∀ c : (Form) -> Bool, MEM(c, used) → clause(c)) && (∀ c : (Form) -> Bool, MEM(c, unused) → clause(c)) → (∀ m : Num, ∀ n : Num, m <= n → SUBSET(level_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (used, unused), m), level_sem(M, (used, unused), n)))"), t664))
}

///|
let level_mono_subset_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("level_MONO_SUBSET")

///|
/// `level_MONO_SUBSET`
pub fn level_mono_subset() -> @kernel.Thm {
  level_mono_subset_c.get()
}

///|
/// level_MONO
fn step_44() -> Unit raise {
  let t665 = @meson.meson_tac(@list.List([sub_mono(), break_mono()]))
  let t666 = @tactics.then_tac(@simp.rewrite_tac(@list.List([level_sem()])), t665)
  level_mono_c.set(@tactics.prove(@term_syntax.parse_term("∀ used : List[(Form) -> Bool], ∀ unused : List[(Form) -> Bool], (∀ c : (Form) -> Bool, MEM(c, used) → clause(c)) && (∀ c : (Form) -> Bool, MEM(c, unused) → clause(c)) → (∀ m : Num, ∀ n : Num, m <= n → SUBSUMES(level_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (used, unused), n), level_sem(M, (used, unused), m)))"), t666))
}

///|
let level_mono_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("level_MONO")

///|
/// `level_MONO`
pub fn level_mono() -> @kernel.Thm {
  level_mono_c.get()
}

///|
/// ISARESOLVENT_SEM_SUBSUME_L
fn step_45() -> Unit raise {
  let t668 = @meson.asm_meson_tac(@list.List([holds_interp_subsume(), @given.isaresolvent_subsume_l()]))
  let t667 = @tactics.repeat_tac(@tactics.strip_tac)
  let t669 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([isaresolvent_sem()])), t667), t668)
  isaresolvent_sem_subsume_l_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : (Form) -> Bool, ∀ p' : (Form) -> Bool, ∀ q : (Form) -> Bool, ∀ r : (Form) -> Bool, clause(p) && clause(p') && clause(q) && subsumes(p', p) && isaresolvent_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), r, (p, q)) → subsumes(p', r) || (∃ r' : (Form) -> Bool, isaresolvent_sem(M, r', (p', q)) && subsumes(r', r))"), t669))
}

///|
let isaresolvent_sem_subsume_l_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ISARESOLVENT_SEM_SUBSUME_L")

///|
/// `ISARESOLVENT_SEM_SUBSUME_L`
pub fn isaresolvent_sem_subsume_l() -> @kernel.Thm {
  isaresolvent_sem_subsume_l_c.get()
}

///|
/// ISARESOLVENT_SEM_SUBSUME_R
fn step_46() -> Unit raise {
  let t695 = @tactics.asm_tac(@meson.meson_tac)(@list.List([isaresolvent_sem_clause(), @given.subsumes_trans()]))
  let t694 = @simp.asm_rewrite_tac(@list.List([]))
  let t691 = @term_syntax.parse_term("(r'' : (Form) -> Bool)")
  let t692 = @term_syntax.parse_term("(q' : (Form) -> Bool)")
  let t693 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(p : (Form) -> Bool)"), t692, t691]), isaresolvent_sem_sym()))
  let t690 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(r'' : (Form) -> Bool)"))(@tactics.strip_assume_tac))
  let t688 = @simp.asm_rewrite_tac(@list.List([]))
  let t687 = @tactics.exists_tac(@term_syntax.parse_term("(r' : (Form) -> Bool)"))
  let t689 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disj1_tac, @tactics.match_mp_tac(@given.subsumes_trans())), t687), t688), @tactics.all_tac])
  let t686 = @tactics.disch_then(@tactics.disj_cases_then2(fn(x680 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s681 = @tactics.assume_tac(x680)
    fn(x682 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s681(x682)
    }
  }, fn(x683 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s684 = @tactics.mp_tac(x683)
    fn(x685 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s684(x685)
    }
  }))
  let t679 = @simp.asm_rewrite_tac(@list.List([]))
  let t675 = @term_syntax.parse_term("(r' : (Form) -> Bool)")
  let t676 = @term_syntax.parse_term("(p : (Form) -> Bool)")
  let t677 = @term_syntax.parse_term("(q' : (Form) -> Bool)")
  let t678 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(q : (Form) -> Bool)"), t677, t676, t675]), isaresolvent_sem_subsume_l()))
  let t674 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(r' : (Form) -> Bool)"))(@tactics.strip_assume_tac))
  let t673 = @simp.asm_rewrite_tac(@list.List([]))
  let t670 = @term_syntax.parse_term("(r : (Form) -> Bool)")
  let t671 = @term_syntax.parse_term("(p : (Form) -> Bool)")
  let t672 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(q : (Form) -> Bool)"), t671, t670]), isaresolvent_sem_sym()))
  let t696 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t672), t673), t674), t678), t679), t686), t689), t690), @tactics.disj2_tac), t693), t694), t695)
  isaresolvent_sem_subsume_r_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : (Form) -> Bool, ∀ q : (Form) -> Bool, ∀ q' : (Form) -> Bool, ∀ r : (Form) -> Bool, clause(p) && clause(q) && clause(q') && subsumes(q', q) && isaresolvent_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), r, (p, q)) → subsumes(q', r) || (∃ r' : (Form) -> Bool, isaresolvent_sem(M, r', (p, q')) && subsumes(r', r))"), t696))
}

///|
let isaresolvent_sem_subsume_r_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ISARESOLVENT_SEM_SUBSUME_R")

///|
/// `ISARESOLVENT_SEM_SUBSUME_R`
pub fn isaresolvent_sem_subsume_r() -> @kernel.Thm {
  isaresolvent_sem_subsume_r_c.get()
}

///|
/// ISARESOLVENT_SEM_SUBSUME
fn step_47() -> Unit raise {
  let t716 = @meson.asm_meson_tac(@list.List([@given.subsumes_trans(), isaresolvent_sem_clause()]))
  let t715 = @simp.asm_rewrite_tac(@list.List([]))
  let t711 = @term_syntax.parse_term("(r' : (Form) -> Bool)")
  let t712 = @term_syntax.parse_term("(q' : (Form) -> Bool)")
  let t713 = @term_syntax.parse_term("(p' : (Form) -> Bool)")
  let t714 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(p : (Form) -> Bool)"), t713, t712, t711]), isaresolvent_sem_subsume_l()))
  let t710 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(r' : (Form) -> Bool)"))(@tactics.strip_assume_tac))
  let t709 = @simp.asm_rewrite_tac(@list.List([]))
  let t708 = @tactics.disch_then(@tactics.disj_cases_then2(fn(x702 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s703 = @tactics.assume_tac(x702)
    fn(x704 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s703(x704)
    }
  }, fn(x705 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s706 = @tactics.mp_tac(x705)
    fn(x707 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s706(x707)
    }
  }))
  let t701 = @simp.asm_rewrite_tac(@list.List([]))
  let t697 = @term_syntax.parse_term("(r : (Form) -> Bool)")
  let t698 = @term_syntax.parse_term("(q' : (Form) -> Bool)")
  let t699 = @term_syntax.parse_term("(q : (Form) -> Bool)")
  let t700 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(p : (Form) -> Bool)"), t699, t698, t697]), isaresolvent_sem_subsume_r()))
  let t717 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t700), t701), t708), t709), t710), t714), t715), t716)
  isaresolvent_sem_subsume_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : (Form) -> Bool, ∀ p' : (Form) -> Bool, ∀ q : (Form) -> Bool, ∀ q' : (Form) -> Bool, ∀ r : (Form) -> Bool, clause(p) && clause(p') && clause(q) && clause(q') && subsumes(p', p) && subsumes(q', q) && isaresolvent_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), r, (p, q)) → subsumes(p', r) || subsumes(q', r) || (∃ r' : (Form) -> Bool, isaresolvent_sem(M, r', (p', q')) && subsumes(r', r))"), t717))
}

///|
let isaresolvent_sem_subsume_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ISARESOLVENT_SEM_SUBSUME")

///|
/// `ISARESOLVENT_SEM_SUBSUME`
pub fn isaresolvent_sem_subsume() -> @kernel.Thm {
  isaresolvent_sem_subsume_c.get()
}

///|
/// ALLRESOLVENTS_SEM_SUBSUME_L
fn step_48() -> Unit raise {
  let t718 = @meson.meson_tac(@list.List([isaresolvent_sem_subsume_l(), @given.subsumes_refl()]))
  let t719 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@given.subsumes_v1(), @sets.in_union(), allresolvents_sem(), @sets.in_elim_thm()])), t718)
  allresolvents_sem_subsume_l_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : ((Form) -> Bool) -> Bool, ∀ t : ((Form) -> Bool) -> Bool, ∀ u : ((Form) -> Bool) -> Bool, (∀ c : (Form) -> Bool, IN(c, s) → clause(c)) && (∀ c : (Form) -> Bool, IN(c, t) → clause(c)) && (∀ c : (Form) -> Bool, IN(c, u) → clause(c)) && SUBSUMES(s, t) → SUBSUMES(UNION(s, allresolvents_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), s, u)), allresolvents_sem(M, t, u))"), t719))
}

///|
let allresolvents_sem_subsume_l_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ALLRESOLVENTS_SEM_SUBSUME_L")

///|
/// `ALLRESOLVENTS_SEM_SUBSUME_L`
pub fn allresolvents_sem_subsume_l() -> @kernel.Thm {
  allresolvents_sem_subsume_l_c.get()
}

///|
/// ALLRESOLVENTS_SEM_SUBSUME_R
fn step_49() -> Unit raise {
  let t720 = @meson.meson_tac(@list.List([isaresolvent_sem_subsume_r(), @given.subsumes_refl()]))
  let t721 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@given.subsumes_v1(), @sets.in_union(), allresolvents_sem(), @sets.in_elim_thm()])), t720)
  allresolvents_sem_subsume_r_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : ((Form) -> Bool) -> Bool, ∀ t : ((Form) -> Bool) -> Bool, ∀ u : ((Form) -> Bool) -> Bool, (∀ c : (Form) -> Bool, IN(c, s) → clause(c)) && (∀ c : (Form) -> Bool, IN(c, t) → clause(c)) && (∀ c : (Form) -> Bool, IN(c, u) → clause(c)) && SUBSUMES(t, u) → SUBSUMES(UNION(t, allresolvents_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), s, t)), allresolvents_sem(M, s, u))"), t721))
}

///|
let allresolvents_sem_subsume_r_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ALLRESOLVENTS_SEM_SUBSUME_R")

///|
/// `ALLRESOLVENTS_SEM_SUBSUME_R`
pub fn allresolvents_sem_subsume_r() -> @kernel.Thm {
  allresolvents_sem_subsume_r_c.get()
}

///|
/// ALLRESOLVENTS_SEM_SUBSUME
fn step_50() -> Unit raise {
  let t725 = @meson.asm_meson_tac(@list.List([allresolvents_sem_clause()]))
  let t724 = @simp.asm_simp_tac(@list.List([allresolvents_sem_subsume_l(), allresolvents_sem_subsume_r(), @given.subsumes_union(), @given.subsumes_refl_v1(), @sets.in_union()]))
  let t723 = @tactics.exists_tac(@term_syntax.parse_term("UNION((s : ((Form) -> Bool) -> Bool), allresolvents_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), s, (t' : ((Form) -> Bool) -> Bool)))"))
  let t722 = @tactics.match_mp_tac(@given.subsumes_trans_v1())
  let t726 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t722), t723), t724), t725)
  allresolvents_sem_subsume_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : ((Form) -> Bool) -> Bool, ∀ t : ((Form) -> Bool) -> Bool, ∀ s' : ((Form) -> Bool) -> Bool, ∀ t' : ((Form) -> Bool) -> Bool, (∀ c : (Form) -> Bool, IN(c, s) → clause(c)) && (∀ c : (Form) -> Bool, IN(c, s') → clause(c)) && (∀ c : (Form) -> Bool, IN(c, t) → clause(c)) && (∀ c : (Form) -> Bool, IN(c, t') → clause(c)) && SUBSUMES(s, s') && SUBSUMES(t, t') → SUBSUMES(UNION(s, UNION(t, allresolvents_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), s, t))), allresolvents_sem(M, s', t'))"), t726))
}

///|
let allresolvents_sem_subsume_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ALLRESOLVENTS_SEM_SUBSUME")

///|
/// `ALLRESOLVENTS_SEM_SUBSUME`
pub fn allresolvents_sem_subsume() -> @kernel.Thm {
  allresolvents_sem_subsume_c.get()
}

///|
/// ISARESOLVENT_SEM_TAUTOLOGY_L
fn step_51() -> Unit raise {
  let t727 = @meson.meson_tac(@list.List([isaresolvent_sem(), @given.isaresolvent_tautology_l()]))
  isaresolvent_sem_tautology_l_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : (Form) -> Bool, ∀ q : (Form) -> Bool, ∀ r : (Form) -> Bool, clause(p) && clause(q) && tautologous(p) && isaresolvent_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), r, (p, q)) → tautologous(r) || subsumes(q, r)"), t727))
}

///|
let isaresolvent_sem_tautology_l_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ISARESOLVENT_SEM_TAUTOLOGY_L")

///|
/// `ISARESOLVENT_SEM_TAUTOLOGY_L`
pub fn isaresolvent_sem_tautology_l() -> @kernel.Thm {
  isaresolvent_sem_tautology_l_c.get()
}

///|
/// TAUTOLOGOUS_SUBSUMES
fn step_52() -> Unit raise {
  let t728 = @meson.meson_tac(@list.List([@given.subsumes(), @given.tautologous(), @sets.subset(), @given.tautologous_instance()]))
  tautologous_subsumes_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : (Form) -> Bool, ∀ q : (Form) -> Bool, subsumes(p, q) && tautologous(p) → tautologous(q)"), t728))
}

///|
let tautologous_subsumes_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TAUTOLOGOUS_SUBSUMES")

///|
/// `TAUTOLOGOUS_SUBSUMES`
pub fn tautologous_subsumes() -> @kernel.Thm {
  tautologous_subsumes_c.get()
}

///|
/// ISARESOLVENT_SEM_TAUTOLOGY_R
fn step_53() -> Unit raise {
  let t729 = @meson.meson_tac(@list.List([isaresolvent_sem_sym(), isaresolvent_sem_tautology_l(), @given.subsumes_trans(), tautologous_subsumes()]))
  isaresolvent_sem_tautology_r_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : (Form) -> Bool, ∀ q : (Form) -> Bool, ∀ r : (Form) -> Bool, clause(p) && clause(q) && tautologous(p) && isaresolvent_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), r, (q, p)) → tautologous(r) || subsumes(q, r)"), t729))
}

///|
let isaresolvent_sem_tautology_r_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ISARESOLVENT_SEM_TAUTOLOGY_R")

///|
/// `ISARESOLVENT_SEM_TAUTOLOGY_R`
pub fn isaresolvent_sem_tautology_r() -> @kernel.Thm {
  isaresolvent_sem_tautology_r_c.get()
}

///|
/// UNUSED_FROMNEW
fn step_54() -> Unit raise {
  let t757 = @meson.meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Num) < (n : Num) → x < SUC(n)"))]))
  let t755 = @simp.simp_tac(@list.List([@lists.mem(), @lists.tl()]))
  let t753 = @term_syntax.parse_term("(l : List[(Form) -> Bool])")
  let t754 = @tactics.spec_tac(@term_syntax.parse_term("SND(given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))"), t753)
  let t752 = @tactics.undisch_tac(@term_syntax.parse_term("!(SND(given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])))) == NIL)"))
  let t756 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("MEM((c : (Form) -> Bool), TL(SND(given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))))")), t752), t754), @lists.list_induct_tac), t755), @tactics.all_tac])
  let t751 = @tactics.subgoal_then(@term_syntax.parse_term("MEM((c : (Form) -> Bool), SND(given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])))))"), fn(x744 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x744
    @tactics.first_assum(fn(x750 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x746 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s747 = @tactics.mp_tac(x746)
        fn(x748 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s747(x748)
        }
      })((fn(x749 : @kernel.Thm) -> @kernel.Thm raise {
        @drule.match_mp(x749)(th)
      })(x750))
    })
  })
  let t743 = @list.List([@meson.asm_meson_tac(@list.List([@arith.lt()])), @tactics.all_tac])
  let t742 = @simp.asm_rewrite_tac(@list.List([]))
  let t739 = @drule.match_mp(@given.itlist_incorporate_fromnew())
  let t741 = @tactics.disch_then(fn(x740 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x736 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s737 = @tactics.mp_tac(x736)
      fn(x738 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s737(x738)
      }
    })(t739(x740))
  })
  let t735 = @simp.rewrite_tac(@list.List([@pair.snd()]))
  let t734 = @list.List([@meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Num) < (n : Num) → x < SUC(n)"))])), @tactics.all_tac])
  let t733 = @simp.rewrite_tac(@list.List([]))
  let t732 = @simp.pure_rewrite_tac(@list.List([step_sem()]))
  let t731 = @tactics.subst1_tac(@equal.sym(@bool.ispec(@term_syntax.parse_term("given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])))"), @pair.pair())))
  let t730 = @simp.simp_tac(@list.List([given_sem()]))
  let t758 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), @tactics.gen_tac), @nums.induct_tac), t730), t731), t732), @class.cond_cases_tac), t733), t734), @pair.let_tac), t735), t741), @tactics.strip_tac), t742), t743), t751), t756), t757)
  unused_fromnew_c.set(@tactics.prove(@term_syntax.parse_term("∀ used : List[(Form) -> Bool], ∀ unused : List[(Form) -> Bool], ∀ c : (Form) -> Bool, ∀ n : Num, MEM(c, SND(given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), n, (used, unused)))) → MEM(c, unused) || (∃ m : Num, m < n && MEM(c, resolvents_sem(M, HD(SND(given_sem(M, m, (used, unused)))), CONS(HD(SND(given_sem(M, m, (used, unused)))), FST(given_sem(M, m, (used, unused)))))))"), t758))
}

///|
let unused_fromnew_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("UNUSED_FROMNEW")

///|
/// `UNUSED_FROMNEW`
pub fn unused_fromnew() -> @kernel.Thm {
  unused_fromnew_c.get()
}

///|
/// SUB_FROMNEW
fn step_55() -> Unit raise {
  let t759 = @tactics.then_tac(@lists.list_induct_tac, @simp.rewrite_tac(@list.List([@lists.mem(), @lists.hd()])))
  let _ = @tactics.prove(@term_syntax.parse_term("∀ l : List[_], !(l == NIL) → MEM(HD(l), l)"), t759)
  let t772 = @simp.simp_tac(@list.List([@lists.mem(), @lists.tl(), @lists.hd()]))
  let t770 = @term_syntax.parse_term("(l : List[(Form) -> Bool])")
  let t771 = @tactics.spec_tac(@term_syntax.parse_term("SND(given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool]))))"), t770)
  let t769 = @simp.asm_rewrite_tac(@list.List([]))
  let t768 = @tactics.undisch_tac(@term_syntax.parse_term("!(SND(given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])))) == NIL)"))
  let t767 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Num) < (n : Num) → x < SUC(n)"))]))])
  let t766 = @tactics.subgoal_then(@term_syntax.parse_term("MEM((c : (Form) -> Bool), SND(given_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (n : Num), ((used : List[(Form) -> Bool]), (unused : List[(Form) -> Bool])))))"), fn(x764 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x764
    @tactics.mp_tac(@drule.match_mp(unused_fromnew())(th))
  })
  let t763 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Num) < (n : Num) → x < SUC(n)"))]))])
  let t762 = @simp.rewrite_tac(@list.List([@sets.in_insert()]))
  let t761 = @list.List([@meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Num) < (n : Num) → x < SUC(n)"))])), @tactics.all_tac])
  let t760 = @simp.rewrite_tac(@list.List([sub_sem(), @sets.not_in_empty()]))
  let t773 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), @tactics.gen_tac), @nums.induct_tac), t760), @class.cond_cases_tac), t761), t762), @tactics.strip_tac), t763), t766), t767), t768), t769), t771), @lists.list_induct_tac), t772)
  sub_fromnew_c.set(@tactics.prove(@term_syntax.parse_term("∀ used : List[(Form) -> Bool], ∀ unused : List[(Form) -> Bool], ∀ c : (Form) -> Bool, ∀ n : Num, IN(c, Sub_SEM((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (used, unused), n)) → MEM(c, unused) || (∃ m : Num, m < n && MEM(c, resolvents_sem(M, HD(SND(given_sem(M, m, (used, unused)))), CONS(HD(SND(given_sem(M, m, (used, unused)))), FST(given_sem(M, m, (used, unused)))))))"), t773))
}

///|
let sub_fromnew_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SUB_FROMNEW")

///|
/// `SUB_FROMNEW`
pub fn sub_fromnew() -> @kernel.Thm {
  sub_fromnew_c.get()
}

///|
/// LEVEL_FROMNEW
fn step_56() -> Unit raise {
  let t774 = @meson.meson_tac(@list.List([sub_fromnew()]))
  let t775 = @tactics.then_tac(@simp.rewrite_tac(@list.List([level_sem()])), t774)
  level_fromnew_c.set(@tactics.prove(@term_syntax.parse_term("∀ used : List[(Form) -> Bool], ∀ unused : List[(Form) -> Bool], ∀ c : (Form) -> Bool, ∀ n : Num, IN(c, level_sem((M : ((Num) -> Bool, (Num, List[Num]) -> Num, (Num, List[Num]) -> Bool)), (used, unused), n)) → MEM(c, unused) || (∃ m : Num, MEM(c, resolvents_sem(M, HD(SND(given_sem(M, m, (used, unused)))), CONS(HD(SND(given_sem(M, m, (used, unused)))), FST(given_sem(M, m, (used, unused)))))))"), t775))
}

///|
let level_fromnew_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LEVEL_FROMNEW")

///|
/// `LEVEL_FROMNEW`
pub fn level_fromnew() -> @kernel.Thm {
  level_fromnew_c.get()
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
}
