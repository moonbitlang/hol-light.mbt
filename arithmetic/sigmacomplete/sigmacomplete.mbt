// Translated from upstream Arithmetic/sigmacomplete.ml; edit this file directly.

///|
/// robinson
fn step_1() -> Unit raise {
  robinson_c.set(@pair.new_definition(@term_syntax.parse_term("(robinson : Form) == op_amp_amp(op_bang_bang(0, op_bang_bang(1, op_minus_minus_gt(op_eq_eq_eq(Suc(V(0)), Suc(V(1))), op_eq_eq_eq(V(0), V(1))))), op_amp_amp(op_bang_bang(1, op_lt_minus_gt(Not(op_eq_eq_eq(V(1), Z)), op_q_q(0, op_eq_eq_eq(V(1), Suc(V(0)))))), op_amp_amp(op_bang_bang(1, op_eq_eq_eq(op_plus_plus(Z, V(1)), V(1))), op_amp_amp(op_bang_bang(0, op_bang_bang(1, op_eq_eq_eq(op_plus_plus(Suc(V(0)), V(1)), Suc(op_plus_plus(V(0), V(1)))))), op_amp_amp(op_bang_bang(1, op_eq_eq_eq(op_star_star(Z, V(1)), Z)), op_amp_amp(op_bang_bang(0, op_bang_bang(1, op_eq_eq_eq(op_star_star(Suc(V(0)), V(1)), op_plus_plus(V(1), op_star_star(V(0), V(1)))))), op_amp_amp(op_bang_bang(0, op_bang_bang(1, op_lt_minus_gt(op_lt_lt_eq(V(0), V(1)), op_q_q(2, op_eq_eq_eq(op_plus_plus(V(0), V(2)), V(1)))))), op_bang_bang(0, op_bang_bang(1, op_lt_minus_gt(op_lt_lt(V(0), V(1)), op_lt_lt_eq(Suc(V(0)), V(1))))))))))))")))
}

///|
let robinson_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("robinson")

///|
/// `robinson`
pub fn robinson() -> @kernel.Thm {
  robinson_c.get()
}

///|
let suc_inj_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("suc_inj")

///|
/// `suc_inj`
pub fn suc_inj() -> @kernel.Thm {
  suc_inj_c.get()
}

///|
let num_cases_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("num_cases")

///|
/// `num_cases`
pub fn num_cases() -> @kernel.Thm {
  num_cases_c.get()
}

///|
let add_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("add_0")

///|
/// `add_0`
pub fn add_0() -> @kernel.Thm {
  add_0_c.get()
}

///|
let add_suc_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("add_suc")

///|
/// `add_suc`
pub fn add_suc() -> @kernel.Thm {
  add_suc_c.get()
}

///|
let mul_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("mul_0")

///|
/// `mul_0`
pub fn mul_0() -> @kernel.Thm {
  mul_0_c.get()
}

///|
let mul_suc_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("mul_suc")

///|
/// `mul_suc`
pub fn mul_suc() -> @kernel.Thm {
  mul_suc_c.get()
}

///|
let le_def_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("le_def")

///|
/// `le_def`
pub fn le_def() -> @kernel.Thm {
  le_def_c.get()
}

///|
let lt_def_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("lt_def")

///|
/// `lt_def`
pub fn lt_def() -> @kernel.Thm {
  lt_def_c.get()
}

///|
/// suc_inj, num_cases, add_0, add_suc, mul_0, mul_suc, le_def, lt_def
fn step_2() -> Unit raise {
  let t4 = @sets.set_rule(@term_syntax.parse_term("IN(robinson, {robinson})"))
  let t5 = @drule.match_mp(@derived.assume_())(t4)
  let t6 = @simp.gen_rewrite_rule(fn(x1 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s2 = @equal.rand_conv(x1)
    fn(x3 : @kernel.Term) -> @kernel.Thm raise {
      s2(x3)
    }
  }, @list.List([robinson()]))(t5)
  match @bool.conjuncts_rule(@simp.rewrite_rule(@list.List([@derived.meta_and()]))(t6)) {
    More(suc_inj, tail=More(num_cases, tail=More(add_0, tail=More(add_suc, tail=More(mul_0, tail=More(mul_suc, tail=More(le_def, tail=More(lt_def, tail=Empty)))))))) => {
      suc_inj_c.set(suc_inj)
      num_cases_c.set(num_cases)
      add_0_c.set(add_0)
      add_suc_c.set(add_suc)
      mul_0_c.set(mul_0)
      mul_suc_c.set(mul_suc)
      le_def_c.set(le_def)
      lt_def_c.set(lt_def)
      ()
    }
    _ => raise @lib.MatchFailure("tscript.ml:20:4")
  }
}

///|
/// suc_inj'
fn step_3() -> Unit raise {
  let t7 = @term_syntax.parse_term("(t : Term)")
  let t8 = @simp.rewrite_tac(@list.List([@derived.specl_rule(@list.List([@term_syntax.parse_term("(s : Term)"), t7]), suc_inj())]))
  suc_inj_p_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, op_bar_minus_minus({robinson}, op_minus_minus_gt(op_eq_eq_eq(Suc(s), Suc(t)), op_eq_eq_eq(s, t)))"), t8))
}

///|
let suc_inj_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("suc_inj'")

///|
/// `suc_inj'`
pub fn suc_inj_p() -> @kernel.Thm {
  suc_inj_p_c.get()
}

///|
/// num_cases'
fn step_4() -> Unit raise {
  let t37 = @meson.asm_meson_tac(@list.List([]))
  let t36 = @simp.rewrite_tac(@list.List([@fol.assign_v1()]))
  let t35 = @tactics.match_mp_tac(@fol.termsubst_trivial())
  let t34 = @tactics.conv_tac(@equal.sym_conv)
  let t33 = @tactics.match_mp_tac(@meson.meson(@list.List([@derived.imp_refl()]), @term_syntax.parse_term("(p : Form) == (q : Form) → op_bar_minus_minus((A : (Form) -> Bool), op_minus_minus_gt(p, q))")))
  let t32 = @simp.asm_rewrite_tac(@list.List([@fol.termsubst(), @fol.assign_v1()]))
  let t31 = @simp.rewrite_tac(@list.List([@fol.formsubst()]))
  let t30 = @simp.rewrite_tac(@list.List([@derived.iexists()]))
  let t28 = @tactics.exists_tac(@term_syntax.parse_term("formsubst(op_bar_eq_gt((z' : Num), V((z : Num))), op_eq_eq_eq((t : Term), Suc(V(z'))))"))
  let t29 = @list.List([@tactics.exists_tac(@term_syntax.parse_term("formsubst(op_bar_eq_gt((z : Num), V((z' : Num))), op_eq_eq_eq((t : Term), Suc(V(z))))")), t28])
  let t27 = @tactics.match_mp_tac(@derived.imp_trans())
  let t26 = @tactics.match_mp_tac(@derived.gen())
  let t25 = @simp.asm_rewrite_tac(@list.List([@fol.fv(), @sets.in_delete(), @sets.in_union(), @sets.in_sing(), @fol.fvt()]))
  let t24 = @tactics.match_mp_tac(@derived.ichoose())
  let t23 = @simp.asm_rewrite_tac(@list.List([@derived.imp_refl()]))
  let t22 = @class.asm_cases_tac(@term_syntax.parse_term("(z' : Num) == (z : Num)"))
  let t38 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@derived.imp_antisym()), t22), t23), @tactics.conj_tac), t24), t25), t26), t27), t29), t30), t31), t32), t33), @tactics.ap_thm_tac), @tactics.ap_term_tac), t34), t35), t36), t37)
  let t21 = @simp.asm_simp_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("IN((a : _), (s : (_) -> Bool)) → UNION(s, {a}) == s")), @fol.variant_finite(), @fol.fvt_finite()]))
  let t39 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("z'"), @class.cond_cases_tac), t21), t38])
  let t20 = @tactics.subgoal_then(@term_syntax.parse_term("!IN((z' : Num), FVT((t : Term)))"), fn(x17 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s18 = @tactics.assume_tac(x17)
    fn(x19 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s18(x19)
    }
  })
  let t16 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.imp_conj_alt()]))(@derived.iff_trans()))
  let t15 = @simp.rewrite_tac(@list.List([@calc_num.arith_eq()]))
  let t14 = @simp.rewrite_tac(@list.List([@sets.in_diff(), @sets.in_sing(), @theorems.unwind_thm2(), @equal.gsym(@theorems.conj_assoc()), @fol.assign_v1()]))
  let t13 = @simp.rewrite_tac(@list.List([@fol.fv(), @fol.fvt(), @sets.set_rule(@term_syntax.parse_term("DELETE(UNION({1}, {0}), 0) == DIFF({1}, {0})"))]))
  let t12 = @tactics.conv_tac(@equal.once_depth_conv(@derived.termsubst_conv))
  let t11 = @simp.rewrite_tac(@list.List([@fol.formsubst()]))
  let t9 = @drule.match_mp(@derived.spec())(num_cases())
  let t10 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(t : Term)"), t9))
  let t40 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t10), t11), t12), t13), t14), t15), @pair.let_tac), t16), t20), t39)
  num_cases_p_c.set(@tactics.prove(@term_syntax.parse_term("∀ t : Term, ∀ z : Num, !IN(z, FVT(t)) → op_bar_minus_minus({robinson}, op_lt_minus_gt(Not(op_eq_eq_eq(t, Z)), op_q_q(z, op_eq_eq_eq(t, Suc(V(z))))))"), t40))
}

///|
let num_cases_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("num_cases'")

///|
/// `num_cases'`
pub fn num_cases_p() -> @kernel.Thm {
  num_cases_p_c.get()
}

///|
/// add_0'
fn step_5() -> Unit raise {
  let t41 = @simp.rewrite_tac(@list.List([@derived.spec_rule(@term_syntax.parse_term("(t : Term)"), add_0())]))
  add_0_p_c.set(@tactics.prove(@term_syntax.parse_term("∀ t : Term, op_bar_minus_minus({robinson}, op_eq_eq_eq(op_plus_plus(Z, t), t))"), t41))
}

///|
let add_0_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("add_0'")

///|
/// `add_0'`
pub fn add_0_p() -> @kernel.Thm {
  add_0_p_c.get()
}

///|
/// add_suc'
fn step_6() -> Unit raise {
  let t42 = @term_syntax.parse_term("(t : Term)")
  let t43 = @simp.rewrite_tac(@list.List([@derived.specl_rule(@list.List([@term_syntax.parse_term("(s : Term)"), t42]), add_suc())]))
  add_suc_p_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, op_bar_minus_minus({robinson}, op_eq_eq_eq(op_plus_plus(Suc(s), t), Suc(op_plus_plus(s, t))))"), t43))
}

///|
let add_suc_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("add_suc'")

///|
/// `add_suc'`
pub fn add_suc_p() -> @kernel.Thm {
  add_suc_p_c.get()
}

///|
/// mul_0'
fn step_7() -> Unit raise {
  let t44 = @simp.rewrite_tac(@list.List([@derived.spec_rule(@term_syntax.parse_term("(t : Term)"), mul_0())]))
  mul_0_p_c.set(@tactics.prove(@term_syntax.parse_term("∀ t : Term, op_bar_minus_minus({robinson}, op_eq_eq_eq(op_star_star(Z, t), Z))"), t44))
}

///|
let mul_0_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("mul_0'")

///|
/// `mul_0'`
pub fn mul_0_p() -> @kernel.Thm {
  mul_0_p_c.get()
}

///|
/// mul_suc'
fn step_8() -> Unit raise {
  let t45 = @term_syntax.parse_term("(t : Term)")
  let t46 = @simp.rewrite_tac(@list.List([@derived.specl_rule(@list.List([@term_syntax.parse_term("(s : Term)"), t45]), mul_suc())]))
  mul_suc_p_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, op_bar_minus_minus({robinson}, op_eq_eq_eq(op_star_star(Suc(s), t), op_plus_plus(t, op_star_star(s, t))))"), t46))
}

///|
let mul_suc_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("mul_suc'")

///|
/// `mul_suc'`
pub fn mul_suc_p() -> @kernel.Thm {
  mul_suc_p_c.get()
}

///|
/// lt_def'
fn step_9() -> Unit raise {
  let t47 = @term_syntax.parse_term("(t : Term)")
  let t48 = @simp.rewrite_tac(@list.List([@derived.specl_rule(@list.List([@term_syntax.parse_term("(s : Term)"), t47]), lt_def())]))
  lt_def_p_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, op_bar_minus_minus({robinson}, op_lt_minus_gt(op_lt_lt(s, t), op_lt_lt_eq(Suc(s), t)))"), t48))
}

///|
let lt_def_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("lt_def'")

///|
/// `lt_def'`
pub fn lt_def_p() -> @kernel.Thm {
  lt_def_p_c.get()
}

///|
/// SIGMA1_COMPLETE_ADD
fn step_10() -> Unit raise {
  let t49 = @meson.asm_meson_tac(@list.List([add_0_p(), add_suc_p(), @derived.axiom_funcong(), @derived.eq_trans(), @derived.modusponens()]))
  let t50 = @tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([@arith.add_clauses(), @fol.numeral()]))), t49)
  sigma1_complete_add_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, op_bar_minus_minus({robinson}, op_eq_eq_eq(op_plus_plus(numeral(m), numeral(n)), numeral(m + n)))"), t50))
}

///|
let sigma1_complete_add_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMA1_COMPLETE_ADD")

///|
/// `SIGMA1_COMPLETE_ADD`
pub fn sigma1_complete_add() -> @kernel.Thm {
  sigma1_complete_add_c.get()
}

///|
/// SIGMA1_COMPLETE_MUL
fn step_11() -> Unit raise {
  let t54 = @meson.asm_meson_tac(@list.List([sigma1_complete_add(), @arith.add_sym(), @derived.eq_trans_rule()]))
  let t55 = @list.List([@meson.asm_meson_tac(@list.List([mul_suc_p(), @derived.eq_trans_rule(), @derived.axiom_funcong(), @derived.imp_trans(), @derived.modusponens(), @derived.imp_swap(), @derived.add_assum(), @derived.axiom_eqrefl()])), t54])
  let t53 = @tactics.exists_tac(@term_syntax.parse_term("op_plus_plus(numeral((n : Num)), numeral((m : Num) * n))"))
  let t52 = @tactics.match_mp_tac(@derived.eq_trans_rule())
  let t51 = @list.List([@meson.asm_meson_tac(@list.List([mul_0_p()])), @tactics.all_tac])
  let t56 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([@arith.add_clauses(), @arith.mult_clauses(), @fol.numeral()]))), t51), @tactics.gen_tac), t52), t53), @tactics.conj_tac), t55)
  sigma1_complete_mul_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, op_bar_minus_minus({robinson}, op_eq_eq_eq(op_star_star(numeral(m), numeral(n)), numeral(m * n)))"), t56))
}

///|
let sigma1_complete_mul_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMA1_COMPLETE_MUL")

///|
/// `SIGMA1_COMPLETE_MUL`
pub fn sigma1_complete_mul() -> @kernel.Thm {
  sigma1_complete_mul_c.get()
}

///|
/// SIGMA1_COMPLETE_TERM
fn step_12() -> Unit raise {
  let t57 = @meson.meson_tac(@list.List([]))
  let lemma = @tactics.prove(@term_syntax.parse_term("(∀ n : _, (p : Bool) && (x : _) == n → (P : (_) -> Bool)(n)) == (p → P(x))"), t57)
  let t75 = @meson.meson_tac(@list.List([sigma1_complete_add(), sigma1_complete_mul(), @derived.cong_suc(), @derived.cong_add(), @derived.cong_mul(), @derived.eq_trans_rule()]))
  let t74 = @simp.asm_rewrite_tac(@list.List([@fol.numeral()]))
  let t73 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.empty_union()])))
  let t72 = @tactics.disch_then(fn(x69 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x69
    let t71 = @tactics.mp_tac(th)
    @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t71)
  })
  let t68 = @tactics.repeat_tac(@tactics.gen_tac)
  let t67 = @tactics.repeat_tac(@tactics.conj_tac)
  let t66 = @simp.rewrite_tac(@list.List([lemma]))
  let t64 = @meson.meson_tac(@list.List([@derived.axiom_eqrefl(), @derived.add_assum()]))
  let t63 = @simp.rewrite_tac(@list.List([@fol.numeral()]))
  let t65 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then(fn(x62 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x59 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s60 = @tactics.subst1_tac(x59)
      fn(x61 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s60(x61)
      }
    })(@equal.sym(x62))
  })), t63), t64), @tactics.all_tac])
  let t58 = @simp.rewrite_tac(@list.List([@fol.termval(), @fol.fvt(), @sets.not_insert_empty()]))
  let t76 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@fol.term_induct())), t58), @tactics.conj_tac), t65), t66), t67), t68), t72), t73), t74), t75)
  sigma1_complete_term_c.set(@tactics.prove(@term_syntax.parse_term("∀ v : (Num) -> Num, ∀ t : Term, ∀ n : Num, FVT(t) == {} && termval(v, t) == n → op_bar_minus_minus({robinson}, op_eq_eq_eq(t, numeral(n)))"), t76))
}

///|
let sigma1_complete_term_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMA1_COMPLETE_TERM")

///|
/// `SIGMA1_COMPLETE_TERM`
pub fn sigma1_complete_term() -> @kernel.Thm {
  sigma1_complete_term_c.get()
}

///|
/// canonize_clauses
fn step_13() -> Unit raise {
  let lemma0 = @meson.meson(@list.List([@derived.imp_refl(), @derived.imp_swap(), @derived.modusponens(), @derived.axiom_doubleneg()]), @term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, op_bar_minus_minus(A, op_minus_minus_gt(op_minus_minus_gt(p, False), False)) == op_bar_minus_minus(A, p)"))
  let lemma1 = @meson.meson(@list.List([@derived.iff_imp1(), @derived.iff_imp2(), @derived.modusponens(), @derived.imp_trans()]), @term_syntax.parse_term("op_bar_minus_minus((A : (Form) -> Bool), op_lt_minus_gt((p : Form), (q : Form))) → op_bar_minus_minus(A, p) == op_bar_minus_minus(A, q) && op_bar_minus_minus(A, op_minus_minus_gt(p, False)) == op_bar_minus_minus(A, op_minus_minus_gt(q, False))"))
  let t79 = @drule.match_mp(lemma1)
  canonize_clauses_c.set(@lib.itlist(fn(x81 : @kernel.Thm, x82 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x80 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
      (fn(x77 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
        fn(x78 : @kernel.Thm) -> @kernel.Thm raise {
          @bool.conj(x77, x78)
        }
      })(t79(x80))
    })(@bool.spec_all(x81))(x82)
  }, @list.List([@derived.axiom_true(), @derived.axiom_not(), @derived.axiom_and(), @derived.axiom_or(), @derived.iff_def(), @derived.axiom_exists()]), lemma0))
}

///|
let canonize_clauses_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("canonize_clauses")

///|
/// `canonize_clauses`
pub fn canonize_clauses() -> @kernel.Thm {
  canonize_clauses_c.get()
}

///|
/// false_imp
fn step_14() -> Unit raise {
  false_imp_c.set(@meson.meson(@list.List([@derived.imp_truefalse(), @derived.modusponens()]), @term_syntax.parse_term("op_bar_minus_minus((A : (Form) -> Bool), (p : Form)) && op_bar_minus_minus(A, op_minus_minus_gt((q : Form), False)) → op_bar_minus_minus(A, op_minus_minus_gt(op_minus_minus_gt(p, q), False))")))
}

///|
let false_imp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("false_imp")

///|
/// `false_imp`
pub fn false_imp() -> @kernel.Thm {
  false_imp_c.get()
}

///|
/// true_imp
fn step_15() -> Unit raise {
  true_imp_c.set(@meson.meson(@list.List([@derived.axiom_addimp(), @derived.modusponens(), @derived.ex_falso(), @derived.imp_trans()]), @term_syntax.parse_term("op_bar_minus_minus((A : (Form) -> Bool), op_minus_minus_gt((p : Form), False)) || op_bar_minus_minus(A, (q : Form)) → op_bar_minus_minus(A, op_minus_minus_gt(p, q))")))
}

///|
let true_imp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("true_imp")

///|
/// `true_imp`
pub fn true_imp() -> @kernel.Thm {
  true_imp_c.get()
}

///|
/// CANONIZE_TAC
fn step_16() -> Unit raise {
  let t84 = @simp.rewrite_tac(@list.List([canonize_clauses(), @derived.imp_refl()]))
  let t83 = @tactics.match_mp_tac(true_imp())
  let t85 = @tactics.repeat_tac(@tactics.then_tac(@tactics.orelse_tac(@tactics.then_tac(@tactics.match_mp_tac(false_imp()), @tactics.conj_tac), t83), t84))
  canonize_tac_c.set(@tactics.then_tac(@simp.rewrite_tac(@list.List([canonize_clauses(), @derived.imp_refl()])), t85))
}

///|
let canonize_tac_c : @lib.Cell[@tactics.Tactic] = @lib.Cell::new("CANONIZE_TAC")

///|
/// `CANONIZE_TAC`
pub fn canonize_tac(x : @tactics.Goal) -> @tactics.Goalstate raise {
  (canonize_tac_c.get())(x)
}

///|
/// suc_inj_eq
fn step_17() -> Unit raise {
  let t86 = @meson.meson_tac(@list.List([suc_inj_p(), @derived.axiom_funcong(), @derived.imp_antisym()]))
  suc_inj_eq_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, op_bar_minus_minus({robinson}, op_lt_minus_gt(op_eq_eq_eq(Suc(s), Suc(t)), op_eq_eq_eq(s, t)))"), t86))
}

///|
let suc_inj_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("suc_inj_eq")

///|
/// `suc_inj_eq`
pub fn suc_inj_eq() -> @kernel.Thm {
  suc_inj_eq_c.get()
}

///|
/// suc_le_eq
fn step_18() -> Unit raise {
  let t104 = @simp.rewrite_tac(@list.List([@derived.axiom_eqrefl(), add_suc_p()]))
  let t103 = @tactics.match_mp_tac(@derived.cong_eq())
  let t102 = @simp.rewrite_tac(@list.List([suc_inj_eq()]))
  let t100 = @term_syntax.parse_term("op_eq_eq_eq(Suc(op_plus_plus(V(0), V(2))), Suc(V(1)))")
  let t101 = @tactics.trans_tac(@derived.iff_trans())(t100)
  let t99 = @tactics.match_mp_tac(@derived.exiff())
  let t97 = @term_syntax.parse_term("V(0)")
  let t98 = @simp.rewrite_tac(@list.List([@lib.itlist(@derived.spec_rule, @list.List([@term_syntax.parse_term("V(1)"), t97]), le_def())]))
  let t96 = @simp.gen_rewrite_tac(fn(x93 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s94 = @equal.rand_conv(x93)
    fn(x95 : @kernel.Term) -> @kernel.Thm raise {
      s94(x95)
    }
  }, @list.List([@derived.iff_sym()]))
  let t91 = @term_syntax.parse_term("op_q_q(2, op_eq_eq_eq(op_plus_plus(V(0), V(2)), V(1)))")
  let t92 = @tactics.trans_tac(@derived.iff_trans())(t91)
  let t89 = @term_syntax.parse_term("Suc(V(0))")
  let t90 = @simp.rewrite_tac(@list.List([@lib.itlist(@derived.spec_rule, @list.List([@term_syntax.parse_term("Suc(V(1))"), t89]), le_def())]))
  let t88 = @term_syntax.parse_term("op_q_q(2, op_eq_eq_eq(op_plus_plus(Suc(V(0)), V(2)), Suc(V(1))))")
  let t105 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x87 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @derived.gens_tac(@list.List([0L, 1L]), x87), @tactics.trans_tac(@derived.iff_trans())(t88)), t90), t92), t96), t98), t99), t101), t102), t103), t104)
  suc_le_eq_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, op_bar_minus_minus({robinson}, op_lt_minus_gt(op_lt_lt_eq(Suc(s), Suc(t)), op_lt_lt_eq(s, t)))"), t105))
}

///|
let suc_le_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("suc_le_eq")

///|
/// `suc_le_eq`
pub fn suc_le_eq() -> @kernel.Thm {
  suc_le_eq_c.get()
}

///|
/// le_iff_lt
fn step_19() -> Unit raise {
  let t109 = @simp.rewrite_tac(@list.List([suc_le_eq(), lt_def_p()]))
  let t108 = @simp.once_rewrite_tac(@list.List([@derived.iff_sym()]))
  let t106 = @term_syntax.parse_term("op_lt_lt_eq(Suc((s : Term)), Suc((t : Term)))")
  let t107 = @tactics.trans_tac(@derived.iff_trans())(t106)
  let t110 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t107), t108), t109)
  le_iff_lt_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, op_bar_minus_minus({robinson}, op_lt_minus_gt(op_lt_lt_eq(s, t), op_lt_lt(s, Suc(t))))"), t110))
}

///|
let le_iff_lt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("le_iff_lt")

///|
/// `le_iff_lt`
pub fn le_iff_lt() -> @kernel.Thm {
  le_iff_lt_c.get()
}

///|
/// suc_lt_eq
fn step_20() -> Unit raise {
  let t111 = @meson.meson_tac(@list.List([@derived.iff_sym(), @derived.iff_trans(), le_iff_lt(), lt_def_p()]))
  suc_lt_eq_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, op_bar_minus_minus({robinson}, op_lt_minus_gt(op_lt_lt(Suc(s), Suc(t)), op_lt_lt(s, t)))"), t111))
}

///|
let suc_lt_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("suc_lt_eq")

///|
/// `suc_lt_eq`
pub fn suc_lt_eq() -> @kernel.Thm {
  suc_lt_eq_c.get()
}

///|
/// not_suc_eq_0
fn step_21() -> Unit raise {
  let t124 = @meson.meson_tac(@list.List([@derived.iff_imp2(), @derived.modusponens(), @derived.spec_rule(@term_syntax.parse_term("Suc(V(1))"), num_cases())]))
  let t123 = @simp.rewrite_tac(@list.List([@derived.axiom_eqrefl()]))
  let t122 = @tactics.conv_tac(@equal.rand_conv(@derived.formsubst_conv))
  let t121 = @tactics.exists_tac(@term_syntax.parse_term("V(1)"))
  let t125 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@derived.exists_intro()), t121), t122), t123), t124])
  let t120 = @tactics.subgoal_then(@term_syntax.parse_term("op_bar_minus_minus({robinson}, op_q_q(0, op_eq_eq_eq(Suc(V(1)), Suc(V(0)))))"), fn(x117 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s118 = @tactics.mp_tac(x117)
    fn(x119 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s118(x119)
    }
  })
  let t116 = @list.List([@tactics.all_tac, @simp.rewrite_tac(@list.List([canonize_clauses()]))])
  let t115 = @tactics.subgoal_then(@term_syntax.parse_term("op_bar_minus_minus({robinson}, Not(op_eq_eq_eq(Suc(V(1)), Z)))"), fn(x112 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s113 = @tactics.mp_tac(x112)
    fn(x114 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s113(x114)
    }
  })
  let t126 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@derived.gen_tac(1L), t115), t116), t120), t125)
  not_suc_eq_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ t : Term, op_bar_minus_minus({robinson}, op_minus_minus_gt(op_eq_eq_eq(Suc(t), Z), False))"), t126))
}

///|
let not_suc_eq_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("not_suc_eq_0")

///|
/// `not_suc_eq_0`
pub fn not_suc_eq_0() -> @kernel.Thm {
  not_suc_eq_0_c.get()
}

///|
/// not_suc_le_0
fn step_22() -> Unit raise {
  let t156 = @simp.rewrite_tac(@list.List([add_suc_p()]))
  let t155 = @simp.rewrite_tac(@list.List([@derived.axiom_eqrefl()]))
  let t154 = @tactics.match_mp_tac(@derived.cong_eq())
  let t153 = @tactics.match_mp_tac(@derived.iff_imp1())
  let t152 = @simp.rewrite_tac(@list.List([not_suc_eq_0()]))
  let t150 = @term_syntax.parse_term("op_eq_eq_eq(Suc(op_plus_plus(V(0), V(2))), Z)")
  let t151 = @tactics.trans_tac(@derived.imp_trans())(t150)
  let t149 = @tactics.match_mp_tac(@derived.gen())
  let t148 = @simp.rewrite_tac(@list.List([@fol.fv(), @sets.not_in_empty()]))
  let t147 = @tactics.match_mp_tac(@derived.ichoose())
  let t144 = @term_syntax.parse_term("Suc(V(0))")
  let t145 = @tactics.accept_tac(@lib.itlist(@derived.spec_rule, @list.List([@term_syntax.parse_term("Z"), t144]), le_def()))
  let t143 = @tactics.match_mp_tac(@derived.iff_imp1())
  let t146 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.imp_conj()]))(@derived.imp_trans())), t143), t145)])
  let t142 = @tactics.subgoal_then(@term_syntax.parse_term("op_bar_minus_minus({robinson}, op_minus_minus_gt(op_q_q(2, op_eq_eq_eq(op_plus_plus(Suc(V(0)), V(2)), Z)), False))"), fn(x139 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s140 = @tactics.mp_tac(x139)
    fn(x141 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s140(x141)
    }
  })
  let t138 = @tactics.match_mp_tac(@derived.gen())
  let t134 = @term_syntax.parse_term("(s : Term)")
  let t137 = @list.List([@tactics.all_tac, @tactics.disch_then(fn(x136 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x131 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s132 = @tactics.accept_tac(x131)
      fn(x133 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s132(x133)
      }
    })(((x135 : @kernel.Thm) => @derived.spec_rule(t134, x135))(x136))
  })])
  let t130 = @tactics.subgoal_then(@term_syntax.parse_term("op_bar_minus_minus({robinson}, op_bang_bang(0, op_minus_minus_gt(op_lt_lt_eq(Suc(V(0)), Z), False)))"), fn(x127 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s128 = @tactics.mp_tac(x127)
    fn(x129 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s128(x129)
    }
  })
  let t157 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(s : Term)")), t130), t137), t138), t142), t146), t147), t148), t149), t151), t152), t153), t154), t155), t156)
  not_suc_le_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ t : Term, op_bar_minus_minus({robinson}, op_minus_minus_gt(op_lt_lt_eq(Suc(t), Z), False))"), t157))
}

///|
let not_suc_le_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("not_suc_le_0")

///|
/// `not_suc_le_0`
pub fn not_suc_le_0() -> @kernel.Thm {
  not_suc_le_0_c.get()
}

///|
/// not_lt_0
fn step_23() -> Unit raise {
  let t158 = @meson.meson_tac(@list.List([not_suc_le_0(), lt_def_p(), @derived.imp_trans(), @derived.iff_imp1()]))
  not_lt_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ t : Term, op_bar_minus_minus({robinson}, op_minus_minus_gt(op_lt_lt(t, Z), False))"), t158))
}

///|
let not_lt_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("not_lt_0")

///|
/// `not_lt_0`
pub fn not_lt_0() -> @kernel.Thm {
  not_lt_0_c.get()
}

///|
/// add_0_right
fn step_24() -> Unit raise {
  let t160 = @simp.rewrite_tac(@list.List([@fol.numeral(), @arith.add_clauses()]))
  let t159 = @term_syntax.parse_term("0")
  let t161 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(n : Num)"), t159]), sigma1_complete_add()))), t160)
  add_0_right_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, op_bar_minus_minus({robinson}, op_eq_eq_eq(op_plus_plus(numeral(n), Z), numeral(n)))"), t161))
}

///|
let add_0_right_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("add_0_right")

///|
/// `add_0_right`
pub fn add_0_right() -> @kernel.Thm {
  add_0_right_c.get()
}

///|
/// ATOM_EQ_FALSE
fn step_25() -> Unit raise {
  let t168 = @meson.asm_meson_tac(@list.List([suc_inj_eq(), @derived.imp_trans(), @derived.iff_imp1(), @derived.iff_imp2()]))
  let t167 = @simp.rewrite_tac(@list.List([@fol.numeral(), not_suc_eq_0(), @arith.lt_suc(), @nums.suc_inj()]))
  let t166 = @simp.rewrite_tac(@list.List([@bool.conjunct1(@arith.lt())]))
  let t165 = @simp.once_rewrite_tac(@list.List([@theorems.swap_forall_thm()]))
  let t164 = @list.List([@meson.meson_tac(@list.List([@derived.eq_sym(), @derived.imp_trans()])), @tactics.all_tac])
  let t163 = @simp.rewrite_tac(@list.List([]))
  let t162 = @tactics.match_mp_tac(@arith.wlog_lt())
  let t169 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@theorems.swap_forall_thm()])), t162), t163), @tactics.conj_tac), t164), t165), @nums.induct_tac), t166), @nums.induct_tac), t167), t168)
  atom_eq_false_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, !(m == n) → op_bar_minus_minus({robinson}, op_minus_minus_gt(op_eq_eq_eq(numeral(m), numeral(n)), False))"), t169))
}

///|
let atom_eq_false_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ATOM_EQ_FALSE")

///|
/// `ATOM_EQ_FALSE`
pub fn atom_eq_false() -> @kernel.Thm {
  atom_eq_false_c.get()
}

///|
/// ATOM_LE_FALSE
fn step_26() -> Unit raise {
  let t171 = @meson.asm_meson_tac(@list.List([suc_le_eq(), @derived.imp_trans(), @derived.iff_imp1(), @derived.iff_imp2()]))
  let t170 = @simp.rewrite_tac(@list.List([@fol.numeral(), not_suc_le_0(), @arith.lt_suc()]))
  let t172 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([@bool.conjunct1(@arith.lt())]))), @nums.induct_tac), t170), t171)
  atom_le_false_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, n < m → op_bar_minus_minus({robinson}, op_minus_minus_gt(op_lt_lt_eq(numeral(m), numeral(n)), False))"), t172))
}

///|
let atom_le_false_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ATOM_LE_FALSE")

///|
/// `ATOM_LE_FALSE`
pub fn atom_le_false() -> @kernel.Thm {
  atom_le_false_c.get()
}

///|
/// ATOM_LT_FALSE
fn step_27() -> Unit raise {
  let t181 = @meson.asm_meson_tac(@list.List([lt_def_p(), @derived.imp_trans(), @derived.iff_imp1(), @derived.iff_imp2()]))
  let t180 = @simp.rewrite_tac(@list.List([@fol.numeral()]))
  let t177 = @drule.match_mp(atom_le_false())
  let t179 = @tactics.disch_then(fn(x178 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x174 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s175 = @tactics.mp_tac(x174)
      fn(x176 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s175(x176)
      }
    })(t177(x178))
  })
  let t173 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.lt_suc_le())]))
  let t182 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t173), t179), t180), t181)
  atom_lt_false_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, n <= m → op_bar_minus_minus({robinson}, op_minus_minus_gt(op_lt_lt(numeral(m), numeral(n)), False))"), t182))
}

///|
let atom_lt_false_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ATOM_LT_FALSE")

///|
/// `ATOM_LT_FALSE`
pub fn atom_lt_false() -> @kernel.Thm {
  atom_lt_false_c.get()
}

///|
/// ATOM_EQ_TRUE
fn step_28() -> Unit raise {
  let t183 = @meson.meson_tac(@list.List([@derived.axiom_eqrefl()]))
  atom_eq_true_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, m == n → op_bar_minus_minus({robinson}, op_eq_eq_eq(numeral(m), numeral(n)))"), t183))
}

///|
let atom_eq_true_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ATOM_EQ_TRUE")

///|
/// `ATOM_EQ_TRUE`
pub fn atom_eq_true() -> @kernel.Thm {
  atom_eq_true_c.get()
}

///|
/// ATOM_LE_TRUE
fn step_29() -> Unit raise {
  let t195 = @simp.rewrite_tac(@list.List([sigma1_complete_add()]))
  let t194 = @tactics.conv_tac(@equal.rand_conv(@derived.formsubst_conv))
  let t193 = @tactics.exists_tac(@term_syntax.parse_term("numeral((n : Num))"))
  let t196 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@derived.exists_intro()), t193), t194), t195)
  let t192 = @meson.meson_tac(@list.List([@derived.iff_imp2()]))
  let t191 = @term_syntax.parse_term("numeral((m : Num))")
  let t197 = @list.List([@tactics.then_tac(@tactics.mp_tac(@lib.itlist(@derived.spec_rule, @list.List([@term_syntax.parse_term("numeral((m : Num) + (n : Num))"), t191]), le_def())), t192), t196])
  let t190 = @tactics.exists_tac(@term_syntax.parse_term("op_q_q(2, op_eq_eq_eq(op_plus_plus(numeral((m : Num)), V(2)), numeral(m + (n : Num))))"))
  let t189 = @tactics.match_mp_tac(@derived.modusponens())
  let t188 = @tactics.repeat_tac(@tactics.gen_tac)
  let t187 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([@arith.le_exists()]))])
  let t198 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, op_bar_minus_minus({robinson}, op_lt_lt_eq(numeral(m), numeral(m + n)))"), fn(x184 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s185 = @tactics.mp_tac(x184)
    fn(x186 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s185(x186)
    }
  }), t187), t188), t189), t190), @tactics.conj_tac), t197)
  atom_le_true_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, m <= n → op_bar_minus_minus({robinson}, op_lt_lt_eq(numeral(m), numeral(n)))"), t198))
}

///|
let atom_le_true_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ATOM_LE_TRUE")

///|
/// `ATOM_LE_TRUE`
pub fn atom_le_true() -> @kernel.Thm {
  atom_le_true_c.get()
}

///|
/// ATOM_LT_TRUE
fn step_30() -> Unit raise {
  let t207 = @meson.asm_meson_tac(@list.List([lt_def_p(), @derived.modusponens(), @derived.iff_imp1(), @derived.iff_imp2()]))
  let t206 = @simp.rewrite_tac(@list.List([@fol.numeral()]))
  let t203 = @drule.match_mp(atom_le_true())
  let t205 = @tactics.disch_then(fn(x204 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x200 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s201 = @tactics.mp_tac(x200)
      fn(x202 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s201(x202)
      }
    })(t203(x204))
  })
  let t199 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.le_suc_lt())]))
  let t208 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t199), t205), t206), t207)
  atom_lt_true_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, m < n → op_bar_minus_minus({robinson}, op_lt_lt(numeral(m), numeral(n)))"), t208))
}

///|
let atom_lt_true_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ATOM_LT_TRUE")

///|
/// `ATOM_LT_TRUE`
pub fn atom_lt_true() -> @kernel.Thm {
  atom_lt_true_c.get()
}

///|
/// FORMSUBST_FORMSUBST_SAME_NONE
fn step_31() -> Unit raise {
  let t230 = @simp.asm_rewrite_tac(@list.List([@fol.assign_v1()]))
  let t229 = @tactics.match_mp_tac(@fol.valmod_trivial())
  let t231 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("∀ u : Term, op_bar_minus_gt((y : Num), V(y), op_bar_eq_gt((x : Num), u)) == op_bar_eq_gt(x, u)"), fn(x227 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x227
    @simp.asm_rewrite_tac(@list.List([th]))
  }), @tactics.gen_tac), t229), t230)
  let t226 = @simp.simp_tac(@list.List([@fol.valmod_trivial(), @fol.formsubst_triv()]))
  let t232 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@fol.assign(), @fol.valmod_valmod_basic()])), t226), t231])
  let t233 = @tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("(y : Num) == (x : Num)")), t232)
  let t225 = @term_syntax.parse_term("(p : Form)")
  let t234 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(y : Num)"), t225]))), @tactics.disch_tac), t233)
  let t224 = @simp.asm_rewrite_tac(@list.List([@fol.termsubst(), @fol.assign_v1()]))
  let t223 = @simp.rewrite_tac(@list.List([@fol.assign_v1()]))
  let t222 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Num)"))
  let t221 = @simp.rewrite_tac(@list.List([@trivia.o_def(), @class.fun_eq_thm()]))
  let t220 = @simp.rewrite_tac(@list.List([@fol.termsubst_termsubst()]))
  let t235 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), @tactics.binop_tac), t220), @tactics.ap_thm_tac), @tactics.ap_term_tac), t221), t222), t223), @class.cond_cases_tac), t224), t234])
  let t219 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((p : Bool) && (q : Bool) && (r : Bool)) && (s : Bool) → p && q && r && s")))
  let t218 = @simp.simp_tac(@list.List([@fol.formsubst()]))
  let t217 = @simp.asm_simp_tac(@list.List([@fol.formsubst_safe_for(), @fol.safe_for_assign(), @sets.in_sing(), @sets.not_in_empty()]))
  let t216 = @tactics.match_mp_tac(@fol.form_induct())
  let t214 = @tactics.asm_tac(@sets.set_tac)(@list.List([@fol.fvt()]))
  let t215 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@fol.safe_for_assign(), @fol.termsubst_fvt(), @fol.assign_v1()]))), t214), @tactics.all_tac])
  let t213 = @tactics.subgoal_then(@term_syntax.parse_term("∀ y : Num, safe_for(y, op_bar_eq_gt((x : Num), termsubst(op_bar_eq_gt(x, (s : Term)), (t : Term))))"), fn(x210 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s211 = @tactics.assume_tac(x210)
    fn(x212 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s211(x212)
    }
  })
  let t209 = @tactics.repeat_tac(@tactics.gen_tac)
  let t236 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.right_forall_imp_thm()])), t209), @tactics.strip_tac), t213), t215), t216), t217), t218), t219), @tactics.conj_tac), t235)
  formsubst_formsubst_same_none_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, ∀ x : Num, ∀ p : Form, FVT(t) == {x} && FVT(s) == {} → formsubst(op_bar_eq_gt(x, s), formsubst(op_bar_eq_gt(x, t), p)) == formsubst(op_bar_eq_gt(x, termsubst(op_bar_eq_gt(x, s), t)), p)"), t236))
}

///|
let formsubst_formsubst_same_none_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FORMSUBST_FORMSUBST_SAME_NONE")

///|
/// `FORMSUBST_FORMSUBST_SAME_NONE`
pub fn formsubst_formsubst_same_none() -> @kernel.Thm {
  formsubst_formsubst_same_none_c.get()
}

///|
/// num_cases_rule
fn step_32() -> Unit raise {
  let t250 = @simp.rewrite_tac(@list.List([@derived.isubst(), @derived.eq_sym()]))
  let t248 = @term_syntax.parse_term("op_eq_eq_eq((t : Term), V((x : Num)))")
  let t249 = @tactics.trans_tac(@derived.imp_trans())(t248)
  let t247 = @tactics.conv_tac(@lib.funpow(3, fn(x244 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s245 = @equal.rand_conv(x244)
    fn(x246 : @kernel.Term) -> @kernel.Thm raise {
      s245(x246)
    }
  }, @equal.subs_conv(@list.List([@equal.sym(@bool.spec(@term_syntax.parse_term("(x : Num)"), @fol.assign_triv()))]))))
  let t243 = @simp.gen_rewrite_tac((x242 : (@kernel.Term) -> @kernel.Thm raise) => @lib.funpow(3, fn(x239 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s240 = @equal.rand_conv(x239)
    fn(x241 : @kernel.Term) -> @kernel.Thm raise {
      s240(x241)
    }
  }, x242), @list.List([@equal.gsym(@fol.formsubst_triv())]))
  let t238 = @tactics.match_mp_tac(@derived.imp_swap())
  let t237 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.imp_conj()]))(@derived.modusponens()))
  let t251 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t237), t238), t243), t247), t249), t250)
  let lemma = @tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ x : Num, ∀ t : Term, op_bar_minus_minus(A, formsubst(op_bar_eq_gt(x, t), p)) → op_bar_minus_minus(A, op_minus_minus_gt(op_eq_eq_eq(V(x), t), p))"), t251)
  let t328 = @meson.meson_tac(@list.List([@derived.imp_swap(), @derived.axiom_not(), @derived.iff_imp1(), @derived.imp_trans()]))
  let t327 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.imp_conj_alt()]))(@derived.imp_trans()))
  let t326 = @simp.rewrite_tac(@list.List([canonize_clauses()]))
  let t323 = @drule.match_mp(@derived.iff_imp1())
  let t325 = @tactics.disch_then(fn(x324 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x320 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s321 = @tactics.mp_tac(x320)
      fn(x322 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s321(x322)
      }
    })(t323(x324))
  })
  let t319 = @simp.asm_rewrite_tac(@list.List([@fol.fvt(), @sets.in_sing()]))
  let t317 = @term_syntax.parse_term("(x : Num)")
  let t318 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("V((z : Num))"), t317]), num_cases_p()))
  let t316 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.imp_conj_alt()]))(@derived.modusponens()))
  let t313 = @drule.match_mp(@derived.ante_disj())
  let t315 = @tactics.disch_then(fn(x314 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x310 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s311 = @tactics.mp_tac(x310)
      fn(x312 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s311(x312)
      }
    })(t313(x314))
  })
  let t309 = @simp.asm_rewrite_tac(@list.List([@theorems.imp_imp()]))
  let t306 = @drule.match_mp(lemma)
  let t308 = @tactics.first_x_assum(fn(x307 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x303 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s304 = @tactics.mp_tac(x303)
      fn(x305 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s304(x305)
      }
    })(t306(x307))
  })
  let t300 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.imp_conj()]))(@derived.ichoose()))
  let t302 = @tactics.disch_then(fn(x301 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x297 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s298 = @tactics.mp_tac(x297)
      fn(x299 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s298(x299)
      }
    })(t300(x301))
  })
  let t294 = @drule.match_mp(@derived.gen())
  let t291 = @term_syntax.parse_term("(x : Num)")
  let t296 = @tactics.disch_then(fn(x295 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x293 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x288 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s289 = @tactics.mp_tac(x288)
        fn(x290 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s289(x290)
        }
      })(((x292 : @kernel.Thm) => @bool.spec(t291, x292))(x293))
    })(t294(x295))
  })
  let t285 = @drule.match_mp(lemma)
  let t287 = @tactics.first_x_assum(fn(x286 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x282 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s283 = @tactics.mp_tac(x282)
      fn(x284 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s283(x284)
      }
    })(t285(x286))
  })
  let t281 = @tactics.match_mp_tac(@derived.gen())
  let t280 = @tactics.match_mp_tac(@derived.spec())
  let t279 = @tactics.repeat_tac(@tactics.strip_tac)
  let t277 = @term_syntax.parse_term("(p : Form)")
  let t278 = @tactics.spec_tac(@term_syntax.parse_term("formsubst(op_bar_eq_gt((x : Num), V((z : Num))), (p : Form))"), t277)
  let t275 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t274 = @simp.asm_rewrite_tac(@list.List([@fol.fvt()]))
  let t276 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.formsubst_fv(), @sets.in_elim_thm(), @fol.assign_v1(), @class.not_exists_thm()])), @tactics.gen_tac), @class.cond_cases_tac), t274), t275), @tactics.all_tac])
  let t273 = @tactics.subgoal_then(@term_syntax.parse_term("!IN((x : Num), FV(formsubst(op_bar_eq_gt(x, V((z : Num))), (p : Form))))"), fn(x270 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s271 = @tactics.mp_tac(x270)
    fn(x272 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s271(x272)
    }
  })
  let t269 = @tactics.first_x_assum(fn(x267 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x267
    @simp.once_rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@derived.formsubst_twice())(th))]))
  })
  let t265 = @simp.simp_tac(@list.List([@derived.vars_finite(), @sets.finite_insert(), @sets.subset_refl()]))
  let t264 = @tactics.match_mp_tac(@fol.not_in_variant())
  let t262 = @equal.gsym(@sets.in_insert())
  let t263 = @simp.rewrite_tac(@list.List([@equal.gsym(@class.de_morgan_thm()), t262]))
  let t266 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("VARIANT(INSERT((x : Num), VARS((p : Form))))")), t263), t264), t265), @tactics.all_tac])
  let t261 = @tactics.subgoal_then(@term_syntax.parse_term("∃ z : Num, !(z == (x : Num)) && !IN(z, VARS((p : Form)))"), @tactics.strip_assume_tac)
  let t260 = @tactics.conv_tac(@equal.rand_conv(@equal.subs_conv(@list.List([@equal.sym(@bool.spec(@term_syntax.parse_term("(x : Num)"), @fol.assign_triv()))]))))
  let t259 = @simp.gen_rewrite_tac(fn(x258 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x252 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s253 = @equal.rand_conv(x252)
      fn(x254 : @kernel.Term) -> @kernel.Thm raise {
        s253(x254)
      }
    })((fn(x255 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s256 = @equal.rand_conv(x255)
      fn(x257 : @kernel.Term) -> @kernel.Thm raise {
        s256(x257)
      }
    })(x258))
  }, @list.List([@equal.gsym(@fol.formsubst_triv())]))
  let t329 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t259), t260), t261), t266), t269), t273), t276), t278), t279), t280), t281), t287), t296), t302), t308), t309), t315), t316), t318), t319), t325), t326), t327), t328)
  num_cases_rule_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ x : Num, op_bar_minus_minus({robinson}, formsubst(op_bar_eq_gt(x, Z), p)) && op_bar_minus_minus({robinson}, formsubst(op_bar_eq_gt(x, Suc(V(x))), p)) → op_bar_minus_minus({robinson}, p)"), t329))
}

///|
let num_cases_rule_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("num_cases_rule")

///|
/// `num_cases_rule`
pub fn num_cases_rule() -> @kernel.Thm {
  num_cases_rule_c.get()
}

///|
/// SIGMAPI1_COMPLETE
fn step_33() -> Unit raise {
  let t372 = @simp.rewrite_tac(@list.List([@fol.termsubst(), @fol.assign_v1(), @fol.numeral()]))
  let t371 = @tactics.disch_then(fn(x368 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s369 = @tactics.subst1_tac(x368)
    fn(x370 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s369(x370)
    }
  })
  let t367 = @simp.rewrite_tac(@list.List([@fol.fvt(), @fol.fvt_numeral()]))
  let t361 = @drule.part_match(fn(x360 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x360))
  }, formsubst_formsubst_same_none())
  let t356 = @tactics.match_mp_tac(@theorems.eq_imp())
  let t355 = @simp.asm_rewrite_tac(@list.List([@arith.lt_suc()]))
  let t351 = @term_syntax.parse_term("SUC((m : Num))")
  let t354 = @tactics.first_x_assum(fn(x353 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x348 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s349 = @tactics.mp_tac(x348)
      fn(x350 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s349(x350)
      }
    })(((x352 : @kernel.Thm) => @bool.spec(t351, x352))(x353))
  })
  let t347 = @tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)"))
  let t346 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t345 = @tactics.exists_tac(@term_syntax.parse_term("(x : Num)"))
  let t344 = @tactics.match_mp_tac(@derived.spec_var())
  let t343 = @list.List([@meson.meson_tac(@list.List([suc_lt_eq(), @derived.iff_imp1()])), @tactics.all_tac])
  let t341 = @term_syntax.parse_term("op_lt_lt(V((x : Num)), numeral((n : Num)))")
  let t342 = @tactics.trans_tac(@derived.imp_trans())(t341)
  let t340 = @simp.rewrite_tac(@list.List([@fol.formsubst(), @fol.termsubst(), @derived.termsubst_numeral(), @fol.assign_v1()]))
  let t338 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t337 = @simp.rewrite_tac(@list.List([@equal.gsym(@fol.numeral())]))
  let t336 = @tactics.match_mp_tac(@derived.add_assum())
  let t339 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@fol.formsubst()])), t336), t337), t338), @int.arith_tac), @tactics.all_tac])
  let t335 = @tactics.exists_tac(@term_syntax.parse_term("(x : Num)"))
  let t334 = @tactics.match_mp_tac(num_cases_rule())
  let t333 = @tactics.match_mp_tac(@derived.gen())
  let t332 = @list.List([@meson.asm_meson_tac(@list.List([@derived.gen(), @derived.imp_trans(), @derived.ex_falso(), not_lt_0()])), @tactics.all_tac])
  let t331 = @simp.rewrite_tac(@list.List([@fol.numeral()]))
  let t330 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : Form)"))
  let t373 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @nums.induct_tac), t330), @tactics.disch_tac), t331), t332), t333), t334), t335), @tactics.conj_tac), t339), t340), t342), @tactics.conj_tac), t343), t344), t345), t346), t347), @tactics.disch_tac), t354), t355), t356), @tactics.ap_term_tac), fn(x366 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x365 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x363 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x362 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x357 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            let s358 = @tactics.mp_tac(x357)
            fn(x359 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
              s358(x359)
            }
          })(t361(x362))
        })(@kernel.rand(x363))
      })((fn(x364 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term raise {
        x364.1
      })(x365))
    })(x366)(x366)
  }), t367), t371), t372)
  let lemma1 = @tactics.prove(@term_syntax.parse_term("∀ x : Num, ∀ n : Num, ∀ p : Form, (∀ m : Num, m < n → op_bar_minus_minus({robinson}, formsubst(op_bar_eq_gt(x, numeral(m)), p))) → op_bar_minus_minus({robinson}, op_bang_bang(x, op_minus_minus_gt(op_lt_lt(V(x), numeral(n)), p)))"), t373)
  let t387 = @meson.meson_tac(@list.List([@derived.iff_imp1(), le_iff_lt()]))
  let t386 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.imp_conj()]))(@derived.imp_trans()))
  let t385 = @simp.rewrite_tac(@list.List([@fol.numeral()]))
  let t382 = @drule.match_mp(@derived.spec_var())
  let t384 = @tactics.first_assum(fn(x383 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x379 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s380 = @tactics.mp_tac(x379)
      fn(x381 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s380(x381)
      }
    })(t382(x383))
  })
  let t378 = @tactics.match_mp_tac(@derived.gen())
  let t377 = @simp.asm_rewrite_tac(@list.List([@arith.lt_suc_le()]))
  let t374 = @term_syntax.parse_term("(p : Form)")
  let t375 = @term_syntax.parse_term("SUC((n : Num))")
  let t376 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Num)"), t375, t374]), lemma1))
  let t388 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t376), t377), @tactics.disch_tac), t378), t384), t385), t386), t387)
  let lemma2 = @tactics.prove(@term_syntax.parse_term("∀ x : Num, ∀ n : Num, ∀ p : Form, (∀ m : Num, m <= n → op_bar_minus_minus({robinson}, formsubst(op_bar_eq_gt(x, numeral(m)), p))) → op_bar_minus_minus({robinson}, op_bang_bang(x, op_minus_minus_gt(op_lt_lt_eq(V(x), numeral(n)), p)))"), t388)
  let t403 = @meson.asm_meson_tac(@list.List([]))
  let t402 = @tactics.match_mp_tac(sigma1_complete_term())
  let t401 = @simp.rewrite_tac(@list.List([@derived.axiom_eqrefl()]))
  let t400 = @tactics.match_mp_tac(@derived.cong_lt())
  let t399 = @tactics.match_mp_tac(@derived.iff_imp1())
  let t398 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.imp_conj()]))(@derived.imp_trans()))
  let t395 = @drule.match_mp(lemma1)
  let t393 = @drule.match_mp(@derived.spec_var())
  let t397 = @tactics.first_assum(fn(x396 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x394 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x390 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s391 = @tactics.mp_tac(x390)
        fn(x392 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s391(x392)
        }
      })(t393(x394))
    })(t395(x396))
  })
  let t389 = @tactics.match_mp_tac(@derived.gen())
  let t404 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t389), t397), t398), t399), t400), t401), t402), t403)
  let lemma3 = @tactics.prove(@term_syntax.parse_term("∀ v : (Num) -> Num, ∀ x : Num, ∀ t : Term, ∀ p : Form, FVT(t) == {} && (∀ m : Num, m < termval(v, t) → op_bar_minus_minus({robinson}, formsubst(op_bar_eq_gt(x, numeral(m)), p))) → op_bar_minus_minus({robinson}, op_bang_bang(x, op_minus_minus_gt(op_lt_lt(V(x), t), p)))"), t404)
  let t419 = @meson.asm_meson_tac(@list.List([]))
  let t418 = @tactics.match_mp_tac(sigma1_complete_term())
  let t417 = @simp.rewrite_tac(@list.List([@derived.axiom_eqrefl()]))
  let t416 = @tactics.match_mp_tac(@derived.cong_le())
  let t415 = @tactics.match_mp_tac(@derived.iff_imp1())
  let t414 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.imp_conj()]))(@derived.imp_trans()))
  let t411 = @drule.match_mp(lemma2)
  let t409 = @drule.match_mp(@derived.spec_var())
  let t413 = @tactics.first_assum(fn(x412 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x410 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x406 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s407 = @tactics.mp_tac(x406)
        fn(x408 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s407(x408)
        }
      })(t409(x410))
    })(t411(x412))
  })
  let t405 = @tactics.match_mp_tac(@derived.gen())
  let t420 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t405), t413), t414), t415), t416), t417), t418), t419)
  let lemma4 = @tactics.prove(@term_syntax.parse_term("∀ v : (Num) -> Num, ∀ x : Num, ∀ t : Term, ∀ p : Form, FVT(t) == {} && (∀ m : Num, m <= termval(v, t) → op_bar_minus_minus({robinson}, formsubst(op_bar_eq_gt(x, numeral(m)), p))) → op_bar_minus_minus({robinson}, op_bang_bang(x, op_minus_minus_gt(op_lt_lt_eq(V(x), t), p)))"), t420)
  let t429 = @meson.meson_tac(@list.List([@derived.imp_trans(), @derived.axiom_not(), @derived.iff_imp1(), @derived.iff_imp2()]))
  let t428 = @simp.rewrite_tac(@list.List([canonize_clauses()]))
  let t425 = @drule.match_mp(@derived.spec_var())
  let t427 = @tactics.first_assum(fn(x426 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x422 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s423 = @tactics.mp_tac(x422)
      fn(x424 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s423(x424)
      }
    })(t425(x426))
  })
  let t421 = @tactics.match_mp_tac(@derived.gen())
  let t430 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t421), t427), t428), t429)
  let lemma5 = @tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ x : Num, ∀ p : Form, ∀ q : Form, op_bar_minus_minus(A, op_bang_bang(x, op_minus_minus_gt(p, Not(q)))) → op_bar_minus_minus(A, op_bang_bang(x, Not(op_amp_amp(p, q))))"), t430)
  let t783 = @simp.asm_rewrite_tac(@list.List([@trivia.o_def(), @fol.assign_v1(), @fol.valmod_v1(), @fol.termval_numeral()]))
  let t781 = @list.List([@tactics.all_tac, @tactics.asm_tac(@sets.set_tac)(@list.List([]))])
  let t782 = @tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("(y : Num) == (x : Num)")), t781)
  let t780 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Num)"))
  let t779 = @tactics.match_mp_tac(@fol.holds_valuation())
  let t778 = @tactics.match_mp_tac(@theorems.eq_imp())
  let t777 = @simp.rewrite_tac(@list.List([@fol.holds_formsubst(), @fol.holds(), @class.contrapos_thm()]))
  let t776 = @simp.asm_rewrite_tac(@list.List([]))
  let t772 = @term_syntax.parse_term("(m : Num)")
  let t775 = @tactics.first_x_assum(fn(x774 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x769 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s770 = @tactics.mp_tac(x769)
      fn(x771 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s770(x771)
      }
    })(((x773 : @kernel.Thm) => @bool.spec(t772, x773))(x774))
  })
  let t768 = @tactics.thenl(@tactics.conj_tac, @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac]))
  let t767 = @simp.rewrite_tac(@list.List([@fol.fvt_numeral(), @sets.not_in_empty(), @fol.fvt(), @sets.in_sing()]))
  let t766 = @tactics.replicate_tac(2, @simp.once_rewrite_tac(@list.List([@class.cond_rand()])))
  let t765 = @simp.rewrite_tac(@list.List([@fol.formsubst_fv(), @fol.fv(), @fol.assign_v1()]))
  let t764 = @simp.asm_simp_tac(@list.List([@godel.sigmapi_formsubst(), @godel.sigmapi_clauses()]))
  let t763 = @tactics.disch_then(@tactics.match_mp_tac)
  let t762 = @simp.rewrite_tac(@list.List([@theorems.imp_imp()]))
  let t758 = @term_syntax.parse_term("true")
  let t761 = @tactics.thenl(@tactics.ants_tac, @list.List([@int.arith_tac, @tactics.disch_then(fn(x760 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x755 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s756 = @tactics.mp_tac(x755)
      fn(x757 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s756(x757)
      }
    })(((x759 : @kernel.Thm) => @bool.spec(t758, x759))(x760))
  })]))
  let t754 = @simp.rewrite_tac(@list.List([@derived.complexity(), @derived.complexity_formsubst()]))
  let t750 = @term_syntax.parse_term("formsubst(op_bar_eq_gt((x : Num), numeral((m : Num))), Not((q : Form)))")
  let t753 = @tactics.first_x_assum(fn(x752 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x747 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s748 = @tactics.mp_tac(x747)
      fn(x749 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s748(x749)
      }
    })(((x751 : @kernel.Thm) => @bool.spec(t750, x751))(x752))
  })
  let t746 = @tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)"))
  let t745 = @simp.asm_rewrite_tac(@list.List([]))
  let t744 = @tactics.exists_tac(@term_syntax.parse_term("(v : (Num) -> Num)"))
  let t742 = @tactics.match_mp_tac(lemma4)
  let t743 = @list.List([@tactics.match_mp_tac(lemma3), t742])
  let t741 = @tactics.match_mp_tac(lemma5)
  let t740 = @simp.rewrite_tac(@list.List([@class.not_exists_thm(), @class.taut(@term_syntax.parse_term("!((p : Bool) && (q : Bool)) == (p → !q)"))]))
  let t739 = @simp.asm_simp_tac(@list.List([@fol.termval_valmod_other(), @fol.termval(), @fol.valmod_v1()]))
  let t738 = @simp.abbrev_tac(@term_syntax.parse_term("(n : Num) == termval((v : (Num) -> Num), (t : Term))"))
  let t737 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x730 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s731 = @tactics.assume_tac(x730)
    fn(x732 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s731(x732)
    }
  }, fn(x736 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x733 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s734 = @tactics.mp_tac(x733)
      fn(x735 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s734(x735)
      }
    })(@bool.conjunct2(x736))
  }))
  let t728 = @list.List([@tactics.all_tac, @tactics.asm_tac(@sets.set_tac)(@list.List([]))])
  let t729 = @tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("SUBSET(FV((q : Form)), {(x : Num)})")), t728)
  let t726 = @list.List([@tactics.all_tac, @tactics.asm_tac(@sets.set_tac)(@list.List([]))])
  let t727 = @tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("FVT((t : Term)) == {}")), t726)
  let t725 = @simp.rewrite_tac(@list.List([@godel.sigmapi_clauses(), @fol.fv(), @fol.holds()]))
  let t724 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.disj_cases_then(fn(x718 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s719 = @tactics.subst_all_tac(x718)
    fn(x720 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s719(x720)
    }
  }), fn(x721 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s722 = @tactics.assume_tac(x721)
    fn(x723 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s722(x723)
    }
  }))
  let t716 = @term_syntax.parse_term("(t : Term)")
  let t717 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(q : Form)"), t716]))
  let t715 = @simp.rewrite_tac(@list.List([@theorems.left_imp_exists_thm()]))
  let t714 = @simp.once_rewrite_tac(@list.List([@theorems.imp_conj()]))
  let t784 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.imp_imp(), @equal.gsym(@theorems.conj_assoc()), @fol.fv()])), t714), t715), t717), t724), t725), t727), t729), t737), t738), t739), t740), @tactics.disch_tac), t741), t743), t744), t745), t746), @tactics.disch_tac), t753), t754), t761), t762), t763), t764), t765), t766), t767), t768), t775), t776), t777), t778), t779), t780), t782), t783)
  let t711 = @simp.rewrite_tac(@list.List([@derived.ispec()]))
  let t712 = @tactics.then_tac(@tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.imp_conj()]))(@derived.imp_trans())), t711)
  let t710 = @simp.asm_rewrite_tac(@list.List([@trivia.o_thm(), @fol.assign_v1(), @fol.valmod_v1(), @fol.termval_numeral()]))
  let t709 = @list.List([@tactics.all_tac, @tactics.asm_tac(@sets.set_tac)(@list.List([]))])
  let t708 = @class.asm_cases_tac(@term_syntax.parse_term("(y : Num) == (x : Num)"))
  let t707 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Num)"))
  let t706 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@fol.fv()])))
  let t705 = @tactics.match_mp_tac(@fol.holds_valuation())
  let t704 = @tactics.match_mp_tac(@theorems.eq_imp())
  let t703 = @simp.rewrite_tac(@list.List([@fol.formsubst(), @fol.holds(), @fol.holds_formsubst()]))
  let t702 = @tactics.undisch_tac(@term_syntax.parse_term("holds(op_bar_minus_gt((x : Num), (n : Num), (v : (Num) -> Num)), (p : Form))"))
  let t701 = @tactics.thenl(@tactics.conj_tac, @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac]))
  let t700 = @simp.rewrite_tac(@list.List([@fol.fvt_numeral(), @sets.not_in_empty(), @fol.fvt(), @fol.fv(), @sets.in_sing()]))
  let t699 = @tactics.replicate_tac(2, @simp.once_rewrite_tac(@list.List([@class.cond_rand()])))
  let t713 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.formsubst_fv(), @fol.assign_v1()])), t699), t700), t701), t702), t703), t704), t705), t706), t707), t708), t709), t710), t712])
  let t698 = @simp.asm_simp_tac(@list.List([@theorems.imp_imp(), @godel.sigmapi_clauses(), @godel.sigmapi_formsubst()]))
  let t694 = @term_syntax.parse_term("false")
  let t697 = @list.List([@int.asm_arith_tac, @tactics.disch_then(fn(x696 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x691 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s692 = @tactics.mp_tac(x691)
      fn(x693 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s692(x693)
      }
    })(((x695 : @kernel.Thm) => @bool.spec(t694, x695))(x696))
  })])
  let t690 = @simp.rewrite_tac(@list.List([@derived.complexity_formsubst(), @derived.complexity()]))
  let t686 = @term_syntax.parse_term("formsubst(op_bar_eq_gt((x : Num), numeral((n : Num))), Not((p : Form)))")
  let t689 = @tactics.first_x_assum(fn(x688 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x683 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s684 = @tactics.mp_tac(x683)
      fn(x685 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s684(x685)
      }
    })(((x687 : @kernel.Thm) => @bool.spec(t686, x687))(x688))
  })
  let t680 = @term_syntax.parse_term("(n : Num)")
  let t682 = @tactics.disch_then((x681 : @kernel.Thm) => @tactics.x_choose_tac(t680, x681))
  let t785 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.fv()])), @tactics.strip_tac), t682), t689), t690), @tactics.ants_tac), t697), t698), @tactics.ants_tac), t713), t784])
  let t679 = @simp.asm_rewrite_tac(@list.List([]))
  let t786 = @tactics.thenl(@tactics.then_tac(@class.bool_cases_tac(@term_syntax.parse_term("(b : Bool)")), t679), t785)
  let t674 = @simp.asm_rewrite_tac(@list.List([@trivia.o_thm(), @fol.assign_v1(), @fol.valmod_v1(), @fol.termval_numeral()]))
  let t673 = @list.List([@tactics.all_tac, @tactics.asm_tac(@sets.set_tac)(@list.List([]))])
  let t672 = @class.asm_cases_tac(@term_syntax.parse_term("(y : Num) == (x : Num)"))
  let t671 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Num)"))
  let t670 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@fol.fv()])))
  let t669 = @tactics.match_mp_tac(@fol.holds_valuation())
  let t668 = @tactics.match_mp_tac(@theorems.eq_imp())
  let t667 = @simp.rewrite_tac(@list.List([@fol.holds_formsubst(), @class.contrapos_thm()]))
  let t675 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!holds(op_bar_minus_gt((x : Num), (n : Num), (v : (Num) -> Num)), (p : Form))")), t667), t668), t669), t670), t671), t672), t673), t674)
  let t666 = @simp.asm_rewrite_tac(@list.List([@sets.not_in_empty(), @sets.in_sing(), @sets.empty_gspec(), @fol.assign_v1(), @theorems.unwind_thm2(), @fol.fvt_numeral()]))
  let t665 = @simp.rewrite_tac(@list.List([@fol.fv(), @fol.formsubst_fv(), @sets.set_rule(@term_syntax.parse_term("(DELETE((s : (_) -> Bool), (a : _)) == {}) == (s == {} || s == {a})"))]))
  let t676 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("FV(op_bang_bang((x : Num), (p : Form))) == {}")), t665), @tactics.strip_tac), t666), t675])
  let t664 = @tactics.disch_then(@tactics.match_mp_tac)
  let t663 = @simp.asm_simp_tac(@list.List([@godel.sigmapi_formsubst(), @theorems.imp_imp()]))
  let t659 = @term_syntax.parse_term("false")
  let t662 = @tactics.disch_then(fn(x661 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x656 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s657 = @tactics.mp_tac(x656)
      fn(x658 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s657(x658)
      }
    })(((x660 : @kernel.Thm) => @bool.spec(t659, x660))(x661))
  })
  let t655 = @simp.rewrite_tac(@list.List([@derived.complexity_formsubst(), @int.arith_rule(@term_syntax.parse_term("(n : Num) < n + 1"))]))
  let t651 = @term_syntax.parse_term("formsubst(op_bar_eq_gt((x : Num), numeral((n : Num))), (p : Form))")
  let t654 = @tactics.first_x_assum(fn(x653 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x648 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s649 = @tactics.mp_tac(x648)
      fn(x650 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s649(x650)
      }
    })(((x652 : @kernel.Thm) => @bool.spec(t651, x652))(x653))
  })
  let t647 = @simp.rewrite_tac(@list.List([@derived.ispec()]))
  let t646 = @tactics.exists_tac(@term_syntax.parse_term("formsubst(op_bar_eq_gt((x : Num), numeral((n : Num))), (p : Form))"))
  let t645 = @tactics.match_mp_tac(@derived.imp_trans())
  let t644 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t677 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @simp.rewrite_tac(@list.List([@class.not_forall_thm(), @theorems.left_imp_exists_thm()]))), t644), @tactics.disch_tac), t645), t646), t647), t654), t655), t662), t663), t664), @tactics.conj_tac), t676)
  let t643 = @simp.asm_rewrite_tac(@list.List([@trivia.o_def(), @fol.assign_v1(), @fol.valmod_v1(), @fol.termval_numeral()]))
  let t641 = @list.List([@tactics.all_tac, @tactics.asm_tac(@sets.set_tac)(@list.List([]))])
  let t642 = @tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("(y : Num) == (x : Num)")), t641)
  let t640 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Num)"))
  let t639 = @tactics.match_mp_tac(@fol.holds_valuation())
  let t638 = @tactics.match_mp_tac(@theorems.eq_imp())
  let t637 = @simp.rewrite_tac(@list.List([@fol.holds_formsubst()]))
  let t636 = @simp.asm_rewrite_tac(@list.List([]))
  let t632 = @term_syntax.parse_term("(m : Num)")
  let t635 = @tactics.first_x_assum(fn(x634 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x629 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s630 = @tactics.mp_tac(x629)
      fn(x631 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s630(x631)
      }
    })(((x633 : @kernel.Thm) => @bool.spec(t632, x633))(x634))
  })
  let t628 = @tactics.thenl(@tactics.conj_tac, @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac]))
  let t627 = @simp.rewrite_tac(@list.List([@fol.fvt_numeral(), @sets.not_in_empty(), @fol.fvt(), @sets.in_sing()]))
  let t626 = @tactics.replicate_tac(2, @simp.once_rewrite_tac(@list.List([@class.cond_rand()])))
  let t625 = @simp.rewrite_tac(@list.List([@fol.formsubst_fv(), @fol.assign_v1()]))
  let t624 = @simp.asm_simp_tac(@list.List([@godel.sigmapi_formsubst()]))
  let t623 = @tactics.disch_then(@tactics.match_mp_tac)
  let t622 = @simp.rewrite_tac(@list.List([@theorems.imp_imp()]))
  let t618 = @term_syntax.parse_term("true")
  let t621 = @tactics.thenl(@tactics.ants_tac, @list.List([@int.arith_tac, @tactics.disch_then(fn(x620 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x615 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s616 = @tactics.mp_tac(x615)
      fn(x617 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s616(x617)
      }
    })(((x619 : @kernel.Thm) => @bool.spec(t618, x619))(x620))
  })]))
  let t614 = @simp.rewrite_tac(@list.List([@derived.complexity(), @derived.complexity_formsubst()]))
  let t610 = @term_syntax.parse_term("formsubst(op_bar_eq_gt((x : Num), numeral((m : Num))), (q : Form))")
  let t613 = @tactics.first_x_assum(fn(x612 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x607 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s608 = @tactics.mp_tac(x607)
      fn(x609 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s608(x609)
      }
    })(((x611 : @kernel.Thm) => @bool.spec(t610, x611))(x612))
  })
  let t606 = @tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)"))
  let t605 = @simp.asm_rewrite_tac(@list.List([]))
  let t604 = @tactics.exists_tac(@term_syntax.parse_term("(v : (Num) -> Num)"))
  let t602 = @tactics.then_tac(@tactics.disch_tac, @tactics.match_mp_tac(lemma4))
  let t603 = @list.List([@tactics.then_tac(@tactics.disch_tac, @tactics.match_mp_tac(lemma3)), t602])
  let t601 = @simp.asm_simp_tac(@list.List([@fol.termval_valmod_other(), @fol.termval(), @fol.valmod_v1()]))
  let t600 = @simp.abbrev_tac(@term_syntax.parse_term("(n : Num) == termval((v : (Num) -> Num), (t : Term))"))
  let t599 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x592 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s593 = @tactics.assume_tac(x592)
    fn(x594 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s593(x594)
    }
  }, fn(x598 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x595 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s596 = @tactics.mp_tac(x595)
      fn(x597 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s596(x597)
      }
    })(@bool.conjunct2(x598))
  }))
  let t590 = @list.List([@tactics.all_tac, @tactics.asm_tac(@sets.set_tac)(@list.List([]))])
  let t591 = @tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("SUBSET(FV((q : Form)), {(x : Num)})")), t590)
  let t588 = @list.List([@tactics.all_tac, @tactics.asm_tac(@sets.set_tac)(@list.List([]))])
  let t589 = @tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("FVT((t : Term)) == {}")), t588)
  let t587 = @simp.rewrite_tac(@list.List([@godel.sigmapi_clauses(), @fol.fv(), @fol.holds()]))
  let t586 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.disj_cases_then(fn(x580 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s581 = @tactics.subst_all_tac(x580)
    fn(x582 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s581(x582)
    }
  }), fn(x583 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s584 = @tactics.assume_tac(x583)
    fn(x585 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s584(x585)
    }
  }))
  let t578 = @term_syntax.parse_term("(t : Term)")
  let t579 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(q : Form)"), t578]))
  let t577 = @simp.rewrite_tac(@list.List([@theorems.left_imp_exists_thm()]))
  let t576 = @simp.once_rewrite_tac(@list.List([@theorems.imp_conj()]))
  let t678 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.imp_imp(), @equal.gsym(@theorems.conj_assoc()), @fol.fv()])), t576), t577), t579), t586), t587), t589), t591), t599), t600), t601), t603), t604), t605), t606), @tactics.disch_tac), t613), t614), t621), t622), t623), t624), t625), t626), t627), t628), t635), t636), t637), t638), t639), t640), t642), t643), t677])
  let t575 = @simp.asm_rewrite_tac(@list.List([]))
  let t787 = @list.List([@tactics.thenl(@tactics.then_tac(@class.bool_cases_tac(@term_syntax.parse_term("(b : Bool)")), t575), t678), t786])
  let t574 = @tactics.x_gen_tac(@term_syntax.parse_term("(b : Bool)"))
  let t573 = @simp.rewrite_tac(@list.List([canonize_clauses(), @fol.holds()]))
  let t572 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t569 = @term_syntax.parse_term("(p : Form)")
  let t570 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : Num)"), t569]))
  let t567 = @meson.asm_meson_tac(@list.List([]))
  let t565 = @tactics.repeat_tac(@tactics.strip_tac)
  let t563 = @drule.match_mp(@class.taut(@term_syntax.parse_term("!((p : Bool) == (q : Bool)) → (p && !q → (r : Bool)) && (!p && q → (s : Bool)) → r || s")))
  let t566 = @tactics.try_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x564 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t563(x564))
  }), t565), canonize_tac))
  let t562 = @tactics.repeat_tac(@tactics.strip_tac)
  let t561 = @simp.asm_rewrite_tac(@list.List([]))
  let t560 = @class.bool_cases_tac(@term_syntax.parse_term("(b : Bool)"))
  let t559 = @simp.asm_rewrite_tac(@list.List([]))
  let t555 = @tactics.disch_then(@tactics.conjuncts_then(fn(x552 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x552
    let t554 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(b : Bool)"), th_1))
    @tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("!(b : Bool)"), th_1)), t554)
  }))
  let t549 = @term_syntax.parse_term("(b : Bool)")
  let t543 = @term_syntax.parse_term("!(b : Bool)")
  let t556 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x545 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x540 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s541 = @tactics.mp_tac(x540)
      fn(x542 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s541(x542)
      }
    })(((x544 : @kernel.Thm) => @bool.spec(t543, x544))(x545))
  }, fn(x551 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x546 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s547 = @tactics.mp_tac(x546)
      fn(x548 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s547(x548)
      }
    })(((x550 : @kernel.Thm) => @bool.spec(t549, x550))(x551))
  }))
  let t537 = @term_syntax.parse_term("(b : Bool)")
  let t557 = @tactics.disch_then(@tactics.conjuncts_then(fn(x539 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x534 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s535 = @tactics.mp_tac(x534)
      fn(x536 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s535(x536)
      }
    })(((x538 : @kernel.Thm) => @bool.spec(t537, x538))(x539))
  }))
  let t531 = @term_syntax.parse_term("(b : Bool)")
  let t558 = @list.List([@tactics.disch_then(@tactics.conjuncts_then(fn(x533 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x528 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s529 = @tactics.mp_tac(x528)
      fn(x530 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s529(x530)
      }
    })(((x532 : @kernel.Thm) => @bool.spec(t531, x532))(x533))
  })), t557, t556, t555])
  let t527 = @simp.asm_rewrite_tac(@list.List([@fol.holds(), canonize_clauses()]))
  let t526 = @tactics.thenl(@tactics.ants_tac, @list.List([@int.arith_tac, @simp.asm_rewrite_tac(@list.List([@theorems.imp_imp()]))]))
  let t525 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((p : Bool) → (q : Bool) → (r : Bool)) == (q → p → r)"))]))
  let t524 = @tactics.thenl(@tactics.ants_tac, @list.List([@int.arith_tac, @tactics.all_tac]))
  let t523 = @tactics.first_x_assum(fn(x520 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x520
    let t522 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(q : Form)"), th))
    @tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(p : Form)"), th)), t522)
  })
  let t519 = @simp.rewrite_tac(@list.List([@fol.fv(), @sets.empty_union()]))
  let t518 = @tactics.x_gen_tac(@term_syntax.parse_term("(b : Bool)"))
  let t517 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t514 = @term_syntax.parse_term("(q : Form)")
  let t515 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(p : Form)"), t514]))
  let t568 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.conj_tac), t515), t517), @tactics.disch_tac), t518), t519), @tactics.strip_tac), t523), t524), t525), t526), t527), t558), t559), t560), t561), t562), canonize_tac), t566), t567), @tactics.all_tac])
  let t512 = @meson.asm_meson_tac(@list.List([]))
  let t511 = @class.bool_cases_tac(@term_syntax.parse_term("(b : Bool)"))
  let t510 = @simp.asm_rewrite_tac(@list.List([@fol.holds()]))
  let t506 = @term_syntax.parse_term("!(b : Bool)")
  let t509 = @tactics.first_x_assum(fn(x508 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x503 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s504 = @tactics.mp_tac(x503)
      fn(x505 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s504(x505)
      }
    })(((x507 : @kernel.Thm) => @bool.spec(t506, x507))(x508))
  })
  let t502 = @simp.rewrite_tac(@list.List([@fol.fv()]))
  let t501 = @tactics.x_gen_tac(@term_syntax.parse_term("(b : Bool)"))
  let t497 = @term_syntax.parse_term("(p : Form)")
  let t500 = @tactics.disch_then(fn(x499 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x494 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s495 = @tactics.mp_tac(x494)
      fn(x496 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s495(x496)
      }
    })(((x498 : @kernel.Thm) => @bool.spec(t497, x498))(x499))
  })
  let t493 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t513 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(p : Form)")), t493), t500), @tactics.ants_tac), @list.List([@int.arith_tac, @tactics.disch_tac])), t501), t502), @tactics.strip_tac), t509), t510), t511), canonize_tac), t512), @tactics.all_tac])
  let t490 = @simp.asm_simp_tac(@list.List([atom_eq_false(), atom_eq_true(), atom_lt_false(), atom_lt_true(), atom_le_false(), atom_le_true()]))
  let t485 = @drule.match_mp(@derived.iff_imp1())
  let t483 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.imp_conj()]))(@derived.imp_trans()))
  let t487 = @tactics.first_x_assum(fn(x486 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x484 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      @tactics.match_mp_tac(t483(x484))
    })(t485(x486))
  })
  let t481 = @drule.match_mp(@derived.iff_imp2())
  let t479 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.imp_conj()]))(@derived.modusponens()))
  let t488 = @list.List([@tactics.first_x_assum(fn(x482 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x480 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      @tactics.match_mp_tac(t479(x480))
    })(t481(x482))
  }), t487])
  let t489 = @tactics.thenl(@tactics.repeat_tac(@tactics.strip_tac), t488)
  let t478 = @simp.rewrite_tac(@list.List([@fol.holds(), @arith.not_le(), @arith.not_lt()]))
  let t473 = @drule.match_mp(@derived.cong_le())
  let t475 = @tactics.disch_then(fn(x474 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x470 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s471 = @tactics.mp_tac(x470)
      fn(x472 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s471(x472)
      }
    })(t473(x474))
  })
  let t468 = @drule.match_mp(@derived.cong_lt())
  let t476 = @tactics.disch_then(fn(x469 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x465 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s466 = @tactics.mp_tac(x465)
      fn(x467 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s466(x467)
      }
    })(t468(x469))
  })
  let t463 = @drule.match_mp(@derived.cong_eq())
  let t477 = @list.List([@tactics.disch_then(fn(x464 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x460 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s461 = @tactics.mp_tac(x460)
      fn(x462 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s461(x462)
      }
    })(t463(x464))
  }), t476, t475])
  let t459 = @simp.asm_rewrite_tac(@list.List([@theorems.imp_imp()]))
  let t456 = @term_syntax.parse_term("termval((v : (Num) -> Num), (s : Term))")
  let t457 = @term_syntax.parse_term("(s : Term)")
  let t458 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(v : (Num) -> Num)"), t457, t456]), sigma1_complete_term()))
  let t453 = @term_syntax.parse_term("termval((v : (Num) -> Num), (t : Term))")
  let t454 = @term_syntax.parse_term("(t : Term)")
  let t455 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(v : (Num) -> Num)"), t454, t453]), sigma1_complete_term()))
  let t452 = @simp.rewrite_tac(@list.List([@fol.fv(), @sets.empty_union()]))
  let t451 = @tactics.x_gen_tac(@term_syntax.parse_term("(b : Bool)"))
  let t450 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t447 = @term_syntax.parse_term("(t : Term)")
  let t448 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(s : Term)"), t447]))
  let t491 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.conj_tac), t448), t450), t451), t452), @tactics.strip_tac), t455), t458), t459), t477), @tactics.strip_tac), t478), t489), t490), @tactics.all_tac])
  let t445 = @meson.meson_tac(@list.List([@derived.imp_refl(), @derived.truth()]))
  let t444 = @simp.rewrite_tac(@list.List([@fol.holds()]))
  let t446 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })), t444), t445), @tactics.all_tac])
  let t442 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) && (c : Bool) && (d : Bool) && (e : Bool) && (f : Bool) && (g : Bool) && (h : Bool) && (i : Bool) && (j : Bool) && (k : Bool) && (l : Bool)) == ((a && b) && (c && d && e) && f && (g && h && i && j) && k && l)"))]))
  let t441 = @simp.rewrite_tac(@list.List([@meson.meson(@list.List([]), @term_syntax.parse_term("(if (p : Bool) { (q : Bool) } else { false }) == (p && q)"))]))
  let t440 = @simp.rewrite_tac(@list.List([@godel.sigmapi_clauses(), @derived.complexity(), @calc_num.arith()]))
  let t439 = @tactics.match_mp_tac(@fol.form_induct())
  let t437 = @term_syntax.parse_term("(p : Form)")
  let t438 = @tactics.spec_tac(@term_syntax.parse_term("(p : Form)"), t437)
  let t436 = @tactics.pop_assum(fn(x433 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s434 = @tactics.mp_tac(x433)
    fn(x435 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s434(x435)
    }
  })
  let t432 = @wf.wf_induct_tac(@term_syntax.parse_term("complexity((p : Form))"))
  let t431 = @simp.rewrite_tac(@list.List([@fol.closed()]))
  let t788 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), t431), t432), t436), t438), t439), t440), t441), t442), @tactics.conj_tac), t446), @tactics.conj_tac), t491), @tactics.conj_tac), t513), @tactics.conj_tac), t568), @tactics.conj_tac), t570), t572), t573), @tactics.disch_tac), t574), t787)
  sigmapi1_complete_c.set(@tactics.prove(@term_syntax.parse_term("∀ v : (Num) -> Num, ∀ p : Form, ∀ b : Bool, sigmapi(b, 1, p) && closed(p) → (b && holds(v, p) → op_bar_minus_minus({robinson}, p)) && (!b && !holds(v, p) → op_bar_minus_minus({robinson}, op_minus_minus_gt(p, False)))"), t788))
}

///|
let sigmapi1_complete_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMAPI1_COMPLETE")

///|
/// `SIGMAPI1_COMPLETE`
pub fn sigmapi1_complete() -> @kernel.Thm {
  sigmapi1_complete_c.get()
}

///|
/// G1_ROBINSON
fn step_34() -> Unit raise {
  let t815 = @sets.set_tac(@list.List([]))
  let t814 = @simp.rewrite_tac(@list.List([robinson(), @fol.closed(), @fol.fv(), @fol.fvt()]))
  let t813 = @tactics.disch_then(@tactics.match_mp_tac)
  let t812 = @simp.asm_rewrite_tac(@list.List([]))
  let t811 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@godel.sigma())]))
  let t808 = @term_syntax.parse_term("true")
  let t809 = @term_syntax.parse_term("(p : Form)")
  let t810 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(I : (Num) -> Num)"), t809, t808]), sigmapi1_complete()))
  let t803 = @drule.part_match(fn(x802 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x802))
  }, @derived.deduction())
  let t798 = @simp.rewrite_tac(@list.List([@sets.empty_subset()]))
  let t797 = @tactics.exists_tac(@term_syntax.parse_term("({} : (Form) -> Bool)"))
  let t796 = @tactics.match_mp_tac(@derived.proves_mono())
  let t795 = @simp.asm_rewrite_tac(@list.List([]))
  let t794 = @tactics.exists_tac(@term_syntax.parse_term("robinson"))
  let t793 = @tactics.match_mp_tac(@derived.modusponens())
  let t792 = @simp.rewrite_tac(@list.List([@sets.in_(), @fol.arithtrue()]))
  let t791 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : Form)"))
  let t790 = @simp.asm_rewrite_tac(@list.List([@godel.complete_for(), @sets.inter(), @sets.in_elim_thm()]))
  let t789 = @tactics.match_mp_tac(@godel.g1_trad())
  let t816 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t789), t790), t791), t792), @tactics.strip_tac), t793), t794), t795), t796), t797), t798), fn(x807 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x806 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x804 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x799 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          let s800 = @tactics.mp_tac(x799)
          fn(x801 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
            s800(x801)
          }
        })(t803(x804))
      })((fn(x805 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term raise {
        x805.1
      })(x806))
    })(x807)(x807)
  }), t810), t811), @tactics.disch_tac), t812), t813), t814), t815)
  g1_robinson_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, definable_by(SIGMA(1), IMAGE(gform, A)) && consistent(A) && op_bar_minus_minus(A, robinson) → (∃ G : Form, PI(1, G) && closed(G) && arithtrue(G) && !op_bar_minus_minus(A, G) && (sound_for(INTER(SIGMA(1), closed), A) → !op_bar_minus_minus(A, Not(G))))"), t816))
}

///|
let g1_robinson_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("G1_ROBINSON")

///|
/// `G1_ROBINSON`
pub fn g1_robinson() -> @kernel.Thm {
  g1_robinson_c.get()
}

///|
/// complete
fn step_35() -> Unit raise {
  complete_c.set(@pair.new_definition(@term_syntax.parse_term("(complete : ((Form) -> Bool) -> Bool)((A : (Form) -> Bool)) == (∀ p : Form, closed(p) → op_bar_minus_minus(A, p) || op_bar_minus_minus(A, Not(p)))")))
}

///|
let complete_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("complete")

///|
/// `complete`
pub fn complete() -> @kernel.Thm {
  complete_c.get()
}

///|
/// sound
fn step_36() -> Unit raise {
  sound_c.set(@pair.new_definition(@term_syntax.parse_term("(sound : ((Form) -> Bool) -> Bool)((A : (Form) -> Bool)) == (∀ p : Form, op_bar_minus_minus(A, p) → arithtrue(p))")))
}

///|
let sound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("sound")

///|
/// `sound`
pub fn sound() -> @kernel.Thm {
  sound_c.get()
}

///|
/// semcomplete
fn step_37() -> Unit raise {
  semcomplete_c.set(@pair.new_definition(@term_syntax.parse_term("(semcomplete : ((Form) -> Bool) -> Bool)((A : (Form) -> Bool)) == (∀ p : Form, arithtrue(p) → op_bar_minus_minus(A, p))")))
}

///|
let semcomplete_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("semcomplete")

///|
/// `semcomplete`
pub fn semcomplete() -> @kernel.Thm {
  semcomplete_c.get()
}

///|
/// generalize
fn step_38() -> Unit raise {
  generalize_c.set(@pair.new_definition(@term_syntax.parse_term("(generalize : (List[Num], Form) -> Form)((vs : List[Num]), (p : Form)) == ITLIST(op_bang_bang, vs, p)")))
}

///|
let generalize_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("generalize")

///|
/// `generalize`
pub fn generalize() -> @kernel.Thm {
  generalize_c.get()
}

///|
/// closure
fn step_39() -> Unit raise {
  closure_c.set(@pair.new_definition(@term_syntax.parse_term("(closure : (Form) -> Form)((p : Form)) == generalize(list_of_set(FV(p)), p)")))
}

///|
let closure_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("closure")

///|
/// `closure`
pub fn closure() -> @kernel.Thm {
  closure_c.get()
}

///|
/// TRUE_GENERALIZE
fn step_40() -> Unit raise {
  let t824 = @meson.meson_tac(@list.List([@fol.valmod_repeat()]))
  let t823 = @tactics.first_x_assum(fn(x818 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x818
    @simp.gen_rewrite_tac(fn(x820 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s821 = @equal.rand_conv(x820)
      fn(x822 : @kernel.Term) -> @kernel.Thm raise {
        s821(x822)
      }
    }, @list.List([@equal.gsym(th)]))
  })
  let t817 = @simp.rewrite_tac(@list.List([@lists.itlist(), @fol.holds()]))
  let t825 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([generalize(), @fol.arithtrue()])), @lists.list_induct_tac), t817), @tactics.gen_tac), t823), t824)
  true_generalize_c.set(@tactics.prove(@term_syntax.parse_term("∀ vs : List[Num], ∀ p : Form, arithtrue(generalize(vs, p)) == arithtrue(p)"), t825))
}

///|
let true_generalize_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TRUE_GENERALIZE")

///|
/// `TRUE_GENERALIZE`
pub fn true_generalize() -> @kernel.Thm {
  true_generalize_c.get()
}

///|
/// PROVABLE_GENERALIZE
fn step_41() -> Unit raise {
  let t833 = @meson.meson_tac(@list.List([@derived.spec(), @derived.gen(), @fol.formsubst_triv(), @fol.assign_triv()]))
  let t832 = @tactics.first_x_assum(fn(x831 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x828 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s829 = @tactics.subst1_tac(x828)
      fn(x830 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s829(x830)
      }
    })(@equal.sym(x831))
  })
  let t827 = @simp.rewrite_tac(@list.List([@lists.itlist()]))
  let t826 = @simp.rewrite_tac(@list.List([generalize()]))
  let t834 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), t826), @lists.list_induct_tac), t827), t832), t833)
  provable_generalize_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ vs : List[Num], op_bar_minus_minus(A, generalize(vs, p)) == op_bar_minus_minus(A, p)"), t834))
}

///|
let provable_generalize_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROVABLE_GENERALIZE")

///|
/// `PROVABLE_GENERALIZE`
pub fn provable_generalize() -> @kernel.Thm {
  provable_generalize_c.get()
}

///|
/// FV_GENERALIZE
fn step_42() -> Unit raise {
  let t837 = @sets.set_tac(@list.List([]))
  let t836 = @simp.asm_rewrite_tac(@list.List([@fol.fv()]))
  let t835 = @simp.rewrite_tac(@list.List([@sets.set_of_list(), @sets.diff_empty(), @lists.itlist()]))
  let t838 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([generalize()]))), @lists.list_induct_tac), t835), t836), t837)
  fv_generalize_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ vs : List[Num], FV(generalize(vs, p)) == DIFF(FV(p), set_of_list(vs))"), t838))
}

///|
let fv_generalize_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FV_GENERALIZE")

///|
/// `FV_GENERALIZE`
pub fn fv_generalize() -> @kernel.Thm {
  fv_generalize_c.get()
}

///|
/// CLOSED_CLOSURE
fn step_43() -> Unit raise {
  let t839 = @simp.simp_tac(@list.List([@sets.set_of_list_of_set(), @fol.fv_finite(), @sets.diff_eq_empty()]))
  let t840 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.closed(), closure(), fv_generalize()])), t839)
  closed_closure_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, closed(closure(p))"), t840))
}

///|
let closed_closure_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CLOSED_CLOSURE")

///|
/// `CLOSED_CLOSURE`
pub fn closed_closure() -> @kernel.Thm {
  closed_closure_c.get()
}

///|
/// TRUE_CLOSURE
fn step_44() -> Unit raise {
  let t841 = @simp.rewrite_tac(@list.List([closure(), true_generalize()]))
  true_closure_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, arithtrue(closure(p)) == arithtrue(p)"), t841))
}

///|
let true_closure_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TRUE_CLOSURE")

///|
/// `TRUE_CLOSURE`
pub fn true_closure() -> @kernel.Thm {
  true_closure_c.get()
}

///|
/// PROVABLE_CLOSURE
fn step_45() -> Unit raise {
  let t842 = @simp.rewrite_tac(@list.List([closure(), provable_generalize()]))
  provable_closure_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, op_bar_minus_minus(A, closure(p)) == op_bar_minus_minus(A, p)"), t842))
}

///|
let provable_closure_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROVABLE_CLOSURE")

///|
/// `PROVABLE_CLOSURE`
pub fn provable_closure() -> @kernel.Thm {
  provable_closure_c.get()
}

///|
/// DEFINABLE_DEFINABLE_BY
fn step_46() -> Unit raise {
  let t843 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm(), @tarski.definable(), @tarski.definable_by()]))
  definable_definable_by_c.set(@tactics.prove(@term_syntax.parse_term("definable == definable_by((x : Form) => true)"), t843))
}

///|
let definable_definable_by_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DEFINABLE_DEFINABLE_BY")

///|
/// `DEFINABLE_DEFINABLE_BY`
pub fn definable_definable_by() -> @kernel.Thm {
  definable_definable_by_c.get()
}

///|
/// DEFINABLE_ONEVAR
fn step_47() -> Unit raise {
  let t852 = @meson.meson_tac(@list.List([]))
  let t851 = @simp.rewrite_tac(@list.List([@class.cond_rand(), @sets.extension(), @sets.in_elim_thm(), @sets.in_sing(), @fol.fvt(), @sets.in_union(), @class.cond_expand(), @sets.not_in_empty(), @trivia.o_thm(), @fol.termval()]))
  let t850 = @simp.asm_rewrite_tac(@list.List([@fol.holds_formsubst(), @fol.formsubst_fv(), @fol.fv(), @fol.holds()]))
  let t849 = @tactics.exists_tac(@term_syntax.parse_term("(x : Num)"))
  let t848 = @tactics.exists_tac(@term_syntax.parse_term("op_amp_amp(op_eq_eq_eq(V((x : Num)), V(x)), formsubst((y : Num) => if y == x { V(x) } else { Z }, (p : Form)))"))
  let t845 = @term_syntax.parse_term("(x : Num)")
  let t847 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(p : Form)"))((x846 : @kernel.Thm) => @tactics.x_choose_tac(t845, x846)))
  let t844 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([]))])
  let t853 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@tarski.definable()])), @tactics.eq_tac), t844), t847), t848), t849), t850), t851), t852)
  definable_onevar_c.set(@tactics.prove(@term_syntax.parse_term("definable((s : (Num) -> Bool)) == (∃ p : Form, ∃ x : Num, FV(p) == {x} && (∀ v : (Num) -> Num, holds(v, p) == IN(v(x), s)))"), t853))
}

///|
let definable_onevar_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DEFINABLE_ONEVAR")

///|
/// `DEFINABLE_ONEVAR`
pub fn definable_onevar() -> @kernel.Thm {
  definable_onevar_c.get()
}

///|
/// CLOSED_TRUE_OR_FALSE
fn step_48() -> Unit raise {
  let t855 = @meson.asm_meson_tac(@list.List([@fol.holds_valuation(), @sets.not_in_empty()]))
  let t854 = @tactics.repeat_tac(@tactics.strip_tac)
  let t856 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.closed(), @fol.arithtrue(), @fol.holds()])), t854), t855)
  closed_true_or_false_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, closed(p) → arithtrue(p) || arithtrue(Not(p))"), t856))
}

///|
let closed_true_or_false_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CLOSED_TRUE_OR_FALSE")

///|
/// `CLOSED_TRUE_OR_FALSE`
pub fn closed_true_or_false() -> @kernel.Thm {
  closed_true_or_false_c.get()
}

///|
/// SEMCOMPLETE_IMP_COMPLETE
fn step_49() -> Unit raise {
  let t857 = @meson.meson_tac(@list.List([closed_true_or_false()]))
  let t858 = @tactics.then_tac(@simp.rewrite_tac(@list.List([semcomplete(), complete()])), t857)
  semcomplete_imp_complete_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, semcomplete(A) → complete(A)"), t858))
}

///|
let semcomplete_imp_complete_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SEMCOMPLETE_IMP_COMPLETE")

///|
/// `SEMCOMPLETE_IMP_COMPLETE`
pub fn semcomplete_imp_complete() -> @kernel.Thm {
  semcomplete_imp_complete_c.get()
}

///|
/// SOUND_CLOSED
fn step_50() -> Unit raise {
  let t860 = @meson.meson_tac(@list.List([true_closure(), provable_closure(), closed_closure()]))
  let t859 = @list.List([@meson.meson_tac(@list.List([])), @tactics.all_tac])
  let t861 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([sound()])), @tactics.eq_tac), t859), t860)
  sound_closed_c.set(@tactics.prove(@term_syntax.parse_term("sound((A : (Form) -> Bool)) == (∀ p : Form, closed(p) && op_bar_minus_minus(A, p) → arithtrue(p))"), t861))
}

///|
let sound_closed_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SOUND_CLOSED")

///|
/// `SOUND_CLOSED`
pub fn sound_closed() -> @kernel.Thm {
  sound_closed_c.get()
}

///|
/// SOUND_IMP_CONSISTENT
fn step_51() -> Unit raise {
  let t865 = @simp.rewrite_tac(@list.List([@fol.arithtrue(), @fol.holds()]))
  let t864 = @tactics.subgoal_then(@term_syntax.parse_term("!arithtrue(False)"), fn(x862 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x862
    @meson.meson_tac(@list.List([th]))
  })
  let t866 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([sound(), @godel.consistent(), @godel.consistent_alt()])), t864), t865)
  sound_imp_consistent_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, sound(A) → consistent(A)"), t866))
}

///|
let sound_imp_consistent_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SOUND_IMP_CONSISTENT")

///|
/// `SOUND_IMP_CONSISTENT`
pub fn sound_imp_consistent() -> @kernel.Thm {
  sound_imp_consistent_c.get()
}

///|
/// SEMCOMPLETE_SOUND_EQ_CONSISTENT
fn step_52() -> Unit raise {
  let t870 = @meson.asm_meson_tac(@list.List([closed_true_or_false()]))
  let t869 = @simp.rewrite_tac(@list.List([@godel.consistent(), sound_closed()]))
  let t868 = @simp.rewrite_tac(@list.List([sound_imp_consistent()]))
  let t867 = @tactics.repeat_tac(@tactics.strip_tac)
  let t871 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([semcomplete()])), t867), @tactics.eq_tac), t868), t869), t870)
  semcomplete_sound_eq_consistent_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, semcomplete(A) → sound(A) == consistent(A)"), t871))
}

///|
let semcomplete_sound_eq_consistent_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SEMCOMPLETE_SOUND_EQ_CONSISTENT")

///|
/// `SEMCOMPLETE_SOUND_EQ_CONSISTENT`
pub fn semcomplete_sound_eq_consistent() -> @kernel.Thm {
  semcomplete_sound_eq_consistent_c.get()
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
}
