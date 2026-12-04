// Translated from upstream Probability/measure.ml; edit this file directly.

///|
/// sigma_algebra
fn step_1() -> Unit raise {
  sigma_algebra_c.set(@pair.new_definition(@term_syntax.parse_term("(sigma_algebra : (((A) -> Bool) -> Bool) -> Bool)((f : ((A) -> Bool) -> Bool)) == (IN(UNIONS(f), f) && (∀ a : (A) -> Bool, IN(a, f) → IN(DIFF(UNIONS(f), a), f)) && (∀ s : ((A) -> Bool) -> Bool, SUBSET(s, f) && COUNTABLE(s) → IN(UNIONS(s), f)))")))
}

///|
let sigma_algebra_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("sigma_algebra")

///|
/// `sigma_algebra`
pub fn sigma_algebra() -> @kernel.Thm {
  sigma_algebra_c.get()
}

///|
/// SIGMA_ALGEBRA_SUBSET
fn step_2() -> Unit raise {
  let t1 = @meson.meson_tac(@list.List([]))
  let t2 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_unions()])), t1)
  sigma_algebra_subset_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : ((A) -> Bool) -> Bool, ∀ a : (A) -> Bool, IN(a, f) → SUBSET(a, UNIONS(f))"), t2))
}

///|
let sigma_algebra_subset_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMA_ALGEBRA_SUBSET")

///|
/// `SIGMA_ALGEBRA_SUBSET`
pub fn sigma_algebra_subset() -> @kernel.Thm {
  sigma_algebra_subset_c.get()
}

///|
/// SIGMA_ALGEBRA_CARRIER
fn step_3() -> Unit raise {
  let t3 = @simp.simp_tac(@list.List([sigma_algebra()]))
  sigma_algebra_carrier_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : ((A) -> Bool) -> Bool, sigma_algebra(f) → IN(UNIONS(f), f)"), t3))
}

///|
let sigma_algebra_carrier_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMA_ALGEBRA_CARRIER")

///|
/// `SIGMA_ALGEBRA_CARRIER`
pub fn sigma_algebra_carrier() -> @kernel.Thm {
  sigma_algebra_carrier_c.get()
}

///|
/// SIGMA_ALGEBRA_EMPTY
fn step_4() -> Unit raise {
  let t8 = @meson.asm_meson_tac(@list.List([]))
  let t9 = @list.List([@sets.set_tac(@list.List([])), t8])
  let t7 = @tactics.subgoal_then(@term_syntax.parse_term("{} == DIFF(UNIONS((f : ((A) -> Bool) -> Bool)), UNIONS(f))"), fn(x4 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s5 = @tactics.subst1_tac(x4)
    fn(x6 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s5(x6)
    }
  })
  let t10 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([sigma_algebra()]))), @tactics.strip_tac), t7), t9)
  sigma_algebra_empty_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : ((A) -> Bool) -> Bool, sigma_algebra(f) → IN({}, f)"), t10))
}

///|
let sigma_algebra_empty_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMA_ALGEBRA_EMPTY")

///|
/// `SIGMA_ALGEBRA_EMPTY`
pub fn sigma_algebra_empty() -> @kernel.Thm {
  sigma_algebra_empty_c.get()
}

///|
/// SIGMA_ALGEBRA_COMPL
fn step_5() -> Unit raise {
  let t11 = @meson.meson_tac(@list.List([]))
  let t12 = @tactics.then_tac(@simp.rewrite_tac(@list.List([sigma_algebra()])), t11)
  sigma_algebra_compl_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : ((A) -> Bool) -> Bool, ∀ a : (A) -> Bool, sigma_algebra(f) && IN(a, f) → IN(DIFF(UNIONS(f), a), f)"), t12))
}

///|
let sigma_algebra_compl_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMA_ALGEBRA_COMPL")

///|
/// `SIGMA_ALGEBRA_COMPL`
pub fn sigma_algebra_compl() -> @kernel.Thm {
  sigma_algebra_compl_c.get()
}

///|
/// SIGMA_ALGEBRA_UNION_COUNTABLE
fn step_6() -> Unit raise {
  let t13 = @meson.meson_tac(@list.List([]))
  let t14 = @tactics.then_tac(@simp.rewrite_tac(@list.List([sigma_algebra()])), t13)
  sigma_algebra_union_countable_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : ((A) -> Bool) -> Bool, ∀ s : ((A) -> Bool) -> Bool, sigma_algebra(f) && SUBSET(s, f) && COUNTABLE(s) → IN(UNIONS(s), f)"), t14))
}

///|
let sigma_algebra_union_countable_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMA_ALGEBRA_UNION_COUNTABLE")

///|
/// `SIGMA_ALGEBRA_UNION_COUNTABLE`
pub fn sigma_algebra_union_countable() -> @kernel.Thm {
  sigma_algebra_union_countable_c.get()
}

///|
/// SIGMA_ALGEBRA_UNION
fn step_7() -> Unit raise {
  let t22 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t21 = @simp.asm_rewrite_tac(@list.List([@card.countable_insert(), @card.countable_empty()]))
  let t20 = @tactics.match_mp_tac(sigma_algebra_union_countable())
  let t19 = @list.List([@simp.rewrite_tac(@list.List([@sets.unions_2()])), @tactics.all_tac])
  let t18 = @tactics.subgoal_then(@term_syntax.parse_term("UNION((a : (A) -> Bool), (b : (A) -> Bool)) == UNIONS({a, b})"), fn(x15 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s16 = @tactics.subst1_tac(x15)
    fn(x17 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s16(x17)
    }
  })
  let t23 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t18), t19), t20), t21), t22)
  sigma_algebra_union_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : ((A) -> Bool) -> Bool, ∀ a : (A) -> Bool, ∀ b : (A) -> Bool, sigma_algebra(f) && IN(a, f) && IN(b, f) → IN(UNION(a, b), f)"), t23))
}

///|
let sigma_algebra_union_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMA_ALGEBRA_UNION")

///|
/// `SIGMA_ALGEBRA_UNION`
pub fn sigma_algebra_union() -> @kernel.Thm {
  sigma_algebra_union_c.get()
}

///|
/// SIGMA_ALGEBRA_INTER
fn step_8() -> Unit raise {
  let t35 = @simp.asm_simp_tac(@list.List([sigma_algebra_compl()]))
  let t34 = @tactics.match_mp_tac(sigma_algebra_union())
  let t33 = @simp.asm_rewrite_tac(@list.List([]))
  let t36 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(sigma_algebra_compl()), t33), t34), t35)
  let t32 = @sets.set_tac(@list.List([]))
  let t31 = @simp.asm_rewrite_tac(@list.List([]))
  let t29 = @term_syntax.parse_term("(b : (A) -> Bool)")
  let t30 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : ((A) -> Bool) -> Bool)"), t29]), sigma_algebra_subset()))
  let t28 = @term_syntax.parse_term("(a : (A) -> Bool)")
  let t37 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : ((A) -> Bool) -> Bool)"), t28]), sigma_algebra_subset())), t30), t31), t32), t36])
  let t27 = @tactics.subgoal_then(@term_syntax.parse_term("INTER((a : (A) -> Bool), (b : (A) -> Bool)) == DIFF(UNIONS((f : ((A) -> Bool) -> Bool)), UNION(DIFF(UNIONS(f), a), DIFF(UNIONS(f), b)))"), fn(x24 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s25 = @tactics.subst1_tac(x24)
    fn(x26 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s25(x26)
    }
  })
  let t38 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t27), t37)
  sigma_algebra_inter_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : ((A) -> Bool) -> Bool, ∀ a : (A) -> Bool, ∀ b : (A) -> Bool, sigma_algebra(f) && IN(a, f) && IN(b, f) → IN(INTER(a, b), f)"), t38))
}

///|
let sigma_algebra_inter_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMA_ALGEBRA_INTER")

///|
/// `SIGMA_ALGEBRA_INTER`
pub fn sigma_algebra_inter() -> @kernel.Thm {
  sigma_algebra_inter_c.get()
}

///|
/// SIGMA_ALGEBRA_DIFF
fn step_9() -> Unit raise {
  let t46 = @simp.asm_simp_tac(@list.List([sigma_algebra_compl()]))
  let t47 = @tactics.then_tac(@tactics.match_mp_tac(sigma_algebra_inter()), t46)
  let t45 = @sets.set_tac(@list.List([]))
  let t44 = @simp.asm_rewrite_tac(@list.List([]))
  let t43 = @term_syntax.parse_term("(a : (A) -> Bool)")
  let t48 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : ((A) -> Bool) -> Bool)"), t43]), sigma_algebra_subset())), t44), t45), t47])
  let t42 = @tactics.subgoal_then(@term_syntax.parse_term("DIFF((a : (A) -> Bool), (b : (A) -> Bool)) == INTER(a, DIFF(UNIONS((f : ((A) -> Bool) -> Bool)), b))"), fn(x39 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s40 = @tactics.subst1_tac(x39)
    fn(x41 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s40(x41)
    }
  })
  let t49 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t42), t48)
  sigma_algebra_diff_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : ((A) -> Bool) -> Bool, ∀ a : (A) -> Bool, ∀ b : (A) -> Bool, sigma_algebra(f) && IN(a, f) && IN(b, f) → IN(DIFF(a, b), f)"), t49))
}

///|
let sigma_algebra_diff_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMA_ALGEBRA_DIFF")

///|
/// `SIGMA_ALGEBRA_DIFF`
pub fn sigma_algebra_diff() -> @kernel.Thm {
  sigma_algebra_diff_c.get()
}

///|
/// SIGMA_ALGEBRA_UNIONS_FINITE
fn step_10() -> Unit raise {
  let t51 = @simp.asm_simp_tac(@list.List([@card.finite_imp_countable()]))
  let t50 = @tactics.match_mp_tac(sigma_algebra_union_countable())
  let t52 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t50), t51)
  sigma_algebra_unions_finite_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : ((A) -> Bool) -> Bool, ∀ s : ((A) -> Bool) -> Bool, sigma_algebra(f) && SUBSET(s, f) && FINITE(s) → IN(UNIONS(s), f)"), t52))
}

///|
let sigma_algebra_unions_finite_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMA_ALGEBRA_UNIONS_FINITE")

///|
/// `SIGMA_ALGEBRA_UNIONS_FINITE`
pub fn sigma_algebra_unions_finite() -> @kernel.Thm {
  sigma_algebra_unions_finite_c.get()
}

///|
/// INTERS_COMPL_UNIONS
fn step_11() -> Unit raise {
  let t59 = @meson.asm_meson_tac(@list.List([@sets.member_not_empty(), @sets.subset()]))
  let t58 = @simp.rewrite_tac(@list.List([@sets.in_diff()]))
  let t57 = @tactics.try_tac(@tactics.beta_tac)
  let t56 = @simp.rewrite_tac(@list.List([@sets.in_inters(), @sets.in_diff(), @sets.in_unions(), @sets.exists_in_image()]))
  let t55 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t54 = @simp.gen_rewrite_tac(fn(x53 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x53
  }, @list.List([@sets.extension()]))
  let t60 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t54), t55), t56), t57), t58), t59)
  inters_compl_unions_c.set(@tactics.prove(@term_syntax.parse_term("∀ u : (A) -> Bool, ∀ s : ((A) -> Bool) -> Bool, !(s == {}) && (∀ a : (A) -> Bool, IN(a, s) → SUBSET(a, u)) → INTERS(s) == DIFF(u, UNIONS(IMAGE((a : (A) -> Bool) => DIFF(u, a), s)))"), t60))
}

///|
let inters_compl_unions_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("INTERS_COMPL_UNIONS")

///|
/// `INTERS_COMPL_UNIONS`
pub fn inters_compl_unions() -> @kernel.Thm {
  inters_compl_unions_c.get()
}

///|
/// SIGMA_ALGEBRA_INTERS_FINITE
fn step_12() -> Unit raise {
  let t78 = @simp.asm_simp_tac(@list.List([@sets.finite_image()]))
  let t77 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t76 = @simp.asm_rewrite_tac(@list.List([]))
  let t75 = @tactics.match_mp_tac(sigma_algebra_compl())
  let t74 = @tactics.repeat_tac(@tactics.strip_tac)
  let t79 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @sets.forall_in_image()])), t74), t75), t76), t77), t78])
  let t73 = @simp.asm_rewrite_tac(@list.List([]))
  let t72 = @tactics.match_mp_tac(sigma_algebra_unions_finite())
  let t71 = @simp.asm_rewrite_tac(@list.List([]))
  let t70 = @tactics.match_mp_tac(sigma_algebra_compl())
  let t68 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t67 = @tactics.match_mp_tac(sigma_algebra_subset())
  let t66 = @tactics.repeat_tac(@tactics.strip_tac)
  let t65 = @simp.asm_rewrite_tac(@list.List([]))
  let t69 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(inters_compl_unions()), t65), t66), t67), t68), @tactics.all_tac])
  let t64 = @tactics.subgoal_then(@term_syntax.parse_term("INTERS((s : ((A) -> Bool) -> Bool)) == DIFF(UNIONS((f : ((A) -> Bool) -> Bool)), UNIONS(IMAGE((a : (A) -> Bool) => DIFF(UNIONS(f), a), s)))"), fn(x61 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s62 = @tactics.subst1_tac(x61)
    fn(x63 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s62(x63)
    }
  })
  let t80 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t64), t69), t70), t71), t72), t73), @tactics.conj_tac), t79)
  sigma_algebra_inters_finite_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : ((A) -> Bool) -> Bool, ∀ s : ((A) -> Bool) -> Bool, sigma_algebra(f) && SUBSET(s, f) && FINITE(s) && !(s == {}) → IN(INTERS(s), f)"), t80))
}

///|
let sigma_algebra_inters_finite_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMA_ALGEBRA_INTERS_FINITE")

///|
/// `SIGMA_ALGEBRA_INTERS_FINITE`
pub fn sigma_algebra_inters_finite() -> @kernel.Thm {
  sigma_algebra_inters_finite_c.get()
}

///|
/// SIGMA_ALGEBRA_INTERS_COUNTABLE
fn step_13() -> Unit raise {
  let t98 = @simp.asm_simp_tac(@list.List([@card.countable_image()]))
  let t97 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t96 = @simp.asm_rewrite_tac(@list.List([]))
  let t95 = @tactics.match_mp_tac(sigma_algebra_compl())
  let t94 = @tactics.repeat_tac(@tactics.strip_tac)
  let t99 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @sets.forall_in_image()])), t94), t95), t96), t97), t98])
  let t93 = @simp.asm_rewrite_tac(@list.List([]))
  let t92 = @tactics.match_mp_tac(sigma_algebra_union_countable())
  let t91 = @simp.asm_rewrite_tac(@list.List([]))
  let t90 = @tactics.match_mp_tac(sigma_algebra_compl())
  let t88 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t87 = @tactics.match_mp_tac(sigma_algebra_subset())
  let t86 = @tactics.repeat_tac(@tactics.strip_tac)
  let t85 = @simp.asm_rewrite_tac(@list.List([]))
  let t89 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(inters_compl_unions()), t85), t86), t87), t88), @tactics.all_tac])
  let t84 = @tactics.subgoal_then(@term_syntax.parse_term("INTERS((s : ((A) -> Bool) -> Bool)) == DIFF(UNIONS((f : ((A) -> Bool) -> Bool)), UNIONS(IMAGE((a : (A) -> Bool) => DIFF(UNIONS(f), a), s)))"), fn(x81 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s82 = @tactics.subst1_tac(x81)
    fn(x83 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s82(x83)
    }
  })
  let t100 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t84), t89), t90), t91), t92), t93), @tactics.conj_tac), t99)
  sigma_algebra_inters_countable_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : ((A) -> Bool) -> Bool, ∀ s : ((A) -> Bool) -> Bool, sigma_algebra(f) && SUBSET(s, f) && COUNTABLE(s) && !(s == {}) → IN(INTERS(s), f)"), t100))
}

///|
let sigma_algebra_inters_countable_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMA_ALGEBRA_INTERS_COUNTABLE")

///|
/// `SIGMA_ALGEBRA_INTERS_COUNTABLE`
pub fn sigma_algebra_inters_countable() -> @kernel.Thm {
  sigma_algebra_inters_countable_c.get()
}

///|
/// SIGMA_ALGEBRA_SYM_DIFF
fn step_14() -> Unit raise {
  let t102 = @simp.asm_simp_tac(@list.List([sigma_algebra_diff()]))
  let t101 = @tactics.match_mp_tac(sigma_algebra_union())
  let t103 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t101), t102)
  sigma_algebra_sym_diff_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : ((A) -> Bool) -> Bool, ∀ a : (A) -> Bool, ∀ b : (A) -> Bool, sigma_algebra(f) && IN(a, f) && IN(b, f) → IN(UNION(DIFF(a, b), DIFF(b, a)), f)"), t103))
}

///|
let sigma_algebra_sym_diff_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMA_ALGEBRA_SYM_DIFF")

///|
/// `SIGMA_ALGEBRA_SYM_DIFF`
pub fn sigma_algebra_sym_diff() -> @kernel.Thm {
  sigma_algebra_sym_diff_c.get()
}

///|
/// BOREL_IN_SIGMA_ALGEBRA
fn step_15() -> Unit raise {
  let t114 = @meson.asm_meson_tac(@list.List([]))
  let t113 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.subset(), @sets.in_elim_thm()])))
  let t112 = @simp.asm_rewrite_tac(@list.List([]))
  let t111 = @tactics.match_mp_tac(@metric.borel_in_unions())
  let t110 = @tactics.repeat_tac(@tactics.strip_tac)
  let t115 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.borel_in_topspace(), @metric.borel_in_rules()])), t110), t111), t112), t113), t114)
  let t107 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm(), @metric.borel_in_topspace()]))
  let t108 = @tactics.then_tac(@tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("IN((x : (A) -> Bool), (s : ((A) -> Bool) -> Bool)) → SUBSET(x, UNIONS(s))"))), t107)
  let t109 = @list.List([@simp.rewrite_tac(@list.List([@sets.unions_subset(), @sets.in_elim_thm(), @metric.borel_in_subset_topspace()])), t108])
  let t116 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@sets.subset_antisym()), @tactics.conj_tac), t109), t115])
  let t106 = @tactics.subgoal_then(@term_syntax.parse_term("UNIONS({(s : (A) -> Bool) | borel_in((top : Topology[A]), s)}) == topspace(top)"), fn(x104 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x104
    @simp.rewrite_tac(@list.List([th]))
  })
  let t117 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([sigma_algebra(), @sets.in_elim_thm()]))), t106), t116)
  borel_in_sigma_algebra_c.set(@tactics.prove(@term_syntax.parse_term("∀ top : Topology[A], sigma_algebra({(s : (A) -> Bool) | borel_in(top, s)})"), t117))
}

///|
let borel_in_sigma_algebra_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("BOREL_IN_SIGMA_ALGEBRA")

///|
/// `BOREL_IN_SIGMA_ALGEBRA`
pub fn borel_in_sigma_algebra() -> @kernel.Thm {
  borel_in_sigma_algebra_c.get()
}

///|
/// prob_space_tybij
fn step_16() -> Unit raise {
  let t250 = @meson.meson_tac(@list.List([@realanalysis.real_series_0()]))
  let t249 = @simp.asm_rewrite_tac(@list.List([]))
  let t247 = @simp.rewrite_tac(@list.List([@sets.not_insert_empty()]))
  let t248 = @list.List([@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@theorems.eq_sym_eq()])), t247), @tactics.all_tac])
  let t246 = @tactics.subgoal_then(@term_syntax.parse_term("!(({} : (A) -> Bool) == {(ARB : A)})"), fn(x243 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s244 = @tactics.assume_tac(x243)
    fn(x245 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s244(x245)
    }
  })
  let t241 = @simp.asm_rewrite_tac(@list.List([@sets.not_in_empty()]))
  let t242 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.unions_gspec(), @sets.in_univ(), @sets.in_elim_thm(), @sets.not_in_empty()])), t241), @tactics.all_tac])
  let t240 = @tactics.subgoal_then(@term_syntax.parse_term("UNIONS({(A : (Num, A) -> Bool)((n : Num)) | IN(n, UNIV)}) == {}"), fn(x237 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s238 = @tactics.subst1_tac(x237)
    fn(x239 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s238(x239)
    }
  })
  let t236 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t251 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, (A : (Num, A) -> Bool)(n) == {}"), fn(x233 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s234 = @tactics.assume_tac(x233)
    fn(x235 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s234(x235)
    }
  }), t236), t240), t242), t246), t248), t249), t250)
  let t228 = @simp.asm_rewrite_tac(@list.List([]))
  let t229 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@iterate.sum_sing()])), t228)
  let t227 = @simp.rewrite_tac(@list.List([@sets.not_insert_empty()]))
  let t226 = @simp.once_rewrite_tac(@list.List([@theorems.eq_sym_eq()]))
  let t225 = @tactics.subgoal_then(@term_syntax.parse_term("!(({} : (A) -> Bool) == {(ARB : A)})"), fn(x223 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_3 = x223
    @simp.rewrite_tac(@list.List([th_3]))
  })
  let t222 = @tactics.disch_then(fn(x219 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s220 = @tactics.subst1_tac(x219)
    fn(x221 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s220(x221)
    }
  })
  let t218 = @simp.asm_rewrite_tac(@list.List([]))
  let t214 = @term_syntax.parse_term("(x : Num)")
  let t217 = @tactics.first_x_assum(fn(x216 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x211 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s212 = @tactics.mp_tac(x211)
      fn(x213 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s212(x213)
      }
    })(((x215 : @kernel.Thm) => @bool.spec(t214, x215))(x216))
  })
  let t210 = @simp.rewrite_tac(@list.List([@sets.in_sing()]))
  let t230 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Num)")), t210), @tactics.disch_tac), t217), t218), t222), t225), t226), t227)
  let t231 = @simp.rewrite_tac(@list.List([@misc.from_0(), @sets.subset_univ()]))
  let t232 = @list.List([@simp.rewrite_tac(@list.List([@sets.finite_sing()])), t231, t230, t229])
  let t209 = @tactics.repeat_tac(@tactics.conj_tac)
  let t208 = @tactics.exists_tac(@term_syntax.parse_term("{(k : Num)}"))
  let t207 = @tactics.match_mp_tac(@realanalysis.real_series_sum())
  let t206 = @simp.rewrite_tac(@list.List([]))
  let t202 = @simp.asm_rewrite_tac(@list.List([@sets.in_sing()]))
  let t203 = @tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.exists_tac(@term_syntax.parse_term("(k : Num)"))), t202)
  let t199 = @simp.rewrite_tac(@list.List([@sets.not_in_empty()]))
  let t198 = @tactics.disch_then(fn(x195 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s196 = @tactics.subst1_tac(x195)
    fn(x197 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s196(x197)
    }
  })
  let t200 = @tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x192 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x192
    let t194 = @kernel.assume_rule(@term_syntax.parse_term("!((n : Num) == (k : Num))"))
    @tactics.mp_tac(@drule.match_mp(th_2)(t194))
  }), t198), t199)
  let t201 = @list.List([@simp.asm_rewrite_tac(@list.List([@sets.in_sing()])), t200])
  let t191 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == (k : Num)"))
  let t204 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(n : Num)"))(fn(x188 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s189 = @tactics.mp_tac(x188)
    fn(x190 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s189(x190)
    }
  })), t191), t201), t203])
  let t205 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.unions_gspec(), @sets.in_univ(), @sets.extension(), @sets.in_elim_thm(), @sets.in_sing()])), @tactics.gen_tac), @tactics.eq_tac), t204), @tactics.all_tac])
  let t187 = @tactics.subgoal_then(@term_syntax.parse_term("UNIONS({(A : (Num, A) -> Bool)((n : Num)) | IN(n, UNIV)}) == {ARB}"), fn(x184 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s185 = @tactics.subst1_tac(x184)
    fn(x186 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s185(x186)
    }
  })
  let t182 = @sets.set_tac(@list.List([]))
  let t181 = @simp.asm_rewrite_tac(@list.List([@sets.disjoint()]))
  let t176 = @term_syntax.parse_term("(k : Num)")
  let t177 = @list.List([@term_syntax.parse_term("(n : Num)"), t176])
  let t180 = @tactics.first_x_assum(fn(x179 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x173 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s174 = @tactics.mp_tac(x173)
      fn(x175 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s174(x175)
      }
    })(((x178 : @kernel.Thm) => @bool.specl(t177, x178))(x179))
  })
  let t172 = @simp.asm_rewrite_tac(@list.List([]))
  let t168 = @term_syntax.parse_term("(n : Num)")
  let t171 = @tactics.first_x_assum(fn(x170 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x165 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s166 = @tactics.mp_tac(x165)
      fn(x167 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s166(x167)
      }
    })(((x169 : @kernel.Thm) => @bool.spec(t168, x169))(x170))
  })
  let t183 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)")), @tactics.disch_tac), t171), @tactics.strip_tac), t172), t180), t181), t182), @tactics.all_tac])
  let t164 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, !(n == (k : Num)) → (A : (Num, A) -> Bool)(n) == {}"), fn(x161 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s162 = @tactics.assume_tac(x161)
    fn(x163 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s162(x163)
    }
  })
  let t159 = @term_syntax.parse_term("(k : Num)")
  let t252 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.first_x_assum((x160 : @kernel.Thm) => @tactics.x_choose_tac(t159, x160)), t164), t183), t187), t205), t206), t207), t208), t209), t232), t251])
  let t158 = @class.asm_cases_tac(@term_syntax.parse_term("∃ k : Num, (A : (Num, A) -> Bool)(k) == {ARB}"))
  let t157 = @list.List([@meson.asm_meson_tac(@list.List([@sets.in_insert(), @sets.not_in_empty()])), @tactics.all_tac])
  let t156 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, (A : (Num, A) -> Bool)(n) == {} || A(n) == {ARB}"), fn(x153 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s154 = @tactics.assume_tac(x153)
    fn(x155 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s154(x155)
    }
  })
  let t152 = @tactics.repeat_tac(@tactics.strip_tac)
  let t151 = @list.List([@meson.asm_meson_tac(@list.List([@sets.in_insert(), @sets.not_in_empty()])), @tactics.all_tac])
  let t150 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, (A : (Num, A) -> Bool)(n) == {} || A(n) == {ARB}"), fn(x147 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s148 = @tactics.assume_tac(x147)
    fn(x149 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s148(x149)
    }
  })
  let t253 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t150), t151), t152), t156), t157), t158), t252)
  let t146 = @simp.rewrite_tac(@list.List([@sets.not_insert_empty()]))
  let t145 = @simp.once_rewrite_tac(@list.List([@theorems.eq_sym_eq()]))
  let t254 = @tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("!(({} : (A) -> Bool) == {(ARB : A)})"), fn(x143 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x143
    @simp.rewrite_tac(@list.List([th_1]))
  }), t145), t146)
  let t255 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.forall_in_insert(), @sets.not_in_empty()])), @calc_rat.real_arith_tac)
  let t140 = @simp.asm_rewrite_tac(@list.List([@sets.in_insert()]))
  let t141 = @simp.asm_rewrite_tac(@list.List([@sets.in_insert()]))
  let t142 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), t141, t140])
  let t139 = @tactics.subgoal_then(@term_syntax.parse_term("UNIONS((s : ((A) -> Bool) -> Bool)) == {} || UNIONS(s) == {ARB}"), @tactics.strip_assume_tac)
  let t136 = @simp.rewrite_tac(@list.List([@sets.unions_2(), @sets.union_empty(), @sets.subset_refl()]))
  let t135 = @simp.asm_rewrite_tac(@list.List([]))
  let t137 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@sets.subset_unions()), t135), t136])
  let t134 = @tactics.exists_tac(@term_syntax.parse_term("(UNIONS : (((A) -> Bool) -> Bool, A) -> Bool)({{(ARB : A)}, ({} : (A) -> Bool)})"))
  let t138 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.subset_trans()), t134), @tactics.conj_tac), t137), @tactics.all_tac])
  let t133 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET(UNIONS((s : ((A) -> Bool) -> Bool)), {ARB})"), fn(x130 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s131 = @tactics.assume_tac(x130)
    fn(x132 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s131(x132)
    }
  })
  let t256 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t133), t138), t139), t142)
  let t128 = @simp.rewrite_tac(@list.List([@sets.diff_empty(), @sets.in_insert()]))
  let t126 = @simp.rewrite_tac(@list.List([@sets.in_insert()]))
  let t127 = @list.List([@sets.set_tac(@list.List([])), t126])
  let t129 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(DIFF : ((A) -> Bool, (A) -> Bool, A) -> Bool)({(ARB : A)}, {(ARB : A)}) == ({} : (A) -> Bool)"), fn(x124 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x124
    @simp.rewrite_tac(@list.List([th]))
  }), t127), t128])
  let t257 = @tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.forall_in_insert(), @sets.not_in_empty()])), @tactics.conj_tac), t129)
  let t258 = @list.List([@simp.rewrite_tac(@list.List([@sets.in_insert()])), t257, t256, t255, t254, t253])
  let t123 = @tactics.repeat_tac(@tactics.conj_tac)
  let t122 = @simp.rewrite_tac(@list.List([sigma_algebra(), @sets.unions_2(), @sets.union_empty()]))
  let t121 = @term_syntax.parse_term("(a : (A) -> Bool) => if a == {ARB} { real_of_num(1) } else { real_of_num(0) }")
  let t259 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(fn(x118 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s119 = @tactics.exists_tac(x118)
    fn(x120 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s119(x120)
    }
  }, @list.List([@term_syntax.parse_term("{{(ARB : A)}, ({} : (A) -> Bool)}"), t121])), @tactics.beta_tac), t122), t123), t258)
  let eth = @tactics.prove(@term_syntax.parse_term("∃ ev : ((A) -> Bool) -> Bool, ∃ p : ((A) -> Bool) -> Real, sigma_algebra(ev) && (∀ a : (A) -> Bool, IN(a, ev) → real_of_num(0) <= p(a)) && p(UNIONS(ev)) == real_of_num(1) && p({}) == real_of_num(0) && (∀ A : (Num, A) -> Bool, (∀ n : Num, IN(A(n), ev)) && (∀ i : Num, ∀ j : Num, !(i == j) → DISJOINT(A(i), A(j))) → real_sums((n : Num) => p(A(n)), p(UNIONS({A((n : Num)) | IN(n, UNIV)})), from(0)))"), t259)
  prob_space_tybij_c.set(@class.new_type_definition("prob_space", ("prob_space", "prob_space_operations"), @simp.gen_rewrite_rule(fn(x260 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s261 = @equal.depth_conv(x260)
    fn(x262 : @kernel.Term) -> @kernel.Thm raise {
      s261(x262)
    }
  }, @list.List([@pair.exists_unpair_thm()]))(eth)))
}

///|
let prob_space_tybij_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("prob_space_tybij")

///|
/// `prob_space_tybij`
pub fn prob_space_tybij() -> @kernel.Thm {
  prob_space_tybij_c.get()
}

///|
/// prob_events
fn step_17() -> Unit raise {
  prob_events_c.set(@pair.new_definition(@term_syntax.parse_term("(prob_events : (Prob_space[A], (A) -> Bool) -> Bool)((p : Prob_space[A])) == FST(prob_space_operations(p))")))
}

///|
let prob_events_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("prob_events")

///|
/// `prob_events`
pub fn prob_events() -> @kernel.Thm {
  prob_events_c.get()
}

///|
/// prob
fn step_18() -> Unit raise {
  prob_c.set(@pair.new_definition(@term_syntax.parse_term("(prob : (Prob_space[A], (A) -> Bool) -> Real)((p : Prob_space[A])) == SND(prob_space_operations(p))")))
}

///|
let prob_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("prob")

///|
/// `prob`
pub fn prob() -> @kernel.Thm {
  prob_c.get()
}

///|
/// prob_carrier
fn step_19() -> Unit raise {
  prob_carrier_c.set(@pair.new_definition(@term_syntax.parse_term("(prob_carrier : (Prob_space[A], A) -> Bool)((p : Prob_space[A])) == UNIONS(prob_events(p))")))
}

///|
let prob_carrier_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("prob_carrier")

///|
/// `prob_carrier`
pub fn prob_carrier() -> @kernel.Thm {
  prob_carrier_c.get()
}

///|
/// PROB_SPACE_EXTRACT
fn step_20() -> Unit raise {
  prob_space_extract_c.set(@drule.match_mp(@meson.meson(@list.List([]), @term_syntax.parse_term("(∀ a : _, (mk : (_) -> _)((dest : (_) -> _)(a)) == a) && (∀ r : _, (P : (_) -> Bool)(r) == (dest(mk(r)) == r)) → (∀ a : _, P(dest(a)))")))(prob_space_tybij()))
}

///|
let prob_space_extract_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_SPACE_EXTRACT")

///|
/// `PROB_SPACE_EXTRACT`
pub fn prob_space_extract() -> @kernel.Thm {
  prob_space_extract_c.get()
}

///|
/// PROB_SPACE_SIGMA_ALGEBRA
fn step_21() -> Unit raise {
  let t264 = @simp.simp_tac(@list.List([]))
  let t263 = @simp.rewrite_tac(@list.List([prob_events(), prob()]))
  let t265 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(p : Prob_space[A])"), prob_space_extract()))), t263), t264)
  prob_space_sigma_algebra_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], sigma_algebra(prob_events(p))"), t265))
}

///|
let prob_space_sigma_algebra_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_SPACE_SIGMA_ALGEBRA")

///|
/// `PROB_SPACE_SIGMA_ALGEBRA`
pub fn prob_space_sigma_algebra() -> @kernel.Thm {
  prob_space_sigma_algebra_c.get()
}

///|
/// PROB_POSITIVE
fn step_22() -> Unit raise {
  let t267 = @simp.simp_tac(@list.List([]))
  let t266 = @simp.rewrite_tac(@list.List([prob_events(), prob()]))
  let t268 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(p : Prob_space[A])"), prob_space_extract()))), t266), t267)
  prob_positive_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ a : (A) -> Bool, IN(a, prob_events(p)) → real_of_num(0) <= prob(p, a)"), t268))
}

///|
let prob_positive_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_POSITIVE")

///|
/// `PROB_POSITIVE`
pub fn prob_positive() -> @kernel.Thm {
  prob_positive_c.get()
}

///|
/// PROB_SPACE
fn step_23() -> Unit raise {
  let t270 = @simp.simp_tac(@list.List([]))
  let t269 = @simp.rewrite_tac(@list.List([prob_carrier(), prob_events(), prob()]))
  let t271 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(p : Prob_space[A])"), prob_space_extract()))), t269), t270)
  prob_space_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], prob(p, prob_carrier(p)) == real_of_num(1)"), t271))
}

///|
let prob_space_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_SPACE")

///|
/// `PROB_SPACE`
pub fn prob_space() -> @kernel.Thm {
  prob_space_c.get()
}

///|
/// PROB_EMPTY
fn step_24() -> Unit raise {
  let t273 = @simp.simp_tac(@list.List([]))
  let t272 = @simp.rewrite_tac(@list.List([prob_events(), prob()]))
  let t274 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(p : Prob_space[A])"), prob_space_extract()))), t272), t273)
  prob_empty_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], prob(p, {}) == real_of_num(0)"), t274))
}

///|
let prob_empty_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_EMPTY")

///|
/// `PROB_EMPTY`
pub fn prob_empty() -> @kernel.Thm {
  prob_empty_c.get()
}

///|
/// PROB_COUNTABLY_ADDITIVE
fn step_25() -> Unit raise {
  let t276 = @simp.simp_tac(@list.List([]))
  let t275 = @simp.rewrite_tac(@list.List([prob_events(), prob()]))
  let t277 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(p : Prob_space[A])"), prob_space_extract()))), t275), t276)
  prob_countably_additive_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ A : (Num, A) -> Bool, (∀ n : Num, IN(A(n), prob_events(p))) && (∀ i : Num, ∀ j : Num, !(i == j) → DISJOINT(A(i), A(j))) → real_sums((n : Num) => prob(p, A(n)), prob(p, UNIONS({A((n : Num)) | IN(n, UNIV)})), from(0))"), t277))
}

///|
let prob_countably_additive_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_COUNTABLY_ADDITIVE")

///|
/// `PROB_COUNTABLY_ADDITIVE`
pub fn prob_countably_additive() -> @kernel.Thm {
  prob_countably_additive_c.get()
}

///|
/// PROB_CARRIER_IN_EVENTS
fn step_26() -> Unit raise {
  let t280 = @meson.meson_tac(@list.List([]))
  let t279 = @simp.rewrite_tac(@list.List([sigma_algebra()]))
  let t278 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(p : Prob_space[A])"), prob_space_sigma_algebra()))
  let t281 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([prob_carrier()]))), t278), t279), t280)
  prob_carrier_in_events_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], IN(prob_carrier(p), prob_events(p))"), t281))
}

///|
let prob_carrier_in_events_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_CARRIER_IN_EVENTS")

///|
/// `PROB_CARRIER_IN_EVENTS`
pub fn prob_carrier_in_events() -> @kernel.Thm {
  prob_carrier_in_events_c.get()
}

///|
/// PROB_EMPTY_IN_EVENTS
fn step_27() -> Unit raise {
  let t282 = @simp.rewrite_tac(@list.List([prob_space_sigma_algebra()]))
  let t283 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(sigma_algebra_empty())), t282)
  prob_empty_in_events_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], IN({}, prob_events(p))"), t283))
}

///|
let prob_empty_in_events_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_EMPTY_IN_EVENTS")

///|
/// `PROB_EMPTY_IN_EVENTS`
pub fn prob_empty_in_events() -> @kernel.Thm {
  prob_empty_in_events_c.get()
}

///|
/// PROB_COMPL_IN_EVENTS
fn step_28() -> Unit raise {
  let t286 = @simp.asm_rewrite_tac(@list.List([prob_space_sigma_algebra()]))
  let t285 = @tactics.match_mp_tac(sigma_algebra_compl())
  let t284 = @tactics.repeat_tac(@tactics.strip_tac)
  let t287 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([prob_carrier()])), t284), t285), t286)
  prob_compl_in_events_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ a : (A) -> Bool, IN(a, prob_events(p)) → IN(DIFF(prob_carrier(p), a), prob_events(p))"), t287))
}

///|
let prob_compl_in_events_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_COMPL_IN_EVENTS")

///|
/// `PROB_COMPL_IN_EVENTS`
pub fn prob_compl_in_events() -> @kernel.Thm {
  prob_compl_in_events_c.get()
}

///|
/// PROB_UNION_IN_EVENTS
fn step_29() -> Unit raise {
  let t289 = @simp.asm_rewrite_tac(@list.List([prob_space_sigma_algebra()]))
  let t288 = @tactics.match_mp_tac(sigma_algebra_union())
  let t290 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t288), t289)
  prob_union_in_events_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ a : (A) -> Bool, ∀ b : (A) -> Bool, IN(a, prob_events(p)) && IN(b, prob_events(p)) → IN(UNION(a, b), prob_events(p))"), t290))
}

///|
let prob_union_in_events_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_UNION_IN_EVENTS")

///|
/// `PROB_UNION_IN_EVENTS`
pub fn prob_union_in_events() -> @kernel.Thm {
  prob_union_in_events_c.get()
}

///|
/// PROB_INTER_IN_EVENTS
fn step_30() -> Unit raise {
  let t292 = @simp.asm_rewrite_tac(@list.List([prob_space_sigma_algebra()]))
  let t291 = @tactics.match_mp_tac(sigma_algebra_inter())
  let t293 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t291), t292)
  prob_inter_in_events_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ a : (A) -> Bool, ∀ b : (A) -> Bool, IN(a, prob_events(p)) && IN(b, prob_events(p)) → IN(INTER(a, b), prob_events(p))"), t293))
}

///|
let prob_inter_in_events_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_INTER_IN_EVENTS")

///|
/// `PROB_INTER_IN_EVENTS`
pub fn prob_inter_in_events() -> @kernel.Thm {
  prob_inter_in_events_c.get()
}

///|
/// PROB_DIFF_IN_EVENTS
fn step_31() -> Unit raise {
  let t295 = @simp.asm_rewrite_tac(@list.List([prob_space_sigma_algebra()]))
  let t294 = @tactics.match_mp_tac(sigma_algebra_diff())
  let t296 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t294), t295)
  prob_diff_in_events_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ a : (A) -> Bool, ∀ b : (A) -> Bool, IN(a, prob_events(p)) && IN(b, prob_events(p)) → IN(DIFF(a, b), prob_events(p))"), t296))
}

///|
let prob_diff_in_events_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_DIFF_IN_EVENTS")

///|
/// `PROB_DIFF_IN_EVENTS`
pub fn prob_diff_in_events() -> @kernel.Thm {
  prob_diff_in_events_c.get()
}

///|
/// PROB_EVENT_SUBSET
fn step_32() -> Unit raise {
  let t297 = @meson.meson_tac(@list.List([]))
  let t298 = @tactics.then_tac(@simp.rewrite_tac(@list.List([prob_carrier(), @sets.subset(), @sets.in_unions()])), t297)
  prob_event_subset_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ a : (A) -> Bool, IN(a, prob_events(p)) → SUBSET(a, prob_carrier(p))"), t298))
}

///|
let prob_event_subset_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_EVENT_SUBSET")

///|
/// `PROB_EVENT_SUBSET`
pub fn prob_event_subset() -> @kernel.Thm {
  prob_event_subset_c.get()
}

///|
/// PROB_ADDITIVE
fn step_33() -> Unit raise {
  let t379 = @list.List([@int.asm_arith_tac, @simp.rewrite_tac(@list.List([prob_empty()]))])
  let t378 = @tactics.subgoal_then(@term_syntax.parse_term("!((i : Num) == 0) && !(i == 1)"), fn(x376 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x376
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t375 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t380 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@iterate.sum_eq_0_numseg()), t375), @tactics.strip_tac), t378), t379), @calc_rat.real_arith_tac])
  let t374 = @tactics.subgoal_then(@term_syntax.parse_term("sum(op_dot_dot(2, (N : Num)), (n : Num) => prob((p : Prob_space[A]), if n == 0 { (a : (A) -> Bool) } else { if n == 1 { (b : (A) -> Bool) } else { {} } })) == real_of_num(0)"), fn(x371 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s372 = @tactics.subst1_tac(x371)
    fn(x373 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s372(x373)
    }
  })
  let t370 = @simp.rewrite_tac(@list.List([]))
  let t369 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t368 = @tactics.try_tac(@tactics.beta_tac)
  let t367 = @tactics.disch_then(fn(x364 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s365 = @tactics.subst1_tac(x364)
    fn(x366 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s365(x366)
    }
  })
  let t363 = @simp.asm_rewrite_tac(@list.List([]))
  let t360 = @term_syntax.parse_term("(N : Num)")
  let t361 = @term_syntax.parse_term("1")
  let t362 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num) => prob((p : Prob_space[A]), if n == 0 { (a : (A) -> Bool) } else { if n == 1 { (b : (A) -> Bool) } else { {} } })"), t361, t360]), @iterate.sum_clauses_left()))
  let t359 = @simp.rewrite_tac(@list.List([]))
  let t358 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t357 = @tactics.try_tac(@tactics.beta_tac)
  let t356 = @tactics.disch_then(fn(x353 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s354 = @tactics.subst1_tac(x353)
    fn(x355 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s354(x355)
    }
  })
  let t350 = @term_syntax.parse_term("(N : Num)")
  let t351 = @term_syntax.parse_term("0")
  let t352 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num) => prob((p : Prob_space[A]), if n == 0 { (a : (A) -> Bool) } else { if n == 1 { (b : (A) -> Bool) } else { {} } })"), t351, t350]), @iterate.sum_clauses_left()))
  let t349 = @tactics.x_gen_tac(@term_syntax.parse_term("(N : Num)"))
  let t348 = @tactics.exists_tac(@term_syntax.parse_term("1"))
  let t347 = @simp.rewrite_tac(@list.List([@metric.eventually_sequentially()]))
  let t346 = @tactics.match_mp_tac(@realanalysis.reallim_eventually())
  let t345 = @simp.rewrite_tac(@list.List([@realanalysis.real_sums(), @misc.from_0(), @sets.inter_univ()]))
  let t344 = @tactics.subgoal_then(@term_syntax.parse_term("real_sums((n : Num) => prob((p : Prob_space[A]), if n == 0 { (a : (A) -> Bool) } else { if n == 1 { (b : (A) -> Bool) } else { {} } }), prob(p, a) + prob(p, b), from(0))"), fn(x339 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let h2 = x339
    @tactics.first_x_assum(fn(x341 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let h1 = x341
      let t343 = @bool.conj(h1, h2)
      @tactics.accept_tac(@drule.match_mp(@realanalysis.real_series_unique())(t343))
    })
  })
  let t334 = @simp.asm_rewrite_tac(@list.List([@calc_num.arith_eq()]))
  let t335 = @tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("1")), t334)
  let t333 = @simp.asm_rewrite_tac(@list.List([]))
  let t336 = @tactics.thenl(@tactics.strip_tac, @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("0")), t333), t335]))
  let t330 = @simp.rewrite_tac(@list.List([@sets.not_in_empty()]))
  let t331 = @tactics.thenl(@class.cond_cases_tac, @list.List([@meson.meson_tac(@list.List([])), t330]))
  let t332 = @list.List([@meson.meson_tac(@list.List([])), t331])
  let t337 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(n : Num)"))(fn(x327 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s328 = @tactics.mp_tac(x327)
    fn(x329 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s328(x329)
    }
  })), @class.cond_cases_tac), t332), t336])
  let t338 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.unions_gspec(), @sets.in_univ(), @sets.extension(), @sets.in_elim_thm(), @sets.in_union(), @sets.not_in_empty()])), @tactics.gen_tac), @tactics.eq_tac), t337), @tactics.all_tac])
  let t326 = @tactics.subgoal_then(@term_syntax.parse_term("UNIONS({if (n : Num) == 0 { (a : (A) -> Bool) } else { if n == 1 { (b : (A) -> Bool) } else { {} } } | IN(n, UNIV)}) == UNION(a, b)"), fn(x324 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x324
    @simp.rewrite_tac(@list.List([th]))
  })
  let t314 = @simp.asm_rewrite_tac(@list.List([@sets.disjoint_empty()]))
  let t315 = @list.List([@simp.asm_rewrite_tac(@list.List([@sets.disjoint_empty()])), t314])
  let t316 = @tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("(j : Num) == 1")), t315)
  let t313 = @simp.asm_rewrite_tac(@list.List([@sets.disjoint_empty()]))
  let t312 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t317 = @list.List([@tactics.then_tac(@tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("(j : Num) == 1")), t312), t313), t316])
  let t318 = @tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("(i : Num) == 1")), t317)
  let t311 = @simp.asm_rewrite_tac(@list.List([]))
  let t310 = @simp.once_rewrite_tac(@list.List([@sets.disjoint_sym()]))
  let t309 = @simp.asm_rewrite_tac(@list.List([@sets.disjoint_empty()]))
  let t319 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@class.asm_cases_tac(@term_syntax.parse_term("(i : Num) == 1")), t309), t310), t311)
  let t308 = @simp.asm_rewrite_tac(@list.List([]))
  let t307 = @simp.asm_rewrite_tac(@list.List([@sets.disjoint_empty()]))
  let t320 = @tactics.then_tac(@tactics.then_tac(@class.asm_cases_tac(@term_syntax.parse_term("(j : Num) == 1")), t307), t308)
  let t321 = @list.List([@meson.asm_meson_tac(@list.List([])), t320, t319, t318])
  let t306 = @class.asm_cases_tac(@term_syntax.parse_term("(j : Num) == 0"))
  let t305 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) == 0"))
  let t304 = @term_syntax.parse_term("(j : Num)")
  let t322 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(i : Num)"), t304])), @tactics.disch_tac), t305), t306), t321)
  let t303 = @simp.asm_rewrite_tac(@list.List([prob_empty_in_events()]))
  let t302 = @simp.asm_rewrite_tac(@list.List([]))
  let t323 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)")), @class.cond_cases_tac), t302), @class.cond_cases_tac), t303), t322])), @tactics.all_tac])
  let t301 = @tactics.try_tac(@tactics.beta_tac)
  let t299 = @term_syntax.parse_term("(n : Num) => if n == 0 { (a : (A) -> Bool) } else { if n == 1 { (b : (A) -> Bool) } else { {} } }")
  let t300 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t299]), prob_countably_additive()))
  let t381 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t300), t301), @tactics.ants_tac), t323), t326), t338), @tactics.disch_tac), t344), t345), t346), t347), t348), t349), @tactics.disch_tac), t352), @tactics.ants_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t356), t357), t358), t359), t362), t363), t367), t368), t369), t370), t374), t380)
  prob_additive_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ a : (A) -> Bool, ∀ b : (A) -> Bool, IN(a, prob_events(p)) && IN(b, prob_events(p)) && DISJOINT(a, b) → prob(p, UNION(a, b)) == prob(p, a) + prob(p, b)"), t381))
}

///|
let prob_additive_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_ADDITIVE")

///|
/// `PROB_ADDITIVE`
pub fn prob_additive() -> @kernel.Thm {
  prob_additive_c.get()
}

///|
/// PROB_COMPL
fn step_34() -> Unit raise {
  let t405 = @tactics.then_tac(@simp.rewrite_tac(@list.List([prob_space()])), @calc_rat.real_arith_tac)
  let t404 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t403 = @simp.rewrite_tac(@list.List([@sets.disjoint()]))
  let t402 = @simp.asm_simp_tac(@list.List([prob_compl_in_events()]))
  let t401 = @tactics.match_mp_tac(prob_additive())
  let t400 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac])
  let t406 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("prob_carrier((p : Prob_space[A])) == UNION((a : (A) -> Bool), DIFF(prob_carrier(p), a))"), fn(x391 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x391
    @simp.gen_rewrite_tac(fn(x399 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x393 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s394 = @equal.land_conv(x393)
        fn(x395 : @kernel.Term) -> @kernel.Thm raise {
          s394(x395)
        }
      })((fn(x396 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s397 = @equal.rand_conv(x396)
        fn(x398 : @kernel.Term) -> @kernel.Thm raise {
          s397(x398)
        }
      })(x399))
    }, @list.List([th]))
  }), t400), t401), t402), t403), t404), t405])
  let t390 = @tactics.subgoal_then(@term_syntax.parse_term("prob((p : Prob_space[A]), prob_carrier(p)) == prob(p, (a : (A) -> Bool)) + prob(p, DIFF(prob_carrier(p), a))"), fn(x387 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s388 = @tactics.mp_tac(x387)
    fn(x389 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s388(x389)
    }
  })
  let t386 = @list.List([@meson.asm_meson_tac(@list.List([prob_event_subset()])), @tactics.all_tac])
  let t385 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET((a : (A) -> Bool), prob_carrier((p : Prob_space[A])))"), fn(x382 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s383 = @tactics.assume_tac(x382)
    fn(x384 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s383(x384)
    }
  })
  let t407 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t385), t386), t390), t406)
  prob_compl_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ a : (A) -> Bool, IN(a, prob_events(p)) → prob(p, DIFF(prob_carrier(p), a)) == real_of_num(1) - prob(p, a)"), t407))
}

///|
let prob_compl_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_COMPL")

///|
/// `PROB_COMPL`
pub fn prob_compl() -> @kernel.Thm {
  prob_compl_c.get()
}

///|
/// PROB_LE_1
fn step_35() -> Unit raise {
  let t413 = @simp.asm_simp_tac(@list.List([prob_compl_in_events()]))
  let t412 = @tactics.match_mp_tac(prob_positive())
  let t414 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (y : Real) → real_of_num(1) == (x : Real) + y → x <= real_of_num(1)"))), t412), t413)
  let t415 = @list.List([@tactics.then_tac(@simp.asm_simp_tac(@list.List([prob_compl()])), @calc_rat.real_arith_tac), t414])
  let t411 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(1) == prob((p : Prob_space[A]), (a : (A) -> Bool)) + prob(p, DIFF(prob_carrier(p), a))"), fn(x408 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s409 = @tactics.mp_tac(x408)
    fn(x410 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s409(x410)
    }
  })
  let t416 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t411), t415)
  prob_le_1_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ a : (A) -> Bool, IN(a, prob_events(p)) → prob(p, a) <= real_of_num(1)"), t416))
}

///|
let prob_le_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_LE_1")

///|
/// `PROB_LE_1`
pub fn prob_le_1() -> @kernel.Thm {
  prob_le_1_c.get()
}

///|
/// PROB_MONO
fn step_36() -> Unit raise {
  let t427 = @simp.asm_simp_tac(@list.List([prob_diff_in_events()]))
  let t426 = @tactics.match_mp_tac(prob_positive())
  let t428 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (y : Real) → (x : Real) <= x + y"))), t426), t427)
  let t425 = @sets.set_tac(@list.List([]))
  let t424 = @simp.asm_simp_tac(@list.List([prob_diff_in_events()]))
  let t429 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(prob_additive()), t424), t425), t428])
  let t430 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("prob((p : Prob_space[A]), UNION((a : (A) -> Bool), DIFF((b : (A) -> Bool), a))) == prob(p, a) + prob(p, DIFF(b, a))"), fn(x421 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s422 = @tactics.subst1_tac(x421)
    fn(x423 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s422(x423)
    }
  }), t429)
  let t431 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), t430])
  let t420 = @tactics.subgoal_then(@term_syntax.parse_term("(b : (A) -> Bool) == UNION((a : (A) -> Bool), DIFF(b, a))"), fn(x417 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s418 = @tactics.subst1_tac(x417)
    fn(x419 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s418(x419)
    }
  })
  let t432 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t420), t431)
  prob_mono_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ a : (A) -> Bool, ∀ b : (A) -> Bool, IN(a, prob_events(p)) && IN(b, prob_events(p)) && SUBSET(a, b) → prob(p, a) <= prob(p, b)"), t432))
}

///|
let prob_mono_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_MONO")

///|
/// `PROB_MONO`
pub fn prob_mono() -> @kernel.Thm {
  prob_mono_c.get()
}

///|
/// PROB_UNION
fn step_37() -> Unit raise {
  let t461 = @sets.set_tac(@list.List([]))
  let t460 = @simp.asm_simp_tac(@list.List([prob_inter_in_events(), prob_diff_in_events()]))
  let t459 = @tactics.match_mp_tac(prob_additive())
  let t458 = @list.List([@sets.set_tac(@list.List([])), @tactics.all_tac])
  let t462 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(b : (A) -> Bool) == UNION(INTER((a : (A) -> Bool), b), DIFF(b, a))"), fn(x449 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x449
    @simp.gen_rewrite_tac(fn(x457 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x451 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s452 = @equal.land_conv(x451)
        fn(x453 : @kernel.Term) -> @kernel.Thm raise {
          s452(x453)
        }
      })((fn(x454 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s455 = @equal.rand_conv(x454)
        fn(x456 : @kernel.Term) -> @kernel.Thm raise {
          s455(x456)
        }
      })(x457))
    }, @list.List([th]))
  }), t458), t459), t460), t461), @calc_rat.real_arith_tac])
  let t448 = @tactics.subgoal_then(@term_syntax.parse_term("prob((p : Prob_space[A]), (b : (A) -> Bool)) == prob(p, INTER((a : (A) -> Bool), b)) + prob(p, DIFF(b, a))"), fn(x445 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s446 = @tactics.mp_tac(x445)
    fn(x447 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s446(x447)
    }
  })
  let t443 = @sets.set_tac(@list.List([]))
  let t442 = @simp.asm_simp_tac(@list.List([prob_diff_in_events()]))
  let t444 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(prob_additive()), t442), t443), @tactics.all_tac])
  let t441 = @tactics.subgoal_then(@term_syntax.parse_term("prob((p : Prob_space[A]), UNION((a : (A) -> Bool), DIFF((b : (A) -> Bool), a))) == prob(p, a) + prob(p, DIFF(b, a))"), fn(x438 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s439 = @tactics.subst1_tac(x438)
    fn(x440 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s439(x440)
    }
  })
  let t437 = @list.List([@sets.set_tac(@list.List([])), @tactics.all_tac])
  let t436 = @tactics.subgoal_then(@term_syntax.parse_term("UNION((a : (A) -> Bool), (b : (A) -> Bool)) == UNION(a, DIFF(b, a))"), fn(x433 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s434 = @tactics.subst1_tac(x433)
    fn(x435 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s434(x435)
    }
  })
  let t463 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t436), t437), t441), t444), t448), t462)
  prob_union_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ a : (A) -> Bool, ∀ b : (A) -> Bool, IN(a, prob_events(p)) && IN(b, prob_events(p)) → prob(p, UNION(a, b)) == prob(p, a) + (prob(p, b) - prob(p, INTER(a, b)))"), t463))
}

///|
let prob_union_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_UNION")

///|
/// `PROB_UNION`
pub fn prob_union() -> @kernel.Thm {
  prob_union_c.get()
}

///|
/// PROB_UNION_3
fn step_38() -> Unit raise {
  let t484 = @list.List([@sets.set_tac(@list.List([])), @tactics.all_tac])
  let t483 = @tactics.subgoal_then(@term_syntax.parse_term("INTER(INTER((a : (A) -> Bool), (b : (A) -> Bool)), INTER(a, (c : (A) -> Bool))) == INTER(a, INTER(b, c))"), fn(x481 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x481
    @simp.rewrite_tac(@list.List([th]))
  })
  let t480 = @simp.asm_simp_tac(@list.List([prob_inter_in_events()]))
  let t477 = @term_syntax.parse_term("INTER((a : (A) -> Bool), (c : (A) -> Bool))")
  let t478 = @term_syntax.parse_term("INTER((a : (A) -> Bool), (b : (A) -> Bool))")
  let t479 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t478, t477]), prob_union()))
  let t476 = @list.List([@sets.set_tac(@list.List([])), @tactics.all_tac])
  let t475 = @tactics.subgoal_then(@term_syntax.parse_term("INTER((a : (A) -> Bool), UNION((b : (A) -> Bool), (c : (A) -> Bool))) == UNION(INTER(a, b), INTER(a, c))"), fn(x472 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s473 = @tactics.subst1_tac(x472)
    fn(x474 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s473(x474)
    }
  })
  let t471 = @simp.asm_rewrite_tac(@list.List([]))
  let t468 = @term_syntax.parse_term("(c : (A) -> Bool)")
  let t469 = @term_syntax.parse_term("(b : (A) -> Bool)")
  let t470 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t469, t468]), prob_union()))
  let t467 = @simp.asm_simp_tac(@list.List([prob_union_in_events()]))
  let t464 = @term_syntax.parse_term("UNION((b : (A) -> Bool), (c : (A) -> Bool))")
  let t465 = @term_syntax.parse_term("(a : (A) -> Bool)")
  let t466 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t465, t464]), prob_union()))
  let t485 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t466), t467), @tactics.disch_tac), t470), t471), @tactics.disch_tac), t475), t476), t479), t480), t483), t484), @calc_rat.real_arith_tac)
  prob_union_3_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ a : (A) -> Bool, ∀ b : (A) -> Bool, ∀ c : (A) -> Bool, IN(a, prob_events(p)) && IN(b, prob_events(p)) && IN(c, prob_events(p)) → prob(p, UNION(a, UNION(b, c))) == prob(p, a) + (prob(p, b) + (prob(p, c) - prob(p, INTER(a, b)) - prob(p, INTER(a, c)) - prob(p, INTER(b, c)) + prob(p, INTER(a, INTER(b, c)))))"), t485))
}

///|
let prob_union_3_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_UNION_3")

///|
/// `PROB_UNION_3`
pub fn prob_union_3() -> @kernel.Thm {
  prob_union_3_c.get()
}

///|
/// PROB_SUBADDITIVE
fn step_39() -> Unit raise {
  let t489 = @simp.asm_simp_tac(@list.List([prob_inter_in_events()]))
  let t488 = @tactics.match_mp_tac(prob_positive())
  let t487 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (z : Real) → (x : Real) + ((y : Real) - z) <= x + y")))
  let t486 = @simp.asm_simp_tac(@list.List([prob_union()]))
  let t490 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t486), t487), t488), t489)
  prob_subadditive_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ a : (A) -> Bool, ∀ b : (A) -> Bool, IN(a, prob_events(p)) && IN(b, prob_events(p)) → prob(p, UNION(a, b)) <= prob(p, a) + prob(p, b)"), t490))
}

///|
let prob_subadditive_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_SUBADDITIVE")

///|
/// `PROB_SUBADDITIVE`
pub fn prob_subadditive() -> @kernel.Thm {
  prob_subadditive_c.get()
}

///|
/// PROB_SUBADDITIVE_3
fn step_40() -> Unit raise {
  let t496 = @sets.set_tac(@list.List([]))
  let t495 = @simp.asm_simp_tac(@list.List([prob_inter_in_events()]))
  let t494 = @tactics.match_mp_tac(prob_mono())
  let t493 = @simp.asm_simp_tac(@list.List([prob_positive(), prob_inter_in_events()]))
  let t492 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (ac : Real) && real_of_num(0) <= (bc : Real) && (abc : Real) <= (ab : Real) → (a : Real) + ((b : Real) + ((c : Real) - ab - ac - bc + abc)) <= a + (b + c)")))
  let t491 = @simp.asm_simp_tac(@list.List([prob_union_3()]))
  let t497 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t491), t492), t493), t494), t495), t496)
  prob_subadditive_3_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ a : (A) -> Bool, ∀ b : (A) -> Bool, ∀ c : (A) -> Bool, IN(a, prob_events(p)) && IN(b, prob_events(p)) && IN(c, prob_events(p)) → prob(p, UNION(a, UNION(b, c))) <= prob(p, a) + (prob(p, b) + prob(p, c))"), t497))
}

///|
let prob_subadditive_3_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_SUBADDITIVE_3")

///|
/// `PROB_SUBADDITIVE_3`
pub fn prob_subadditive_3() -> @kernel.Thm {
  prob_subadditive_3_c.get()
}

///|
/// PROB_INCLUSION_EXCLUSION
fn step_41() -> Unit raise {
  let t508 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t507 = @simp.asm_rewrite_tac(@list.List([]))
  let t504 = @tactics.match_mp_tac(prob_diff_in_events())
  let t505 = @tactics.match_mp_tac(prob_union_in_events())
  let t506 = @list.List([@tactics.match_mp_tac(prob_inter_in_events()), t505, t504])
  let t509 = @tactics.then_tac(@tactics.thenl(@tactics.repeat_tac(@tactics.strip_tac), t506), t507)
  let t503 = @simp.asm_rewrite_tac(@list.List([]))
  let t502 = @tactics.match_mp_tac(prob_additive())
  let t510 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t502), t503), t509, t508])
  let t501 = @tactics.repeat_tac(@tactics.conj_tac)
  let t500 = @simp.asm_rewrite_tac(@list.List([prob_empty_in_events()]))
  let t499 = @tactics.exists_tac(@term_syntax.parse_term("(s : (A) -> Bool) => IN(s, prob_events((p : Prob_space[A])))"))
  let t498 = @tactics.match_mp_tac(@inclusion_exclusion.inclusion_exclusion_real_restricted())
  let t511 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t498), t499), t500), t501), t510)
  prob_inclusion_exclusion_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ A : ((A) -> Bool) -> Bool, FINITE(A) && SUBSET(A, prob_events(p)) → prob(p, UNIONS(A)) == sum({(B : ((A) -> Bool) -> Bool) | SUBSET(B, A) && !(B == {})}, (B : ((A) -> Bool) -> Bool) => pow(-real_of_num(1), CARD(B) + 1) * prob(p, INTERS(B)))"), t511))
}

///|
let prob_inclusion_exclusion_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_INCLUSION_EXCLUSION")

///|
/// `PROB_INCLUSION_EXCLUSION`
pub fn prob_inclusion_exclusion() -> @kernel.Thm {
  prob_inclusion_exclusion_c.get()
}

///|
/// PROB_SUBADDITIVE_FINITE
fn step_42() -> Unit raise {
  let t522 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t521 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t523 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_ladd_imp()), t521), t522)
  let t520 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t519 = @simp.asm_rewrite_tac(@list.List([prob_space_sigma_algebra()]))
  let t518 = @tactics.match_mp_tac(sigma_algebra_unions_finite())
  let t517 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac])
  let t516 = @simp.asm_rewrite_tac(@list.List([]))
  let t524 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(prob_subadditive()), t516), @tactics.conj_tac), t517), t518), t519), t520), t523])
  let t515 = @tactics.exists_tac(@term_syntax.parse_term("prob((p : Prob_space[A]), (x : (A) -> Bool)) + prob(p, UNIONS((A : ((A) -> Bool) -> Bool)))"))
  let t514 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t513 = @simp.asm_simp_tac(@list.List([@sets.unions_insert(), @iterate.sum_clauses()]))
  let t525 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t513), t514), t515), @tactics.conj_tac), t524)
  let t526 = @list.List([@simp.rewrite_tac(@list.List([@sets.unions_0(), @iterate.sum_clauses(), prob_empty(), @realax.real_le_refl()])), t525])
  let t512 = @tactics.match_mp_tac(@sets.finite_induct_strong())
  let t527 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@theorems.imp_conj()]))), t512), @tactics.conj_tac), t526)
  prob_subadditive_finite_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ A : ((A) -> Bool) -> Bool, FINITE(A) && SUBSET(A, prob_events(p)) → prob(p, UNIONS(A)) <= sum(A, prob(p))"), t527))
}

///|
let prob_subadditive_finite_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_SUBADDITIVE_FINITE")

///|
/// `PROB_SUBADDITIVE_FINITE`
pub fn prob_subadditive_finite() -> @kernel.Thm {
  prob_subadditive_finite_c.get()
}

///|
/// PROB_DIFF
fn step_43() -> Unit raise {
  let t541 = @sets.set_tac(@list.List([]))
  let t540 = @simp.asm_simp_tac(@list.List([prob_inter_in_events(), prob_diff_in_events()]))
  let t542 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(prob_additive()), t540), t541), @calc_rat.real_arith_tac])
  let t539 = @tactics.subgoal_then(@term_syntax.parse_term("prob((p : Prob_space[A]), UNION(INTER((a : (A) -> Bool), (b : (A) -> Bool)), DIFF(a, b))) == prob(p, INTER(a, b)) + prob(p, DIFF(a, b))"), fn(x536 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s537 = @tactics.subst1_tac(x536)
    fn(x538 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s537(x538)
    }
  })
  let t535 = @tactics.disch_then(fn(x533 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x533
    @tactics.mp_tac(@equal.ap_term(@term_syntax.parse_term("prob((p : Prob_space[A]))"), th))
  })
  let t532 = @list.List([@sets.set_tac(@list.List([])), @tactics.all_tac])
  let t531 = @tactics.subgoal_then(@term_syntax.parse_term("(a : (A) -> Bool) == UNION(INTER(a, (b : (A) -> Bool)), DIFF(a, b))"), fn(x528 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s529 = @tactics.mp_tac(x528)
    fn(x530 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s529(x530)
    }
  })
  let t543 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t531), t532), t535), t539), t542)
  prob_diff_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ a : (A) -> Bool, ∀ b : (A) -> Bool, IN(a, prob_events(p)) && IN(b, prob_events(p)) → prob(p, DIFF(a, b)) == prob(p, a) - prob(p, INTER(a, b))"), t543))
}

///|
let prob_diff_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_DIFF")

///|
/// `PROB_DIFF`
pub fn prob_diff() -> @kernel.Thm {
  prob_diff_c.get()
}

///|
/// PROB_DIFF_SUBSET
fn step_44() -> Unit raise {
  let t545 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t544 = @simp.asm_simp_tac(@list.List([prob_diff()]))
  let t546 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t544), @tactics.ap_term_tac), @tactics.ap_term_tac), t545)
  prob_diff_subset_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ a : (A) -> Bool, ∀ b : (A) -> Bool, IN(a, prob_events(p)) && IN(b, prob_events(p)) && SUBSET(a, b) → prob(p, DIFF(b, a)) == prob(p, b) - prob(p, a)"), t546))
}

///|
let prob_diff_subset_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_DIFF_SUBSET")

///|
/// `PROB_DIFF_SUBSET`
pub fn prob_diff_subset() -> @kernel.Thm {
  prob_diff_subset_c.get()
}

///|
/// PROB_COUNTABLE_UNION_IN_EVENTS
fn step_45() -> Unit raise {
  let t550 = @simp.asm_rewrite_tac(@list.List([]))
  let t549 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t548 = @simp.rewrite_tac(@list.List([sigma_algebra()]))
  let t547 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(p : Prob_space[A])"), prob_space_sigma_algebra()))
  let t551 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t547), t548), @tactics.strip_tac), t549), t550)
  prob_countable_union_in_events_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ s : ((A) -> Bool) -> Bool, SUBSET(s, prob_events(p)) && COUNTABLE(s) → IN(UNIONS(s), prob_events(p))"), t551))
}

///|
let prob_countable_union_in_events_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_COUNTABLE_UNION_IN_EVENTS")

///|
/// `PROB_COUNTABLE_UNION_IN_EVENTS`
pub fn prob_countable_union_in_events() -> @kernel.Thm {
  prob_countable_union_in_events_c.get()
}

///|
/// PROB_FINITE_UNION_IN_EVENTS
fn step_46() -> Unit raise {
  let t553 = @simp.asm_simp_tac(@list.List([@card.finite_imp_countable()]))
  let t552 = @tactics.match_mp_tac(prob_countable_union_in_events())
  let t554 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t552), t553)
  prob_finite_union_in_events_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ s : ((A) -> Bool) -> Bool, SUBSET(s, prob_events(p)) && FINITE(s) → IN(UNIONS(s), prob_events(p))"), t554))
}

///|
let prob_finite_union_in_events_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_FINITE_UNION_IN_EVENTS")

///|
/// `PROB_FINITE_UNION_IN_EVENTS`
pub fn prob_finite_union_in_events() -> @kernel.Thm {
  prob_finite_union_in_events_c.get()
}

///|
/// PROB_COUNTABLE_INTERS_IN_EVENTS
fn step_47() -> Unit raise {
  let t568 = @meson.asm_meson_tac(@list.List([@sets.subset()]))
  let t567 = @tactics.match_mp_tac(prob_compl_in_events())
  let t566 = @tactics.repeat_tac(@tactics.strip_tac)
  let t565 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.forall_in_image()]))
  let t564 = @simp.asm_simp_tac(@list.List([@card.countable_image()]))
  let t563 = @tactics.match_mp_tac(prob_countable_union_in_events())
  let t562 = @tactics.match_mp_tac(prob_compl_in_events())
  let t560 = @meson.asm_meson_tac(@list.List([prob_event_subset(), @sets.subset()]))
  let t559 = @simp.asm_rewrite_tac(@list.List([]))
  let t561 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(inters_compl_unions()), t559), t560), @tactics.all_tac])
  let t558 = @tactics.subgoal_then(@term_syntax.parse_term("INTERS((s : ((A) -> Bool) -> Bool)) == DIFF(prob_carrier((p : Prob_space[A])), UNIONS(IMAGE((a : (A) -> Bool) => DIFF(prob_carrier(p), a), s)))"), fn(x555 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s556 = @tactics.subst1_tac(x555)
    fn(x557 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s556(x557)
    }
  })
  let t569 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t558), t561), t562), t563), t564), t565), t566), t567), t568)
  prob_countable_inters_in_events_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ s : ((A) -> Bool) -> Bool, SUBSET(s, prob_events(p)) && COUNTABLE(s) && !(s == {}) → IN(INTERS(s), prob_events(p))"), t569))
}

///|
let prob_countable_inters_in_events_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_COUNTABLE_INTERS_IN_EVENTS")

///|
/// `PROB_COUNTABLE_INTERS_IN_EVENTS`
pub fn prob_countable_inters_in_events() -> @kernel.Thm {
  prob_countable_inters_in_events_c.get()
}

///|
/// cond_prob
fn step_48() -> Unit raise {
  cond_prob_c.set(@pair.new_definition(@term_syntax.parse_term("(cond_prob : (Prob_space[A], (A) -> Bool, (A) -> Bool) -> Real)((p : Prob_space[A]), (a : (A) -> Bool), (b : (A) -> Bool)) == prob(p, INTER(a, b)) / prob(p, b)")))
}

///|
let cond_prob_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cond_prob")

///|
/// `cond_prob`
pub fn cond_prob() -> @kernel.Thm {
  cond_prob_c.get()
}

///|
/// BAYES_THEOREM
fn step_49() -> Unit raise {
  let t583 = @simp.rewrite_tac(@list.List([@sets.inter_comm()]))
  let t581 = @simp.asm_rewrite_tac(@list.List([]))
  let t582 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.real_div_rmul()), t581), @tactics.all_tac])
  let t580 = @tactics.subgoal_then(@term_syntax.parse_term("prob((p : Prob_space[A]), INTER((b : (A) -> Bool), (a : (A) -> Bool))) / prob(p, a) * prob(p, a) == prob(p, INTER(b, a))"), fn(x577 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s578 = @tactics.subst1_tac(x577)
    fn(x579 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s578(x579)
    }
  })
  let t575 = @simp.asm_rewrite_tac(@list.List([]))
  let t576 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.real_div_rmul()), t575), @tactics.all_tac])
  let t574 = @tactics.subgoal_then(@term_syntax.parse_term("prob((p : Prob_space[A]), INTER((a : (A) -> Bool), (b : (A) -> Bool))) / prob(p, b) * prob(p, b) == prob(p, INTER(a, b))"), fn(x571 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s572 = @tactics.subst1_tac(x571)
    fn(x573 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s572(x573)
    }
  })
  let t570 = @simp.rewrite_tac(@list.List([cond_prob()]))
  let t584 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t570), t574), t576), t580), t582), t583)
  bayes_theorem_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ a : (A) -> Bool, ∀ b : (A) -> Bool, IN(a, prob_events(p)) && IN(b, prob_events(p)) && !(prob(p, a) == real_of_num(0)) && !(prob(p, b) == real_of_num(0)) → cond_prob(p, a, b) * prob(p, b) == cond_prob(p, b, a) * prob(p, a)"), t584))
}

///|
let bayes_theorem_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("BAYES_THEOREM")

///|
/// `BAYES_THEOREM`
pub fn bayes_theorem() -> @kernel.Thm {
  bayes_theorem_c.get()
}

///|
/// COND_PROB_BOUNDS
fn step_50() -> Unit raise {
  let t590 = @sets.set_tac(@list.List([]))
  let t589 = @simp.asm_simp_tac(@list.List([prob_inter_in_events()]))
  let t588 = @tactics.match_mp_tac(prob_mono())
  let t587 = @simp.rewrite_tac(@list.List([@realax.real_mul_lid()]))
  let t591 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@real.real_le_ldiv_eq()])), t587), t588), t589), t590)
  let t586 = @simp.asm_simp_tac(@list.List([prob_positive(), prob_inter_in_events(), @realarith.real_lt_imp_le()]))
  let t592 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@real.real_le_div()), t586), t591])
  let t585 = @simp.rewrite_tac(@list.List([cond_prob()]))
  let t593 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t585), t592)
  cond_prob_bounds_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ a : (A) -> Bool, ∀ b : (A) -> Bool, IN(a, prob_events(p)) && IN(b, prob_events(p)) && real_of_num(0) < prob(p, b) → real_of_num(0) <= cond_prob(p, a, b) && cond_prob(p, a, b) <= real_of_num(1)"), t593))
}

///|
let cond_prob_bounds_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COND_PROB_BOUNDS")

///|
/// `COND_PROB_BOUNDS`
pub fn cond_prob_bounds() -> @kernel.Thm {
  cond_prob_bounds_c.get()
}

///|
/// PROB_TOTAL_TWO
fn step_51() -> Unit raise {
  let t622 = @sets.set_tac(@list.List([]))
  let t619 = @simp.gen_rewrite_rule(fn(x618 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x618
  }, @list.List([@sets.disjoint()]))
  let t621 = @tactics.first_x_assum(fn(x620 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x615 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s616 = @tactics.mp_tac(x615)
      fn(x617 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s616(x617)
      }
    })(t619(x620))
  })
  let t614 = @simp.asm_simp_tac(@list.List([prob_inter_in_events()]))
  let t613 = @tactics.match_mp_tac(prob_additive())
  let t623 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x604 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x604
    @simp.gen_rewrite_tac(fn(x612 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x606 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s607 = @equal.land_conv(x606)
        fn(x608 : @kernel.Term) -> @kernel.Thm raise {
          s607(x608)
        }
      })((fn(x609 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s610 = @equal.rand_conv(x609)
        fn(x611 : @kernel.Term) -> @kernel.Thm raise {
          s610(x611)
        }
      })(x612))
    }, @list.List([th]))
  }), t613), t614), t621), t622)
  let t602 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t601 = @simp.asm_rewrite_tac(@list.List([]))
  let t603 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(prob_event_subset()), t601), t602])
  let t624 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("SUBSET((c : (A) -> Bool), prob_carrier((p : Prob_space[A])))"), fn(x598 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s599 = @tactics.mp_tac(x598)
    fn(x600 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s599(x600)
    }
  }), t603), t623])
  let t597 = @tactics.subgoal_then(@term_syntax.parse_term("(c : (A) -> Bool) == UNION(INTER(c, (a : (A) -> Bool)), INTER(c, (b : (A) -> Bool)))"), fn(x594 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s595 = @tactics.mp_tac(x594)
    fn(x596 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s595(x596)
    }
  })
  let t625 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t597), t624)
  prob_total_two_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ a : (A) -> Bool, ∀ b : (A) -> Bool, IN(a, prob_events(p)) && IN(b, prob_events(p)) && UNION(a, b) == prob_carrier(p) && DISJOINT(a, b) → (∀ c : (A) -> Bool, IN(c, prob_events(p)) → prob(p, c) == prob(p, INTER(c, a)) + prob(p, INTER(c, b)))"), t625))
}

///|
let prob_total_two_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_TOTAL_TWO")

///|
/// `PROB_TOTAL_TWO`
pub fn prob_total_two() -> @kernel.Thm {
  prob_total_two_c.get()
}

///|
/// PROB_ZERO_UNION
fn step_52() -> Unit raise {
  let t630 = @simp.asm_simp_tac(@list.List([prob_union_in_events()]))
  let t631 = @tactics.then_tac(@tactics.match_mp_tac(prob_positive()), t630)
  let t629 = @simp.asm_rewrite_tac(@list.List([]))
  let t627 = @term_syntax.parse_term("(b : (A) -> Bool)")
  let t628 = @term_syntax.parse_term("(a : (A) -> Bool)")
  let t632 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t628, t627]), prob_subadditive())), t629), @calc_rat.real_arith_tac), t631])
  let t626 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_le_antisym())]))
  let t633 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t626), @tactics.conj_tac), t632)
  prob_zero_union_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ a : (A) -> Bool, ∀ b : (A) -> Bool, IN(a, prob_events(p)) && IN(b, prob_events(p)) && prob(p, a) == real_of_num(0) && prob(p, b) == real_of_num(0) → prob(p, UNION(a, b)) == real_of_num(0)"), t633))
}

///|
let prob_zero_union_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_ZERO_UNION")

///|
/// `PROB_ZERO_UNION`
pub fn prob_zero_union() -> @kernel.Thm {
  prob_zero_union_c.get()
}

///|
/// PROB_ONE_INTER
fn step_53() -> Unit raise {
  let t641 = @simp.asm_simp_tac(@list.List([prob_union_in_events()]))
  let t639 = @term_syntax.parse_term("UNION((a : (A) -> Bool), (b : (A) -> Bool))")
  let t640 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t639]), prob_le_1()))
  let t638 = @simp.asm_rewrite_tac(@list.List([]))
  let t636 = @term_syntax.parse_term("(b : (A) -> Bool)")
  let t637 = @term_syntax.parse_term("(a : (A) -> Bool)")
  let t642 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t637, t636]), prob_union())), t638), t640), t641), @calc_rat.real_arith_tac)
  let t635 = @simp.asm_simp_tac(@list.List([prob_inter_in_events()]))
  let t643 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(prob_le_1()), t635), t642])
  let t634 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_le_antisym())]))
  let t644 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t634), @tactics.conj_tac), t643)
  prob_one_inter_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ a : (A) -> Bool, ∀ b : (A) -> Bool, IN(a, prob_events(p)) && IN(b, prob_events(p)) && prob(p, a) == real_of_num(1) && prob(p, b) == real_of_num(1) → prob(p, INTER(a, b)) == real_of_num(1)"), t644))
}

///|
let prob_one_inter_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_ONE_INTER")

///|
/// `PROB_ONE_INTER`
pub fn prob_one_inter() -> @kernel.Thm {
  prob_one_inter_c.get()
}

///|
/// PROB_ZERO_INTER
fn step_54() -> Unit raise {
  let t649 = @simp.asm_simp_tac(@list.List([prob_inter_in_events()]))
  let t650 = @tactics.then_tac(@tactics.match_mp_tac(prob_positive()), t649)
  let t648 = @simp.asm_simp_tac(@list.List([prob_inter_in_events(), @sets.inter_subset()]))
  let t646 = @term_syntax.parse_term("(a : (A) -> Bool)")
  let t647 = @term_syntax.parse_term("INTER((a : (A) -> Bool), (b : (A) -> Bool))")
  let t651 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t647, t646]), prob_mono())), t648), t650])
  let t645 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_le_antisym())]))
  let t652 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t645), @tactics.conj_tac), t651)
  prob_zero_inter_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ a : (A) -> Bool, ∀ b : (A) -> Bool, IN(a, prob_events(p)) && IN(b, prob_events(p)) && prob(p, a) == real_of_num(0) → prob(p, INTER(a, b)) == real_of_num(0)"), t652))
}

///|
let prob_zero_inter_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_ZERO_INTER")

///|
/// `PROB_ZERO_INTER`
pub fn prob_zero_inter() -> @kernel.Thm {
  prob_zero_inter_c.get()
}

///|
/// PROB_ONE_UNION
fn step_55() -> Unit raise {
  let t657 = @simp.asm_simp_tac(@list.List([prob_union_in_events(), @sets.subset_union()]))
  let t655 = @term_syntax.parse_term("UNION((a : (A) -> Bool), (b : (A) -> Bool))")
  let t656 = @term_syntax.parse_term("(a : (A) -> Bool)")
  let t658 = @tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t656, t655]), prob_mono())), t657)
  let t654 = @simp.asm_simp_tac(@list.List([prob_union_in_events()]))
  let t659 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(prob_le_1()), t654), t658])
  let t653 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_le_antisym())]))
  let t660 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t653), @tactics.conj_tac), t659)
  prob_one_union_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ a : (A) -> Bool, ∀ b : (A) -> Bool, IN(a, prob_events(p)) && IN(b, prob_events(p)) && prob(p, a) == real_of_num(1) → prob(p, UNION(a, b)) == real_of_num(1)"), t660))
}

///|
let prob_one_union_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_ONE_UNION")

///|
/// `PROB_ONE_UNION`
pub fn prob_one_union() -> @kernel.Thm {
  prob_one_union_c.get()
}

///|
/// PROB_INTER_LOWER_BOUND
fn step_56() -> Unit raise {
  let t666 = @simp.asm_simp_tac(@list.List([prob_union_in_events()]))
  let t664 = @term_syntax.parse_term("UNION((a : (A) -> Bool), (b : (A) -> Bool))")
  let t665 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t664]), prob_le_1()))
  let t661 = @term_syntax.parse_term("(b : (A) -> Bool)")
  let t662 = @term_syntax.parse_term("(a : (A) -> Bool)")
  let t663 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t662, t661]), prob_union()))
  let t667 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t663), t665), t666), @calc_rat.real_arith_tac)
  prob_inter_lower_bound_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ a : (A) -> Bool, ∀ b : (A) -> Bool, IN(a, prob_events(p)) && IN(b, prob_events(p)) → prob(p, a) + (prob(p, b) - real_of_num(1)) <= prob(p, INTER(a, b))"), t667))
}

///|
let prob_inter_lower_bound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_INTER_LOWER_BOUND")

///|
/// `PROB_INTER_LOWER_BOUND`
pub fn prob_inter_lower_bound() -> @kernel.Thm {
  prob_inter_lower_bound_c.get()
}

///|
/// PROB_SYMMETRIC_DIFFERENCE
fn step_57() -> Unit raise {
  let t690 = @simp.asm_rewrite_tac(@list.List([]))
  let t689 = @list.List([@sets.set_tac(@list.List([])), @tactics.all_tac])
  let t688 = @tactics.subgoal_then(@term_syntax.parse_term("INTER((b : (A) -> Bool), (a : (A) -> Bool)) == INTER(a, b)"), fn(x685 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s686 = @tactics.subst1_tac(x685)
    fn(x687 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s686(x687)
    }
  })
  let t684 = @simp.asm_rewrite_tac(@list.List([]))
  let t681 = @term_syntax.parse_term("(a : (A) -> Bool)")
  let t682 = @term_syntax.parse_term("(b : (A) -> Bool)")
  let t683 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t682, t681]), prob_diff()))
  let t680 = @simp.asm_rewrite_tac(@list.List([]))
  let t677 = @term_syntax.parse_term("(b : (A) -> Bool)")
  let t678 = @term_syntax.parse_term("(a : (A) -> Bool)")
  let t679 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t678, t677]), prob_diff()))
  let t676 = @simp.asm_simp_tac(@list.List([prob_diff_in_events()]))
  let t673 = @term_syntax.parse_term("DIFF((b : (A) -> Bool), (a : (A) -> Bool))")
  let t674 = @term_syntax.parse_term("DIFF((a : (A) -> Bool), (b : (A) -> Bool))")
  let t675 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t674, t673]), prob_additive()))
  let t672 = @list.List([@sets.set_tac(@list.List([])), @tactics.all_tac])
  let t671 = @tactics.subgoal_then(@term_syntax.parse_term("DISJOINT(DIFF((a : (A) -> Bool), (b : (A) -> Bool)), DIFF(b, a))"), fn(x668 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s669 = @tactics.assume_tac(x668)
    fn(x670 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s669(x670)
    }
  })
  let t691 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t671), t672), t675), t676), @tactics.disch_tac), t679), t680), @tactics.disch_tac), t683), t684), t688), t689), @tactics.disch_tac), t690), @calc_rat.real_arith_tac)
  prob_symmetric_difference_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ a : (A) -> Bool, ∀ b : (A) -> Bool, IN(a, prob_events(p)) && IN(b, prob_events(p)) → prob(p, UNION(DIFF(a, b), DIFF(b, a))) == prob(p, a) + (prob(p, b) - real_of_num(2) * prob(p, INTER(a, b)))"), t691))
}

///|
let prob_symmetric_difference_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_SYMMETRIC_DIFFERENCE")

///|
/// `PROB_SYMMETRIC_DIFFERENCE`
pub fn prob_symmetric_difference() -> @kernel.Thm {
  prob_symmetric_difference_c.get()
}

///|
/// signed_measure
fn step_58() -> Unit raise {
  signed_measure_c.set(@pair.new_definition(@term_syntax.parse_term("(signed_measure : (Prob_space[A], ((A) -> Bool) -> Real) -> Bool)((p : Prob_space[A]), (mu : ((A) -> Bool) -> Real)) == (mu({}) == real_of_num(0) && (∀ A : (Num, A) -> Bool, (∀ n : Num, IN(A(n), prob_events(p))) && (∀ i : Num, ∀ j : Num, !(i == j) → DISJOINT(A(i), A(j))) → real_sums((n : Num) => mu(A(n)), mu(UNIONS({A((n : Num)) | IN(n, UNIV)})), from(0))))")))
}

///|
let signed_measure_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("signed_measure")

///|
/// `signed_measure`
pub fn signed_measure() -> @kernel.Thm {
  signed_measure_c.get()
}

///|
/// positive_set
fn step_59() -> Unit raise {
  positive_set_c.set(@pair.new_definition(@term_syntax.parse_term("(positive_set : (Prob_space[A], ((A) -> Bool) -> Real, (A) -> Bool) -> Bool)((p : Prob_space[A]), (mu : ((A) -> Bool) -> Real), (A : (A) -> Bool)) == (IN(A, prob_events(p)) && (∀ B : (A) -> Bool, IN(B, prob_events(p)) && SUBSET(B, A) → real_of_num(0) <= mu(B)))")))
}

///|
let positive_set_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("positive_set")

///|
/// `positive_set`
pub fn positive_set() -> @kernel.Thm {
  positive_set_c.get()
}

///|
/// negative_set
fn step_60() -> Unit raise {
  negative_set_c.set(@pair.new_definition(@term_syntax.parse_term("(negative_set : (Prob_space[A], ((A) -> Bool) -> Real, (A) -> Bool) -> Bool)((p : Prob_space[A]), (mu : ((A) -> Bool) -> Real), (A : (A) -> Bool)) == (IN(A, prob_events(p)) && (∀ B : (A) -> Bool, IN(B, prob_events(p)) && SUBSET(B, A) → mu(B) <= real_of_num(0)))")))
}

///|
let negative_set_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("negative_set")

///|
/// `negative_set`
pub fn negative_set() -> @kernel.Thm {
  negative_set_c.get()
}

///|
/// SIGNED_MEASURE_EMPTY
fn step_61() -> Unit raise {
  let t692 = @simp.simp_tac(@list.List([signed_measure()]))
  signed_measure_empty_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ mu : ((A) -> Bool) -> Real, signed_measure(p, mu) → mu({}) == real_of_num(0)"), t692))
}

///|
let signed_measure_empty_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGNED_MEASURE_EMPTY")

///|
/// `SIGNED_MEASURE_EMPTY`
pub fn signed_measure_empty() -> @kernel.Thm {
  signed_measure_empty_c.get()
}

///|
/// SIGNED_MEASURE_FINITELY_ADDITIVE
fn step_62() -> Unit raise {
  let t785 = @list.List([@int.asm_arith_tac, @simp.asm_rewrite_tac(@list.List([]))])
  let t784 = @tactics.subgoal_then(@term_syntax.parse_term("!((i : Num) == 0) && !(i == 1)"), fn(x782 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x782
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t781 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t786 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@iterate.sum_eq_0_numseg()), t781), @tactics.strip_tac), t784), t785), @calc_rat.real_arith_tac])
  let t780 = @tactics.subgoal_then(@term_syntax.parse_term("sum(op_dot_dot(2, (N : Num)), (n : Num) => (mu : ((A) -> Bool) -> Real)(if n == 0 { (a : (A) -> Bool) } else { if n == 1 { (b : (A) -> Bool) } else { {} } })) == real_of_num(0)"), fn(x777 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s778 = @tactics.subst1_tac(x777)
    fn(x779 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s778(x779)
    }
  })
  let t776 = @simp.rewrite_tac(@list.List([]))
  let t775 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t774 = @tactics.try_tac(@tactics.beta_tac)
  let t773 = @tactics.disch_then(fn(x770 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s771 = @tactics.subst1_tac(x770)
    fn(x772 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s771(x772)
    }
  })
  let t769 = @simp.asm_rewrite_tac(@list.List([]))
  let t766 = @term_syntax.parse_term("(N : Num)")
  let t767 = @term_syntax.parse_term("1")
  let t768 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num) => (mu : ((A) -> Bool) -> Real)(if n == 0 { (a : (A) -> Bool) } else { if n == 1 { (b : (A) -> Bool) } else { {} } })"), t767, t766]), @iterate.sum_clauses_left()))
  let t765 = @simp.rewrite_tac(@list.List([]))
  let t764 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t763 = @tactics.try_tac(@tactics.beta_tac)
  let t762 = @tactics.disch_then(fn(x759 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s760 = @tactics.subst1_tac(x759)
    fn(x761 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s760(x761)
    }
  })
  let t756 = @term_syntax.parse_term("(N : Num)")
  let t757 = @term_syntax.parse_term("0")
  let t758 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num) => (mu : ((A) -> Bool) -> Real)(if n == 0 { (a : (A) -> Bool) } else { if n == 1 { (b : (A) -> Bool) } else { {} } })"), t757, t756]), @iterate.sum_clauses_left()))
  let t755 = @tactics.x_gen_tac(@term_syntax.parse_term("(N : Num)"))
  let t754 = @tactics.exists_tac(@term_syntax.parse_term("1"))
  let t753 = @simp.rewrite_tac(@list.List([@metric.eventually_sequentially()]))
  let t752 = @tactics.match_mp_tac(@realanalysis.reallim_eventually())
  let t751 = @simp.rewrite_tac(@list.List([@realanalysis.real_sums(), @misc.from_0(), @sets.inter_univ()]))
  let t750 = @tactics.subgoal_then(@term_syntax.parse_term("real_sums((n : Num) => (mu : ((A) -> Bool) -> Real)(if n == 0 { (a : (A) -> Bool) } else { if n == 1 { (b : (A) -> Bool) } else { {} } }), mu(a) + mu(b), from(0))"), fn(x745 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let h2 = x745
    @tactics.first_x_assum(fn(x747 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let h1 = x747
      let t749 = @bool.conj(h1, h2)
      @tactics.accept_tac(@drule.match_mp(@realanalysis.real_series_unique())(t749))
    })
  })
  let t740 = @simp.asm_rewrite_tac(@list.List([@calc_num.arith_eq()]))
  let t741 = @tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("1")), t740)
  let t739 = @simp.asm_rewrite_tac(@list.List([]))
  let t742 = @tactics.thenl(@tactics.strip_tac, @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("0")), t739), t741]))
  let t736 = @simp.rewrite_tac(@list.List([@sets.not_in_empty()]))
  let t737 = @tactics.thenl(@class.cond_cases_tac, @list.List([@meson.meson_tac(@list.List([])), t736]))
  let t738 = @list.List([@meson.meson_tac(@list.List([])), t737])
  let t743 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(n : Num)"))(fn(x733 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s734 = @tactics.mp_tac(x733)
    fn(x735 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s734(x735)
    }
  })), @class.cond_cases_tac), t738), t742])
  let t744 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.unions_gspec(), @sets.in_univ(), @sets.extension(), @sets.in_elim_thm(), @sets.in_union(), @sets.not_in_empty()])), @tactics.gen_tac), @tactics.eq_tac), t743), @tactics.all_tac])
  let t732 = @tactics.subgoal_then(@term_syntax.parse_term("UNIONS({if (n : Num) == 0 { (a : (A) -> Bool) } else { if n == 1 { (b : (A) -> Bool) } else { {} } } | IN(n, UNIV)}) == UNION(a, b)"), fn(x730 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x730
    @simp.rewrite_tac(@list.List([th]))
  })
  let t720 = @simp.asm_rewrite_tac(@list.List([@sets.disjoint_empty()]))
  let t721 = @list.List([@simp.asm_rewrite_tac(@list.List([@sets.disjoint_empty()])), t720])
  let t722 = @tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("(j : Num) == 1")), t721)
  let t719 = @simp.asm_rewrite_tac(@list.List([@sets.disjoint_empty()]))
  let t718 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t723 = @list.List([@tactics.then_tac(@tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("(j : Num) == 1")), t718), t719), t722])
  let t724 = @tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("(i : Num) == 1")), t723)
  let t717 = @simp.asm_rewrite_tac(@list.List([]))
  let t716 = @simp.once_rewrite_tac(@list.List([@sets.disjoint_sym()]))
  let t715 = @simp.asm_rewrite_tac(@list.List([@sets.disjoint_empty()]))
  let t725 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@class.asm_cases_tac(@term_syntax.parse_term("(i : Num) == 1")), t715), t716), t717)
  let t714 = @simp.asm_rewrite_tac(@list.List([]))
  let t713 = @simp.asm_rewrite_tac(@list.List([@sets.disjoint_empty()]))
  let t726 = @tactics.then_tac(@tactics.then_tac(@class.asm_cases_tac(@term_syntax.parse_term("(j : Num) == 1")), t713), t714)
  let t727 = @list.List([@meson.asm_meson_tac(@list.List([])), t726, t725, t724])
  let t712 = @class.asm_cases_tac(@term_syntax.parse_term("(j : Num) == 0"))
  let t711 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) == 0"))
  let t710 = @term_syntax.parse_term("(j : Num)")
  let t728 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(i : Num)"), t710])), @tactics.disch_tac), t711), t712), t727)
  let t709 = @simp.asm_rewrite_tac(@list.List([prob_empty_in_events()]))
  let t708 = @simp.asm_rewrite_tac(@list.List([]))
  let t729 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)")), @class.cond_cases_tac), t708), @class.cond_cases_tac), t709), t728])), @tactics.all_tac])
  let t707 = @tactics.try_tac(@tactics.beta_tac)
  let t703 = @term_syntax.parse_term("(n : Num) => if n == 0 { (a : (A) -> Bool) } else { if n == 1 { (b : (A) -> Bool) } else { {} } }")
  let t706 = @tactics.first_x_assum(fn(x705 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x700 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s701 = @tactics.mp_tac(x700)
      fn(x702 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s701(x702)
      }
    })(((x704 : @kernel.Thm) => @bool.spec(t703, x704))(x705))
  })
  let t697 = @simp.gen_rewrite_rule(fn(x696 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x696
  }, @list.List([signed_measure()]))
  let t699 = @tactics.first_x_assum(fn(x698 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x693 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s694 = @tactics.mp_tac(x693)
      fn(x695 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s694(x695)
      }
    })(t697(x698))
  })
  let t787 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t699), @tactics.strip_tac), t706), t707), @tactics.ants_tac), t729), t732), t744), @tactics.disch_tac), t750), t751), t752), t753), t754), t755), @tactics.disch_tac), t758), @tactics.ants_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t762), t763), t764), t765), t768), t769), t773), t774), t775), t776), t780), t786)
  signed_measure_finitely_additive_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ mu : ((A) -> Bool) -> Real, ∀ a : (A) -> Bool, ∀ b : (A) -> Bool, signed_measure(p, mu) && IN(a, prob_events(p)) && IN(b, prob_events(p)) && DISJOINT(a, b) → mu(UNION(a, b)) == mu(a) + mu(b)"), t787))
}

///|
let signed_measure_finitely_additive_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGNED_MEASURE_FINITELY_ADDITIVE")

///|
/// `SIGNED_MEASURE_FINITELY_ADDITIVE`
pub fn signed_measure_finitely_additive() -> @kernel.Thm {
  signed_measure_finitely_additive_c.get()
}

///|
/// SIGNED_MEASURE_DIFF
fn step_63() -> Unit raise {
  let t800 = @tactics.then_tac(@tactics.disch_then(fn(x798 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let th = x798
    @tactics.mp_tac(th)
  }), @calc_rat.real_arith_tac)
  let t797 = @sets.set_tac(@list.List([]))
  let t801 = @list.List([@tactics.then_tac(@simp.asm_simp_tac(@list.List([prob_diff_in_events()])), t797), t800])
  let t796 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac])
  let t795 = @tactics.subgoal_then(@term_syntax.parse_term("UNION((b : (A) -> Bool), DIFF((a : (A) -> Bool), b)) == a"), fn(x792 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s793 = @tactics.subst1_tac(x792)
    fn(x794 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s793(x794)
    }
  })
  let t788 = @term_syntax.parse_term("DIFF((a : (A) -> Bool), (b : (A) -> Bool))")
  let t789 = @term_syntax.parse_term("(b : (A) -> Bool)")
  let t790 = @term_syntax.parse_term("(mu : ((A) -> Bool) -> Real)")
  let t791 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t790, t789, t788]), signed_measure_finitely_additive()))
  let t802 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t791), t795), t796), @tactics.ants_tac), t801)
  signed_measure_diff_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ mu : ((A) -> Bool) -> Real, ∀ a : (A) -> Bool, ∀ b : (A) -> Bool, signed_measure(p, mu) && IN(a, prob_events(p)) && IN(b, prob_events(p)) && SUBSET(b, a) → mu(DIFF(a, b)) == mu(a) - mu(b)"), t802))
}

///|
let signed_measure_diff_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGNED_MEASURE_DIFF")

///|
/// `SIGNED_MEASURE_DIFF`
pub fn signed_measure_diff() -> @kernel.Thm {
  signed_measure_diff_c.get()
}

///|
/// PROB_IS_SIGNED_MEASURE
fn step_64() -> Unit raise {
  let t806 = @simp.asm_rewrite_tac(@list.List([]))
  let t804 = @bool.ispec(@term_syntax.parse_term("(p : Prob_space[A])"), prob_countably_additive())
  let t805 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([]))(t804))
  let t803 = @tactics.repeat_tac(@tactics.strip_tac)
  let t807 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([signed_measure(), prob_empty()]))), t803), t805), t806)
  prob_is_signed_measure_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], signed_measure(p, prob(p))"), t807))
}

///|
let prob_is_signed_measure_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROB_IS_SIGNED_MEASURE")

///|
/// `PROB_IS_SIGNED_MEASURE`
pub fn prob_is_signed_measure() -> @kernel.Thm {
  prob_is_signed_measure_c.get()
}

///|
/// POSITIVE_SET_EMPTY
fn step_65() -> Unit raise {
  let t813 = @meson.asm_meson_tac(@list.List([signed_measure(), @realax.real_le_refl()]))
  let t814 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), t813])
  let t812 = @tactics.subgoal_then(@term_syntax.parse_term("(B : (A) -> Bool) == {}"), fn(x809 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s810 = @tactics.subst1_tac(x809)
    fn(x811 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s810(x811)
    }
  })
  let t808 = @tactics.repeat_tac(@tactics.strip_tac)
  let t815 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([positive_set(), prob_empty_in_events()])), t808), t812), t814)
  positive_set_empty_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ mu : ((A) -> Bool) -> Real, signed_measure(p, mu) → positive_set(p, mu, {})"), t815))
}

///|
let positive_set_empty_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POSITIVE_SET_EMPTY")

///|
/// `POSITIVE_SET_EMPTY`
pub fn positive_set_empty() -> @kernel.Thm {
  positive_set_empty_c.get()
}

///|
/// NEGATIVE_SET_EMPTY
fn step_66() -> Unit raise {
  let t821 = @meson.asm_meson_tac(@list.List([signed_measure(), @realax.real_le_refl()]))
  let t822 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), t821])
  let t820 = @tactics.subgoal_then(@term_syntax.parse_term("(B : (A) -> Bool) == {}"), fn(x817 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s818 = @tactics.subst1_tac(x817)
    fn(x819 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s818(x819)
    }
  })
  let t816 = @tactics.repeat_tac(@tactics.strip_tac)
  let t823 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([negative_set(), prob_empty_in_events()])), t816), t820), t822)
  negative_set_empty_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ mu : ((A) -> Bool) -> Real, signed_measure(p, mu) → negative_set(p, mu, {})"), t823))
}

///|
let negative_set_empty_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NEGATIVE_SET_EMPTY")

///|
/// `NEGATIVE_SET_EMPTY`
pub fn negative_set_empty() -> @kernel.Thm {
  negative_set_empty_c.get()
}

///|
/// POSITIVE_SET_SUBSET
fn step_67() -> Unit raise {
  let t828 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t827 = @simp.asm_rewrite_tac(@list.List([]))
  let t826 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t825 = @simp.asm_rewrite_tac(@list.List([]))
  let t824 = @tactics.repeat_tac(@tactics.strip_tac)
  let t829 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([positive_set()])), t824), t825), t826), t827), t828)
  positive_set_subset_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ mu : ((A) -> Bool) -> Real, ∀ A : (A) -> Bool, ∀ B : (A) -> Bool, positive_set(p, mu, A) && IN(B, prob_events(p)) && SUBSET(B, A) → positive_set(p, mu, B)"), t829))
}

///|
let positive_set_subset_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POSITIVE_SET_SUBSET")

///|
/// `POSITIVE_SET_SUBSET`
pub fn positive_set_subset() -> @kernel.Thm {
  positive_set_subset_c.get()
}

///|
/// NEGATIVE_SET_SUBSET
fn step_68() -> Unit raise {
  let t834 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t833 = @simp.asm_rewrite_tac(@list.List([]))
  let t832 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t831 = @simp.asm_rewrite_tac(@list.List([]))
  let t830 = @tactics.repeat_tac(@tactics.strip_tac)
  let t835 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([negative_set()])), t830), t831), t832), t833), t834)
  negative_set_subset_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ mu : ((A) -> Bool) -> Real, ∀ A : (A) -> Bool, ∀ B : (A) -> Bool, negative_set(p, mu, A) && IN(B, prob_events(p)) && SUBSET(B, A) → negative_set(p, mu, B)"), t835))
}

///|
let negative_set_subset_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NEGATIVE_SET_SUBSET")

///|
/// `NEGATIVE_SET_SUBSET`
pub fn negative_set_subset() -> @kernel.Thm {
  negative_set_subset_c.get()
}

///|
/// POSITIVE_SET_UNION
fn step_69() -> Unit raise {
  let t869 = @sets.set_tac(@list.List([]))
  let t870 = @tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("SUBSET(INTER((B' : (A) -> Bool), DIFF((B : (A) -> Bool), (A : (A) -> Bool))), B)"), fn(x867 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x867
    @meson.asm_meson_tac(@list.List([th_1]))
  }), t869)
  let t866 = @sets.set_tac(@list.List([]))
  let t871 = @list.List([@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("SUBSET(INTER((B' : (A) -> Bool), (A : (A) -> Bool)), A)"), fn(x864 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x864
    @meson.asm_meson_tac(@list.List([th]))
  }), t866), t870])
  let t863 = @tactics.match_mp_tac(@realarith.real_le_add())
  let t862 = @tactics.disch_then(fn(x859 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s860 = @tactics.subst1_tac(x859)
    fn(x861 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s860(x861)
    }
  })
  let t858 = @list.List([@sets.set_tac(@list.List([])), @tactics.all_tac])
  let t857 = @simp.asm_rewrite_tac(@list.List([]))
  let t853 = @term_syntax.parse_term("INTER((B' : (A) -> Bool), DIFF((B : (A) -> Bool), (A : (A) -> Bool)))")
  let t854 = @term_syntax.parse_term("INTER((B' : (A) -> Bool), (A : (A) -> Bool))")
  let t855 = @term_syntax.parse_term("(mu : ((A) -> Bool) -> Real)")
  let t856 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t855, t854, t853]), signed_measure_finitely_additive()))
  let t852 = @list.List([@simp.asm_simp_tac(@list.List([prob_inter_in_events(), prob_diff_in_events()])), @tactics.all_tac])
  let t851 = @tactics.subgoal_then(@term_syntax.parse_term("IN(INTER((B' : (A) -> Bool), DIFF((B : (A) -> Bool), (A : (A) -> Bool))), prob_events((p : Prob_space[A])))"), fn(x848 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s849 = @tactics.assume_tac(x848)
    fn(x850 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s849(x850)
    }
  })
  let t847 = @list.List([@simp.asm_simp_tac(@list.List([prob_inter_in_events()])), @tactics.all_tac])
  let t846 = @tactics.subgoal_then(@term_syntax.parse_term("IN(INTER((B' : (A) -> Bool), (A : (A) -> Bool)), prob_events((p : Prob_space[A])))"), fn(x843 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s844 = @tactics.assume_tac(x843)
    fn(x845 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s844(x845)
    }
  })
  let t842 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac])
  let t841 = @tactics.subgoal_then(@term_syntax.parse_term("(B' : (A) -> Bool) == UNION(INTER(B', (A : (A) -> Bool)), INTER(B', DIFF((B : (A) -> Bool), A)))"), fn(x838 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s839 = @tactics.subst1_tac(x838)
    fn(x840 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s839(x840)
    }
  })
  let t837 = @list.List([@simp.asm_simp_tac(@list.List([prob_union_in_events()])), @tactics.all_tac])
  let t836 = @tactics.repeat_tac(@tactics.strip_tac)
  let t872 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([positive_set()])), t836), t837), t841), t842), t846), t847), t851), t852), t856), t857), @tactics.ants_tac), t858), t862), t863), @tactics.conj_tac), t871)
  positive_set_union_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ mu : ((A) -> Bool) -> Real, ∀ A : (A) -> Bool, ∀ B : (A) -> Bool, signed_measure(p, mu) && positive_set(p, mu, A) && positive_set(p, mu, B) → positive_set(p, mu, UNION(A, B))"), t872))
}

///|
let positive_set_union_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POSITIVE_SET_UNION")

///|
/// `POSITIVE_SET_UNION`
pub fn positive_set_union() -> @kernel.Thm {
  positive_set_union_c.get()
}

///|
/// NEGATIVE_SET_UNION
fn step_70() -> Unit raise {
  let t906 = @sets.set_tac(@list.List([]))
  let t907 = @tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("SUBSET(INTER((B' : (A) -> Bool), DIFF((B : (A) -> Bool), (A : (A) -> Bool))), B)"), fn(x904 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x904
    @meson.asm_meson_tac(@list.List([th_1]))
  }), t906)
  let t903 = @sets.set_tac(@list.List([]))
  let t908 = @list.List([@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("SUBSET(INTER((B' : (A) -> Bool), (A : (A) -> Bool)), A)"), fn(x901 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x901
    @meson.asm_meson_tac(@list.List([th]))
  }), t903), t907])
  let t900 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= real_of_num(0) && (b : Real) <= real_of_num(0) → a + b <= real_of_num(0)")))
  let t899 = @tactics.disch_then(fn(x896 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s897 = @tactics.subst1_tac(x896)
    fn(x898 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s897(x898)
    }
  })
  let t895 = @list.List([@sets.set_tac(@list.List([])), @tactics.all_tac])
  let t894 = @simp.asm_rewrite_tac(@list.List([]))
  let t890 = @term_syntax.parse_term("INTER((B' : (A) -> Bool), DIFF((B : (A) -> Bool), (A : (A) -> Bool)))")
  let t891 = @term_syntax.parse_term("INTER((B' : (A) -> Bool), (A : (A) -> Bool))")
  let t892 = @term_syntax.parse_term("(mu : ((A) -> Bool) -> Real)")
  let t893 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t892, t891, t890]), signed_measure_finitely_additive()))
  let t889 = @list.List([@simp.asm_simp_tac(@list.List([prob_inter_in_events(), prob_diff_in_events()])), @tactics.all_tac])
  let t888 = @tactics.subgoal_then(@term_syntax.parse_term("IN(INTER((B' : (A) -> Bool), DIFF((B : (A) -> Bool), (A : (A) -> Bool))), prob_events((p : Prob_space[A])))"), fn(x885 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s886 = @tactics.assume_tac(x885)
    fn(x887 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s886(x887)
    }
  })
  let t884 = @list.List([@simp.asm_simp_tac(@list.List([prob_inter_in_events()])), @tactics.all_tac])
  let t883 = @tactics.subgoal_then(@term_syntax.parse_term("IN(INTER((B' : (A) -> Bool), (A : (A) -> Bool)), prob_events((p : Prob_space[A])))"), fn(x880 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s881 = @tactics.assume_tac(x880)
    fn(x882 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s881(x882)
    }
  })
  let t879 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac])
  let t878 = @tactics.subgoal_then(@term_syntax.parse_term("(B' : (A) -> Bool) == UNION(INTER(B', (A : (A) -> Bool)), INTER(B', DIFF((B : (A) -> Bool), A)))"), fn(x875 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s876 = @tactics.subst1_tac(x875)
    fn(x877 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s876(x877)
    }
  })
  let t874 = @list.List([@simp.asm_simp_tac(@list.List([prob_union_in_events()])), @tactics.all_tac])
  let t873 = @tactics.repeat_tac(@tactics.strip_tac)
  let t909 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([negative_set()])), t873), t874), t878), t879), t883), t884), t888), t889), t893), t894), @tactics.ants_tac), t895), t899), t900), @tactics.conj_tac), t908)
  negative_set_union_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ mu : ((A) -> Bool) -> Real, ∀ A : (A) -> Bool, ∀ B : (A) -> Bool, signed_measure(p, mu) && negative_set(p, mu, A) && negative_set(p, mu, B) → negative_set(p, mu, UNION(A, B))"), t909))
}

///|
let negative_set_union_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NEGATIVE_SET_UNION")

///|
/// `NEGATIVE_SET_UNION`
pub fn negative_set_union() -> @kernel.Thm {
  negative_set_union_c.get()
}

///|
/// IMAGE_NUMSEG_IN_EVENTS
fn step_71() -> Unit raise {
  let t912 = @simp.simp_tac(@list.List([@sets.finite_image(), @iterate.finite_numseg()]))
  let t911 = @simp.asm_rewrite_tac(@list.List([]))
  let t913 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @sets.forall_in_image()])), t911), t912])
  let t910 = @tactics.match_mp_tac(prob_finite_union_in_events())
  let t914 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t910), @tactics.conj_tac), t913)
  image_numseg_in_events_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ A : (Num, A) -> Bool, ∀ n : Num, (∀ m : Num, IN(A(m), prob_events(p))) → IN(UNIONS(IMAGE(A, op_dot_dot(0, n))), prob_events(p))"), t914))
}

///|
let image_numseg_in_events_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IMAGE_NUMSEG_IN_EVENTS")

///|
/// `IMAGE_NUMSEG_IN_EVENTS`
pub fn image_numseg_in_events() -> @kernel.Thm {
  image_numseg_in_events_c.get()
}

///|
/// POSITIVE_SET_COUNTABLE_UNION
fn step_72() -> Unit raise {
  let t1039 = @simp.asm_rewrite_tac(@list.List([]))
  let t1040 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.in_from()])), @tactics.gen_tac), @tactics.disch_tac), t1039), @calc_rat.real_arith_tac])
  let t1038 = @simp.asm_rewrite_tac(@list.List([@realanalysis.real_series_0()]))
  let t1033 = @term_syntax.parse_term("(mu : ((A) -> Bool) -> Real)((B : (A) -> Bool))")
  let t1034 = @term_syntax.parse_term("real_of_num(0)")
  let t1035 = @term_syntax.parse_term("from(0)")
  let t1036 = @term_syntax.parse_term("(n : Num) => (mu : ((A) -> Bool) -> Real)((D : (Num, A) -> Bool)(n))")
  let t1037 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(n : Num) => real_of_num(0)"), t1036, t1035, t1034, t1033]), @realanalysis.real_series_le()))
  let t1032 = @simp.asm_rewrite_tac(@list.List([]))
  let t1028 = @term_syntax.parse_term("(D : (Num, A) -> Bool)")
  let t1031 = @tactics.first_x_assum(fn(x1030 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1025 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1026 = @tactics.mp_tac(x1025)
      fn(x1027 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1026(x1027)
      }
    })(((x1029 : @kernel.Thm) => @bool.spec(t1028, x1029))(x1030))
  })
  let t1022 = @simp.gen_rewrite_rule(fn(x1021 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1021
  }, @list.List([signed_measure()]))
  let t1024 = @tactics.first_x_assum(fn(x1023 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1018 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1019 = @tactics.mp_tac(x1018)
      fn(x1020 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1019(x1020)
      }
    })(t1022(x1023))
  })
  let t1016 = @simp.asm_rewrite_tac(@list.List([]))
  let t1015 = @tactics.disch_then(@tactics.match_mp_tac)
  let t1012 = @term_syntax.parse_term("(n : Num)")
  let t1017 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.first_assum(fn(x1014 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1011 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1008 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s1009 = @tactics.mp_tac(x1008)
        fn(x1010 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1009(x1010)
        }
      })(@bool.conjunct2(x1011))
    })(((x1013 : @kernel.Thm) => @bool.spec(t1012, x1013))(x1014))
  })), t1015), t1016), @tactics.all_tac])
  let t1007 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, real_of_num(0) <= (mu : ((A) -> Bool) -> Real)((D : (Num, A) -> Bool)(n))"), fn(x1004 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1005 = @tactics.assume_tac(x1004)
    fn(x1006 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1005(x1006)
    }
  })
  let t1002 = @sets.set_tac(@list.List([]))
  let t1003 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.expand_tac("D")), t1002), @tactics.all_tac])
  let t1001 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, SUBSET((D : (Num, A) -> Bool)(n), (A : (Num, A) -> Bool)(n))"), fn(x998 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s999 = @tactics.assume_tac(x998)
    fn(x1000 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s999(x1000)
    }
  })
  let t996 = @meson.asm_meson_tac(@list.List([@arith.not_lt()]))
  let t992 = @term_syntax.parse_term("(r : Num)")
  let t995 = @tactics.first_x_assum(fn(x994 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x989 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s990 = @tactics.mp_tac(x989)
      fn(x991 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s990(x991)
      }
    })(((x993 : @kernel.Thm) => @bool.spec(t992, x993))(x994))
  })
  let t988 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(r : Num)"))(@tactics.strip_assume_tac))
  let t987 = @simp.asm_rewrite_tac(@list.List([]))
  let t986 = @simp.rewrite_tac(@list.List([]))
  let t985 = @tactics.disch_then(fn(x982 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x982
    let t984 = @tactics.mp_tac(th)
    @tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("minimal((n : Num) => IN((x : A), (A : (Num, A) -> Bool)(n)))")), t984)
  })
  let t981 = @simp.asm_rewrite_tac(@list.List([]))
  let t980 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(n : Num) => IN((x : A), (A : (Num, A) -> Bool)(n))"), @arith.minimal_v1()))
  let t978 = @meson.meson_tac(@list.List([]))
  let t977 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.unions_gspec(), @sets.in_elim_thm(), @sets.in_univ()]))
  let t976 = @tactics.undisch_tac(@term_syntax.parse_term("IN((x : A), (B : (A) -> Bool))"))
  let t979 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("SUBSET((B : (A) -> Bool), UNIONS({(A : (Num, A) -> Bool)((n : Num)) | IN(n, UNIV)}))")), t976), t977), t978), @tactics.all_tac])
  let t975 = @tactics.subgoal_then(@term_syntax.parse_term("∃ m : Num, IN((x : A), (A : (Num, A) -> Bool)(m))"), fn(x972 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s973 = @tactics.mp_tac(x972)
    fn(x974 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s973(x974)
    }
  })
  let t971 = @list.List([@meson.meson_tac(@list.List([])), @tactics.all_tac])
  let t970 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t969 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.unions_gspec(), @sets.in_elim_thm(), @sets.in_univ(), @sets.in_inter(), @sets.in_diff()]))
  let t997 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("D"), t969), t970), @tactics.eq_tac), t971), @tactics.disch_tac), t975), t979), @tactics.disch_tac), t980), t981), t985), t986), @tactics.strip_tac), t987), t988), t995), t996), @tactics.all_tac])
  let t968 = @tactics.subgoal_then(@term_syntax.parse_term("UNIONS({(D : (Num, A) -> Bool)((n : Num)) | IN(n, UNIV)}) == (B : (A) -> Bool)"), fn(x965 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s966 = @tactics.assume_tac(x965)
    fn(x967 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s966(x967)
    }
  })
  let t960 = @meson.asm_meson_tac(@list.List([]))
  let t959 = @simp.asm_rewrite_tac(@list.List([]))
  let t961 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.disj1_tac, @tactics.exists_tac(@term_syntax.parse_term("(j : Num)"))), t959), t960])
  let t962 = @tactics.thenl(@tactics.first_x_assum(@tactics.disj_cases_tac), t961)
  let t958 = @simp.asm_rewrite_tac(@list.List([]))
  let t963 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.disj2_tac, @tactics.exists_tac(@term_syntax.parse_term("(i : Num)"))), t958), t962])
  let t956 = @term_syntax.parse_term("(j : Num)")
  let t957 = @tactics.disj_cases_tac(@bool.specl(@list.List([@term_syntax.parse_term("(i : Num)"), t956]), @arith.lt_cases()))
  let t955 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("!(((a : Bool) && (b : Bool) && !(c : Bool)) && (d : Bool) && (e : Bool) && !(f : Bool)) == (a && b && d && e → c || f)"))]))
  let t954 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t953 = @simp.rewrite_tac(@list.List([@sets.disjoint(), @sets.extension(), @sets.in_inter(), @sets.not_in_empty(), @sets.in_diff(), @sets.unions_gspec(), @sets.in_elim_thm()]))
  let t952 = @simp.expand_tac("D")
  let t951 = @term_syntax.parse_term("(j : Num)")
  let t964 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(i : Num)"), t951])), @tactics.disch_tac), t952), t953), t954), t955), @tactics.strip_tac), t957), t963), @tactics.all_tac])
  let t950 = @tactics.subgoal_then(@term_syntax.parse_term("∀ i : Num, ∀ j : Num, !(i == j) → DISJOINT((D : (Num, A) -> Bool)(i), D(j))"), fn(x947 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s948 = @tactics.assume_tac(x947)
    fn(x949 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s948(x949)
    }
  })
  let t941 = @meson.meson_tac(@list.List([]))
  let t942 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @sets.forall_in_gspec(), @sets.in_image(), @sets.in_elim_thm()])), t941)
  let t940 = @simp.rewrite_tac(@list.List([@sets.finite_numseg_lt()]))
  let t943 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@sets.finite_image()), t940), t942])
  let t939 = @tactics.exists_tac(@term_syntax.parse_term("IMAGE((A : (Num, A) -> Bool), {(j : Num) | j < (n : Num)})"))
  let t944 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.finite_subset()), t939), @tactics.conj_tac), t943)
  let t938 = @simp.asm_rewrite_tac(@list.List([]))
  let t945 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @sets.forall_in_gspec()])), t938), t944])
  let t937 = @tactics.match_mp_tac(prob_finite_union_in_events())
  let t936 = @simp.asm_rewrite_tac(@list.List([]))
  let t935 = @tactics.match_mp_tac(prob_diff_in_events())
  let t934 = @simp.asm_rewrite_tac(@list.List([]))
  let t933 = @tactics.match_mp_tac(prob_inter_in_events())
  let t932 = @simp.expand_tac("D")
  let t946 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)")), t932), t933), t934), t935), t936), t937), @tactics.conj_tac), t945), @tactics.all_tac])
  let t931 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, IN((D : (Num, A) -> Bool)(n), prob_events((p : Prob_space[A])))"), fn(x928 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s929 = @tactics.assume_tac(x928)
    fn(x930 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s929(x930)
    }
  })
  let t927 = @simp.abbrev_tac(@term_syntax.parse_term("(D : (Num, A) -> Bool) == ((n : Num) => INTER((B : (A) -> Bool), DIFF((A : (Num, A) -> Bool)(n), UNIONS({A((j : Num)) | j < n}))))"))
  let t926 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t925 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, IN((A : (Num, A) -> Bool)(n), prob_events((p : Prob_space[A])))"), fn(x922 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s923 = @tactics.assume_tac(x922)
    fn(x924 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s923(x924)
    }
  })
  let t918 = @simp.rewrite_tac(@list.List([@card.num_countable()]))
  let t917 = @tactics.match_mp_tac(@card.countable_image())
  let t919 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.simple_image()])), t917), t918)
  let t916 = @meson.asm_meson_tac(@list.List([]))
  let t920 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @sets.forall_in_gspec(), @sets.in_univ()])), t916), t919])
  let t921 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(prob_countable_union_in_events()), @tactics.conj_tac), t920), @tactics.all_tac])
  let t915 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1041 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([positive_set()])), t915), t921), t925), t926), t927), t931), t946), t950), t964), t968), t997), t1001), t1003), t1007), t1017), t1024), @tactics.strip_tac), t1031), t1032), @tactics.disch_tac), t1037), t1038), @tactics.ants_tac), t1040)
  positive_set_countable_union_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ mu : ((A) -> Bool) -> Real, ∀ A : (Num, A) -> Bool, signed_measure(p, mu) && (∀ n : Num, positive_set(p, mu, A(n))) → positive_set(p, mu, UNIONS({A((n : Num)) | IN(n, UNIV)}))"), t1041))
}

///|
let positive_set_countable_union_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POSITIVE_SET_COUNTABLE_UNION")

///|
/// `POSITIVE_SET_COUNTABLE_UNION`
pub fn positive_set_countable_union() -> @kernel.Thm {
  positive_set_countable_union_c.get()
}

///|
/// POSITIVE_SET_MONOTONE
fn step_73() -> Unit raise {
  let t1054 = @sets.set_tac(@list.List([]))
  let t1053 = @simp.asm_simp_tac(@list.List([prob_diff_in_events()]))
  let t1055 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), t1053), t1054), @calc_rat.asm_real_arith_tac])
  let t1052 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (mu : ((A) -> Bool) -> Real)(DIFF((A : (A) -> Bool), (B : (A) -> Bool)))"), fn(x1049 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1050 = @tactics.mp_tac(x1049)
    fn(x1051 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1050(x1051)
    }
  })
  let t1048 = @simp.asm_rewrite_tac(@list.List([]))
  let t1044 = @term_syntax.parse_term("(B : (A) -> Bool)")
  let t1045 = @term_syntax.parse_term("(A : (A) -> Bool)")
  let t1046 = @term_syntax.parse_term("(mu : ((A) -> Bool) -> Real)")
  let t1047 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t1046, t1045, t1044]), signed_measure_diff()))
  let t1043 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t1042 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1056 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([positive_set()])), t1042), t1043), t1047), t1048), @tactics.disch_tac), t1052), t1055)
  positive_set_monotone_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ mu : ((A) -> Bool) -> Real, ∀ A : (A) -> Bool, ∀ B : (A) -> Bool, signed_measure(p, mu) && positive_set(p, mu, A) && IN(B, prob_events(p)) && SUBSET(B, A) → real_of_num(0) <= mu(B) && mu(B) <= mu(A)"), t1056))
}

///|
let positive_set_monotone_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POSITIVE_SET_MONOTONE")

///|
/// `POSITIVE_SET_MONOTONE`
pub fn positive_set_monotone() -> @kernel.Thm {
  positive_set_monotone_c.get()
}

///|
/// NOT_POSITIVE_HAS_NEG_INV
fn step_74() -> Unit raise {
  let t1082 = @int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) → 1 <= n"))
  let t1083 = @equal.gsym(@real.real_of_num_sub())
  let t1084 = @list.List([@tactics.then_tac(@simp.asm_simp_tac(@list.List([@equal.gsym(@realax.real_of_num_add()), t1083, t1082])), @calc_rat.real_arith_tac), @calc_rat.asm_real_arith_tac])
  let t1081 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num((n : Num) - 1 + 1) == real_of_num(n)"), fn(x1078 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1079 = @tactics.subst1_tac(x1078)
    fn(x1080 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1079(x1080)
    }
  })
  let t1077 = @simp.asm_rewrite_tac(@list.List([]))
  let t1076 = @tactics.exists_tac(@term_syntax.parse_term("(B : (A) -> Bool)"))
  let t1075 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) - 1"))
  let t1074 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(n : Num)"))(@tactics.strip_assume_tac))
  let t1073 = @simp.gen_rewrite_tac(fn(x1070 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s1071 = @equal.land_conv(x1070)
    fn(x1072 : @kernel.Term) -> @kernel.Thm raise {
      s1071(x1072)
    }
  }, @list.List([@real.real_arch_inv()]))
  let t1069 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < -(mu : ((A) -> Bool) -> Real)((B : (A) -> Bool))"), fn(x1066 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1067 = @tactics.mp_tac(x1066)
    fn(x1068 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1067(x1068)
    }
  })
  let t1065 = @simp.rewrite_tac(@list.List([@real.real_not_le()]))
  let t1064 = @simp.asm_rewrite_tac(@list.List([]))
  let t1061 = @simp.rewrite_rule(@list.List([@class.de_morgan_thm(), @class.not_forall_thm(), @class.not_imp()]))
  let t1063 = @tactics.first_x_assum(fn(x1062 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1058 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1059 = @tactics.mp_tac(x1058)
      fn(x1060 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1059(x1060)
      }
    })(t1061(x1062))
  })
  let t1057 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1085 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([positive_set()])), t1057), t1063), t1064), t1065), @tactics.strip_tac), t1069), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t1073), t1074), t1075), t1076), t1077), t1081), t1084)
  not_positive_has_neg_inv_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ mu : ((A) -> Bool) -> Real, ∀ S : (A) -> Bool, IN(S, prob_events(p)) && !positive_set(p, mu, S) → (∃ k : Num, ∃ D : (A) -> Bool, IN(D, prob_events(p)) && SUBSET(D, S) && mu(D) <= -inv(real_of_num(k + 1)))"), t1085))
}

///|
let not_positive_has_neg_inv_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NOT_POSITIVE_HAS_NEG_INV")

///|
/// `NOT_POSITIVE_HAS_NEG_INV`
pub fn not_positive_has_neg_inv() -> @kernel.Thm {
  not_positive_has_neg_inv_c.get()
}

///|
/// EXTRACT_POSITIVE_SUBSET
fn step_75() -> Unit raise {
  let t1576 = @term_syntax.parse_term("(N : Num)")
  let t1584 = @tactics.first_x_assum(fn(x1583 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1578 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1573 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s1574 = @tactics.mp_tac(x1573)
        fn(x1575 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1574(x1575)
        }
      })(((x1577 : @kernel.Thm) => @bool.spec(t1576, x1577))(x1578))
    })(((x1582 : @kernel.Thm) => @lib.check(fn(x1579 : @kernel.Thm) -> Bool raise {
      let th_8 = x1579
      @lib.can((x1581 : @kernel.Term) => @basics.find_term(fn(x1580 : @kernel.Term) -> Bool raise {
        let t_5 = x1580
        (@kernel.is_var(t_5) && (@kernel.dest_var(t_5).0 == "m"))
      }, x1581), @kernel.concl(th_8))
    }, x1582))(x1583))
  })
  let t1572 = @simp.rewrite_tac(@list.List([@arith.le_refl()]))
  let t1568 = @term_syntax.parse_term("(N : Num)")
  let t1571 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(N : Num)"))(fn(x1570 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1565 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1566 = @tactics.mp_tac(x1565)
      fn(x1567 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1566(x1567)
      }
    })(((x1569 : @kernel.Thm) => @bool.spec(t1568, x1569))(x1570))
  }))
  let t1564 = @simp.asm_rewrite_tac(@list.List([]))
  let t1560 = @term_syntax.parse_term("inv(real_of_num((m : Num)))")
  let t1563 = @tactics.disch_then(fn(x1562 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1557 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1558 = @tactics.mp_tac(x1557)
      fn(x1559 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1558(x1559)
      }
    })(((x1561 : @kernel.Thm) => @bool.spec(t1560, x1561))(x1562))
  })
  let t1556 = @simp.rewrite_tac(@list.List([@realanalysis.reallim_sequentially()]))
  let t1554 = @meson.asm_meson_tac(@list.List([]))
  let t1555 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.real_series_terms_tozero()), t1554), @tactics.all_tac])
  let t1553 = @tactics.subgoal_then(@term_syntax.parse_term("op_minus_minus_minus_gt((n : Num) => (mu : ((A) -> Bool) -> Real)((C : (Num, A) -> Bool)(n)), real_of_num(0), sequentially)"), fn(x1550 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1551 = @tactics.mp_tac(x1550)
    fn(x1552 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1551(x1552)
    }
  })
  let t1546 = @tactics.undisch_tac(@term_syntax.parse_term("!((m : Num) == 0)"))
  let t1537 = @term_syntax.parse_term("(n : Num)")
  let t1545 = @tactics.first_x_assum(fn(x1544 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1539 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1534 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s1535 = @tactics.mp_tac(x1534)
        fn(x1536 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1535(x1536)
        }
      })(((x1538 : @kernel.Thm) => @bool.spec(t1537, x1538))(x1539))
    })(((x1543 : @kernel.Thm) => @lib.check(fn(x1540 : @kernel.Thm) -> Bool raise {
      let th_7 = x1540
      @lib.can((x1542 : @kernel.Term) => @basics.find_term(fn(x1541 : @kernel.Term) -> Bool raise {
        let t_4 = x1541
        (@kernel.is_const(t_4) && (@kernel.dest_const(t_4).0 == "minimal"))
      }, x1542), @kernel.concl(th_7))
    }, x1543))(x1544))
  })
  let t1533 = @simp.rewrite_tac(@list.List([@realax.real_of_num_le()]))
  let t1532 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.real_of_num_lt()])), @int.asm_arith_tac), @tactics.all_tac])
  let t1531 = @tactics.match_mp_tac(@real.real_le_inv2())
  let t1547 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_int.real_le_neg2()])), t1531), @tactics.conj_tac), t1532), t1533), t1545), t1546), @int.arith_tac)
  let t1530 = @simp.asm_rewrite_tac(@list.List([]))
  let t1522 = @term_syntax.parse_term("(n : Num)")
  let t1548 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x1529 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1524 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1519 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s1520 = @tactics.mp_tac(x1519)
        fn(x1521 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1520(x1521)
        }
      })(((x1523 : @kernel.Thm) => @bool.spec(t1522, x1523))(x1524))
    })(((x1528 : @kernel.Thm) => @lib.check(fn(x1525 : @kernel.Thm) -> Bool raise {
      let th_6 = x1525
      (@lib.can((x1527 : @kernel.Term) => @basics.find_term(fn(x1526 : @kernel.Term) -> Bool raise {
        let t_3 = x1526
        (@kernel.is_var(t_3) && (@kernel.dest_var(t_3).0 == "hasneg"))
      }, x1527), @kernel.concl(th_6)) && @basics.is_forall(@kernel.concl(th_6)))
    }, x1528))(x1529))
  }), t1530), @calc_rat.real_arith_tac), t1547])
  let t1518 = @simp.asm_rewrite_tac(@list.List([]))
  let t1517 = @tactics.exists_tac(@term_syntax.parse_term("-inv(real_of_num(minimal((k : Num) => ∃ E : (A) -> Bool, IN(E, prob_events((p : Prob_space[A]))) && SUBSET(E, (R : (Num, A) -> Bool)((n : Num))) && (mu : ((A) -> Bool) -> Real)(E) <= -inv(real_of_num(k + 1))) + 1))"))
  let t1516 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t1515 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac])
  let t1514 = @tactics.subgoal_then(@term_syntax.parse_term("DIFF((R : (Num, A) -> Bool)((n : Num)), DIFF(R(n), select((D : (A) -> Bool) => IN(D, prob_events((p : Prob_space[A]))) && SUBSET(D, R(n)) && (mu : ((A) -> Bool) -> Real)(D) <= -inv(real_of_num(minimal((k : Num) => ∃ E : (A) -> Bool, IN(E, prob_events(p)) && SUBSET(E, R(n)) && mu(E) <= -inv(real_of_num(k + 1))) + 1))))) == select((D : (A) -> Bool) => IN(D, prob_events(p)) && SUBSET(D, R(n)) && mu(D) <= -inv(real_of_num(minimal((k : Num) => ∃ E : (A) -> Bool, IN(E, prob_events(p)) && SUBSET(E, R(n)) && mu(E) <= -inv(real_of_num(k + 1))) + 1)))"), fn(x1511 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1512 = @tactics.subst1_tac(x1511)
    fn(x1513 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1512(x1513)
    }
  })
  let t1510 = @simp.asm_rewrite_tac(@list.List([]))
  let t1501 = @term_syntax.parse_term("(n : Num)")
  let t1509 = @tactics.first_x_assum(fn(x1508 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1503 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1498 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s1499 = @tactics.mp_tac(x1498)
        fn(x1500 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1499(x1500)
        }
      })(((x1502 : @kernel.Thm) => @bool.spec(t1501, x1502))(x1503))
    })(((x1507 : @kernel.Thm) => @lib.check(fn(x1504 : @kernel.Thm) -> Bool raise {
      let th_5 = x1504
      (@lib.can((x1506 : @kernel.Term) => @basics.find_term(fn(x1505 : @kernel.Term) -> Bool raise {
        let t_2 = x1505
        (@kernel.is_var(t_2) && (@kernel.dest_var(t_2).0 == "hasneg"))
      }, x1506), @kernel.concl(th_5)) && @basics.is_forall(@kernel.concl(th_5)))
    }, x1507))(x1508))
  })
  let t1497 = @tactics.first_x_assum(fn(x1494 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1495 = @tactics.subst1_tac(x1494)
    fn(x1496 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1495(x1496)
    }
  })
  let t1492 = @simp.rewrite_tac(@list.List([]))
  let t1491 = @simp.expand_tac("hasneg")
  let t1483 = @term_syntax.parse_term("(n : Num)")
  let t1493 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x1490 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1485 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1480 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s1481 = @tactics.mp_tac(x1480)
        fn(x1482 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1481(x1482)
        }
      })(((x1484 : @kernel.Thm) => @bool.spec(t1483, x1484))(x1485))
    })(((x1489 : @kernel.Thm) => @lib.check(fn(x1486 : @kernel.Thm) -> Bool raise {
      let th_4 = x1486
      @lib.can((x1488 : @kernel.Term) => @basics.find_term(fn(x1487 : @kernel.Term) -> Bool raise {
        let t_1 = x1487
        (@kernel.is_var(t_1) && (@kernel.dest_var(t_1).0 == "hasneg"))
      }, x1488), @kernel.concl(th_4))
    }, x1489))(x1490))
  }), t1491), t1492), @tactics.all_tac])
  let t1479 = @tactics.subgoal_then(@term_syntax.parse_term("∃ k : Num, ∃ C : (A) -> Bool, IN(C, prob_events((p : Prob_space[A]))) && SUBSET(C, (R : (Num, A) -> Bool)((n : Num))) && (mu : ((A) -> Bool) -> Real)(C) <= -inv(real_of_num(k + 1))"), fn(x1477 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_3 = x1477
    @simp.rewrite_tac(@list.List([th_3]))
  })
  let t1476 = @simp.rewrite_tac(@list.List([]))
  let t1469 = @term_syntax.parse_term("(n : Num)")
  let t1475 = @tactics.first_x_assum(fn(x1474 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1471 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1466 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s1467 = @tactics.mp_tac(x1466)
        fn(x1468 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1467(x1468)
        }
      })(((x1470 : @kernel.Thm) => @bool.spec(t1469, x1470))(x1471))
    })(((x1473 : @kernel.Thm) => @lib.check(fn(x1472 : @kernel.Thm) -> Bool raise {
      let th_2 = x1472
      (@basics.is_forall(@kernel.concl(th_2)) && @basics.is_eq(@basics.dest_forall(@kernel.concl(th_2)).1))
    }, x1473))(x1474))
  })
  let t1464 = @simp.rewrite_tac(@list.List([]))
  let t1465 = @list.List([@tactics.then_tac(@simp.expand_tac("C"), t1464), @tactics.all_tac])
  let t1549 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @tactics.subgoal_then(@term_syntax.parse_term("(C : (Num, A) -> Bool)((n : Num)) == DIFF((R : (Num, A) -> Bool)(n), R(SUC(n)))"), fn(x1461 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1462 = @tactics.subst1_tac(x1461)
    fn(x1463 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1462(x1463)
    }
  })), t1465), t1475), t1476), t1479), t1493), @tactics.disch_tac), t1497), t1509), t1510), @tactics.strip_tac), t1514), t1515), t1516), t1517), t1518), @tactics.conj_tac), t1548), @tactics.all_tac])
  let t1460 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, (mu : ((A) -> Bool) -> Real)((C : (Num, A) -> Bool)(n)) <= -inv(real_of_num((m : Num)))"), fn(x1457 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1458 = @tactics.assume_tac(x1457)
    fn(x1459 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1458(x1459)
    }
  })
  let t1454 = @simp.asm_rewrite_tac(@list.List([]))
  let t1452 = @int.arith_rule(@term_syntax.parse_term("!((m : Num) == 0) → 1 <= m"))
  let t1453 = @equal.gsym(@real.real_of_num_sub())
  let t1455 = @list.List([@tactics.then_tac(@simp.asm_simp_tac(@list.List([@equal.gsym(@realax.real_of_num_add()), t1453, t1452])), @calc_rat.real_arith_tac), t1454])
  let t1451 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num((m : Num) - 1 + 1) == real_of_num(m)"), fn(x1448 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1449 = @tactics.subst1_tac(x1448)
    fn(x1450 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1449(x1450)
    }
  })
  let t1447 = @simp.asm_rewrite_tac(@list.List([]))
  let t1446 = @tactics.exists_tac(@term_syntax.parse_term("(E : (A) -> Bool)"))
  let t1445 = @simp.asm_rewrite_tac(@list.List([]))
  let t1441 = @term_syntax.parse_term("(m : Num) - 1")
  let t1444 = @tactics.first_x_assum(fn(x1443 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1438 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1439 = @tactics.mp_tac(x1438)
      fn(x1440 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1439(x1440)
      }
    })(((x1442 : @kernel.Thm) => @bool.spec(t1441, x1442))(x1443))
  })
  let t1437 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.not_lt())]))
  let t1434 = @simp.asm_rewrite_tac(@list.List([]))
  let t1432 = @int.arith_rule(@term_syntax.parse_term("!((m : Num) == 0) → 1 <= m"))
  let t1433 = @equal.gsym(@real.real_of_num_sub())
  let t1435 = @list.List([@tactics.then_tac(@simp.asm_simp_tac(@list.List([@equal.gsym(@realax.real_of_num_add()), t1433, t1432])), @calc_rat.real_arith_tac), t1434])
  let t1431 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num((m : Num) - 1 + 1) == real_of_num(m)"), fn(x1428 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1429 = @tactics.subst1_tac(x1428)
    fn(x1430 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1429(x1430)
    }
  })
  let t1427 = @simp.asm_rewrite_tac(@list.List([]))
  let t1426 = @tactics.exists_tac(@term_syntax.parse_term("(E : (A) -> Bool)"))
  let t1436 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(m : Num) - 1")), t1426), t1427), t1431), t1435), @tactics.all_tac])
  let t1425 = @bool.spec(@term_syntax.parse_term("(k : Num) => ∃ D : (A) -> Bool, IN(D, prob_events((p : Prob_space[A]))) && SUBSET(D, (R : (Num, A) -> Bool)((n : Num))) && (mu : ((A) -> Bool) -> Real)(D) <= -inv(real_of_num(k + 1))"), @arith.minimal_v1())
  let t1456 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@bool.eq_imp_rule(@simp.rewrite_rule(@list.List([]))(t1425)).0)), @tactics.ants_tac), t1436), @tactics.strip_tac), t1437), @tactics.disch_tac), t1444), t1445), t1446), t1447), t1451), t1455), @tactics.all_tac])
  let t1424 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, minimal((k : Num) => ∃ D : (A) -> Bool, IN(D, prob_events((p : Prob_space[A]))) && SUBSET(D, (R : (Num, A) -> Bool)(n)) && (mu : ((A) -> Bool) -> Real)(D) <= -inv(real_of_num(k + 1))) <= (m : Num) - 1"), fn(x1421 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1422 = @tactics.assume_tac(x1421)
    fn(x1423 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1422(x1423)
    }
  })
  let t1418 = @simp.asm_rewrite_tac(@list.List([]))
  let t1416 = @int.arith_rule(@term_syntax.parse_term("!((m : Num) == 0) → 1 <= m"))
  let t1417 = @equal.gsym(@real.real_of_num_sub())
  let t1419 = @list.List([@tactics.then_tac(@simp.asm_simp_tac(@list.List([@equal.gsym(@realax.real_of_num_add()), t1417, t1416])), @calc_rat.real_arith_tac), t1418])
  let t1415 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num((m : Num) - 1 + 1) == real_of_num(m)"), fn(x1412 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1413 = @tactics.subst1_tac(x1412)
    fn(x1414 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1413(x1414)
    }
  })
  let t1411 = @simp.asm_rewrite_tac(@list.List([]))
  let t1410 = @tactics.exists_tac(@term_syntax.parse_term("(E : (A) -> Bool)"))
  let t1409 = @tactics.exists_tac(@term_syntax.parse_term("(m : Num) - 1"))
  let t1408 = @simp.rewrite_tac(@list.List([]))
  let t1420 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.expand_tac("hasneg")), t1408), t1409), t1410), t1411), t1415), t1419), @tactics.all_tac])
  let t1407 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, (hasneg : ((A) -> Bool) -> Bool)((R : (Num, A) -> Bool)(n))"), fn(x1404 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1405 = @tactics.assume_tac(x1404)
    fn(x1406 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1405(x1406)
    }
  })
  let t1403 = @tactics.subgoal_then(@term_syntax.parse_term("(mu : ((A) -> Bool) -> Real)((E : (A) -> Bool)) <= -inv(real_of_num((m : Num)))"), fn(x1400 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1401 = @tactics.assume_tac(x1400)
    fn(x1402 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1401(x1402)
    }
  })
  let t1399 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(m : Num)"))(@tactics.strip_assume_tac))
  let t1398 = @simp.gen_rewrite_tac(fn(x1395 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s1396 = @equal.land_conv(x1395)
    fn(x1397 : @kernel.Term) -> @kernel.Thm raise {
      s1396(x1397)
    }
  }, @list.List([@real.real_arch_inv()]))
  let t1394 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < -(mu : ((A) -> Bool) -> Real)((E : (A) -> Bool))"), fn(x1391 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1392 = @tactics.mp_tac(x1391)
    fn(x1393 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1392(x1393)
    }
  })
  let t1389 = @simp.asm_rewrite_tac(@list.List([]))
  let t1388 = @tactics.exists_tac(@term_syntax.parse_term("DIFF((A : (A) -> Bool), (UC : (A) -> Bool))"))
  let t1390 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@sets.subset_trans())), t1388), t1389), @tactics.all_tac])
  let t1387 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, SUBSET((E : (A) -> Bool), (R : (Num, A) -> Bool)(n))"), fn(x1384 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1385 = @tactics.assume_tac(x1384)
    fn(x1386 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1385(x1386)
    }
  })
  let t1383 = @simp.rewrite_tac(@list.List([@equal.gsym(@realarith.real_not_lt())]))
  let t1382 = @tactics.x_gen_tac(@term_syntax.parse_term("(E : (A) -> Bool)"))
  let t1381 = @simp.asm_rewrite_tac(@list.List([]))
  let t1380 = @simp.rewrite_tac(@list.List([positive_set()]))
  let t1379 = @list.List([@sets.set_tac(@list.List([])), @tactics.all_tac])
  let t1378 = @simp.asm_rewrite_tac(@list.List([]))
  let t1377 = @tactics.exists_tac(@term_syntax.parse_term("DIFF((A : (A) -> Bool), (UC : (A) -> Bool))"))
  let t1375 = @simp.asm_rewrite_tac(@list.List([]))
  let t1372 = @term_syntax.parse_term("(UC : (A) -> Bool)")
  let t1373 = @term_syntax.parse_term("(A : (A) -> Bool)")
  let t1374 = @term_syntax.parse_term("(mu : ((A) -> Bool) -> Real)")
  let t1376 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t1374, t1373, t1372]), signed_measure_diff())), t1375), @tactics.all_tac])
  let t1371 = @tactics.subgoal_then(@term_syntax.parse_term("(mu : ((A) -> Bool) -> Real)(DIFF((A : (A) -> Bool), (UC : (A) -> Bool))) == mu(A) - mu(UC)"), fn(x1368 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1369 = @tactics.assume_tac(x1368)
    fn(x1370 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1369(x1370)
    }
  })
  let t1365 = @simp.asm_rewrite_tac(@list.List([]))
  let t1366 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.in_from()])), @tactics.gen_tac), @tactics.disch_tac), t1365), @calc_rat.real_arith_tac])
  let t1364 = @simp.asm_rewrite_tac(@list.List([@realanalysis.real_series_0()]))
  let t1360 = @term_syntax.parse_term("real_of_num(0)")
  let t1361 = @term_syntax.parse_term("(mu : ((A) -> Bool) -> Real)((UC : (A) -> Bool))")
  let t1362 = @term_syntax.parse_term("from(0)")
  let t1363 = @term_syntax.parse_term("(n : Num) => real_of_num(0)")
  let t1367 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(n : Num) => (mu : ((A) -> Bool) -> Real)((C : (Num, A) -> Bool)(n))"), t1363, t1362, t1361, t1360]), @realanalysis.real_series_le())), t1364), @tactics.ants_tac), t1366), @tactics.all_tac])
  let t1359 = @tactics.subgoal_then(@term_syntax.parse_term("(mu : ((A) -> Bool) -> Real)((UC : (A) -> Bool)) <= real_of_num(0)"), fn(x1356 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1357 = @tactics.assume_tac(x1356)
    fn(x1358 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1357(x1358)
    }
  })
  let t1352 = @simp.simp_tac(@list.List([]))
  let t1349 = @simp.gen_rewrite_rule(fn(x1348 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1348
  }, @list.List([signed_measure()]))
  let t1351 = @tactics.first_assum(fn(x1350 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1345 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1346 = @tactics.mp_tac(x1345)
      fn(x1347 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1346(x1347)
      }
    })(t1349(x1350))
  })
  let t1344 = @list.List([@sets.set_tac(@list.List([])), @tactics.all_tac])
  let t1343 = @tactics.subgoal_then(@term_syntax.parse_term("DIFF((R : (Num, A) -> Bool)((n : Num)), R(n)) == {}"), fn(x1340 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1341 = @tactics.subst1_tac(x1340)
    fn(x1342 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1341(x1342)
    }
  })
  let t1353 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.first_x_assum(fn(x1337 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1338 = @tactics.subst1_tac(x1337)
    fn(x1339 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1338(x1339)
    }
  })), t1343), t1344), t1351), t1352), @calc_rat.real_arith_tac)
  let t1336 = @simp.rewrite_tac(@list.List([@real.real_of_num_lt()]))
  let t1335 = @tactics.match_mp_tac(@real.real_lt_inv())
  let t1334 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (y : Real) → (x : Real) <= -y → x <= real_of_num(0)")))
  let t1333 = @tactics.first_x_assum(fn(x1330 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1331 = @tactics.mp_tac(x1330)
    fn(x1332 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1331(x1332)
    }
  })
  let t1329 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac])
  let t1328 = @tactics.subgoal_then(@term_syntax.parse_term("INTER((R : (Num, A) -> Bool)((n : Num)), select((D : (A) -> Bool) => IN(D, prob_events((p : Prob_space[A]))) && SUBSET(D, R(n)) && (mu : ((A) -> Bool) -> Real)(D) <= -inv(real_of_num(minimal((k : Num) => ∃ E : (A) -> Bool, IN(E, prob_events(p)) && SUBSET(E, R(n)) && mu(E) <= -inv(real_of_num(k + 1))) + 1)))) == select((D : (A) -> Bool) => IN(D, prob_events(p)) && SUBSET(D, R(n)) && mu(D) <= -inv(real_of_num(minimal((k : Num) => ∃ E : (A) -> Bool, IN(E, prob_events(p)) && SUBSET(E, R(n)) && mu(E) <= -inv(real_of_num(k + 1))) + 1)))"), fn(x1325 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1326 = @tactics.subst1_tac(x1325)
    fn(x1327 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1326(x1327)
    }
  })
  let t1324 = @simp.asm_rewrite_tac(@list.List([]))
  let t1315 = @term_syntax.parse_term("(n : Num)")
  let t1323 = @tactics.first_x_assum(fn(x1322 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1317 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1312 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s1313 = @tactics.mp_tac(x1312)
        fn(x1314 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1313(x1314)
        }
      })(((x1316 : @kernel.Thm) => @bool.spec(t1315, x1316))(x1317))
    })(((x1321 : @kernel.Thm) => @lib.check(fn(x1318 : @kernel.Thm) -> Bool raise {
      let th_1 = x1318
      (@lib.can((x1320 : @kernel.Term) => @basics.find_term(fn(x1319 : @kernel.Term) -> Bool raise {
        let t = x1319
        (@kernel.is_var(t) && (@kernel.dest_var(t).0 == "hasneg"))
      }, x1320), @kernel.concl(th_1)) && @basics.is_forall(@kernel.concl(th_1)))
    }, x1321))(x1322))
  })
  let t1311 = @list.List([@sets.set_tac(@list.List([])), @tactics.all_tac])
  let t1310 = @tactics.subgoal_then(@term_syntax.parse_term("DIFF((R : (Num, A) -> Bool)((n : Num)), DIFF(R(n), select((D : (A) -> Bool) => IN(D, prob_events((p : Prob_space[A]))) && SUBSET(D, R(n)) && (mu : ((A) -> Bool) -> Real)(D) <= -inv(real_of_num(minimal((k : Num) => ∃ E : (A) -> Bool, IN(E, prob_events(p)) && SUBSET(E, R(n)) && mu(E) <= -inv(real_of_num(k + 1))) + 1))))) == INTER(R(n), select((D : (A) -> Bool) => IN(D, prob_events(p)) && SUBSET(D, R(n)) && mu(D) <= -inv(real_of_num(minimal((k : Num) => ∃ E : (A) -> Bool, IN(E, prob_events(p)) && SUBSET(E, R(n)) && mu(E) <= -inv(real_of_num(k + 1))) + 1))))"), fn(x1307 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1308 = @tactics.subst1_tac(x1307)
    fn(x1309 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1308(x1309)
    }
  })
  let t1305 = @simp.asm_rewrite_tac(@list.List([]))
  let t1306 = @list.List([@tactics.then_tac(@simp.expand_tac("hasneg"), t1305), @tactics.all_tac])
  let t1304 = @tactics.subgoal_then(@term_syntax.parse_term("(hasneg : ((A) -> Bool) -> Bool)((R : (Num, A) -> Bool)((n : Num)))"), fn(x1301 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1302 = @tactics.assume_tac(x1301)
    fn(x1303 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1302(x1303)
    }
  })
  let t1354 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.first_x_assum(fn(x1298 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1299 = @tactics.subst1_tac(x1298)
    fn(x1300 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1299(x1300)
    }
  })), t1304), t1306), t1310), t1311), t1323), t1324), @tactics.strip_tac), t1328), t1329), t1333), t1334), t1335), t1336), @int.arith_tac), t1353])
  let t1297 = @simp.rewrite_tac(@list.List([]))
  let t1290 = @term_syntax.parse_term("(n : Num)")
  let t1296 = @tactics.first_x_assum(fn(x1295 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1292 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1287 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s1288 = @tactics.mp_tac(x1287)
        fn(x1289 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1288(x1289)
        }
      })(((x1291 : @kernel.Thm) => @bool.spec(t1290, x1291))(x1292))
    })(((x1294 : @kernel.Thm) => @lib.check(fn(x1293 : @kernel.Thm) -> Bool raise {
      let th = x1293
      (@basics.is_forall(@kernel.concl(th)) && @basics.is_eq(@basics.dest_forall(@kernel.concl(th)).1))
    }, x1294))(x1295))
  })
  let t1285 = @simp.rewrite_tac(@list.List([]))
  let t1286 = @list.List([@tactics.then_tac(@simp.expand_tac("C"), t1285), @tactics.all_tac])
  let t1355 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @tactics.subgoal_then(@term_syntax.parse_term("(C : (Num, A) -> Bool)((n : Num)) == DIFF((R : (Num, A) -> Bool)(n), R(SUC(n)))"), fn(x1282 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1283 = @tactics.subst1_tac(x1282)
    fn(x1284 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1283(x1284)
    }
  })), t1286), t1296), t1297), @class.cond_cases_tac), t1354), @tactics.all_tac])
  let t1281 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, (mu : ((A) -> Bool) -> Real)((C : (Num, A) -> Bool)(n)) <= real_of_num(0)"), fn(x1278 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1279 = @tactics.assume_tac(x1278)
    fn(x1280 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1279(x1280)
    }
  })
  let t1275 = @simp.asm_rewrite_tac(@list.List([@sets.in_diff()]))
  let t1273 = @simp.rewrite_tac(@list.List([]))
  let t1274 = @list.List([@tactics.then_tac(@simp.expand_tac("C"), t1273), @tactics.all_tac])
  let t1272 = @tactics.subgoal_then(@term_syntax.parse_term("(C : (Num, A) -> Bool)((n : Num)) == DIFF((R : (Num, A) -> Bool)(n), R(SUC(n)))"), fn(x1269 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1270 = @tactics.subst1_tac(x1269)
    fn(x1271 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1270(x1271)
    }
  })
  let t1268 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))
  let t1267 = @simp.rewrite_tac(@list.List([@sets.unions_gspec(), @sets.in_elim_thm(), @sets.in_univ()]))
  let t1266 = @simp.expand_tac("UC")
  let t1265 = @simp.rewrite_tac(@list.List([]))
  let t1264 = @tactics.undisch_tac(@term_syntax.parse_term("!IN((x : A), (UC : (A) -> Bool))"))
  let t1263 = @simp.asm_rewrite_tac(@list.List([]))
  let t1262 = @class.asm_cases_tac(@term_syntax.parse_term("IN((x : A), (R : (Num, A) -> Bool)(SUC((n : Num))))"))
  let t1260 = @simp.asm_rewrite_tac(@list.List([@sets.in_diff()]))
  let t1259 = @tactics.disch_then(@tactics.match_mp_tac)
  let t1257 = @simp.gen_rewrite_rule(fn(x1256 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1256
  }, @list.List([@sets.subset()]))
  let t1261 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x1258 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1253 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1254 = @tactics.mp_tac(x1253)
      fn(x1255 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1254(x1255)
      }
    })(t1257(x1258))
  }), t1259), t1260), @tactics.all_tac])
  let t1252 = @tactics.subgoal_then(@term_syntax.parse_term("IN((x : A), (R : (Num, A) -> Bool)((n : Num)))"), fn(x1249 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1250 = @tactics.assume_tac(x1249)
    fn(x1251 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1250(x1251)
    }
  })
  let t1248 = @simp.rewrite_tac(@list.List([@sets.in_diff()]))
  let t1247 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t1276 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset()])), t1247), t1248), @tactics.strip_tac), t1252), t1261), t1262), t1263), t1264), t1265), t1266), t1267), t1268), t1272), t1274), t1275)
  let t1246 = @sets.set_tac(@list.List([]))
  let t1277 = @list.List([@tactics.thenl(@nums.induct_tac, @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t1246), t1276])), @tactics.all_tac])
  let t1245 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, SUBSET(DIFF((A : (A) -> Bool), (UC : (A) -> Bool)), (R : (Num, A) -> Bool)(n))"), fn(x1242 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1243 = @tactics.assume_tac(x1242)
    fn(x1244 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1243(x1244)
    }
  })
  let t1240 = @simp.asm_rewrite_tac(@list.List([]))
  let t1241 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(prob_diff_in_events()), t1240), @tactics.all_tac])
  let t1239 = @tactics.subgoal_then(@term_syntax.parse_term("IN(DIFF((A : (A) -> Bool), (UC : (A) -> Bool)), prob_events((p : Prob_space[A])))"), fn(x1236 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1237 = @tactics.assume_tac(x1236)
    fn(x1238 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1237(x1238)
    }
  })
  let t1234 = @simp.asm_rewrite_tac(@list.List([]))
  let t1233 = @simp.rewrite_tac(@list.List([@sets.unions_subset(), @sets.forall_in_gspec(), @sets.in_univ()]))
  let t1235 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("UC"), t1233), t1234), @tactics.all_tac])
  let t1232 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET((UC : (A) -> Bool), (A : (A) -> Bool))"), fn(x1229 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1230 = @tactics.assume_tac(x1229)
    fn(x1231 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1230(x1231)
    }
  })
  let t1225 = @simp.rewrite_tac(@list.List([@card.num_countable()]))
  let t1224 = @tactics.match_mp_tac(@card.countable_image())
  let t1226 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.simple_image()])), t1224), t1225)
  let t1223 = @simp.asm_rewrite_tac(@list.List([]))
  let t1227 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @sets.forall_in_gspec(), @sets.in_univ()])), t1223), t1226])
  let t1222 = @tactics.match_mp_tac(prob_countable_union_in_events())
  let t1228 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("UC"), t1222), @tactics.conj_tac), t1227), @tactics.all_tac])
  let t1221 = @tactics.subgoal_then(@term_syntax.parse_term("IN((UC : (A) -> Bool), prob_events((p : Prob_space[A])))"), fn(x1218 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1219 = @tactics.assume_tac(x1218)
    fn(x1220 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1219(x1220)
    }
  })
  let t1217 = @simp.abbrev_tac(@term_syntax.parse_term("(UC : (A) -> Bool) == UNIONS({(C : (Num, A) -> Bool)((n : Num)) | IN(n, UNIV)})"))
  let t1215 = @simp.asm_rewrite_tac(@list.List([]))
  let t1211 = @term_syntax.parse_term("(C : (Num, A) -> Bool)")
  let t1214 = @tactics.first_x_assum(fn(x1213 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1208 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1209 = @tactics.mp_tac(x1208)
      fn(x1210 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1209(x1210)
      }
    })(((x1212 : @kernel.Thm) => @bool.spec(t1211, x1212))(x1213))
  })
  let t1206 = @simp.gen_rewrite_rule(fn(x1205 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1205
  }, @list.List([signed_measure()]))
  let t1216 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(fn(x1207 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1202 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1203 = @tactics.mp_tac(x1202)
      fn(x1204 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1203(x1204)
      }
    })(t1206(x1207))
  }), @tactics.strip_tac), t1214), t1215), @tactics.all_tac])
  let t1201 = @tactics.subgoal_then(@term_syntax.parse_term("real_sums((n : Num) => (mu : ((A) -> Bool) -> Real)((C : (Num, A) -> Bool)(n)), mu(UNIONS({C((n : Num)) | IN(n, UNIV)})), from(0))"), fn(x1198 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1199 = @tactics.assume_tac(x1198)
    fn(x1200 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1199(x1200)
    }
  })
  let t1196 = @sets.set_tac(@list.List([]))
  let t1195 = @simp.asm_rewrite_tac(@list.List([]))
  let t1194 = @tactics.exists_tac(@term_syntax.parse_term("(R : (Num, A) -> Bool)((n : Num))"))
  let t1193 = @tactics.match_mp_tac(@sets.subset_trans())
  let t1192 = @simp.rewrite_tac(@list.List([]))
  let t1197 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.expand_tac("C")), t1192), t1193), t1194), t1195), t1196), @tactics.all_tac])
  let t1191 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, SUBSET((C : (Num, A) -> Bool)(n), (A : (A) -> Bool))"), fn(x1188 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1189 = @tactics.assume_tac(x1188)
    fn(x1190 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1189(x1190)
    }
  })
  let t1183 = @meson.asm_meson_tac(@list.List([]))
  let t1182 = @list.List([@int.asm_arith_tac, @tactics.asm_tac(@sets.set_tac)(@list.List([]))])
  let t1178 = @term_syntax.parse_term("(i : Num)")
  let t1179 = @list.List([@term_syntax.parse_term("SUC((j : Num))"), t1178])
  let t1184 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.disj2_tac, @tactics.first_x_assum(fn(x1181 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1175 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1176 = @tactics.mp_tac(x1175)
      fn(x1177 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1176(x1177)
      }
    })(((x1180 : @kernel.Thm) => @bool.specl(t1179, x1180))(x1181))
  })), @tactics.ants_tac), t1182), t1183])
  let t1185 = @tactics.thenl(@tactics.first_x_assum(@tactics.disj_cases_tac), t1184)
  let t1174 = @list.List([@int.asm_arith_tac, @tactics.asm_tac(@sets.set_tac)(@list.List([]))])
  let t1170 = @term_syntax.parse_term("(j : Num)")
  let t1171 = @list.List([@term_syntax.parse_term("SUC((i : Num))"), t1170])
  let t1186 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.disj1_tac, @tactics.first_x_assum(fn(x1173 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1167 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1168 = @tactics.mp_tac(x1167)
      fn(x1169 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1168(x1169)
      }
    })(((x1172 : @kernel.Thm) => @bool.specl(t1171, x1172))(x1173))
  })), @tactics.ants_tac), t1174), t1185])
  let t1165 = @term_syntax.parse_term("(j : Num)")
  let t1166 = @tactics.disj_cases_tac(@bool.specl(@list.List([@term_syntax.parse_term("(i : Num)"), t1165]), @arith.lt_cases()))
  let t1164 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("!(((a : Bool) && !(b : Bool)) && (c : Bool) && !(d : Bool)) == (a && c → b || d)"))]))
  let t1163 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t1162 = @simp.rewrite_tac(@list.List([@sets.disjoint(), @sets.extension(), @sets.in_inter(), @sets.in_diff(), @sets.not_in_empty()]))
  let t1161 = @simp.rewrite_tac(@list.List([]))
  let t1160 = @simp.expand_tac("C")
  let t1187 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t1160), t1161), t1162), t1163), t1164), @tactics.strip_tac), t1166), t1186), @tactics.all_tac])
  let t1159 = @tactics.subgoal_then(@term_syntax.parse_term("∀ i : Num, ∀ j : Num, !(i == j) → DISJOINT((C : (Num, A) -> Bool)(i), C(j))"), fn(x1156 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1157 = @tactics.assume_tac(x1156)
    fn(x1158 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1157(x1158)
    }
  })
  let t1154 = @meson.asm_meson_tac(@list.List([]))
  let t1153 = @tactics.match_mp_tac(prob_diff_in_events())
  let t1152 = @simp.rewrite_tac(@list.List([]))
  let t1155 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.expand_tac("C")), t1152), t1153), t1154), @tactics.all_tac])
  let t1151 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, IN((C : (Num, A) -> Bool)(n), prob_events((p : Prob_space[A])))"), fn(x1148 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1149 = @tactics.assume_tac(x1148)
    fn(x1150 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1149(x1150)
    }
  })
  let t1147 = @simp.abbrev_tac(@term_syntax.parse_term("(C : (Num, A) -> Bool) == ((n : Num) => DIFF((R : (Num, A) -> Bool)(n), R(SUC(n))))"))
  let t1141 = @simp.asm_simp_tac(@list.List([]))
  let t1140 = @tactics.exists_tac(@term_syntax.parse_term("(R : (Num, A) -> Bool)((n : Num))"))
  let t1142 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.subset_trans()), t1140), t1141)
  let t1143 = @list.List([@simp.asm_rewrite_tac(@list.List([@sets.subset_refl()])), t1142])
  let t1144 = @tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.le()])), @tactics.strip_tac), t1143)
  let t1139 = @simp.asm_rewrite_tac(@list.List([@sets.subset_refl()]))
  let t1145 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.le()])), @tactics.disch_tac), t1139), t1144])
  let t1146 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @nums.induct_tac), t1145), @tactics.all_tac])
  let t1138 = @tactics.subgoal_then(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, m <= n → SUBSET((R : (Num, A) -> Bool)(n), R(m))"), fn(x1135 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1136 = @tactics.assume_tac(x1135)
    fn(x1137 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1136(x1137)
    }
  })
  let t1133 = @sets.set_tac(@list.List([]))
  let t1132 = @simp.rewrite_tac(@list.List([@sets.subset_refl()]))
  let t1134 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.asm_rewrite_tac(@list.List([]))), @class.cond_cases_tac), t1132), t1133), @tactics.all_tac])
  let t1131 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, SUBSET((R : (Num, A) -> Bool)(SUC(n)), R(n))"), fn(x1128 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1129 = @tactics.assume_tac(x1128)
    fn(x1130 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1129(x1130)
    }
  })
  let t1124 = @simp.asm_rewrite_tac(@list.List([]))
  let t1121 = @sets.set_tac(@list.List([]))
  let t1120 = @simp.asm_rewrite_tac(@list.List([]))
  let t1119 = @tactics.exists_tac(@term_syntax.parse_term("(R : (Num, A) -> Bool)((n : Num))"))
  let t1122 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.subset_trans()), t1119), t1120), t1121)
  let t1118 = @meson.asm_meson_tac(@list.List([]))
  let t1123 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(prob_diff_in_events()), t1118), t1122])
  let t1116 = @simp.asm_rewrite_tac(@list.List([]))
  let t1117 = @list.List([@tactics.then_tac(@simp.expand_tac("hasneg"), t1116), @tactics.all_tac])
  let t1125 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(hasneg : ((A) -> Bool) -> Bool)((R : (Num, A) -> Bool)((n : Num)))"), fn(x1113 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1114 = @tactics.assume_tac(x1113)
    fn(x1115 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1114(x1115)
    }
  }), t1117), @tactics.conj_tac), t1123), t1124])
  let t1126 = @tactics.thenl(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @class.cond_cases_tac), t1125)
  let t1127 = @list.List([@tactics.thenl(@nums.induct_tac, @list.List([@simp.asm_rewrite_tac(@list.List([@sets.subset_refl()])), t1126])), @tactics.all_tac])
  let t1112 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, IN((R : (Num, A) -> Bool)(n), prob_events((p : Prob_space[A]))) && SUBSET(R(n), (A : (A) -> Bool))"), fn(x1109 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1110 = @tactics.assume_tac(x1109)
    fn(x1111 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1110(x1111)
    }
  })
  let t1107 = @simp.asm_rewrite_tac(@list.List([]))
  let t1106 = @tactics.disch_then(@tactics.match_mp_tac)
  let t1105 = @simp.rewrite_tac(@list.List([]))
  let t1103 = @term_syntax.parse_term("(E : (A) -> Bool)")
  let t1104 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(D : (A) -> Bool) => IN(D, prob_events((p : Prob_space[A]))) && SUBSET(D, (R : (Num, A) -> Bool)((n : Num))) && (mu : ((A) -> Bool) -> Real)(D) <= -inv(real_of_num(minimal((k : Num) => ∃ E : (A) -> Bool, IN(E, prob_events(p)) && SUBSET(E, R(n)) && mu(E) <= -inv(real_of_num(k + 1))) + 1))"), t1103]), @class.select_ax()))
  let t1102 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t1100 = @bool.spec(@term_syntax.parse_term("(k : Num) => ∃ E : (A) -> Bool, IN(E, prob_events((p : Prob_space[A]))) && SUBSET(E, (R : (Num, A) -> Bool)((n : Num))) && (mu : ((A) -> Bool) -> Real)(E) <= -inv(real_of_num(k + 1))"), @arith.minimal_v1())
  let t1101 = @tactics.mp_tac(@bool.eq_imp_rule(@simp.rewrite_rule(@list.List([]))(t1100)).0)
  let t1099 = @simp.rewrite_tac(@list.List([]))
  let t1108 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.expand_tac("hasneg")), t1099), @tactics.disch_tac), t1101), @tactics.ants_tac), t1102), @tactics.strip_tac), t1104), t1105), t1106), t1107), @tactics.all_tac])
  let t1098 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, (hasneg : ((A) -> Bool) -> Bool)((R : (Num, A) -> Bool)(n)) → IN(select((D : (A) -> Bool) => IN(D, prob_events((p : Prob_space[A]))) && SUBSET(D, R(n)) && (mu : ((A) -> Bool) -> Real)(D) <= -inv(real_of_num(minimal((k : Num) => ∃ E : (A) -> Bool, IN(E, prob_events(p)) && SUBSET(E, R(n)) && mu(E) <= -inv(real_of_num(k + 1))) + 1))), prob_events(p)) && SUBSET(select((D : (A) -> Bool) => IN(D, prob_events(p)) && SUBSET(D, R(n)) && mu(D) <= -inv(real_of_num(minimal((k : Num) => ∃ E : (A) -> Bool, IN(E, prob_events(p)) && SUBSET(E, R(n)) && mu(E) <= -inv(real_of_num(k + 1))) + 1))), R(n)) && mu(select((D : (A) -> Bool) => IN(D, prob_events(p)) && SUBSET(D, R(n)) && mu(D) <= -inv(real_of_num(minimal((k : Num) => ∃ E : (A) -> Bool, IN(E, prob_events(p)) && SUBSET(E, R(n)) && mu(E) <= -inv(real_of_num(k + 1))) + 1)))) <= -inv(real_of_num(minimal((k : Num) => ∃ E : (A) -> Bool, IN(E, prob_events(p)) && SUBSET(E, R(n)) && mu(E) <= -inv(real_of_num(k + 1))) + 1))"), fn(x1095 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1096 = @tactics.assume_tac(x1095)
    fn(x1097 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1096(x1097)
    }
  })
  let t1094 = @simp.abbrev_tac(@term_syntax.parse_term("(hasneg : ((A) -> Bool) -> Bool) == ((S : (A) -> Bool) => ∃ k : Num, ∃ C : (A) -> Bool, IN(C, prob_events((p : Prob_space[A]))) && SUBSET(C, S) && (mu : ((A) -> Bool) -> Real)(C) <= -inv(real_of_num(k + 1)))"))
  let t1093 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(R : (Num, A) -> Bool)"))(@tactics.strip_assume_tac))
  let t1092 = @simp.rewrite_tac(@list.List([]))
  let t1090 = @term_syntax.parse_term("(S : (A) -> Bool) => (n : Num) => if (∃ k : Num, ∃ C : (A) -> Bool, IN(C, prob_events((p : Prob_space[A]))) && SUBSET(C, S) && (mu : ((A) -> Bool) -> Real)(C) <= -inv(real_of_num(k + 1))) { DIFF(S, select((D : (A) -> Bool) => IN(D, prob_events(p)) && SUBSET(D, S) && mu(D) <= -inv(real_of_num(minimal((k : Num) => ∃ E : (A) -> Bool, IN(E, prob_events(p)) && SUBSET(E, S) && mu(E) <= -inv(real_of_num(k + 1))) + 1)))) } else { S }")
  let t1091 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(A : (A) -> Bool)"), t1090]), @nums.num_recursion()))
  let t1088 = @meson.asm_meson_tac(@list.List([positive_set()]))
  let t1087 = @simp.asm_rewrite_tac(@list.List([@sets.subset_refl()]))
  let t1089 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(A : (A) -> Bool)")), t1087), t1088), @tactics.all_tac])
  let t1086 = @class.asm_cases_tac(@term_syntax.parse_term("positive_set((p : Prob_space[A]), (mu : ((A) -> Bool) -> Real), (A : (A) -> Bool))"))
  let t1585 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t1086), t1089), t1091), t1092), t1093), t1094), t1098), t1108), t1112), t1127), t1131), t1134), t1138), t1146), t1147), t1151), t1155), t1159), t1187), t1191), t1197), t1201), t1216), t1217), t1221), t1228), t1232), t1235), t1239), t1241), t1245), t1277), t1281), t1355), t1359), t1367), t1371), t1376), t1377), t1378), @tactics.conj_tac), t1379), @tactics.conj_tac), @list.List([@tactics.all_tac, @calc_rat.asm_real_arith_tac])), t1380), t1381), t1382), @tactics.strip_tac), t1383), @tactics.disch_tac), t1387), t1390), t1394), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t1398), t1399), t1403), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t1407), t1420), t1424), t1456), t1460), t1549), t1553), t1555), t1556), t1563), t1564), t1571), t1572), t1584), @calc_rat.real_arith_tac)
  extract_positive_subset_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ mu : ((A) -> Bool) -> Real, ∀ A : (A) -> Bool, signed_measure(p, mu) && IN(A, prob_events(p)) && real_of_num(0) < mu(A) → (∃ B : (A) -> Bool, IN(B, prob_events(p)) && SUBSET(B, A) && positive_set(p, mu, B) && real_of_num(0) < mu(B))"), t1585))
}

///|
let extract_positive_subset_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EXTRACT_POSITIVE_SUBSET")

///|
/// `EXTRACT_POSITIVE_SUBSET`
pub fn extract_positive_subset() -> @kernel.Thm {
  extract_positive_subset_c.get()
}

///|
/// SUP_POSITIVE_MEASURE_BOUNDED
fn step_76() -> Unit raise {
  let t1647 = @tactics.undisch_tac(@term_syntax.parse_term("(mu : ((A) -> Bool) -> Real)((P : (A) -> Bool)) <= real_of_num((N : Num))"))
  let t1643 = @term_syntax.parse_term("(N : Num)")
  let t1646 = @tactics.first_x_assum(fn(x1645 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1640 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1641 = @tactics.mp_tac(x1640)
      fn(x1642 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1641(x1642)
      }
    })(((x1644 : @kernel.Thm) => @bool.spec(t1643, x1644))(x1645))
  })
  let t1637 = @term_syntax.parse_term("(N : Num)")
  let t1639 = @tactics.disch_then((x1638 : @kernel.Thm) => @tactics.x_choose_tac(t1637, x1638))
  let t1636 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(mu : ((A) -> Bool) -> Real)((P : (A) -> Bool))"), @real.real_arch_simple()))
  let t1633 = @meson.asm_meson_tac(@list.List([]))
  let t1634 = @list.List([@meson.asm_meson_tac(@list.List([])), t1633])
  let t1632 = @tactics.exists_tac(@term_syntax.parse_term("(mu : ((A) -> Bool) -> Real)((E : (Num, A) -> Bool)((n : Num)))"))
  let t1635 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@realarith.real_lte_trans())), t1632), @tactics.conj_tac), t1634), @tactics.all_tac])
  let t1631 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, real_of_num(n) < (mu : ((A) -> Bool) -> Real)((P : (A) -> Bool))"), fn(x1628 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1629 = @tactics.assume_tac(x1628)
    fn(x1630 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1629(x1630)
    }
  })
  let t1623 = @meson.meson_tac(@list.List([]))
  let t1622 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.unions_gspec(), @sets.in_univ(), @sets.in_elim_thm()]))
  let t1624 = @tactics.then_tac(@tactics.then_tac(@simp.expand_tac("P"), t1622), t1623)
  let t1625 = @list.List([@meson.asm_meson_tac(@list.List([positive_set()])), t1624])
  let t1626 = @list.List([@tactics.thenl(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @tactics.conj_tac), t1625), @calc_rat.real_arith_tac])
  let t1619 = @term_syntax.parse_term("(E : (Num, A) -> Bool)((n : Num))")
  let t1620 = @term_syntax.parse_term("(P : (A) -> Bool)")
  let t1621 = @term_syntax.parse_term("(mu : ((A) -> Bool) -> Real)")
  let t1627 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t1621, t1620, t1619]), positive_set_monotone()))), @tactics.ants_tac), t1626), @tactics.all_tac])
  let t1618 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, (mu : ((A) -> Bool) -> Real)((E : (Num, A) -> Bool)(n)) <= mu((P : (A) -> Bool))"), fn(x1615 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1616 = @tactics.assume_tac(x1615)
    fn(x1617 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1616(x1617)
    }
  })
  let t1613 = @meson.asm_meson_tac(@list.List([]))
  let t1612 = @tactics.match_mp_tac(positive_set_countable_union())
  let t1614 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("P"), t1612), t1613), @tactics.all_tac])
  let t1611 = @tactics.subgoal_then(@term_syntax.parse_term("positive_set((p : Prob_space[A]), (mu : ((A) -> Bool) -> Real), (P : (A) -> Bool))"), fn(x1608 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1609 = @tactics.assume_tac(x1608)
    fn(x1610 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1609(x1610)
    }
  })
  let t1607 = @simp.abbrev_tac(@term_syntax.parse_term("(P : (A) -> Bool) == UNIONS({(E : (Num, A) -> Bool)((n : Num)) | IN(n, UNIV)})"))
  let t1604 = @term_syntax.parse_term("(E : (Num, A) -> Bool)")
  let t1606 = @tactics.disch_then((x1605 : @kernel.Thm) => @tactics.x_choose_tac(t1604, x1605))
  let t1601 = @simp.rewrite_rule(@list.List([@class.skolem_thm()]))
  let t1603 = @tactics.first_x_assum(fn(x1602 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1598 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1599 = @tactics.mp_tac(x1598)
      fn(x1600 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1599(x1600)
      }
    })(t1601(x1602))
  })
  let t1597 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t1596 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, ∃ E : (A) -> Bool, positive_set((p : Prob_space[A]), (mu : ((A) -> Bool) -> Real), E) && real_of_num(n) < mu(E)"), fn(x1593 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1594 = @tactics.assume_tac(x1593)
    fn(x1595 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1594(x1595)
    }
  })
  let t1590 = @simp.rewrite_rule(@list.List([@class.not_exists_thm(), @class.not_forall_thm(), @class.not_imp(), @real.real_not_le()]))
  let t1592 = @tactics.first_x_assum(fn(x1591 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1587 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1588 = @tactics.mp_tac(x1587)
      fn(x1589 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1588(x1589)
      }
    })(t1590(x1591))
  })
  let t1586 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(!(p : Bool) → false) → p")))
  let t1648 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1586), @tactics.disch_tac), t1592), @tactics.disch_tac), t1596), t1597), t1603), t1606), t1607), t1611), t1614), t1618), t1627), t1631), t1635), t1636), t1639), t1646), t1647), @calc_rat.real_arith_tac)
  sup_positive_measure_bounded_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ mu : ((A) -> Bool) -> Real, signed_measure(p, mu) → (∃ B : Real, ∀ E : (A) -> Bool, positive_set(p, mu, E) → mu(E) <= B)"), t1648))
}

///|
let sup_positive_measure_bounded_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SUP_POSITIVE_MEASURE_BOUNDED")

///|
/// `SUP_POSITIVE_MEASURE_BOUNDED`
pub fn sup_positive_measure_bounded() -> @kernel.Thm {
  sup_positive_measure_bounded_c.get()
}

///|
/// HAHN_DECOMPOSITION
fn step_77() -> Unit raise {
  let t1847 = @sets.set_tac(@list.List([]))
  let t1848 = @list.List([@meson.asm_meson_tac(@list.List([prob_event_subset()])), t1847])
  let t1849 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("SUBSET((P : (A) -> Bool), prob_carrier((p : Prob_space[A])))"), fn(x1844 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1845 = @tactics.mp_tac(x1844)
    fn(x1846 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1845(x1846)
    }
  }), t1848)
  let t1843 = @sets.set_tac(@list.List([]))
  let t1850 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.disjoint()])), t1843)
  let t1840 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) < (mu : ((A) -> Bool) -> Real)((Q : (A) -> Bool))"))
  let t1839 = @tactics.undisch_tac(@term_syntax.parse_term("(mu : ((A) -> Bool) -> Real)((P : (A) -> Bool)) == (s : Real)"))
  let t1841 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("(mu : ((A) -> Bool) -> Real)(UNION((P : (A) -> Bool), (Q : (A) -> Bool))) == mu(P) + mu(Q)")), t1839), t1840), @calc_rat.real_arith_tac)
  let t1838 = @simp.asm_rewrite_tac(@list.List([]))
  let t1842 = @list.List([@tactics.then_tac(@tactics.first_x_assum(fn(x1837 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(((x1836 : @kernel.Thm) => @lib.check(fn(x1833 : @kernel.Thm) -> Bool raise {
      let th_1 = x1833
      @lib.can((x1835 : @kernel.Term) => @basics.find_term(fn(x1834 : @kernel.Term) -> Bool raise {
        let t = x1834
        (@kernel.is_var(t) && (@kernel.dest_var(t).0 == "s"))
      }, x1835), @kernel.concl(th_1))
    }, x1836))(x1837))
  }), t1838), t1841])
  let t1832 = @tactics.subgoal_then(@term_syntax.parse_term("(mu : ((A) -> Bool) -> Real)(UNION((P : (A) -> Bool), (Q : (A) -> Bool))) <= (s : Real)"), fn(x1829 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1830 = @tactics.mp_tac(x1829)
    fn(x1831 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1830(x1831)
    }
  })
  let t1827 = @meson.asm_meson_tac(@list.List([positive_set()]))
  let t1828 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(signed_measure_finitely_additive()), t1827), @tactics.all_tac])
  let t1826 = @tactics.subgoal_then(@term_syntax.parse_term("(mu : ((A) -> Bool) -> Real)(UNION((P : (A) -> Bool), (Q : (A) -> Bool))) == mu(P) + mu(Q)"), fn(x1823 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1824 = @tactics.assume_tac(x1823)
    fn(x1825 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1824(x1825)
    }
  })
  let t1821 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t1822 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.disjoint(), @sets.extension(), @sets.in_inter(), @sets.not_in_empty()])), t1821), @tactics.all_tac])
  let t1820 = @tactics.subgoal_then(@term_syntax.parse_term("DISJOINT((P : (A) -> Bool), (Q : (A) -> Bool))"), fn(x1817 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1818 = @tactics.assume_tac(x1817)
    fn(x1819 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1818(x1819)
    }
  })
  let t1815 = @simp.asm_rewrite_tac(@list.List([]))
  let t1816 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(positive_set_union()), t1815), @tactics.all_tac])
  let t1814 = @tactics.subgoal_then(@term_syntax.parse_term("positive_set((p : Prob_space[A]), (mu : ((A) -> Bool) -> Real), UNION((P : (A) -> Bool), (Q : (A) -> Bool)))"), fn(x1811 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1812 = @tactics.assume_tac(x1811)
    fn(x1813 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1812(x1813)
    }
  })
  let t1810 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(Q : (A) -> Bool)"))(@tactics.strip_assume_tac))
  let t1809 = @simp.asm_rewrite_tac(@list.List([]))
  let t1806 = @term_syntax.parse_term("(B : (A) -> Bool)")
  let t1807 = @term_syntax.parse_term("(mu : ((A) -> Bool) -> Real)")
  let t1808 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t1807, t1806]), extract_positive_subset()))
  let t1805 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) <= real_of_num(0)) == !(real_of_num(0) < x)"))]))
  let t1804 = @tactics.x_gen_tac(@term_syntax.parse_term("(B : (A) -> Bool)"))
  let t1803 = @list.List([@simp.asm_simp_tac(@list.List([prob_compl_in_events()])), @tactics.all_tac])
  let t1851 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([negative_set()])), @tactics.conj_tac), t1803), t1804), @tactics.strip_tac), t1805), @tactics.disch_tac), t1808), t1809), t1810), t1814), t1816), t1820), t1822), t1826), t1828), t1832), t1842), t1850, t1849])
  let t1802 = @tactics.repeat_tac(@tactics.conj_tac)
  let t1801 = @list.List([@meson.asm_meson_tac(@list.List([positive_set()])), @tactics.all_tac])
  let t1800 = @tactics.subgoal_then(@term_syntax.parse_term("IN((P : (A) -> Bool), prob_events((p : Prob_space[A])))"), fn(x1797 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1798 = @tactics.assume_tac(x1797)
    fn(x1799 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1798(x1799)
    }
  })
  let t1796 = @simp.asm_rewrite_tac(@list.List([]))
  let t1795 = @tactics.exists_tac(@term_syntax.parse_term("DIFF(prob_carrier((p : Prob_space[A])), (P : (A) -> Bool))"))
  let t1794 = @tactics.exists_tac(@term_syntax.parse_term("(P : (A) -> Bool)"))
  let t1792 = @tactics.undisch_tac(@term_syntax.parse_term("inv(real_of_num((N : Num))) < (s : Real) - (mu : ((A) -> Bool) -> Real)((P : (A) -> Bool))"))
  let t1791 = @tactics.undisch_tac(@term_syntax.parse_term("inv(real_of_num((N : Num) + 1)) <= inv(real_of_num(N))"))
  let t1790 = @tactics.undisch_tac(@term_syntax.parse_term("(s : Real) - inv(real_of_num((N : Num) + 1)) < (mu : ((A) -> Bool) -> Real)((E : (Num, A) -> Bool)(N))"))
  let t1786 = @term_syntax.parse_term("(N : Num)")
  let t1789 = @tactics.first_x_assum(fn(x1788 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1783 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1784 = @tactics.mp_tac(x1783)
      fn(x1785 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1784(x1785)
      }
    })(((x1787 : @kernel.Thm) => @bool.spec(t1786, x1787))(x1788))
  })
  let t1782 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t1781 = @tactics.subgoal_then(@term_syntax.parse_term("(s : Real) - inv(real_of_num((N : Num) + 1)) < (mu : ((A) -> Bool) -> Real)((E : (Num, A) -> Bool)(N))"), fn(x1778 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1779 = @tactics.assume_tac(x1778)
    fn(x1780 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1779(x1780)
    }
  })
  let t1776 = @tactics.undisch_tac(@term_syntax.parse_term("!((N : Num) == 0)"))
  let t1775 = @simp.rewrite_tac(@list.List([@real.real_of_num_lt(), @realax.real_of_num_le()]))
  let t1777 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.real_le_inv2()), t1775), t1776), @int.arith_tac), @tactics.all_tac])
  let t1774 = @tactics.subgoal_then(@term_syntax.parse_term("inv(real_of_num((N : Num) + 1)) <= inv(real_of_num(N))"), fn(x1771 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1772 = @tactics.assume_tac(x1771)
    fn(x1773 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1772(x1773)
    }
  })
  let t1770 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(N : Num)"))(@tactics.strip_assume_tac))
  let t1769 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("(mu : ((A) -> Bool) -> Real)((P : (A) -> Bool)) < (s : Real)")), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1768 = @tactics.mp_tac(@bool.eq_imp_rule(@bool.spec(@term_syntax.parse_term("(s : Real) - (mu : ((A) -> Bool) -> Real)((P : (A) -> Bool))"), @real.real_arch_inv())).0)
  let t1763 = @meson.meson_tac(@list.List([]))
  let t1762 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.unions_gspec(), @sets.in_univ(), @sets.in_elim_thm()]))
  let t1764 = @tactics.then_tac(@tactics.then_tac(@simp.expand_tac("P"), t1762), t1763)
  let t1765 = @list.List([@meson.asm_meson_tac(@list.List([positive_set()])), t1764])
  let t1766 = @list.List([@tactics.thenl(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @tactics.conj_tac), t1765), @calc_rat.real_arith_tac])
  let t1759 = @term_syntax.parse_term("(E : (Num, A) -> Bool)((n : Num))")
  let t1760 = @term_syntax.parse_term("(P : (A) -> Bool)")
  let t1761 = @term_syntax.parse_term("(mu : ((A) -> Bool) -> Real)")
  let t1767 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t1761, t1760, t1759]), positive_set_monotone()))), @tactics.ants_tac), t1766), @tactics.all_tac])
  let t1758 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, (mu : ((A) -> Bool) -> Real)((E : (Num, A) -> Bool)(n)) <= mu((P : (A) -> Bool))"), fn(x1755 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1756 = @tactics.assume_tac(x1755)
    fn(x1757 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1756(x1757)
    }
  })
  let t1754 = @simp.rewrite_tac(@list.List([@equal.gsym(@realarith.real_not_lt())]))
  let t1752 = @simp.asm_rewrite_tac(@list.List([]))
  let t1753 = @list.List([@tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), t1752), @tactics.all_tac])
  let t1793 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= (b : Real) && b <= a → a == b"))), @tactics.conj_tac), t1753), t1754), @tactics.disch_tac), t1758), t1767), t1768), @tactics.ants_tac), t1769), t1770), t1774), t1777), t1781), t1782), t1789), t1790), t1791), t1792), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1751 = @tactics.subgoal_then(@term_syntax.parse_term("(mu : ((A) -> Bool) -> Real)((P : (A) -> Bool)) == (s : Real)"), fn(x1748 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1749 = @tactics.assume_tac(x1748)
    fn(x1750 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1749(x1750)
    }
  })
  let t1746 = @simp.asm_rewrite_tac(@list.List([]))
  let t1745 = @tactics.match_mp_tac(positive_set_countable_union())
  let t1744 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t1743 = @tactics.subgoal_then(@term_syntax.parse_term("UNIONS({(E : (Num, A) -> Bool)((n : Num)) | IN(n, UNIV)}) == UNIONS({(Pn : (Num, A) -> Bool)((n : Num)) | IN(n, UNIV)})"), fn(x1740 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1741 = @tactics.subst1_tac(x1740)
    fn(x1742 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1741(x1742)
    }
  })
  let t1747 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.expand_tac("P"), t1743), t1744), t1745), t1746), @tactics.all_tac])
  let t1739 = @tactics.subgoal_then(@term_syntax.parse_term("positive_set((p : Prob_space[A]), (mu : ((A) -> Bool) -> Real), (P : (A) -> Bool))"), fn(x1736 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1737 = @tactics.assume_tac(x1736)
    fn(x1738 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1737(x1738)
    }
  })
  let t1735 = @simp.abbrev_tac(@term_syntax.parse_term("(P : (A) -> Bool) == UNIONS({(E : (Num, A) -> Bool)((n : Num)) | IN(n, UNIV)})"))
  let t1733 = @meson.meson_tac(@list.List([@arith.le_refl(), @arith.le_0()]))
  let t1732 = @simp.rewrite_tac(@list.List([@sets.in_unions(), @sets.in_image(), @iterate.in_numseg()]))
  let t1731 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t1730 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t1729 = @simp.gen_rewrite_tac(fn(x1728 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1728
  }, @list.List([@sets.extension()]))
  let t1727 = @simp.rewrite_tac(@list.List([@sets.unions_gspec(), @sets.in_univ()]))
  let t1734 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("Pn"), t1727), t1729), t1730), t1731), t1732), t1733), @tactics.all_tac])
  let t1726 = @tactics.subgoal_then(@term_syntax.parse_term("UNIONS({(Pn : (Num, A) -> Bool)((n : Num)) | IN(n, UNIV)}) == UNIONS({(E : (Num, A) -> Bool)((n : Num)) | IN(n, UNIV)})"), fn(x1723 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1724 = @tactics.assume_tac(x1723)
    fn(x1725 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1724(x1725)
    }
  })
  let t1721 = @meson.asm_meson_tac(@list.List([]))
  let t1719 = @simp.rewrite_tac(@list.List([]))
  let t1720 = @list.List([@tactics.then_tac(@simp.expand_tac("Pn"), t1719), @tactics.all_tac])
  let t1718 = @tactics.subgoal_then(@term_syntax.parse_term("UNIONS(IMAGE((E : (Num, A) -> Bool), op_dot_dot(0, (n : Num)))) == (Pn : (Num, A) -> Bool)(n)"), fn(x1715 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1716 = @tactics.subst1_tac(x1715)
    fn(x1717 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1716(x1717)
    }
  })
  let t1714 = @tactics.match_mp_tac(positive_set_union())
  let t1713 = @simp.rewrite_tac(@list.List([@sets.image_clauses(), @sets.unions_insert()]))
  let t1712 = @simp.simp_tac(@list.List([@iterate.numseg_clauses(), @arith.le_0()]))
  let t1711 = @simp.expand_tac("Pn")
  let t1710 = @meson.asm_meson_tac(@list.List([]))
  let t1709 = @simp.rewrite_tac(@list.List([@sets.unions_1()]))
  let t1708 = @simp.rewrite_tac(@list.List([@iterate.numseg_sing(), @sets.image_clauses()]))
  let t1722 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@nums.induct_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("Pn"), t1708), t1709), t1710), @tactics.all_tac])), t1711), t1712), t1713), t1714), t1718), t1720), t1721), @tactics.all_tac])
  let t1707 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, positive_set((p : Prob_space[A]), (mu : ((A) -> Bool) -> Real), (Pn : (Num, A) -> Bool)(n))"), fn(x1704 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1705 = @tactics.assume_tac(x1704)
    fn(x1706 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1705(x1706)
    }
  })
  let t1703 = @simp.abbrev_tac(@term_syntax.parse_term("(Pn : (Num, A) -> Bool) == ((n : Num) => UNIONS(IMAGE((E : (Num, A) -> Bool), op_dot_dot(0, n))))"))
  let t1702 = @tactics.x_gen_tac(@term_syntax.parse_term("(E : (Num, A) -> Bool)"))
  let t1701 = @simp.rewrite_tac(@list.List([@class.skolem_thm(), @theorems.left_imp_exists_thm()]))
  let t1699 = @meson.asm_meson_tac(@list.List([]))
  let t1698 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t1696 = @simp.rewrite_tac(@list.List([@real.real_of_num_lt()]))
  let t1695 = @tactics.match_mp_tac(@real.real_lt_inv())
  let t1694 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((s : Real) - (x : Real) < s) == (real_of_num(0) < x)"))]))
  let t1697 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("(s : Real) - inv(real_of_num((n : Num) + 1)) < s"), fn(x1692 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1692
    @simp.rewrite_tac(@list.List([th]))
  }), t1694), t1695), t1696), @int.arith_tac), @tactics.all_tac])
  let t1691 = @simp.asm_rewrite_tac(@list.List([]))
  let t1690 = @term_syntax.parse_term("(s : Real) - inv(real_of_num((n : Num) + 1))")
  let t1700 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("{(mu : ((A) -> Bool) -> Real)(E) | E : (A) -> Bool | positive_set((p : Prob_space[A]), mu, E)}"), t1690]), @sets.sup_approach()))), t1691), @tactics.ants_tac), t1697), t1698), t1699), @tactics.all_tac])
  let t1689 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, ∃ E : (A) -> Bool, positive_set((p : Prob_space[A]), (mu : ((A) -> Bool) -> Real), E) && (s : Real) - inv(real_of_num(n + 1)) < mu(E)"), fn(x1686 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1687 = @tactics.mp_tac(x1686)
    fn(x1688 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1687(x1688)
    }
  })
  let t1685 = @list.List([@meson.asm_meson_tac(@list.List([positive_set_empty(), signed_measure_empty(), @realax.real_le_trans(), @realax.real_le_refl()])), @tactics.all_tac])
  let t1684 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (s : Real)"), fn(x1681 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1682 = @tactics.assume_tac(x1681)
    fn(x1683 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1682(x1683)
    }
  })
  let t1677 = @meson.asm_meson_tac(@list.List([]))
  let t1678 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_elim_thm()])), t1677)
  let t1679 = @list.List([@meson.asm_meson_tac(@list.List([@sets.in_elim_thm()])), t1678])
  let t1676 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.right_imp_forall_thm()]))(@sets.element_le_sup()))
  let t1675 = @simp.expand_tac("s")
  let t1680 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t1675), t1676), @tactics.conj_tac), t1679), @tactics.all_tac])
  let t1674 = @tactics.subgoal_then(@term_syntax.parse_term("∀ E : (A) -> Bool, positive_set((p : Prob_space[A]), (mu : ((A) -> Bool) -> Real), E) → mu(E) <= (s : Real)"), fn(x1671 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1672 = @tactics.assume_tac(x1671)
    fn(x1673 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1672(x1673)
    }
  })
  let t1669 = @meson.asm_meson_tac(@list.List([]))
  let t1668 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t1667 = @tactics.exists_tac(@term_syntax.parse_term("(B : Real)"))
  let t1664 = @term_syntax.parse_term("(B : Real)")
  let t1666 = @tactics.disch_then((x1665 : @kernel.Thm) => @tactics.x_choose_tac(t1664, x1665))
  let t1663 = @simp.asm_rewrite_tac(@list.List([]))
  let t1662 = @term_syntax.parse_term("(mu : ((A) -> Bool) -> Real)")
  let t1670 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t1662]), sup_positive_measure_bounded())), t1663), t1666), t1667), t1668), t1669), @tactics.all_tac])
  let t1661 = @tactics.subgoal_then(@term_syntax.parse_term("∃ B : Real, ∀ x : Real, IN(x, {(mu : ((A) -> Bool) -> Real)(E) | E : (A) -> Bool | positive_set((p : Prob_space[A]), mu, E)}) → x <= B"), fn(x1658 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1659 = @tactics.assume_tac(x1658)
    fn(x1660 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1659(x1660)
    }
  })
  let t1656 = @meson.asm_meson_tac(@list.List([positive_set_empty(), signed_measure_empty()]))
  let t1655 = @tactics.exists_tac(@term_syntax.parse_term("({} : (A) -> Bool)"))
  let t1654 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(0)"))
  let t1657 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@sets.member_not_empty()), @sets.in_elim_thm()])), t1654), t1655), t1656), @tactics.all_tac])
  let t1653 = @tactics.subgoal_then(@term_syntax.parse_term("!({(mu : ((A) -> Bool) -> Real)(E) | E : (A) -> Bool | positive_set((p : Prob_space[A]), mu, E)} == {})"), fn(x1650 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1651 = @tactics.assume_tac(x1650)
    fn(x1652 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1651(x1652)
    }
  })
  let t1649 = @simp.abbrev_tac(@term_syntax.parse_term("(s : Real) == sup({(mu : ((A) -> Bool) -> Real)(E) | E : (A) -> Bool | positive_set((p : Prob_space[A]), mu, E)})"))
  let t1852 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1649), t1653), t1657), t1661), t1670), t1674), t1680), t1684), t1685), t1689), t1700), t1701), t1702), @tactics.disch_tac), t1703), t1707), t1722), t1726), t1734), t1735), t1739), t1747), t1751), t1793), t1794), t1795), t1796), t1800), t1801), t1802), t1851)
  hahn_decomposition_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ mu : ((A) -> Bool) -> Real, signed_measure(p, mu) → (∃ P : (A) -> Bool, ∃ N : (A) -> Bool, positive_set(p, mu, P) && negative_set(p, mu, N) && DISJOINT(P, N) && UNION(P, N) == prob_carrier(p))"), t1852))
}

///|
let hahn_decomposition_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("HAHN_DECOMPOSITION")

///|
/// `HAHN_DECOMPOSITION`
pub fn hahn_decomposition() -> @kernel.Thm {
  hahn_decomposition_c.get()
}

///|
/// hahn_pos_set
fn step_78() -> Unit raise {
  hahn_pos_set_c.set(@pair.new_definition(@term_syntax.parse_term("(hahn_pos_set : (Prob_space[A], ((A) -> Bool) -> Real, A) -> Bool)((p : Prob_space[A]), (mu : ((A) -> Bool) -> Real)) == select((P : (A) -> Bool) => positive_set(p, mu, P) && negative_set(p, mu, DIFF(prob_carrier(p), P)) && SUBSET(P, prob_carrier(p)))")))
}

///|
let hahn_pos_set_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("hahn_pos_set")

///|
/// `hahn_pos_set`
pub fn hahn_pos_set() -> @kernel.Thm {
  hahn_pos_set_c.get()
}

///|
/// HAHN_POS_SET_WORKS
fn step_79() -> Unit raise {
  let t1867 = @meson.asm_meson_tac(@list.List([positive_set(), prob_event_subset()]))
  let t1865 = @simp.asm_rewrite_tac(@list.List([]))
  let t1866 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), t1865])
  let t1868 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("DIFF(prob_carrier((p : Prob_space[A])), (P : (A) -> Bool)) == (N : (A) -> Bool)"), fn(x1862 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1863 = @tactics.subst1_tac(x1862)
    fn(x1864 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1863(x1864)
    }
  }), t1866), t1867])
  let t1861 = @simp.asm_rewrite_tac(@list.List([]))
  let t1860 = @tactics.exists_tac(@term_syntax.parse_term("(P : (A) -> Bool)"))
  let t1858 = @tactics.x_choose_then(@term_syntax.parse_term("(N : (A) -> Bool)"))(@tactics.strip_assume_tac)
  let t1859 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(P : (A) -> Bool)"))(t1858))
  let t1857 = @simp.asm_rewrite_tac(@list.List([]))
  let t1855 = @term_syntax.parse_term("(mu : ((A) -> Bool) -> Real)")
  let t1856 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t1855]), hahn_decomposition()))
  let t1854 = @tactics.conv_tac(@class.select_conv)
  let t1853 = @simp.rewrite_tac(@list.List([hahn_pos_set()]))
  let t1869 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), @tactics.disch_tac), t1853), t1854), t1856), t1857), t1859), t1860), t1861), @tactics.conj_tac), t1868)
  hahn_pos_set_works_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ mu : ((A) -> Bool) -> Real, signed_measure(p, mu) → positive_set(p, mu, hahn_pos_set(p, mu)) && negative_set(p, mu, DIFF(prob_carrier(p), hahn_pos_set(p, mu))) && SUBSET(hahn_pos_set(p, mu), prob_carrier(p))"), t1869))
}

///|
let hahn_pos_set_works_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("HAHN_POS_SET_WORKS")

///|
/// `HAHN_POS_SET_WORKS`
pub fn hahn_pos_set_works() -> @kernel.Thm {
  hahn_pos_set_works_c.get()
}

///|
/// jordan_pos
fn step_80() -> Unit raise {
  jordan_pos_c.set(@pair.new_definition(@term_syntax.parse_term("(jordan_pos : (Prob_space[A], ((A) -> Bool) -> Real, (A) -> Bool) -> Real)((p : Prob_space[A]), (mu : ((A) -> Bool) -> Real), (A : (A) -> Bool)) == mu(INTER(A, hahn_pos_set(p, mu)))")))
}

///|
let jordan_pos_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("jordan_pos")

///|
/// `jordan_pos`
pub fn jordan_pos() -> @kernel.Thm {
  jordan_pos_c.get()
}

///|
/// jordan_neg
fn step_81() -> Unit raise {
  jordan_neg_c.set(@pair.new_definition(@term_syntax.parse_term("(jordan_neg : (Prob_space[A], ((A) -> Bool) -> Real, (A) -> Bool) -> Real)((p : Prob_space[A]), (mu : ((A) -> Bool) -> Real), (A : (A) -> Bool)) == -mu(INTER(A, DIFF(prob_carrier(p), hahn_pos_set(p, mu))))")))
}

///|
let jordan_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("jordan_neg")

///|
/// `jordan_neg`
pub fn jordan_neg() -> @kernel.Thm {
  jordan_neg_c.get()
}

///|
/// JORDAN_POS_NONNEG
fn step_82() -> Unit raise {
  let t1877 = @sets.set_tac(@list.List([]))
  let t1876 = @simp.asm_simp_tac(@list.List([prob_inter_in_events()]))
  let t1875 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1874 = @simp.rewrite_tac(@list.List([positive_set()]))
  let t1873 = @simp.asm_rewrite_tac(@list.List([]))
  let t1871 = @term_syntax.parse_term("(mu : ((A) -> Bool) -> Real)")
  let t1872 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t1871]), hahn_pos_set_works()))
  let t1870 = @simp.rewrite_tac(@list.List([jordan_pos()]))
  let t1878 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1870), t1872), t1873), t1874), @tactics.strip_tac), t1875), t1876), t1877)
  jordan_pos_nonneg_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ mu : ((A) -> Bool) -> Real, ∀ A : (A) -> Bool, signed_measure(p, mu) && IN(A, prob_events(p)) → real_of_num(0) <= jordan_pos(p, mu, A)"), t1878))
}

///|
let jordan_pos_nonneg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("JORDAN_POS_NONNEG")

///|
/// `JORDAN_POS_NONNEG`
pub fn jordan_pos_nonneg() -> @kernel.Thm {
  jordan_pos_nonneg_c.get()
}

///|
/// JORDAN_NEG_NONNEG
fn step_83() -> Unit raise {
  let t1887 = @sets.set_tac(@list.List([]))
  let t1886 = @simp.asm_simp_tac(@list.List([prob_inter_in_events(), prob_compl_in_events()]))
  let t1885 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1884 = @simp.rewrite_tac(@list.List([negative_set()]))
  let t1883 = @simp.asm_rewrite_tac(@list.List([]))
  let t1881 = @term_syntax.parse_term("(mu : ((A) -> Bool) -> Real)")
  let t1882 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t1881]), hahn_pos_set_works()))
  let t1880 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) <= -(x : Real)) == (x <= real_of_num(0))"))]))
  let t1879 = @simp.rewrite_tac(@list.List([jordan_neg()]))
  let t1888 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1879), t1880), t1882), t1883), t1884), @tactics.strip_tac), t1885), t1886), t1887)
  jordan_neg_nonneg_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ mu : ((A) -> Bool) -> Real, ∀ A : (A) -> Bool, signed_measure(p, mu) && IN(A, prob_events(p)) → real_of_num(0) <= jordan_neg(p, mu, A)"), t1888))
}

///|
let jordan_neg_nonneg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("JORDAN_NEG_NONNEG")

///|
/// `JORDAN_NEG_NONNEG`
pub fn jordan_neg_nonneg() -> @kernel.Thm {
  jordan_neg_nonneg_c.get()
}

///|
/// JORDAN_DECOMPOSITION
fn step_84() -> Unit raise {
  let t1918 = @sets.set_tac(@list.List([]))
  let t1919 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.disjoint()])), t1918)
  let t1917 = @simp.asm_rewrite_tac(@list.List([]))
  let t1920 = @tactics.then_tac(@tactics.match_mp_tac(prob_inter_in_events()), t1917)
  let t1916 = @simp.asm_rewrite_tac(@list.List([]))
  let t1921 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(prob_inter_in_events()), t1916), t1920, t1919])
  let t1915 = @tactics.repeat_tac(@tactics.conj_tac)
  let t1914 = @simp.asm_rewrite_tac(@list.List([]))
  let t1913 = @tactics.match_mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])")]), signed_measure_finitely_additive()))
  let t1910 = @sets.set_tac(@list.List([]))
  let t1911 = @list.List([@meson.asm_meson_tac(@list.List([prob_event_subset()])), t1910])
  let t1912 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("SUBSET((A : (A) -> Bool), prob_carrier((p : Prob_space[A])))"), fn(x1907 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1908 = @tactics.mp_tac(x1907)
    fn(x1909 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1908(x1909)
    }
  }), t1911), @tactics.all_tac])
  let t1906 = @tactics.subgoal_then(@term_syntax.parse_term("(A : (A) -> Bool) == UNION(INTER(A, (P : (A) -> Bool)), INTER(A, DIFF(prob_carrier((p : Prob_space[A])), P)))"), fn(x1904 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1904
    @tactics.conv_tac(@equal.land_conv(@simp.once_rewrite_conv(@list.List([th]))))
  })
  let t1903 = @list.List([@meson.asm_meson_tac(@list.List([negative_set()])), @tactics.all_tac])
  let t1902 = @tactics.subgoal_then(@term_syntax.parse_term("IN(DIFF(prob_carrier((p : Prob_space[A])), (P : (A) -> Bool)), prob_events(p))"), fn(x1899 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1900 = @tactics.assume_tac(x1899)
    fn(x1901 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1900(x1901)
    }
  })
  let t1898 = @list.List([@meson.asm_meson_tac(@list.List([positive_set()])), @tactics.all_tac])
  let t1897 = @tactics.subgoal_then(@term_syntax.parse_term("IN((P : (A) -> Bool), prob_events((p : Prob_space[A])))"), fn(x1894 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1895 = @tactics.assume_tac(x1894)
    fn(x1896 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1895(x1896)
    }
  })
  let t1893 = @simp.abbrev_tac(@term_syntax.parse_term("(P : (A) -> Bool) == hahn_pos_set((p : Prob_space[A]), (mu : ((A) -> Bool) -> Real))"))
  let t1892 = @simp.asm_rewrite_tac(@list.List([]))
  let t1890 = @term_syntax.parse_term("(mu : ((A) -> Bool) -> Real)")
  let t1891 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t1890]), hahn_pos_set_works()))
  let t1889 = @simp.rewrite_tac(@list.List([jordan_pos(), jordan_neg(), @real.real_sub_rneg()]))
  let t1922 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1889), t1891), t1892), t1893), @tactics.strip_tac), t1897), t1898), t1902), t1903), t1906), t1912), t1913), t1914), t1915), t1921)
  jordan_decomposition_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ mu : ((A) -> Bool) -> Real, ∀ A : (A) -> Bool, signed_measure(p, mu) && IN(A, prob_events(p)) → mu(A) == jordan_pos(p, mu, A) - jordan_neg(p, mu, A)"), t1922))
}

///|
let jordan_decomposition_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("JORDAN_DECOMPOSITION")

///|
/// `JORDAN_DECOMPOSITION`
pub fn jordan_decomposition() -> @kernel.Thm {
  jordan_decomposition_c.get()
}

///|
/// absolutely_continuous
fn step_85() -> Unit raise {
  absolutely_continuous_c.set(@pair.new_definition(@term_syntax.parse_term("(absolutely_continuous : (Prob_space[A], ((A) -> Bool) -> Real) -> Bool)((p : Prob_space[A]), (mu : ((A) -> Bool) -> Real)) == (signed_measure(p, mu) && (∀ A : (A) -> Bool, IN(A, prob_events(p)) && prob(p, A) == real_of_num(0) → mu(A) == real_of_num(0)))")))
}

///|
let absolutely_continuous_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("absolutely_continuous")

///|
/// `absolutely_continuous`
pub fn absolutely_continuous() -> @kernel.Thm {
  absolutely_continuous_c.get()
}

///|
/// ABSOLUTELY_CONTINUOUS_SUBSET
fn step_86() -> Unit raise {
  let t1937 = @tactics.undisch_tac(@term_syntax.parse_term("prob((p : Prob_space[A]), (A : (A) -> Bool)) == real_of_num(0)"))
  let t1935 = @simp.asm_rewrite_tac(@list.List([]))
  let t1936 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(prob_mono()), t1935), @tactics.all_tac])
  let t1934 = @tactics.subgoal_then(@term_syntax.parse_term("prob((p : Prob_space[A]), (B : (A) -> Bool)) <= prob(p, (A : (A) -> Bool))"), fn(x1931 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1932 = @tactics.mp_tac(x1931)
    fn(x1933 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1932(x1933)
    }
  })
  let t1930 = @list.List([@meson.asm_meson_tac(@list.List([prob_positive()])), @tactics.all_tac])
  let t1929 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= prob((p : Prob_space[A]), (B : (A) -> Bool))"), fn(x1926 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1927 = @tactics.mp_tac(x1926)
    fn(x1928 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1927(x1928)
    }
  })
  let t1925 = @simp.asm_rewrite_tac(@list.List([]))
  let t1924 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1923 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1938 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([absolutely_continuous()])), t1923), t1924), t1925), t1929), t1930), t1934), t1936), t1937), @calc_rat.real_arith_tac)
  absolutely_continuous_subset_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ mu : ((A) -> Bool) -> Real, ∀ A : (A) -> Bool, absolutely_continuous(p, mu) && IN(A, prob_events(p)) && prob(p, A) == real_of_num(0) → (∀ B : (A) -> Bool, IN(B, prob_events(p)) && SUBSET(B, A) → mu(B) == real_of_num(0))"), t1938))
}

///|
let absolutely_continuous_subset_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ABSOLUTELY_CONTINUOUS_SUBSET")

///|
/// `ABSOLUTELY_CONTINUOUS_SUBSET`
pub fn absolutely_continuous_subset() -> @kernel.Thm {
  absolutely_continuous_subset_c.get()
}

///|
/// ABSOLUTELY_CONTINUOUS_JORDAN
fn step_87() -> Unit raise {
  let t1991 = @tactics.undisch_tac(@term_syntax.parse_term("prob((p : Prob_space[A]), (A : (A) -> Bool)) == real_of_num(0)"))
  let t1989 = @sets.set_tac(@list.List([]))
  let t1988 = @simp.asm_rewrite_tac(@list.List([]))
  let t1990 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(prob_mono()), t1988), t1989), @tactics.all_tac])
  let t1987 = @tactics.subgoal_then(@term_syntax.parse_term("prob((p : Prob_space[A]), INTER((A : (A) -> Bool), DIFF(prob_carrier(p), hahn_pos_set(p, (mu : ((A) -> Bool) -> Real))))) <= prob(p, A)"), fn(x1984 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1985 = @tactics.mp_tac(x1984)
    fn(x1986 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1985(x1986)
    }
  })
  let t1983 = @list.List([@meson.asm_meson_tac(@list.List([prob_positive()])), @tactics.all_tac])
  let t1982 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= prob((p : Prob_space[A]), INTER((A : (A) -> Bool), DIFF(prob_carrier(p), hahn_pos_set(p, (mu : ((A) -> Bool) -> Real)))))"), fn(x1979 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1980 = @tactics.mp_tac(x1979)
    fn(x1981 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1980(x1981)
    }
  })
  let t1978 = @list.List([@simp.asm_rewrite_tac(@list.List([])), @tactics.all_tac])
  let t1976 = @meson.asm_meson_tac(@list.List([negative_set()]))
  let t1977 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(prob_inter_in_events()), t1976), @tactics.all_tac])
  let t1975 = @tactics.subgoal_then(@term_syntax.parse_term("IN(INTER((A : (A) -> Bool), DIFF(prob_carrier((p : Prob_space[A])), hahn_pos_set(p, (mu : ((A) -> Bool) -> Real)))), prob_events(p))"), fn(x1972 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1973 = @tactics.assume_tac(x1972)
    fn(x1974 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1973(x1974)
    }
  })
  let t1971 = @simp.asm_rewrite_tac(@list.List([]))
  let t1969 = @term_syntax.parse_term("(mu : ((A) -> Bool) -> Real)")
  let t1970 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t1969]), hahn_pos_set_works()))
  let t1968 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1967 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-(x : Real) == real_of_num(0)) == (x == real_of_num(0))"))]))
  let t1992 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([jordan_neg()])), t1967), t1968), t1970), t1971), @tactics.strip_tac), t1975), t1977), @tactics.conj_tac), t1978), t1982), t1983), t1987), t1990), t1991), @calc_rat.real_arith_tac)
  let t1966 = @tactics.undisch_tac(@term_syntax.parse_term("prob((p : Prob_space[A]), (A : (A) -> Bool)) == real_of_num(0)"))
  let t1964 = @sets.set_tac(@list.List([]))
  let t1963 = @simp.asm_rewrite_tac(@list.List([]))
  let t1965 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(prob_mono()), t1963), t1964), @tactics.all_tac])
  let t1962 = @tactics.subgoal_then(@term_syntax.parse_term("prob((p : Prob_space[A]), INTER((A : (A) -> Bool), hahn_pos_set(p, (mu : ((A) -> Bool) -> Real)))) <= prob(p, A)"), fn(x1959 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1960 = @tactics.mp_tac(x1959)
    fn(x1961 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1960(x1961)
    }
  })
  let t1958 = @list.List([@meson.asm_meson_tac(@list.List([prob_positive()])), @tactics.all_tac])
  let t1957 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= prob((p : Prob_space[A]), INTER((A : (A) -> Bool), hahn_pos_set(p, (mu : ((A) -> Bool) -> Real))))"), fn(x1954 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1955 = @tactics.mp_tac(x1954)
    fn(x1956 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1955(x1956)
    }
  })
  let t1953 = @list.List([@simp.asm_rewrite_tac(@list.List([])), @tactics.all_tac])
  let t1951 = @meson.asm_meson_tac(@list.List([positive_set()]))
  let t1952 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(prob_inter_in_events()), t1951), @tactics.all_tac])
  let t1950 = @tactics.subgoal_then(@term_syntax.parse_term("IN(INTER((A : (A) -> Bool), hahn_pos_set((p : Prob_space[A]), (mu : ((A) -> Bool) -> Real))), prob_events(p))"), fn(x1947 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1948 = @tactics.assume_tac(x1947)
    fn(x1949 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1948(x1949)
    }
  })
  let t1946 = @simp.asm_rewrite_tac(@list.List([]))
  let t1944 = @term_syntax.parse_term("(mu : ((A) -> Bool) -> Real)")
  let t1945 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : Prob_space[A])"), t1944]), hahn_pos_set_works()))
  let t1943 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1942 = @tactics.subgoal_then(@term_syntax.parse_term("(mu : ((A) -> Bool) -> Real)(INTER((A : (A) -> Bool), hahn_pos_set((p : Prob_space[A]), mu))) == real_of_num(0)"), fn(x1940 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1940
    @simp.rewrite_tac(@list.List([th]))
  })
  let t1993 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([jordan_pos()])), t1942), t1943), t1945), t1946), @tactics.strip_tac), t1950), t1952), @tactics.conj_tac), t1953), t1957), t1958), t1962), t1965), t1966), @calc_rat.real_arith_tac), t1992])
  let t1939 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1994 = @tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([absolutely_continuous()])), t1939), t1993)
  absolutely_continuous_jordan_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ mu : ((A) -> Bool) -> Real, ∀ A : (A) -> Bool, absolutely_continuous(p, mu) && IN(A, prob_events(p)) && prob(p, A) == real_of_num(0) → jordan_pos(p, mu, A) == real_of_num(0) && jordan_neg(p, mu, A) == real_of_num(0)"), t1994))
}

///|
let absolutely_continuous_jordan_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ABSOLUTELY_CONTINUOUS_JORDAN")

///|
/// `ABSOLUTELY_CONTINUOUS_JORDAN`
pub fn absolutely_continuous_jordan() -> @kernel.Thm {
  absolutely_continuous_jordan_c.get()
}

///|
/// JORDAN_POS_SIGNED_MEASURE
fn step_88() -> Unit raise {
  let t2046 = @simp.rewrite_tac(@list.List([]))
  let t2044 = @sets.set_tac(@list.List([]))
  let t2043 = @simp.asm_rewrite_tac(@list.List([@sets.disjoint()]))
  let t2038 = @term_syntax.parse_term("(j : Num)")
  let t2039 = @list.List([@term_syntax.parse_term("(i : Num)"), t2038])
  let t2042 = @tactics.first_x_assum(fn(x2041 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2035 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s2036 = @tactics.mp_tac(x2035)
      fn(x2037 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2036(x2037)
      }
    })(((x2040 : @kernel.Thm) => @bool.specl(t2039, x2040))(x2041))
  })
  let t2045 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t2042), t2043), t2044)
  let t2034 = @simp.asm_rewrite_tac(@list.List([]))
  let t2047 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(prob_inter_in_events())), t2034), t2045])), t2046])
  let t2033 = @simp.rewrite_tac(@list.List([]))
  let t2029 = @term_syntax.parse_term("(n : Num) => INTER((A : (Num, A) -> Bool)(n), (H : (A) -> Bool))")
  let t2032 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x2023 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2024 = @tactics.assume_tac(x2023)
    fn(x2025 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2024(x2025)
    }
  }, fn(x2031 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2026 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s2027 = @tactics.mp_tac(x2026)
      fn(x2028 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2027(x2028)
      }
    })(((x2030 : @kernel.Thm) => @bool.spec(t2029, x2030))(x2031))
  }))
  let t2020 = @simp.gen_rewrite_rule(fn(x2019 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x2019
  }, @list.List([signed_measure()]))
  let t2022 = @tactics.first_assum(fn(x2021 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2016 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s2017 = @tactics.mp_tac(x2016)
      fn(x2018 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2017(x2018)
      }
    })(t2020(x2021))
  })
  let t2014 = @sets.set_tac(@list.List([]))
  let t2015 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.unions_gspec(), @sets.in_elim_thm(), @sets.in_inter(), @sets.in_univ()])), t2014), @tactics.all_tac])
  let t2013 = @tactics.subgoal_then(@term_syntax.parse_term("INTER(UNIONS({(A : (Num, A) -> Bool)((n : Num)) | IN(n, UNIV)}), (H : (A) -> Bool)) == UNIONS({INTER(A((n : Num)), H) | IN(n, UNIV)})"), fn(x2010 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2011 = @tactics.subst1_tac(x2010)
    fn(x2012 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2011(x2012)
    }
  })
  let t2008 = @meson.asm_meson_tac(@list.List([hahn_pos_set_works(), positive_set()]))
  let t2009 = @list.List([@tactics.then_tac(@simp.expand_tac("H"), t2008), @tactics.all_tac])
  let t2007 = @tactics.subgoal_then(@term_syntax.parse_term("IN((H : (A) -> Bool), prob_events((p : Prob_space[A])))"), fn(x2004 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2005 = @tactics.assume_tac(x2004)
    fn(x2006 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2005(x2006)
    }
  })
  let t2003 = @simp.abbrev_tac(@term_syntax.parse_term("(H : (A) -> Bool) == hahn_pos_set((p : Prob_space[A]), (mu : ((A) -> Bool) -> Real))"))
  let t2002 = @tactics.x_gen_tac(@term_syntax.parse_term("(A : (Num, A) -> Bool)"))
  let t2000 = @meson.asm_meson_tac(@list.List([signed_measure()]))
  let t1999 = @list.List([@sets.set_tac(@list.List([])), @tactics.all_tac])
  let t2001 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("INTER({}, hahn_pos_set((p : Prob_space[A]), (mu : ((A) -> Bool) -> Real))) == {}"), fn(x1996 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1997 = @tactics.subst1_tac(x1996)
    fn(x1998 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1997(x1998)
    }
  }), t1999), t2000), @tactics.all_tac])
  let t1995 = @simp.rewrite_tac(@list.List([signed_measure(), jordan_pos()]))
  let t2048 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t1995), @tactics.conj_tac), t2001), t2002), @tactics.strip_tac), t2003), t2007), t2009), t2013), t2015), t2022), t2032), t2033), @tactics.ants_tac), t2047)
  jordan_pos_signed_measure_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ mu : ((A) -> Bool) -> Real, signed_measure(p, mu) → signed_measure(p, jordan_pos(p, mu))"), t2048))
}

///|
let jordan_pos_signed_measure_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("JORDAN_POS_SIGNED_MEASURE")

///|
/// `JORDAN_POS_SIGNED_MEASURE`
pub fn jordan_pos_signed_measure() -> @kernel.Thm {
  jordan_pos_signed_measure_c.get()
}

///|
/// JORDAN_NEG_SIGNED_MEASURE
fn step_89() -> Unit raise {
  let t2104 = @simp.rewrite_tac(@list.List([]))
  let t2102 = @sets.set_tac(@list.List([]))
  let t2101 = @simp.asm_rewrite_tac(@list.List([@sets.disjoint()]))
  let t2096 = @term_syntax.parse_term("(j : Num)")
  let t2097 = @list.List([@term_syntax.parse_term("(i : Num)"), t2096])
  let t2100 = @tactics.first_x_assum(fn(x2099 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2093 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s2094 = @tactics.mp_tac(x2093)
      fn(x2095 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2094(x2095)
      }
    })(((x2098 : @kernel.Thm) => @bool.specl(t2097, x2098))(x2099))
  })
  let t2103 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t2100), t2101), t2102)
  let t2092 = @simp.asm_rewrite_tac(@list.List([]))
  let t2105 = @list.List([@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(prob_inter_in_events())), t2092), t2103])), t2104])
  let t2091 = @simp.rewrite_tac(@list.List([]))
  let t2087 = @term_syntax.parse_term("(n : Num) => INTER((A : (Num, A) -> Bool)(n), (N : (A) -> Bool))")
  let t2090 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x2081 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2082 = @tactics.assume_tac(x2081)
    fn(x2083 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2082(x2083)
    }
  }, fn(x2089 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2084 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s2085 = @tactics.mp_tac(x2084)
      fn(x2086 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2085(x2086)
      }
    })(((x2088 : @kernel.Thm) => @bool.spec(t2087, x2088))(x2089))
  }))
  let t2078 = @simp.gen_rewrite_rule(fn(x2077 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x2077
  }, @list.List([signed_measure()]))
  let t2080 = @tactics.first_assum(fn(x2079 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2074 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s2075 = @tactics.mp_tac(x2074)
      fn(x2076 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2075(x2076)
      }
    })(t2078(x2079))
  })
  let t2073 = @simp.rewrite_tac(@list.List([@equal.gsym(@realanalysis.real_sums())]))
  let t2072 = @tactics.match_mp_tac(@realanalysis.reallim_neg())
  let t2071 = @simp.rewrite_tac(@list.List([@realanalysis.real_sums(), @iterate.sum_neg()]))
  let t2069 = @sets.set_tac(@list.List([]))
  let t2070 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.unions_gspec(), @sets.in_elim_thm(), @sets.in_inter(), @sets.in_univ()])), t2069), @tactics.all_tac])
  let t2068 = @tactics.subgoal_then(@term_syntax.parse_term("INTER(UNIONS({(A : (Num, A) -> Bool)((n : Num)) | IN(n, UNIV)}), (N : (A) -> Bool)) == UNIONS({INTER(A((n : Num)), N) | IN(n, UNIV)})"), fn(x2065 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2066 = @tactics.subst1_tac(x2065)
    fn(x2067 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2066(x2067)
    }
  })
  let t2063 = @meson.asm_meson_tac(@list.List([hahn_pos_set_works(), negative_set()]))
  let t2064 = @list.List([@tactics.then_tac(@simp.expand_tac("N"), t2063), @tactics.all_tac])
  let t2062 = @tactics.subgoal_then(@term_syntax.parse_term("IN((N : (A) -> Bool), prob_events((p : Prob_space[A])))"), fn(x2059 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2060 = @tactics.assume_tac(x2059)
    fn(x2061 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2060(x2061)
    }
  })
  let t2058 = @simp.abbrev_tac(@term_syntax.parse_term("(N : (A) -> Bool) == DIFF(prob_carrier((p : Prob_space[A])), hahn_pos_set(p, (mu : ((A) -> Bool) -> Real)))"))
  let t2057 = @tactics.x_gen_tac(@term_syntax.parse_term("(A : (Num, A) -> Bool)"))
  let t2054 = @simp.rewrite_tac(@list.List([@calc_int.real_neg_0()]))
  let t2055 = @list.List([@meson.asm_meson_tac(@list.List([signed_measure()])), t2054])
  let t2053 = @tactics.subgoal_then(@term_syntax.parse_term("(mu : ((A) -> Bool) -> Real)({}) == real_of_num(0)"), fn(x2050 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2051 = @tactics.subst1_tac(x2050)
    fn(x2052 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2051(x2052)
    }
  })
  let t2056 = @list.List([@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.inter_empty(), @calc_int.real_neg_0()])), t2053), t2055), @tactics.all_tac])
  let t2049 = @simp.rewrite_tac(@list.List([signed_measure(), jordan_neg()]))
  let t2106 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t2049), @tactics.conj_tac), t2056), t2057), @tactics.strip_tac), t2058), t2062), t2064), t2068), t2070), t2071), t2072), t2073), t2080), t2090), t2091), @tactics.ants_tac), t2105)
  jordan_neg_signed_measure_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ mu : ((A) -> Bool) -> Real, signed_measure(p, mu) → signed_measure(p, jordan_neg(p, mu))"), t2106))
}

///|
let jordan_neg_signed_measure_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("JORDAN_NEG_SIGNED_MEASURE")

///|
/// `JORDAN_NEG_SIGNED_MEASURE`
pub fn jordan_neg_signed_measure() -> @kernel.Thm {
  jordan_neg_signed_measure_c.get()
}

///|
/// JORDAN_POS_ABSOLUTELY_CONTINUOUS
fn step_90() -> Unit raise {
  let t2128 = @tactics.undisch_tac(@term_syntax.parse_term("prob((p : Prob_space[A]), (A : (A) -> Bool)) == real_of_num(0)"))
  let t2126 = @sets.set_tac(@list.List([]))
  let t2125 = @simp.asm_rewrite_tac(@list.List([]))
  let t2127 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(prob_mono()), t2125), t2126), @tactics.all_tac])
  let t2124 = @tactics.subgoal_then(@term_syntax.parse_term("prob((p : Prob_space[A]), INTER((A : (A) -> Bool), hahn_pos_set(p, (mu : ((A) -> Bool) -> Real)))) <= prob(p, A)"), fn(x2121 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2122 = @tactics.mp_tac(x2121)
    fn(x2123 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2122(x2123)
    }
  })
  let t2120 = @list.List([@meson.asm_meson_tac(@list.List([prob_positive()])), @tactics.all_tac])
  let t2119 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= prob((p : Prob_space[A]), INTER((A : (A) -> Bool), hahn_pos_set(p, (mu : ((A) -> Bool) -> Real))))"), fn(x2116 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2117 = @tactics.mp_tac(x2116)
    fn(x2118 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2117(x2118)
    }
  })
  let t2115 = @list.List([@simp.asm_rewrite_tac(@list.List([])), @tactics.all_tac])
  let t2113 = @meson.asm_meson_tac(@list.List([hahn_pos_set_works(), positive_set()]))
  let t2114 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(prob_inter_in_events()), t2113), @tactics.all_tac])
  let t2112 = @tactics.subgoal_then(@term_syntax.parse_term("IN(INTER((A : (A) -> Bool), hahn_pos_set((p : Prob_space[A]), (mu : ((A) -> Bool) -> Real))), prob_events(p))"), fn(x2109 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2110 = @tactics.assume_tac(x2109)
    fn(x2111 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2110(x2111)
    }
  })
  let t2108 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t2129 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([jordan_pos()])), t2108), t2112), t2114), @tactics.conj_tac), t2115), t2119), t2120), t2124), t2127), t2128), @calc_rat.real_arith_tac)
  let t2130 = @list.List([@meson.asm_meson_tac(@list.List([jordan_pos_signed_measure()])), t2129])
  let t2107 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2131 = @tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([absolutely_continuous()])), t2107), t2130)
  jordan_pos_absolutely_continuous_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ mu : ((A) -> Bool) -> Real, absolutely_continuous(p, mu) → absolutely_continuous(p, jordan_pos(p, mu))"), t2131))
}

///|
let jordan_pos_absolutely_continuous_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("JORDAN_POS_ABSOLUTELY_CONTINUOUS")

///|
/// `JORDAN_POS_ABSOLUTELY_CONTINUOUS`
pub fn jordan_pos_absolutely_continuous() -> @kernel.Thm {
  jordan_pos_absolutely_continuous_c.get()
}

///|
/// JORDAN_NEG_ABSOLUTELY_CONTINUOUS
fn step_91() -> Unit raise {
  let t2153 = @tactics.undisch_tac(@term_syntax.parse_term("prob((p : Prob_space[A]), (A : (A) -> Bool)) == real_of_num(0)"))
  let t2151 = @sets.set_tac(@list.List([]))
  let t2150 = @simp.asm_rewrite_tac(@list.List([]))
  let t2152 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(prob_mono()), t2150), t2151), @tactics.all_tac])
  let t2149 = @tactics.subgoal_then(@term_syntax.parse_term("prob((p : Prob_space[A]), INTER((A : (A) -> Bool), DIFF(prob_carrier(p), hahn_pos_set(p, (mu : ((A) -> Bool) -> Real))))) <= prob(p, A)"), fn(x2146 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2147 = @tactics.mp_tac(x2146)
    fn(x2148 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2147(x2148)
    }
  })
  let t2145 = @list.List([@meson.asm_meson_tac(@list.List([prob_positive()])), @tactics.all_tac])
  let t2144 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= prob((p : Prob_space[A]), INTER((A : (A) -> Bool), DIFF(prob_carrier(p), hahn_pos_set(p, (mu : ((A) -> Bool) -> Real)))))"), fn(x2141 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2142 = @tactics.mp_tac(x2141)
    fn(x2143 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2142(x2143)
    }
  })
  let t2140 = @list.List([@simp.asm_rewrite_tac(@list.List([])), @tactics.all_tac])
  let t2138 = @meson.asm_meson_tac(@list.List([hahn_pos_set_works(), negative_set()]))
  let t2139 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(prob_inter_in_events()), t2138), @tactics.all_tac])
  let t2137 = @tactics.subgoal_then(@term_syntax.parse_term("IN(INTER((A : (A) -> Bool), DIFF(prob_carrier((p : Prob_space[A])), hahn_pos_set(p, (mu : ((A) -> Bool) -> Real)))), prob_events(p))"), fn(x2134 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2135 = @tactics.assume_tac(x2134)
    fn(x2136 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2135(x2136)
    }
  })
  let t2133 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t2154 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([jordan_neg(), @calc_rat.real_arith(@term_syntax.parse_term("(-(x : Real) == real_of_num(0)) == (x == real_of_num(0))"))])), t2133), t2137), t2139), @tactics.conj_tac), t2140), t2144), t2145), t2149), t2152), t2153), @calc_rat.real_arith_tac)
  let t2155 = @list.List([@meson.asm_meson_tac(@list.List([jordan_neg_signed_measure()])), t2154])
  let t2132 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2156 = @tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([absolutely_continuous()])), t2132), t2155)
  jordan_neg_absolutely_continuous_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Prob_space[A], ∀ mu : ((A) -> Bool) -> Real, absolutely_continuous(p, mu) → absolutely_continuous(p, jordan_neg(p, mu))"), t2156))
}

///|
let jordan_neg_absolutely_continuous_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("JORDAN_NEG_ABSOLUTELY_CONTINUOUS")

///|
/// `JORDAN_NEG_ABSOLUTELY_CONTINUOUS`
pub fn jordan_neg_absolutely_continuous() -> @kernel.Thm {
  jordan_neg_absolutely_continuous_c.get()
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
  step_68()
  step_69()
  step_70()
  step_71()
  step_72()
  step_73()
  step_74()
  step_75()
  step_76()
  step_77()
  step_78()
  step_79()
  step_80()
  step_81()
  step_82()
  step_83()
  step_84()
  step_85()
  step_86()
  step_87()
  step_88()
  step_89()
  step_90()
  step_91()
}
