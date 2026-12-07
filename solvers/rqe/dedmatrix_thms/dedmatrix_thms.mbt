// Translated from upstream Rqe/dedmatrix_thms.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Rqe/dedmatrix_thms")

///|
/// le_lem
fn step_1() -> Unit raise {
  let t7 = @tactics.then_tac(@tactics.pop_assum(fn(x4 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s5 = @tactics.mp_tac(x4)
    fn(x6 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s5(x6)
    }
  }), @calc_rat.real_arith_tac)
  let t8 = @tactics.first_assum(@tactics.match_mp_tac)
  let t9 = @tactics.then_tac(@tactics.pop_assum(fn(x1 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2 = @tactics.mp_tac(x1)
    fn(x3 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2(x3)
    }
  }), @calc_rat.real_arith_tac)
  let t10 = @tactics.first_assum(@tactics.match_mp_tac)
  let t11 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t10, t9, t8, t7])
  thm_store.set("le_lem", @rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("(∀ y : Real, y <= (Y : Real) → (P : (Real) -> Bool)(y)) → (∀ y : Real, y < Y → P(y)) && (∀ y : Real, y == Y → P(y))"), t11))
}

///|
/// `le_lem`
pub fn le_lem() -> @kernel.Thm {
  thm_store.get("le_lem")
}

///|
/// lt_int_lem
fn step_2() -> Unit raise {
  let t15 = @tactics.first_assum(fn(x12 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s13 = @tactics.match_accept_tac(x12)
    fn(x14 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s13(x14)
    }
  })
  let t16 = @tactics.first_assum(@tactics.match_mp_tac)
  let t17 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t16, t15])
  thm_store.set("lt_int_lem", @rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("(∀ y : Real, y < (Y : Real) → (P : (Real) -> Bool)(y)) → (X : Real) < Y → (∀ y : Real, X < y && y < Y → P(y))"), t17))
}

///|
/// `lt_int_lem`
pub fn lt_int_lem() -> @kernel.Thm {
  thm_store.get("lt_int_lem")
}

///|
/// ge_lem
fn step_3() -> Unit raise {
  let t24 = @tactics.then_tac(@tactics.pop_assum(fn(x21 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s22 = @tactics.mp_tac(x21)
    fn(x23 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s22(x23)
    }
  }), @calc_rat.real_arith_tac)
  let t25 = @tactics.first_assum(@tactics.match_mp_tac)
  let t26 = @tactics.then_tac(@tactics.pop_assum(fn(x18 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s19 = @tactics.mp_tac(x18)
    fn(x20 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s19(x20)
    }
  }), @calc_rat.real_arith_tac)
  let t27 = @tactics.first_assum(@tactics.match_mp_tac)
  let t28 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t27, t26, t25, t24])
  thm_store.set("ge_lem", @rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("(∀ y : Real, (Y : Real) <= y → (P : (Real) -> Bool)(y)) → (∀ y : Real, Y < y → P(y)) && (∀ y : Real, y == Y → P(y))"), t28))
}

///|
/// `ge_lem`
pub fn ge_lem() -> @kernel.Thm {
  thm_store.get("ge_lem")
}

///|
/// gt_int_lem
fn step_4() -> Unit raise {
  let t32 = @tactics.first_assum(fn(x29 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s30 = @tactics.match_accept_tac(x29)
    fn(x31 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s30(x31)
    }
  })
  let t33 = @tactics.first_assum(@tactics.match_mp_tac)
  let t34 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t33, t32])
  thm_store.set("gt_int_lem", @rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("(∀ y : Real, (Y : Real) < y → (P : (Real) -> Bool)(y)) → Y < (X : Real) → (∀ y : Real, Y < y && y < X → P(y))"), t34))
}

///|
/// `gt_int_lem`
pub fn gt_int_lem() -> @kernel.Thm {
  thm_store.get("gt_int_lem")
}

///|
/// rest_lt_lem
fn step_5() -> Unit raise {
  let t35 = @meson.asm_meson_tac(@list.List([@realarith.real_lt_trans(), @realax.real_gt()]))
  let t36 = @tactics.first_assum(@tactics.match_mp_tac)
  let t37 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t36, t35])
  thm_store.set("rest_lt_lem", @rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("(Y : Real) < (X : Real) → (∀ x : Real, x < X → (P : (Real) -> Bool)(x)) → (∀ x : Real, x < Y → P(x))"), t37))
}

///|
/// `rest_lt_lem`
pub fn rest_lt_lem() -> @kernel.Thm {
  thm_store.get("rest_lt_lem")
}

///|
/// rest_gt_lem
fn step_6() -> Unit raise {
  let t38 = @meson.asm_meson_tac(@list.List([@realarith.real_lt_trans(), @realax.real_gt()]))
  let t39 = @tactics.first_assum(@tactics.match_mp_tac)
  let t40 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t39, t38])
  thm_store.set("rest_gt_lem", @rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("(X : Real) < (Y : Real) → (∀ x : Real, X < x → (P : (Real) -> Bool)(x)) → (∀ x : Real, Y < x → P(x))"), t40))
}

///|
/// `rest_gt_lem`
pub fn rest_gt_lem() -> @kernel.Thm {
  thm_store.get("rest_gt_lem")
}

///|
/// rest_eq_lt_lem
fn step_7() -> Unit raise {
  let t41 = @meson.asm_meson_tac(@list.List([@realarith.real_lt_trans()]))
  let t42 = @tactics.first_assum(@tactics.match_mp_tac)
  let t43 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t42, t41])
  thm_store.set("rest_eq_lt_lem", @rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("(Y : Real) < (X : Real) → (∀ x : Real, x < X → (P : (Real) -> Bool)(x)) → (∀ x : Real, x == Y → P(x))"), t43))
}

///|
/// `rest_eq_lt_lem`
pub fn rest_eq_lt_lem() -> @kernel.Thm {
  thm_store.get("rest_eq_lt_lem")
}

///|
/// rest_eq_gt_lem
fn step_8() -> Unit raise {
  let t44 = @meson.asm_meson_tac(@list.List([@realarith.real_lt_trans()]))
  let t45 = @tactics.first_assum(@tactics.match_mp_tac)
  let t46 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t45, t44])
  thm_store.set("rest_eq_gt_lem", @rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("(X : Real) < (Y : Real) → (∀ x : Real, X < x → (P : (Real) -> Bool)(x)) → (∀ x : Real, x == Y → P(x))"), t46))
}

///|
/// `rest_eq_gt_lem`
pub fn rest_eq_gt_lem() -> @kernel.Thm {
  thm_store.get("rest_eq_gt_lem")
}

///|
/// rest_int_lt_lem
fn step_9() -> Unit raise {
  let t47 = @meson.asm_meson_tac(@list.List([@realarith.real_lt_trans()]))
  let t48 = @tactics.first_assum(@tactics.match_mp_tac)
  let t49 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t48, t47])
  thm_store.set("rest_int_lt_lem", @rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("(Y : Real) < (X : Real) → (∀ x : Real, x < X → (P : (Real) -> Bool)(x)) → (∀ x : Real, Y < x && x < X → P(x))"), t49))
}

///|
/// `rest_int_lt_lem`
pub fn rest_int_lt_lem() -> @kernel.Thm {
  thm_store.get("rest_int_lt_lem")
}

///|
/// rest_int_gt_lem
fn step_10() -> Unit raise {
  let t50 = @meson.asm_meson_tac(@list.List([@realarith.real_lt_trans()]))
  let t51 = @tactics.first_assum(@tactics.match_mp_tac)
  let t52 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t51, t50])
  thm_store.set("rest_int_gt_lem", @rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("(X : Real) < (Y : Real) → (∀ x : Real, X < x → (P : (Real) -> Bool)(x)) → (∀ x : Real, X < x && x < Y → P(x))"), t52))
}

///|
/// `rest_int_gt_lem`
pub fn rest_int_gt_lem() -> @kernel.Thm {
  thm_store.get("rest_int_gt_lem")
}

///|
/// INTERPSIGN_SUBSET
fn step_11() -> Unit raise {
  let t54 = @meson.meson_tac(@list.List([]))
  let t53 = @simp.rewrite_tac(@list.List([@defs.interpsign()]))
  let t55 = @tactics.then_tac(@tactics.then_tac(@tactics.struct_cases_tac(@bool.ispec(@term_syntax.parse_term("(s : Sign)"), @defs.sign_cases())), t53), t54)
  let t56 = @rqe_tactics_ext.repeat_n(4L, @tactics.strip_tac)
  let t57 = @list.List([@simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_()])), t56, t55])
  thm_store.set("INTERPSIGN_SUBSET", @rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ P : (Real) -> Bool, ∀ Q : (Real) -> Bool, ∀ p : (Real) -> Real, ∀ s : Sign, interpsign(P, p, s) && SUBSET(Q, P) → interpsign(Q, p, s)"), t57))
}

///|
/// `INTERPSIGN_SUBSET`
pub fn interpsign_subset() -> @kernel.Thm {
  thm_store.get("INTERPSIGN_SUBSET")
}

///|
/// INTERPSIGNS_SUBSET
fn step_12() -> Unit raise {
  let t58 = @simp.asm_rewrite_tac(@list.List([]))
  let t59 = @tactics.first_assum(@tactics.match_mp_tac)
  let t60 = @rqe_tactics_ext.rewrite_assums(@list.List([@lists.all2(), @defs.interpsigns(), @defs.interpsign()]))
  let t61 = @meson.asm_meson_tac(@list.List([@sets.subset(), @sets.in_()]))
  let t62 = @tactics.match_mp_tac(interpsign_subset())
  let t63 = @tactics.repeat_tac(@tactics.strip_tac)
  let t64 = @simp.rewrite_tac(@list.List([@lists.all2(), @defs.interpsigns(), @defs.interpsign()]))
  let t65 = @simp.rewrite_tac(@list.List([@lists.all2(), @defs.interpsigns(), @defs.interpsign()]))
  let t66 = @simp.rewrite_tac(@list.List([@lists.all2(), @defs.interpsigns(), @defs.interpsign()]))
  let t67 = @simp.rewrite_tac(@list.List([@lists.all2(), @defs.interpsigns(), @defs.interpsign()]))
  let t68 = @rqe_tactics_ext.repeat_n(2L, @tactics.strip_tac)
  let t69 = @list.List([@simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_()])), t68, @lists.list_induct_tac, @lists.list_induct_tac, t67, t66, @lists.list_induct_tac, t65, t64, t63, t62, t61, t60, t59, t58])
  thm_store.set("INTERPSIGNS_SUBSET", @rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ P : (Real) -> Bool, ∀ Q : (Real) -> Bool, ∀ ps : List[(Real) -> Real], ∀ ss : List[Sign], interpsigns(ps, P, ss) && SUBSET(Q, P) → interpsigns(ps, Q, ss)"), t69))
}

///|
/// `INTERPSIGNS_SUBSET`
pub fn interpsigns_subset() -> @kernel.Thm {
  thm_store.get("INTERPSIGNS_SUBSET")
}

///|
/// NOPOINT_LEM
fn step_13() -> Unit raise {
  let t71 = @meson.asm_meson_tac(@list.List([@sets.subset(), @sets.in_()]))
  let t70 = @tactics.match_mp_tac(interpsigns_subset())
  let t72 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t70), t71)])
  thm_store.set("NOPOINT_LEM", @rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ pl : List[(Real) -> Real], ∀ sl : List[Sign], interpsigns(pl, (x : Real) => true, sl) → interpsigns(pl, (x : Real) => x < real_of_num(0), sl) && interpsigns(pl, (x : Real) => x == real_of_num(0), sl) && interpsigns(pl, (x : Real) => real_of_num(0) < x, sl)"), t72))
}

///|
/// `NOPOINT_LEM`
pub fn nopoint_lem() -> @kernel.Thm {
  thm_store.get("NOPOINT_LEM")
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
}
