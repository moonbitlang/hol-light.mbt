// Translated from upstream 100/descartes.ml; edit this file directly.

///|
/// OPPOSITE_SIGNS
fn step_1() -> Unit raise {
  let t1 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) * (b : Real) < real_of_num(0)) == (real_of_num(0) < a * -b)")), @real.real_mul_pos_lt()])), @calc_rat.real_arith_tac)
  opposite_signs_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, (a * b < real_of_num(0)) == (real_of_num(0) < a && b < real_of_num(0) || a < real_of_num(0) && real_of_num(0) < b)"), t1))
}

///|
let opposite_signs_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("OPPOSITE_SIGNS")

///|
/// `OPPOSITE_SIGNS`
pub fn opposite_signs() -> @kernel.Thm {
  opposite_signs_c.get()
}

///|
/// VARIATION_SET_FINITE
fn step_2() -> Unit raise {
  let t2 = @simp.simp_tac(@list.List([@sets.finite_product_dependent(), @sets.finite_restrict()]))
  let t3 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{((p : _), (q : _)) | IN(p, (s : (_) -> Bool)) && IN(q, (t : (_) -> Bool)) && (R : (_, _) -> Bool)(p, q)} == {((p : _), (q : _)) | IN(p, s) && IN(q, {(q : _) | IN(q, t) && R(p, q)})}"))])), t2)
  variation_set_finite_c.set(@tactics.prove(@term_syntax.parse_term("FINITE((s : (_) -> Bool)) → FINITE({((p : _), (q : _)) | IN(p, s) && IN(q, s) && (P : (_, _) -> Bool)(p, q)})"), t3))
}

///|
let variation_set_finite_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("VARIATION_SET_FINITE")

///|
/// `VARIATION_SET_FINITE`
pub fn variation_set_finite() -> @kernel.Thm {
  variation_set_finite_c.get()
}

///|
/// variation
fn step_3() -> Unit raise {
  variation_c.set(@pair.new_definition(@term_syntax.parse_term("(variation : ((Num) -> Bool, (Num) -> Real) -> Num)((s : (Num) -> Bool), (a : (Num) -> Real)) == CARD({((p : Num), (q : Num)) | IN(p, s) && IN(q, s) && p < q && a(p) * a(q) < real_of_num(0) && (∀ i : Num, IN(i, s) && p < i && i < q → a(i) == real_of_num(0))})")))
}

///|
let variation_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("variation")

///|
/// `variation`
pub fn variation() -> @kernel.Thm {
  variation_c.get()
}

///|
/// VARIATION_EQ
fn step_4() -> Unit raise {
  let t6 = @meson.asm_meson_tac(@list.List([]))
  let t5 = @simp.rewrite_tac(@list.List([@sets.extension(), @pair.forall_pair_thm(), @sets.in_elim_pair_thm()]))
  let t4 = @simp.rewrite_tac(@list.List([variation()]))
  let t7 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4), @tactics.ap_term_tac), t5), t6)
  variation_eq_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : (Num) -> Real, ∀ b : (Num) -> Real, ∀ s : (Num) -> Bool, (∀ i : Num, IN(i, s) → a(i) == b(i)) → variation(s, a) == variation(s, b)"), t7))
}

///|
let variation_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("VARIATION_EQ")

///|
/// `VARIATION_EQ`
pub fn variation_eq() -> @kernel.Thm {
  variation_eq_c.get()
}

///|
/// VARIATION_SUBSET
fn step_5() -> Unit raise {
  let t11 = @meson.asm_meson_tac(@list.List([@calc_int.real_mul_lzero(), @calc_int.real_mul_rzero(), @realarith.real_lt_refl()]))
  let t10 = @simp.rewrite_tac(@list.List([@sets.extension(), @pair.forall_pair_thm(), @sets.in_elim_pair_thm()]))
  let t9 = @simp.rewrite_tac(@list.List([variation()]))
  let t8 = @tactics.repeat_tac(@tactics.strip_tac)
  let t12 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_diff(), @sets.subset()])), t8), t9), @tactics.ap_term_tac), t10), t11)
  variation_subset_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : (Num) -> Real, ∀ s : (Num) -> Bool, ∀ t : (Num) -> Bool, SUBSET(t, s) && (∀ i : Num, IN(i, DIFF(s, t)) → a(i) == real_of_num(0)) → variation(s, a) == variation(t, a)"), t12))
}

///|
let variation_subset_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("VARIATION_SUBSET")

///|
/// `VARIATION_SUBSET`
pub fn variation_subset() -> @kernel.Thm {
  variation_subset_c.get()
}

///|
/// VARIATION_SPLIT
fn step_6() -> Unit raise {
  let t34 = @tactics.first_assum(fn(x31 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x31
    let t33 = @simp.asm_rewrite_tac(@list.List([]))
    @tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(n : Num)"), th_1)), t33)
  })
  let t30 = @tactics.try_tac(@tactics.first_assum(@tactics.match_mp_tac))
  let t29 = @tactics.repeat_tac(@tactics.strip_tac)
  let t28 = @simp.asm_rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t27 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.in_elim_thm()])))
  let t25 = @tactics.match_mp_tac(@theorems.mono_or())
  let t24 = @simp.simp_tac(@list.List([@class.taut(@term_syntax.parse_term("!((a : Bool) && (b : Bool)) == (!b || !a)"))]))
  let t26 = @list.List([@tactics.strip_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.first_x_assum(fn(x20 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x20
    let t23 = @tactics.assume_tac(th)
    let t22 = @simp.asm_rewrite_tac(@list.List([]))
    @tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(n : Num)"), th)), t22), t23)
  })), t24), t25)])
  let t19 = @tactics.repeat_tac(@tactics.gen_tac)
  let t35 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_union(), @sets.in_elim_pair_thm(), @iterate.in_numseg()])), t19), @tactics.eq_tac), t26), t27), t28), t29), t30), t34), @int.asm_arith_tac)
  let t18 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t36 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_inter(), @sets.not_in_empty(), @sets.in_elim_pair_thm(), @iterate.in_numseg()])), t18), @int.arith_tac), t35])
  let t17 = @simp.rewrite_tac(@list.List([@sets.extension(), @pair.forall_pair_thm()]))
  let t16 = @simp.asm_simp_tac(@list.List([variation_set_finite(), @sets.finite_restrict()]))
  let t15 = @tactics.match_mp_tac(@sets.card_union_eq())
  let t14 = @tactics.conv_tac(@equal.sym_conv)
  let t13 = @tactics.repeat_tac(@tactics.strip_tac)
  let t37 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([variation()])), t13), t14), t15), t16), t17), @tactics.conj_tac), t36)
  variation_split_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : (Num) -> Real, ∀ s : (Num) -> Bool, ∀ n : Num, FINITE(s) && IN(n, s) && !(a(n) == real_of_num(0)) → variation(s, a) == variation({(i : Num) | IN(i, s) && i <= n}, a) + variation({(i : Num) | IN(i, s) && n <= i}, a)"), t37))
}

///|
let variation_split_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("VARIATION_SPLIT")

///|
/// `VARIATION_SPLIT`
pub fn variation_split() -> @kernel.Thm {
  variation_split_c.get()
}

///|
/// VARIATION_SPLIT_NUMSEG
fn step_7() -> Unit raise {
  let t50 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@iterate.in_numseg()])))
  let t49 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_elim_thm(), @iterate.in_numseg()]))
  let t48 = @tactics.disch_then(fn(x45 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s46 = @tactics.subst1_tac(x45)
    fn(x47 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s46(x47)
    }
  })
  let t44 = @simp.rewrite_tac(@list.List([@iterate.finite_numseg()]))
  let t41 = @drule.match_mp(@simp.rewrite_rule(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) && (c : Bool) → (d : Bool)) == (b && c → a → d)"))]))(variation_split()))
  let t43 = @tactics.first_assum(fn(x42 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x38 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s39 = @tactics.mp_tac(x38)
      fn(x40 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s39(x40)
      }
    })(t41(x42))
  })
  let t51 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t43), t44), t48), @tactics.binop_tac), @tactics.ap_thm_tac), @tactics.ap_term_tac), t49), t50), @int.asm_arith_tac)
  variation_split_numseg_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : (Num) -> Real, ∀ m : Num, ∀ n : Num, ∀ p : Num, IN(n, op_dot_dot(m, p)) && !(a(n) == real_of_num(0)) → variation(op_dot_dot(m, p), a) == variation(op_dot_dot(m, n), a) + variation(op_dot_dot(n, p), a)"), t51))
}

///|
let variation_split_numseg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("VARIATION_SPLIT_NUMSEG")

///|
/// `VARIATION_SPLIT_NUMSEG`
pub fn variation_split_numseg() -> @kernel.Thm {
  variation_split_numseg_c.get()
}

///|
/// VARIATION_1
fn step_8() -> Unit raise {
  let t54 = @simp.rewrite_tac(@list.List([@sets.extension(), @pair.forall_pair_thm(), @sets.in_elim_pair_thm(), @sets.not_in_empty()]))
  let t53 = @tactics.match_mp_tac(@meson.meson(@list.List([@sets.card_clauses()]), @term_syntax.parse_term("(s : (_) -> Bool) == {} → CARD(s) == 0")))
  let t52 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((p : Num) == (n : Num) && (q : Num) == n && p < q && (X : Bool)) == false"))]))
  let t55 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([variation(), @sets.in_sing()])), t52), t53), t54)
  variation_1_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : (Num) -> Real, ∀ n : Num, variation({n}, a) == 0"), t55))
}

///|
let variation_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("VARIATION_1")

///|
/// `VARIATION_1`
pub fn variation_1() -> @kernel.Thm {
  variation_1_c.get()
}

///|
/// VARIATION_2
fn step_9() -> Unit raise {
  let t65 = @simp.simp_tac(@list.List([@sets.extension(), @pair.forall_pair_thm(), @sets.in_elim_pair_thm(), @sets.not_in_empty()]))
  let t66 = @tactics.then_tac(@tactics.match_mp_tac(@meson.meson(@list.List([@sets.card_clauses()]), @term_syntax.parse_term("(s : (_) -> Bool) == {} → CARD(s) == 0"))), t65)
  let t64 = @simp.simp_tac(@list.List([@sets.card_clauses(), @sets.finite_rules(), @sets.not_in_empty(), @calc_num.arith()]))
  let t67 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{((p : _), (q : _)) | p == (a : _) && q == (b : _)} == {(a, b)}"))])), t64), t66])
  let t63 = @simp.asm_rewrite_tac(@list.List([]))
  let t62 = @class.asm_cases_tac(@term_syntax.parse_term("(a : (Num) -> Real)((m : Num)) * a((n : Num)) < real_of_num(0)"))
  let t61 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(((i : Num) == (m : Num) || i == (n : Num)) && m < i && i < n) == false"))]))
  let t60 = @simp.rewrite_tac(@list.List([@meson.meson(@list.List([]), @term_syntax.parse_term("(((p : _) == (m : _) && (q : _) == (n : _)) && (X : (_, _) -> Bool)(p, q)) == ((p == m && q == n) && X(m, n))"))]))
  let t59 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(m : Num) < (n : Num) → (((p : Num) == m || p == n) && ((q : Num) == m || q == n) && p < q) == (p == m && q == n)"))]))
  let t58 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) && (c : Bool) && (d : Bool) && (e : Bool)) == ((a && b && c) && d && e)"))]))
  let t57 = @simp.rewrite_tac(@list.List([variation(), @sets.in_insert(), @sets.not_in_empty()]))
  let t68 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t57), t58), t59), t60), t61), t62), t63), t67)
  let t69 = @simp.rewrite_tac(@list.List([@sets.insert_ac(), @realax.real_mul_sym()]))
  let t70 = @list.List([@simp.rewrite_tac(@list.List([@sets.insert_ac(), variation_1(), @equal.gsym(@real.real_not_le()), @realarith.real_le_square()])), t69, t68])
  let t56 = @tactics.repeat_tac(@tactics.conj_tac)
  let t71 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@arith.wlog_lt())), t56), t70)
  variation_2_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : (Num) -> Real, ∀ m : Num, ∀ n : Num, variation({m, n}, a) == (if a(m) * a(n) < real_of_num(0) { 1 } else { 0 })"), t71))
}

///|
let variation_2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("VARIATION_2")

///|
/// `VARIATION_2`
pub fn variation_2() -> @kernel.Thm {
  variation_2_c.get()
}

///|
/// VARIATION_3
fn step_10() -> Unit raise {
  let t80 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_elim_thm(), @sets.in_insert(), @sets.not_in_empty()]))
  let t79 = @tactics.disch_then(fn(x76 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s77 = @tactics.subst1_tac(x76)
    fn(x78 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s77(x78)
    }
  })
  let t75 = @simp.asm_simp_tac(@list.List([@sets.finite_insert(), @sets.finite_empty(), @sets.in_insert(), @sets.not_in_empty()]))
  let t73 = @term_syntax.parse_term("(n : Num)")
  let t74 = @term_syntax.parse_term("{(m : Num), (n : Num), (p : Num)}")
  let t81 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(a : (Num) -> Real)"), t74, t73]), variation_split())), t75), t79), @tactics.binop_tac), @tactics.ap_thm_tac), @tactics.ap_term_tac), t80), @int.asm_arith_tac)
  let t72 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t82 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(variation_subset()), t72), t81])
  let t83 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), @class.cond_cases_tac), t82)
  variation_3_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : (Num) -> Real, ∀ m : Num, ∀ n : Num, ∀ p : Num, m < n && n < p → variation({m, n, p}, a) == (if a(n) == real_of_num(0) { variation({m, p}, a) } else { variation({m, n}, a) + variation({n, p}, a) })"), t83))
}

///|
let variation_3_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("VARIATION_3")

///|
/// `VARIATION_3`
pub fn variation_3() -> @kernel.Thm {
  variation_3_c.get()
}

///|
/// VARIATION_OFFSET
fn step_11() -> Unit raise {
  let t105 = @list.List([@int.asm_arith_tac, @tactics.match_mp_tac(@theorems.eq_imp())])
  let t102 = @term_syntax.parse_term("(i : Num) - (p : Num)")
  let t106 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.first_x_assum(fn(x104 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x99 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s100 = @tactics.mp_tac(x99)
      fn(x101 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s100(x101)
      }
    })(((x103 : @kernel.Thm) => @bool.spec(t102, x103))(x104))
  }), @tactics.ants_tac), t105), @tactics.ap_thm_tac), @tactics.ap_term_tac), @tactics.ap_term_tac), @int.asm_arith_tac)
  let t107 = @tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), @int.asm_arith_tac)
  let t97 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("(y : Real) < real_of_num(0) → (x : Real) == y → x < real_of_num(0)")))
  let t108 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x98 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t97(x98))
  }), @tactics.binop_tac), @tactics.ap_term_tac), @int.asm_arith_tac), t107, t106])
  let t96 = @tactics.try_tac(@int.asm_arith_tac)
  let t95 = @tactics.repeat_tac(@tactics.strip_tac)
  let t94 = @simp.rewrite_tac(@list.List([@iterate.in_numseg(), @pair.pair_eq()]))
  let t93 = @simp.simp_tac(@list.List([variation_set_finite(), @iterate.finite_numseg()]))
  let t92 = @simp.rewrite_tac(@list.List([@sets.in_elim_pair_thm()]))
  let t91 = @simp.rewrite_tac(@list.List([@sets.forall_in_gspec()]))
  let t89 = @term_syntax.parse_term("GABS((f : ((Num, Num)) -> (Num, Num)) => ∀ i : Num, ∀ j : Num, GEQ(f((i, j)), (i + (p : Num), j + p)))")
  let t90 = @tactics.map_every(fn(x86 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s87 = @tactics.exists_tac(x86)
    fn(x88 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s87(x88)
    }
  }, @list.List([@term_syntax.parse_term("GABS((f : ((Num, Num)) -> (Num, Num)) => ∀ i : Num, ∀ j : Num, GEQ(f((i, j)), (i - (p : Num), j - p)))"), t89]))
  let t85 = @tactics.match_mp_tac(@sets.bijections_card_eq())
  let t84 = @simp.rewrite_tac(@list.List([variation()]))
  let t109 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t84), t85), t90), t91), t92), t93), t94), t95), t96), t108)
  variation_offset_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ m : Num, ∀ n : Num, ∀ a : (Num) -> Real, variation(op_dot_dot(m + p, n + p), a) == variation(op_dot_dot(m, n), (i : Num) => a(i + p))"), t109))
}

///|
let variation_offset_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("VARIATION_OFFSET")

///|
/// `VARIATION_OFFSET`
pub fn variation_offset() -> @kernel.Thm {
  variation_offset_c.get()
}

///|
/// ARTHAN_LEMMA
fn step_12() -> Unit raise {
  let t341 = @simp.asm_rewrite_tac(@list.List([@arith.odd_add(), @calc_num.arith_odd(), @calc_num.arith_even()]))
  let t340 = @simp.asm_rewrite_tac(@list.List([@theorems.unwind_thm2()]))
  let t339 = @simp.once_rewrite_tac(@list.List([@theorems.conj_sym()]))
  let t338 = @simp.rewrite_tac(@list.List([@int.int_of_num_add(), @int.int_of_num_eq()]))
  let t337 = @simp.rewrite_tac(@list.List([@int.int_arith(@term_syntax.parse_term("((x : Int) == (y : Int) + -(z : Int)) == (x + z == y)"))]))
  let t336 = @tactics.conv_tac(@equal.binder_conv(@equal.rand_conv(@equal.rand_conv(@int.int_poly_conv))))
  let t335 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t334 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([]))))
  let t333 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("1 < (p : Num) → !(p == 1)")), @realarith.real_lt_refl()]))
  let t332 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t331 = @simp.expand_tac("a'")
  let t330 = @simp.rewrite_tac(@list.List([variation_2(), opposite_signs(), @realarith.real_lt_refl()]))
  let t329 = @simp.asm_simp_tac(@list.List([variation_3(), @calc_num.arith(), opposite_signs()]))
  let t328 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@int.int_of_num_add())]))
  let t327 = @simp.rewrite_tac(@list.List([@iterate.sum_sing_numseg()]))
  let t326 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t322 = @term_syntax.parse_term("0")
  let t325 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x324 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x319 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s320 = @tactics.mp_tac(x319)
      fn(x321 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s320(x321)
      }
    })(((x323 : @kernel.Thm) => @bool.spec(t322, x323))(x324))
  }))
  let t313 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t312 = @simp.simp_tac(@list.List([@calc_num.num_conv(@term_syntax.parse_term("1")), @iterate.sum_clauses_numseg()]))
  let t314 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(fn(x307 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x307
    @simp.gen_rewrite_tac(fn(x309 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s310 = @equal.land_conv(x309)
      fn(x311 : @kernel.Term) -> @kernel.Thm raise {
        s310(x311)
      }
    }, @list.List([@equal.gsym(th_2)]))
  }), t312), t313), @tactics.all_tac])
  let t315 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(b : (Num) -> Real)(1) == (a : (Num) -> Real)(0) + a(1)"), fn(x304 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s305 = @tactics.assume_tac(x304)
    fn(x306 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s305(x306)
    }
  }), t314)
  let t301 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_diff(), @iterate.in_numseg(), @sets.in_insert(), @sets.not_in_empty()]))
  let t300 = @tactics.match_mp_tac(variation_subset())
  let t302 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.ap_thm_tac, @tactics.ap_term_tac), t300), t301), @int.arith_tac)
  let t299 = @simp.asm_rewrite_tac(@list.List([]))
  let t298 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t297 = @simp.simp_tac(@list.List([@iterate.sum_clauses_numseg(), @calc_num.num_conv(@term_syntax.parse_term("1"))]))
  let t293 = @term_syntax.parse_term("1")
  let t296 = @tactics.first_assum(fn(x295 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x292 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x289 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s290 = @tactics.subst1_tac(x289)
        fn(x291 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s290(x291)
        }
      })(@equal.sym(x292))
    })(((x294 : @kernel.Thm) => @bool.spec(t293, x294))(x295))
  })
  let t288 = @simp.rewrite_tac(@list.List([@iterate.in_numseg()]))
  let t303 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(variation_split_numseg()), t288), @tactics.conj_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t296), t297), t298), t299), t302])
  let t287 = @tactics.exists_tac(@term_syntax.parse_term("variation(op_dot_dot(0, 1), (b : (Num) -> Real)) + variation(op_dot_dot(1, (n : Num)), b)"))
  let t316 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.eq_trans()), t287), @tactics.conj_tac), t303), t315])
  let t317 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("variation(op_dot_dot(0, (n : Num)), (b : (Num) -> Real)) == variation({0, 1}, b) + variation(op_dot_dot(1, n), b)"), fn(x284 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s285 = @tactics.subst1_tac(x284)
    fn(x286 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s285(x286)
    }
  }), t316)
  let t280 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t279 = @tactics.thenl(@tactics.conj_tac, @list.List([@int.asm_arith_tac, @tactics.repeat_tac(@tactics.strip_tac)]))
  let t278 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_diff(), @iterate.in_numseg(), @sets.in_insert(), @sets.not_in_empty()]))
  let t277 = @tactics.match_mp_tac(variation_subset())
  let t281 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.binop_tac, @list.List([@tactics.all_tac, @tactics.conv_tac(@equal.sym_conv)])), t277), t278), t279), t280), @int.asm_arith_tac)
  let t276 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t273 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("!((ap : Real) == real_of_num(0)) → (s : Real) == real_of_num(0) → !(s + ap == real_of_num(0))")))
  let t275 = @tactics.first_x_assum(fn(x274 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t273(x274))
  })
  let t272 = @simp.asm_rewrite_tac(@list.List([]))
  let t270 = @int.arith_rule(@term_syntax.parse_term("1 < (p : Num) → 0 < p && 0 <= p"))
  let t271 = @simp.simp_tac(@list.List([@iterate.sum_clauses_right(), @kernel.assume_rule(@term_syntax.parse_term("1 < (p : Num)")), t270]))
  let t266 = @term_syntax.parse_term("(p : Num)")
  let t269 = @tactics.first_assum(fn(x268 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x265 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x262 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s263 = @tactics.subst1_tac(x262)
        fn(x264 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s263(x264)
        }
      })(@equal.sym(x265))
    })(((x267 : @kernel.Thm) => @bool.spec(t266, x267))(x268))
  })
  let t261 = @simp.rewrite_tac(@list.List([@iterate.in_numseg()]))
  let t282 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(variation_split_numseg()), t261), @tactics.conj_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t269), t271), t272), t275), t276), @int.asm_arith_tac), t281])
  let t260 = @tactics.exists_tac(@term_syntax.parse_term("variation(op_dot_dot(0, (p : Num)), (b : (Num) -> Real)) + variation(op_dot_dot(p, (n : Num)), b)"))
  let t283 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.eq_trans()), t260), @tactics.conj_tac), t282), @tactics.all_tac])
  let t259 = @tactics.subgoal_then(@term_syntax.parse_term("variation(op_dot_dot(0, (n : Num)), (b : (Num) -> Real)) == variation({0, (p : Num)}, b) + variation(op_dot_dot(1, n), b)"), fn(x256 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s257 = @tactics.subst1_tac(x256)
    fn(x258 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s257(x258)
    }
  })
  let t254 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t253 = @simp.asm_rewrite_tac(@list.List([@real.real_eq_add_rcancel_0()]))
  let t251 = @int.arith_rule(@term_syntax.parse_term("1 < (p : Num) → 0 < p && 0 <= p"))
  let t252 = @simp.simp_tac(@list.List([@iterate.sum_clauses_right(), @kernel.assume_rule(@term_syntax.parse_term("1 < (p : Num)")), t251]))
  let t255 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(fn(x246 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x246
    @simp.gen_rewrite_tac(fn(x248 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s249 = @equal.land_conv(x248)
      fn(x250 : @kernel.Term) -> @kernel.Thm raise {
        s249(x250)
      }
    }, @list.List([@equal.gsym(th_1)]))
  }), t252), t253), t254), @int.asm_arith_tac), @tactics.all_tac])
  let t245 = @tactics.subgoal_then(@term_syntax.parse_term("(b : (Num) -> Real)((p : Num)) == (a : (Num) -> Real)(p)"), fn(x242 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s243 = @tactics.assume_tac(x242)
    fn(x244 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s243(x244)
    }
  })
  let t240 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t239 = @tactics.repeat_tac(@tactics.strip_tac)
  let t238 = @tactics.match_mp_tac(@iterate.sum_eq_0_numseg())
  let t237 = @simp.asm_rewrite_tac(@list.List([@realax.real_add_assoc(), @realax.real_add_lid()]))
  let t236 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t235 = @simp.asm_simp_tac(@list.List([@iterate.sum_clauses_left(), @arith.le_0(), @int.arith_rule(@term_syntax.parse_term("0 < (i : Num) → 0 + 1 <= i"))]))
  let t231 = @term_syntax.parse_term("(i : Num)")
  let t234 = @tactics.first_x_assum(fn(x233 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x230 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x227 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s228 = @tactics.subst1_tac(x227)
        fn(x229 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s228(x229)
        }
      })(@equal.sym(x230))
    })(((x232 : @kernel.Thm) => @bool.spec(t231, x232))(x233))
  })
  let t241 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t234), t235), t236), t237), t238), t239), t240), @int.asm_arith_tac), @tactics.all_tac])
  let t318 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∀ i : Num, 0 < i && i < (p : Num) → (b : (Num) -> Real)(i) == real_of_num(0)"), fn(x224 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s225 = @tactics.assume_tac(x224)
    fn(x226 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s225(x226)
    }
  }), t241), t245), t255), t259), t283), t317])
  let t223 = @class.asm_cases_tac(@term_syntax.parse_term("(a : (Num) -> Real)(0) + a(1) == real_of_num(0)"))
  let t222 = @simp.rewrite_tac(@list.List([@int.int_arith(@term_syntax.parse_term("((a : Int) + (b : Int) == (c : Int) + (d : Int)) == (d == a + b - c)"))]))
  let t219 = @drule.match_mp(@int.int_arith(@term_syntax.parse_term("(a : Int) + (b : Int) == (c : Int) + (d : Int) → c == a + b - d")))
  let t221 = @tactics.disch_then(fn(x220 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x216 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s217 = @tactics.assume_tac(x216)
      fn(x218 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s217(x218)
      }
    })(t219(x220))
  })
  let t214 = @equal.gsym(@int.int_of_num_add())
  let t215 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.int_of_num_eq()), t214]))
  let t212 = @tactics.conjuncts_then2(fn(x206 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s207 = @tactics.assume_tac(x206)
    fn(x208 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s207(x208)
    }
  }, fn(x209 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s210 = @tactics.mp_tac(x209)
    fn(x211 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s210(x211)
    }
  })
  let t213 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d : Num)"))(t212))
  let t202 = @tactics.try_tac(@tactics.first_x_assum(@tactics.match_mp_tac))
  let t201 = @tactics.try_tac(@class.cond_cases_tac)
  let t200 = @tactics.repeat_tac(@tactics.strip_tac)
  let t199 = @simp.rewrite_tac(@list.List([@iterate.in_numseg(), @sets.in_insert(), @sets.not_in_empty()]))
  let t198 = @tactics.thenl(@tactics.conj_tac, @list.List([@int.asm_arith_tac, @simp.rewrite_tac(@list.List([@sets.in_diff()]))]))
  let t197 = @tactics.try_tac(@tactics.then_tac(@tactics.gen_tac, @int.asm_arith_tac))
  let t196 = @simp.rewrite_tac(@list.List([@iterate.in_numseg()]))
  let t195 = @simp.rewrite_tac(@list.List([@sets.insert_subset(), @sets.empty_subset()]))
  let t194 = @simp.expand_tac("a'")
  let t193 = @tactics.match_mp_tac(variation_eq())
  let t203 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.binop_tac, @list.List([@tactics.match_mp_tac(variation_subset()), t193])), t194), t195), t196), t197), t198), t199), t200), t201), t202), @int.asm_arith_tac)
  let t192 = @simp.rewrite_tac(@list.List([@iterate.in_numseg()]))
  let t191 = @simp.expand_tac("a'")
  let t204 = @tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(variation_split_numseg()), t191), t192), @int.asm_arith_tac), t203]))
  let t189 = @tactics.exists_tac(@term_syntax.parse_term("variation(op_dot_dot(0, (p : Num)), (a : (Num) -> Real)) + variation(op_dot_dot(p, (n : Num)), a)"))
  let t190 = @list.List([@tactics.exists_tac(@term_syntax.parse_term("variation(op_dot_dot(1, (p : Num)), (a' : (Num) -> Real)) + variation(op_dot_dot(p, (n : Num)), a')")), t189])
  let t205 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.conj_tac, @tactics.match_mp_tac(@theorems.eq_trans())), t190), t204), @tactics.all_tac])
  let t187 = @tactics.conjuncts_then(fn(x184 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s185 = @tactics.subst1_tac(x184)
    fn(x186 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s185(x186)
    }
  })
  let t188 = @tactics.subgoal_then(@term_syntax.parse_term("variation(op_dot_dot(1, (n : Num)), (a' : (Num) -> Real)) == variation({1, (p : Num)}, a') + variation(op_dot_dot(p, n), (a : (Num) -> Real)) && variation(op_dot_dot(0, n), a) == variation({0, 1, p}, a) + variation(op_dot_dot(p, n), a)"), t187)
  let t181 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t180 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("2 <= (n : Num) → n - 1 + 1 == n && n - 1 - 1 + 1 == n - 1"))]))
  let t182 = @tactics.then_tac(@tactics.then_tac(@simp.abbrev_tac(@term_syntax.parse_term("(a' : (Num) -> Real) == ((m : Num) => if m == 1 { (a : (Num) -> Real)(0) + a(1) } else { a(m) })")), t180), t181)
  let t178 = @simp.asm_rewrite_tac(@list.List([]))
  let t177 = @tactics.match_mp_tac(@iterate.sum_eq_numseg())
  let t176 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("2 == 1 + 1")), @iterate.sum_offset()]))
  let t175 = @simp.rewrite_tac(@list.List([@realax.real_add_assoc()]))
  let t174 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t179 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@iterate.sum_clauses_left(), @arith.le_0(), @int.arith_rule(@term_syntax.parse_term("0 + 1 <= (n : Num) + 1"))])), t174), t175), @tactics.ap_term_tac), t176), t177), @int.arith_tac), t178])
  let t173 = @tactics.exists_tac(@term_syntax.parse_term("sum(op_dot_dot(0, (m : Num) + 1), (a : (Num) -> Real))"))
  let t172 = @tactics.match_mp_tac(@theorems.eq_trans())
  let t183 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)")), t172), t173), @tactics.conj_tac), t179), t182])
  let t171 = @simp.rewrite_tac(@list.List([@equal.gsym(@bool.spec(@term_syntax.parse_term("1"), variation_offset()))]))
  let t170 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("2 <= (n : Num) → !(n == 1) && n - 1 + 1 == n"))]))
  let t165 = @term_syntax.parse_term("(i : Num) => (b : (Num) -> Real)(i + 1)")
  let t166 = @list.List([@term_syntax.parse_term("(i : Num) => if i + 1 == 1 { (a : (Num) -> Real)(0) + a(1) } else { a(i + 1) }"), t165])
  let t169 = @tactics.disch_then(fn(x168 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x162 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s163 = @tactics.mp_tac(x162)
      fn(x164 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s163(x164)
      }
    })(((x167 : @kernel.Thm) => @bool.specl(t166, x167))(x168))
  })
  let t158 = @term_syntax.parse_term("(n : Num) - 1")
  let t161 = @tactics.remove_then("*", fn(x160 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x155 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s156 = @tactics.mp_tac(x155)
      fn(x157 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s156(x157)
      }
    })(((x159 : @kernel.Thm) => @bool.spec(t158, x159))(x160))
  })
  let t152 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) → !((b : Bool) && (c : Bool) && !(d : Bool))) == (a && b && c → d)"))]))
  let t153 = @tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x149 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s150 = @equal.land_conv(x149)
    fn(x151 : @kernel.Term) -> @kernel.Thm raise {
      s150(x151)
    }
  }, @list.List([@arith.num_wop()])), t152), @tactics.strip_tac)
  let t154 = @list.List([@meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("2 <= (n : Num) → 1 < n")), @arith.le_refl()])), t153])
  let t148 = @tactics.subgoal_then(@term_syntax.parse_term("∃ p : Num, 1 < p && p <= (n : Num) && !((a : (Num) -> Real)(p) == real_of_num(0))"), fn(x145 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s146 = @tactics.mp_tac(x145)
    fn(x147 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s146(x147)
    }
  })
  let t143 = @simp.rewrite_tac(@list.List([]))
  let t142 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t141 = @simp.simp_tac(@list.List([@calc_num.num_conv(@term_syntax.parse_term("1")), @iterate.sum_clauses_numseg()]))
  let t140 = @tactics.first_x_assum(fn(x137 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x137
    let t139 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("1"), th))
    @tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("0"), th)), t139)
  })
  let t136 = @simp.rewrite_tac(@list.List([variation_2(), opposite_signs()]))
  let t135 = @tactics.conv_tac(@equal.once_depth_conv(@iterate.numseg_conv))
  let t134 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t133 = @tactics.exists_tac(@term_syntax.parse_term("1"))
  let t144 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x130 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s131 = @tactics.subst_all_tac(x130)
    fn(x132 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s131(x132)
    }
  }), t133), t134), t135), t136), t140), t141), t142), @class.cond_cases_tac), t143), @int.asm_arith_tac), @tactics.all_tac])
  let t127 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) → n == 1 || 2 <= n")))
  let t129 = @tactics.first_assum(fn(x128 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.disj_cases_tac(t127(x128))
  })
  let t125 = @meson.asm_meson_tac(@list.List([]))
  let t124 = @simp.asm_rewrite_tac(@list.List([@iterate.sum_sing_numseg()]))
  let t121 = @term_syntax.parse_term("0")
  let t126 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x123 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x118 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s119 = @tactics.mp_tac(x118)
      fn(x120 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s119(x120)
      }
    })(((x122 : @kernel.Thm) => @bool.spec(t121, x122))(x123))
  }), t124), t125), @tactics.all_tac])
  let t117 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t116 = @tactics.repeat_tac(@tactics.strip_tac)
  let t115 = @tactics.disch_then(fn(x112 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s113 = ((x111 : @kernel.Thm) => @tactics.label_tac("*", x111))(x112)
    fn(x114 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s113(x114)
    }
  })
  let t110 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t342 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@arith.num_wf()), t110), t115), t116), t117), t126), t129), t144), t148), t154), t161), @tactics.ants_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t169), t170), t171), @tactics.ants_tac), t183), t188), t205), t213), t215), t221), t222), t223), t318), t325), t326), t327), @tactics.disch_tac), t328), t329), @class.cond_cases_tac), t330), t331), t332), t333), t334), t335), t336), t337), t338), t339), t340), t341), @calc_rat.asm_real_arith_tac)
  arthan_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ a : (Num) -> Real, ∀ b : (Num) -> Real, !(a(n) == real_of_num(0)) && b(n) == real_of_num(0) && (∀ m : Num, sum(op_dot_dot(0, m), a) == b(m)) → (∃ d : Num, ODD(d) && variation(op_dot_dot(0, n), a) == variation(op_dot_dot(0, n), b) + d)"), t342))
}

///|
let arthan_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ARTHAN_LEMMA")

///|
/// `ARTHAN_LEMMA`
pub fn arthan_lemma() -> @kernel.Thm {
  arthan_lemma_c.get()
}

///|
/// VARIATION_OPPOSITE_ENDS
fn step_13() -> Unit raise {
  let t373 = @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@arith.odd_add(), opposite_signs()])), @calc_rat.asm_real_arith_tac)
  let t372 = @simp.asm_simp_tac(@list.List([@arith.lt_imp_le(), @iterate.in_numseg()]))
  let t374 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.ap_term_tac, @tactics.match_mp_tac(variation_split_numseg())), t372), t373])
  let t371 = @tactics.exists_tac(@term_syntax.parse_term("ODD(variation(op_dot_dot((m : Num), (p : Num)), (a : (Num) -> Real)) + variation(op_dot_dot(p, (n : Num)), a))"))
  let t370 = @tactics.match_mp_tac(@theorems.eq_trans())
  let t369 = @tactics.repeat_tac(@tactics.thenl(@tactics.ants_tac, @list.List([@int.asm_arith_tac, @tactics.disch_tac])))
  let t368 = @simp.asm_simp_tac(@list.List([@arith.lt_imp_le()]))
  let t367 = @tactics.first_x_assum(fn(x362 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x362
    let t365 = @term_syntax.parse_term("(m : Num)")
    let t366 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(p : Num)"), t365]), th))
    let t364 = @term_syntax.parse_term("(p : Num)")
    @tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num)"), t364]), th)), t366)
  })
  let t361 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(p : Num)"))(@tactics.strip_assume_tac))
  let t360 = @simp.rewrite_tac(@list.List([@class.not_imp()]))
  let t358 = @simp.gen_rewrite_rule(fn(x357 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x357
  }, @list.List([@class.not_forall_thm()]))
  let t375 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x359 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x354 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s355 = @tactics.mp_tac(x354)
      fn(x356 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s355(x356)
      }
    })(t358(x359))
  }), t360), t361), t367), t368), t369), t370), t371), @tactics.conj_tac), t374)
  let t351 = @simp.asm_rewrite_tac(@list.List([@calc_num.arith()]))
  let t352 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([variation_2()])), @class.cond_cases_tac), t351)
  let t350 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t349 = @tactics.repeat_tac(@tactics.strip_tac)
  let t348 = @simp.rewrite_tac(@list.List([@arith.le_refl(), @sets.in_insert(), @sets.not_in_empty()]))
  let t347 = @simp.asm_rewrite_tac(@list.List([@sets.insert_subset(), @iterate.in_numseg(), @sets.in_diff(), @sets.empty_subset()]))
  let t353 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.ap_term_tac, @tactics.match_mp_tac(variation_subset())), t347), t348), t349), t350), @int.asm_arith_tac), t352])
  let t346 = @tactics.exists_tac(@term_syntax.parse_term("ODD(variation({(m : Num), (n : Num)}, (a : (Num) -> Real)))"))
  let t376 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.eq_trans()), t346), @tactics.conj_tac), t353), t375])
  let t345 = @class.asm_cases_tac(@term_syntax.parse_term("∀ i : Num, (m : Num) < i && i < (n : Num) → (a : (Num) -> Real)(i) == real_of_num(0)"))
  let t344 = @tactics.repeat_tac(@tactics.strip_tac)
  let t343 = @wf.wf_induct_tac(@term_syntax.parse_term("(n : Num) - (m : Num)"))
  let t377 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t343), t344), t345), t376)
  variation_opposite_ends_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : (Num) -> Real, ∀ m : Num, ∀ n : Num, m <= n && !(a(m) == real_of_num(0)) && !(a(n) == real_of_num(0)) → ODD(variation(op_dot_dot(m, n), a)) == (a(m) * a(n) < real_of_num(0))"), t377))
}

///|
let variation_opposite_ends_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("VARIATION_OPPOSITE_ENDS")

///|
/// `VARIATION_OPPOSITE_ENDS`
pub fn variation_opposite_ends() -> @kernel.Thm {
  variation_opposite_ends_c.get()
}

///|
/// REAL_POLYFUN_SGN_AT_INFINITY
fn step_14() -> Unit raise {
  let t378 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@real.real_sgn()])), @calc_rat.real_arith_tac)
  let lemma = @tactics.prove(@term_syntax.parse_term("abs((x : Real)) < abs((y : Real)) → real_sgn(x + y) == real_sgn(y)"), t378)
  let t409 = @tactics.then_tac(@tactics.match_mp_tac(@real.real_pow_lt()), @calc_rat.asm_real_arith_tac)
  let t407 = @equal.gsym(@real.real_abs_nz())
  let t408 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.real_lt_ldiv_eq()), t407]))
  let t410 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@realax.real_mul_sym()])), t408), @calc_rat.asm_real_arith_tac), t409])
  let t406 = @tactics.match_mp_tac(@real.real_lt_rmul())
  let t411 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.real_abs_mul(), @real.real_abs_pow(), @realax.real_mul_assoc()])), t406), @tactics.conj_tac), t410)
  let t412 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@equal.gsym(@bool.conjunct2(@realax.real_pow()))])), @tactics.ap_term_tac), @int.asm_arith_tac), t411])
  let t413 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("pow((x : Real), (n : Num)) == x * pow(x, n - 1)"), fn(x403 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s404 = @tactics.subst1_tac(x403)
    fn(x405 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s404(x405)
    }
  }), t412)
  let t402 = @simp.asm_rewrite_tac(@list.List([]))
  let t401 = @tactics.match_mp_tac(@real.real_pow_mono())
  let t400 = @simp.rewrite_tac(@list.List([@real.real_abs_pos(), @real.real_abs_pow()]))
  let t399 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t398 = @simp.rewrite_tac(@list.List([@real.real_abs_mul()]))
  let t397 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t396 = @simp.rewrite_tac(@list.List([@iterate.finite_numseg(), @iterate.in_numseg()]))
  let t395 = @tactics.match_mp_tac(@iterate.sum_abs_le())
  let t414 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@iterate.sum_rmul())])), t395), t396), t397), @tactics.strip_tac), t398), t399), t400), t401), t402), @calc_rat.asm_real_arith_tac), t413])
  let t394 = @tactics.exists_tac(@term_syntax.parse_term("sum(op_dot_dot(0, (n : Num) - 1), (i : Num) => abs((a : (Num) -> Real)(i))) * pow(abs((x : Real)), n - 1)"))
  let t393 = @tactics.match_mp_tac(@realarith.real_let_trans())
  let t392 = @tactics.match_mp_tac(lemma)
  let t391 = @simp.asm_simp_tac(@list.List([@iterate.sum_clauses_right(), @arith.le_0(), @arith.le_1()]))
  let t390 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t389 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1) + (B : Real)"))
  let t387 = @simp.simp_tac(@list.List([@real.real_le_div(), @real.real_abs_pos(), @iterate.sum_pos_le_numseg()]))
  let t388 = @list.List([@tactics.then_tac(@simp.expand_tac("B"), t387), @tactics.all_tac])
  let t386 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (B : Real)"), fn(x383 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s384 = @tactics.assume_tac(x383)
    fn(x385 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s384(x385)
    }
  })
  let t382 = @simp.abbrev_tac(@term_syntax.parse_term("(B : Real) == sum(op_dot_dot(0, (n : Num) - 1), (i : Num) => abs((a : (Num) -> Real)(i))) / abs(a(n))"))
  let t380 = @simp.asm_rewrite_tac(@list.List([@real.real_lt_01(), @iterate.sum_sing_numseg()]))
  let t381 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)")), t380), @tactics.all_tac])
  let t379 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t415 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t379), t381), t382), t386), t388), t389), @tactics.conj_tac), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t390), @tactics.strip_tac), t391), t392), t393), t394), @tactics.conj_tac), t414)
  real_polyfun_sgn_at_infinity_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : (Num) -> Real, ∀ n : Num, !(a(n) == real_of_num(0)) → (∃ B : Real, real_of_num(0) < B && (∀ x : Real, B <= abs(x) → real_sgn(sum(op_dot_dot(0, n), (i : Num) => a(i) * pow(x, i))) == real_sgn(a(n) * pow(x, n))))"), t415))
}

///|
let real_polyfun_sgn_at_infinity_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_POLYFUN_SGN_AT_INFINITY")

///|
/// `REAL_POLYFUN_SGN_AT_INFINITY`
pub fn real_polyfun_sgn_at_infinity() -> @kernel.Thm {
  real_polyfun_sgn_at_infinity_c.get()
}

///|
/// REAL_POLYFUN_HAS_POSITIVE_ROOT
fn step_15() -> Unit raise {
  let t452 = @simp.rewrite_tac(@list.List([@iterate.sum_delta(), @iterate.in_numseg(), @arith.le_0()]))
  let t451 = @simp.asm_simp_tac(@list.List([@real.real_pow_zero(), @class.cond_rand(), @calc_int.real_mul_rzero(), @realarith.real_mul_rid()]))
  let t450 = @class.asm_cases_tac(@term_syntax.parse_term("(y : Real) == real_of_num(0)"))
  let t449 = @simp.simp_tac(@list.List([@realarith.real_lt_le()]))
  let t448 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Real)"))
  let t453 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.mono_exists()), t448), t449), t450), t451), t452), @calc_rat.asm_real_arith_tac)
  let t447 = @simp.rewrite_tac(@list.List([@realanalysis.real_continuous_on_id()]))
  let t446 = @tactics.match_mp_tac(@realanalysis.real_continuous_on_pow())
  let t445 = @tactics.match_mp_tac(@realanalysis.real_continuous_on_lmul())
  let t444 = @tactics.repeat_tac(@tactics.strip_tac)
  let t443 = @simp.rewrite_tac(@list.List([@iterate.finite_numseg(), @iterate.in_numseg()]))
  let t454 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.real_continuous_on_sum()), t443), t444), t445), t446), t447), t453])
  let t442 = @simp.asm_simp_tac(@list.List([@realarith.real_lt_imp_le()]))
  let t441 = @simp.rewrite_tac(@list.List([@realarith.real_mul_rid(), @calc_int.real_mul_rzero(), @iterate.sum_delta(), @iterate.in_numseg(), @arith.le_0()]))
  let t440 = @simp.asm_simp_tac(@list.List([@realarith.real_lt_imp_le(), @misc.in_real_interval(), @real.real_pow_zero(), @class.cond_rand()]))
  let t437 = @term_syntax.parse_term("real_of_num(0)")
  let t438 = @term_syntax.parse_term("(x : Real)")
  let t439 = @term_syntax.parse_term("real_of_num(0)")
  let t455 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Real) => sum(op_dot_dot(0, (n : Num)), (i : Num) => (a : (Num) -> Real)(i) * pow(x, i))"), t439, t438, t437]), @realanalysis.real_ivt_increasing())), t440), t441), t442), @tactics.ants_tac), t454)
  let t436 = @simp.rewrite_tac(@list.List([@realarith.real_lt_imp_le()]))
  let t435 = @simp.asm_simp_tac(@list.List([@real.real_sgn_eq(), @real.real_lt_mul(), @real.real_pow_lt(), @realax.real_gt()]))
  let t434 = @tactics.subgoal_then(@term_syntax.parse_term("real_sgn((a : (Num) -> Real)((n : Num)) * pow((x : Real), n)) == real_of_num(1)"), fn(x431 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s432 = @tactics.subst1_tac(x431)
    fn(x433 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s432(x433)
    }
  })
  let t427 = @term_syntax.parse_term("(x : Real)")
  let t430 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x421 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s422 = @tactics.assume_tac(x421)
    fn(x423 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s422(x423)
    }
  }, fn(x429 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x424 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s425 = @tactics.mp_tac(x424)
      fn(x426 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s425(x426)
      }
    })(((x428 : @kernel.Thm) => @bool.spec(t427, x428))(x429))
  }))
  let t420 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t419 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t418 = @simp.asm_simp_tac(@list.List([@real.real_lt_imp_nz()]))
  let t417 = @term_syntax.parse_term("(n : Num)")
  let t456 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(a : (Num) -> Real)"), t417]), real_polyfun_sgn_at_infinity())), t418), t419), t420), t430), @tactics.ants_tac), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t434), t435), t436), t455])
  let t416 = @tactics.subgoal_then(@term_syntax.parse_term("∃ x : Real, real_of_num(0) < x && real_of_num(0) <= sum(op_dot_dot(0, (n : Num)), (i : Num) => (a : (Num) -> Real)(i) * pow(x, i))"), @tactics.strip_assume_tac)
  let t457 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t416), t456)
  real_polyfun_has_positive_root_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : (Num) -> Real, ∀ n : Num, a(0) < real_of_num(0) && real_of_num(0) < a(n) → (∃ x : Real, real_of_num(0) < x && sum(op_dot_dot(0, n), (i : Num) => a(i) * pow(x, i)) == real_of_num(0))"), t457))
}

///|
let real_polyfun_has_positive_root_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_POLYFUN_HAS_POSITIVE_ROOT")

///|
/// `REAL_POLYFUN_HAS_POSITIVE_ROOT`
pub fn real_polyfun_has_positive_root() -> @kernel.Thm {
  real_polyfun_has_positive_root_c.get()
}

///|
/// ODD_VARIATION_POSITIVE_ROOT
fn step_16() -> Unit raise {
  let t541 = @tactics.first_x_assum(fn(x539 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_3 = x539
    @tactics.then_tac(@tactics.match_mp_tac(th_3), @int.asm_arith_tac)
  })
  let t538 = @simp.rewrite_tac(@list.List([@realarith.real_entire()]))
  let t537 = @list.List([@int.asm_arith_tac, @tactics.repeat_tac(@tactics.strip_tac)])
  let t536 = @simp.rewrite_tac(@list.List([@iterate.subset_numseg(), @iterate.in_numseg(), @sets.in_diff(), @class.de_morgan_thm()]))
  let t535 = @tactics.match_mp_tac(@iterate.sum_superset())
  let t534 = @tactics.disch_then(fn(x532 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x532
    @simp.rewrite_tac(@list.List([@equal.gsym(th_2)]))
  })
  let t531 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(p : Num)"), @iterate.sum_offset()))
  let t530 = @simp.once_rewrite_tac(@list.List([@arith.add_sym()]))
  let t529 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.real_pow_add()), @real.real_div_refl(), @realax.real_mul_lid()]))
  let t528 = @list.List([@meson.asm_meson_tac(@list.List([@calc_int.real_mul_lzero(), @realarith.real_lt_refl()])), @tactics.all_tac])
  let t527 = @class.asm_cases_tac(@term_syntax.parse_term("(a : (Num) -> Real)((q : Num)) == real_of_num(0)"))
  let t525 = @calc_rat.real_arith(@term_syntax.parse_term("(aq : Real) * (xp : Real) * ((api : Real) / aq * (xi : Real)) == aq / aq * (api * (xp * xi))"))
  let t526 = @simp.rewrite_tac(@list.List([@equal.gsym(@iterate.sum_lmul()), t525]))
  let t524 = @tactics.exists_tac(@term_syntax.parse_term("(a : (Num) -> Real)((q : Num)) * pow((x : Real), (p : Num))"))
  let t523 = @tactics.match_mp_tac(@calc_rat.real_ring(@term_syntax.parse_term("∀ a : Real, (y : Real) == a * (x : Real) → x == real_of_num(0) → y == real_of_num(0)")))
  let t522 = @simp.rewrite_tac(@list.List([]))
  let t521 = @tactics.match_mp_tac(@theorems.mono_and())
  let t520 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t519 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t517 = @simp.rewrite_tac(@list.List([@real.real_lt_inv_eq()]))
  let t515 = @equal.gsym(@real.real_inv_neg())
  let t516 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) < real_of_num(0)) == (real_of_num(0) < -x)")), t515]))
  let t512 = @simp.gen_rewrite_rule(fn(x511 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x511
  }, @list.List([opposite_signs()]))
  let t514 = @tactics.first_x_assum(fn(x513 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x508 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s509 = @tactics.mp_tac(x508)
      fn(x510 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s509(x510)
      }
    })(t512(x513))
  })
  let t518 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.real_div(), opposite_signs(), @real.real_mul_pos_lt()])), t514), t516), t517), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t507 = @simp.asm_simp_tac(@list.List([@arith.add_clauses(), @int.arith_rule(@term_syntax.parse_term("(p : Num) <= (q : Num) → p + (q - p) == q"))]))
  let t505 = @term_syntax.parse_term("(q : Num) - (p : Num)")
  let t506 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(i : Num) => (a : (Num) -> Real)((p : Num) + i) / a((q : Num))"), t505]), real_polyfun_has_positive_root()))
  let t503 = @tactics.first_x_assum(fn(x501 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x501
    @tactics.then_tac(@tactics.match_mp_tac(th_1), @int.asm_arith_tac)
  })
  let t500 = @list.List([@int.asm_arith_tac, @tactics.repeat_tac(@tactics.strip_tac)])
  let t499 = @simp.rewrite_tac(@list.List([@iterate.subset_numseg(), @iterate.in_numseg(), @sets.in_diff(), @class.de_morgan_thm()]))
  let t498 = @tactics.match_mp_tac(variation_subset())
  let t495 = @drule.match_mp(@meson.meson(@list.List([]), @term_syntax.parse_term("ODD((p : Num)) → p == (q : Num) → ODD(q)")))
  let t497 = @tactics.first_x_assum(fn(x496 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t495(x496))
  })
  let t504 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@equal.gsym(variation_opposite_ends())])), t497), t498), t499), @tactics.conj_tac), t500), t503), @tactics.all_tac])
  let t494 = @tactics.subgoal_then(@term_syntax.parse_term("(a : (Num) -> Real)((p : Num)) * a((q : Num)) < real_of_num(0)"), fn(x491 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s492 = @tactics.assume_tac(x491)
    fn(x493 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s492(x493)
    }
  })
  let t490 = @list.List([@meson.asm_meson_tac(@list.List([@arith.not_lt()])), @tactics.all_tac])
  let t489 = @tactics.subgoal_then(@term_syntax.parse_term("(p : Num) <= (q : Num)"), fn(x486 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s487 = @tactics.assume_tac(x486)
    fn(x488 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s487(x488)
    }
  })
  let t485 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(q : Num)"))(@tactics.strip_assume_tac))
  let t484 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((p : Bool) && !(q : Bool) → (r : Bool)) == (p && !r → q)"))]))
  let t483 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(p : Num)"))(@tactics.strip_assume_tac))
  let t482 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((p : Bool) → !((q : Bool) && (r : Bool))) == (p && q → !r)")), @iterate.in_numseg()]))
  let t481 = @simp.rewrite_tac(@list.List([@arith.num_max()]))
  let t480 = @simp.gen_rewrite_tac(fn(x477 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s478 = @equal.land_conv(x477)
    fn(x479 : @kernel.Term) -> @kernel.Thm raise {
      s478(x479)
    }
  }, @list.List([@arith.num_wop()]))
  let t476 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool) → (c : Bool)) == (a → a && b → c)"))]))
  let t474 = @simp.rewrite_tac(@list.List([@iterate.in_numseg(), @sets.sing_subset(), @arith.le_0()]))
  let t473 = @simp.asm_simp_tac(@list.List([@sets.in_diff()]))
  let t472 = @tactics.match_mp_tac(variation_subset())
  let t471 = @tactics.subgoal_then(@term_syntax.parse_term("variation(op_dot_dot(0, (n : Num)), (a : (Num) -> Real)) == variation({0}, a)"), fn(x468 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x468
    let t470 = @meson.asm_meson_tac(@list.List([variation_1(), @arith.odd()]))
    @tactics.then_tac(@tactics.subst_all_tac(th), t470)
  })
  let t475 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@meson.meson(@list.List([]), @term_syntax.parse_term("((∀ i : _, (P : (_) -> Bool)(i) → (Q : (_) -> Bool)(i)) → false) → (∃ i : _, P(i) && !Q(i))"))), @tactics.disch_tac), t471), t472), t473), t474), @tactics.all_tac])
  let t467 = @tactics.subgoal_then(@term_syntax.parse_term("∃ i : Num, IN(i, op_dot_dot(0, (n : Num))) && !((a : (Num) -> Real)(i) == real_of_num(0))"), fn(x464 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s465 = @tactics.mp_tac(x464)
    fn(x466 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s465(x466)
    }
  })
  let t462 = @simp.simp_tac(@list.List([@iterate.in_numseg()]))
  let t463 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(n : Num)")), t462), @tactics.all_tac])
  let t461 = @tactics.subgoal_then(@term_syntax.parse_term("∃ M : Num, ∀ i : Num, IN(i, op_dot_dot(0, (n : Num))) && !((a : (Num) -> Real)(i) == real_of_num(0)) → i <= M"), fn(x458 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s459 = @tactics.mp_tac(x458)
    fn(x460 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s459(x460)
    }
  })
  let t542 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t461), t463), t467), t475), t476), t480), t481), t482), t483), t484), t485), t489), t490), t494), t504), t506), t507), @tactics.ants_tac), t518), t519), t520), t521), t522), t523), t524), t526), t527), t528), t529), t530), t531), t534), t535), t536), @tactics.conj_tac), t537), t538), @tactics.disj1_tac), t541)
  odd_variation_positive_root_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : (Num) -> Real, ∀ n : Num, ODD(variation(op_dot_dot(0, n), a)) → (∃ x : Real, real_of_num(0) < x && sum(op_dot_dot(0, n), (i : Num) => a(i) * pow(x, i)) == real_of_num(0))"), t542))
}

///|
let odd_variation_positive_root_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ODD_VARIATION_POSITIVE_ROOT")

///|
/// `ODD_VARIATION_POSITIVE_ROOT`
pub fn odd_variation_positive_root() -> @kernel.Thm {
  odd_variation_positive_root_c.get()
}

///|
/// multiplicity
fn step_17() -> Unit raise {
  multiplicity_c.set(@pair.new_definition(@term_syntax.parse_term("(multiplicity : ((Real) -> Real, Real) -> Num)((f : (Real) -> Real), (r : Real)) == select((k : Num) => ∃ a : (Num) -> Real, ∃ n : Num, !(sum(op_dot_dot(0, n), (i : Num) => a(i) * pow(r, i)) == real_of_num(0)) && (∀ x : Real, f(x) == pow(x - r, k) * sum(op_dot_dot(0, n), (i : Num) => a(i) * pow(x, i))))")))
}

///|
let multiplicity_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("multiplicity")

///|
/// `multiplicity`
pub fn multiplicity() -> @kernel.Thm {
  multiplicity_c.get()
}

///|
/// MULTIPLICITY_UNIQUE
fn step_18() -> Unit raise {
  let t567 = @meson.asm_meson_tac(@list.List([@realanalysis.real_continuous_on_eq_real_continuous_at(), @metric.real_open_univ(), @sets.in_univ()]))
  let t568 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@realanalysis.real_continuous_atreal())])), t567)
  let t566 = @simp.rewrite_tac(@list.List([@equal.gsym(@realanalysis.reallim_null()), @realanalysis.reallim_atreal_id()]))
  let t565 = @tactics.match_mp_tac(@realanalysis.reallim_null_pow())
  let t569 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([])), t565), t566), @int.asm_arith_tac), t568])
  let t564 = @tactics.match_mp_tac(@realanalysis.reallim_mul())
  let t570 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.subst1_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) == real_of_num(0) * (g : (Real) -> Real)((r : Real))"))), t564), @tactics.conj_tac), t569)
  let t563 = @simp.asm_simp_tac(@list.List([@realarith.real_sub_0(), @int.arith_rule(@term_syntax.parse_term("(i : Num) < (j : Num) → i + (j - i) == j"))]))
  let t562 = @simp.asm_rewrite_tac(@list.List([@realax.real_mul_assoc(), @equal.gsym(@real.real_pow_add()), @real.real_pow_eq_0()]))
  let t561 = @tactics.exists_tac(@term_syntax.parse_term("pow((x : Real) - (r : Real), (i : Num))"))
  let t560 = @tactics.match_mp_tac(@calc_rat.real_ring(@term_syntax.parse_term("∀ a : Real, a * (x : Real) == a * (y : Real) && !(a == real_of_num(0)) → x == y")))
  let t559 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t558 = @simp.rewrite_tac(@list.List([@real.real_lt_01(), @calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < abs((x : Real) - (r : Real))) == !(x == r)"))]))
  let t557 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t571 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realanalysis.eventually_atreal()])), t557), t558), t559), @tactics.strip_tac), t560), t561), t562), t563), t570])
  let t556 = @simp.rewrite_tac(@list.List([]))
  let t555 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real) => pow(x - (r : Real), (j : Num) - (i : Num)) * (g : (Real) -> Real)(x)"))
  let t572 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.reallim_transform_eventually()), t555), t556), @tactics.conj_tac), t571)
  let t554 = @meson.asm_meson_tac(@list.List([@realanalysis.real_continuous_on_eq_real_continuous_at(), @metric.real_open_univ(), @sets.in_univ()]))
  let t573 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@realanalysis.real_continuous_atreal())])), t554), t572])
  let t553 = @simp.asm_rewrite_tac(@list.List([@realanalysis.trivial_limit_atreal()]))
  let t549 = @term_syntax.parse_term("real_of_num(0)")
  let t550 = @term_syntax.parse_term("(f : (Real) -> Real)((r : Real))")
  let t551 = @term_syntax.parse_term("(f : (Real) -> Real)")
  let t552 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("atreal((r : Real))"), t551, t550, t549]), @realanalysis.reallim_unique()))
  let t548 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("false → (p : Bool)")))
  let t547 = @tactics.repeat_tac(@tactics.strip_tac)
  let t545 = @term_syntax.parse_term("(j : Num)")
  let t546 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(i : Num)"), t545]))
  let t544 = @list.List([@meson.meson_tac(@list.List([])), @tactics.all_tac])
  let t543 = @simp.rewrite_tac(@list.List([]))
  let t574 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@arith.wlog_lt()), t543), @tactics.conj_tac), t544), t546), t547), t548), t552), t553), @tactics.conj_tac), t573)
  let lemma = @tactics.prove(@term_syntax.parse_term("∀ i : Num, ∀ j : Num, ∀ f : (Real) -> Real, ∀ g : (Real) -> Real, real_continuous_on(f, UNIV) && real_continuous_on(g, UNIV) && !(f((r : Real)) == real_of_num(0)) && !(g(r) == real_of_num(0)) → (∀ x : Real, pow(x - r, i) * f(x) == pow(x - r, j) * g(x)) → j == i"), t574)
  let t603 = @simp.asm_rewrite_tac(@list.List([]))
  let t601 = @term_syntax.parse_term("(m : Num)")
  let t602 = @tactics.map_every(fn(x598 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s599 = @tactics.exists_tac(x598)
    fn(x600 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s599(x600)
    }
  }, @list.List([@term_syntax.parse_term("(b : (Num) -> Real)"), t601]))
  let t604 = @tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x595 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s596 = @tactics.subst1_tac(x595)
    fn(x597 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s596(x597)
    }
  }), t602), t603)
  let t594 = @simp.rewrite_tac(@list.List([@realanalysis.real_continuous_on_id()]))
  let t593 = @tactics.match_mp_tac(@realanalysis.real_continuous_on_pow())
  let t592 = @tactics.match_mp_tac(@realanalysis.real_continuous_on_lmul())
  let t591 = @tactics.repeat_tac(@tactics.strip_tac)
  let t590 = @simp.rewrite_tac(@list.List([@iterate.finite_numseg(), @iterate.in_numseg()]))
  let t589 = @tactics.match_mp_tac(@realanalysis.real_continuous_on_sum())
  let t588 = @simp.asm_rewrite_tac(@list.List([]))
  let t587 = @tactics.match_mp_tac(lemma)
  let t586 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x580 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s581 = @tactics.assume_tac(x580)
    fn(x582 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s581(x582)
    }
  }, fn(x583 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s584 = @tactics.mp_tac(x583)
    fn(x585 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s584(x585)
    }
  }))
  let t605 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t586), t587), t588), @tactics.conj_tac), t589), t590), t591), t592), t593), t594), t604])
  let t579 = @simp.asm_simp_tac(@list.List([@theorems.left_imp_exists_thm()]))
  let t578 = @tactics.x_gen_tac(@term_syntax.parse_term("(j : Num)"))
  let t577 = @tactics.match_mp_tac(@class.select_unique())
  let t576 = @tactics.conv_tac(@equal.sym_conv)
  let t575 = @simp.rewrite_tac(@list.List([multiplicity()]))
  let t606 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t575), t576), t577), t578), @tactics.eq_tac), t579), t605)
  multiplicity_unique_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ a : _, ∀ r : Real, ∀ b : (Num) -> Real, ∀ m : Num, ∀ k : Num, (∀ x : Real, f(x) == pow(x - r, k) * sum(op_dot_dot(0, m), (j : Num) => b(j) * pow(x, j))) && !(sum(op_dot_dot(0, m), (j : Num) => b(j) * pow(r, j)) == real_of_num(0)) → k == multiplicity(f, r)"), t606))
}

///|
let multiplicity_unique_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MULTIPLICITY_UNIQUE")

///|
/// `MULTIPLICITY_UNIQUE`
pub fn multiplicity_unique() -> @kernel.Thm {
  multiplicity_unique_c.get()
}

///|
/// MULTIPLICITY_WORKS
fn step_19() -> Unit raise {
  let t694 = @simp.asm_rewrite_tac(@list.List([@realax.real_pow(), @realax.real_mul_lid()]))
  let t692 = @term_syntax.parse_term("(n : Num)")
  let t693 = @term_syntax.parse_term("(a : (Num) -> Real)")
  let t695 = @tactics.then_tac(@tactics.map_every(fn(x689 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s690 = @tactics.exists_tac(x689)
    fn(x691 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s690(x691)
    }
  }, @list.List([@term_syntax.parse_term("0"), t693, t692])), t694)
  let t688 = @simp.asm_rewrite_tac(@list.List([@realax.real_pow(), @equal.gsym(@realax.real_mul_assoc())]))
  let t687 = @tactics.repeat_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.mono_exists()), @tactics.gen_tac))
  let t686 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(k : Num)"))(fn(x683 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x683
    let t685 = @tactics.mp_tac(th)
    @tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("SUC((k : Num))")), t685)
  }))
  let t681 = @simp.asm_simp_tac(@list.List([@arith.sub_add(), @arith.le_1(), @iterate.sum_sing_numseg(), @realax.real_pow(), @realarith.real_mul_rid(), @int.arith_rule(@term_syntax.parse_term("(n : Num) - (n - 1) - 1 == 0"))]))
  let t680 = @simp.rewrite_tac(@list.List([]))
  let t679 = @simp.expand_tac("b")
  let t678 = @simp.rewrite_tac(@list.List([@iterate.in_numseg(), @arith.le_refl(), @arith.le_0()]))
  let t682 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(n : Num) - 1")), t678), t679), t680), t681), @tactics.all_tac])
  let t674 = @term_syntax.parse_term("(b : (Num) -> Real)")
  let t677 = @tactics.disch_then(fn(x676 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x671 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s672 = @tactics.mp_tac(x671)
      fn(x673 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s672(x673)
      }
    })(((x675 : @kernel.Thm) => @bool.spec(t674, x675))(x676))
  })
  let t667 = @term_syntax.parse_term("(n : Num) - 1")
  let t670 = @tactics.first_x_assum(fn(x669 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x664 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s665 = @tactics.mp_tac(x664)
      fn(x666 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s665(x666)
      }
    })(((x668 : @kernel.Thm) => @bool.spec(t667, x668))(x669))
  })
  let t661 = @simp.gen_rewrite_rule(fn(x660 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x660
  }, @list.List([@equal.gsym(@class.fun_eq_thm())]))
  let t663 = @tactics.first_x_assum(fn(x662 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x657 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s658 = @tactics.assume_tac(x657)
      fn(x659 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s658(x659)
      }
    })(t661(x662))
  })
  let t656 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t654 = @simp.abbrev_tac(@term_syntax.parse_term("(b : (Num) -> Real)((j : Num)) == sum(op_dot_dot(j + 1, (n : Num)), (i : Num) => (a : (Num) -> Real)(i) * pow((r : Real), i - j - 1))"))
  let t653 = @simp.asm_simp_tac(@list.List([@arith.le_1(), @real.real_sub_rzero()]))
  let t648 = @term_syntax.parse_term("(n : Num)")
  let t649 = @term_syntax.parse_term("(r : Real)")
  let t650 = @term_syntax.parse_term("(x : Real)")
  let t651 = @bool.ispecl(@list.List([@term_syntax.parse_term("(a : (Num) -> Real)"), t650, t649, t648]), @iterate.real_sub_polyfun())
  let t652 = @tactics.mp_tac(@bool.gen(@term_syntax.parse_term("(x : Real)"), t651))
  let t646 = @meson.asm_meson_tac(@list.List([]))
  let t645 = @simp.rewrite_tac(@list.List([@realax.real_pow(), @realarith.real_mul_rid()]))
  let t644 = @simp.asm_rewrite_tac(@list.List([@iterate.numseg_sing(), @sets.in_sing(), @theorems.unwind_thm2(), @iterate.sum_sing()]))
  let t647 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("sum(op_dot_dot(0, (n : Num)), (i : Num) => (a : (Num) -> Real)(i) * pow((r : Real), i)) == real_of_num(0)")), t644), t645), t646), @tactics.all_tac])
  let t696 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0")), t647), t652), t653), t654), t656), t663), t670), @tactics.ants_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t677), @tactics.ants_tac), t682), t686), t687), @tactics.strip_tac), t688), t695])
  let t643 = @class.asm_cases_tac(@term_syntax.parse_term("sum(op_dot_dot(0, (n : Num)), (i : Num) => (a : (Num) -> Real)(i) * pow((r : Real), i)) == real_of_num(0)"))
  let t642 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t639 = @list.List([@meson.asm_meson_tac(@list.List([])), @int.asm_arith_tac])
  let t638 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) == (n : Num)"))
  let t637 = @simp.asm_rewrite_tac(@list.List([]))
  let t636 = @tactics.exists_tac(@term_syntax.parse_term("(i : Num)"))
  let t635 = @simp.rewrite_tac(@list.List([@iterate.in_numseg()]))
  let t634 = @tactics.first_x_assum(@tactics.x_choose_then(@term_syntax.parse_term("(i : Num)"))(fn(x631 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s632 = @tactics.mp_tac(x631)
    fn(x633 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s632(x633)
    }
  }))
  let t630 = @tactics.disch_then(@tactics.match_mp_tac)
  let t629 = @simp.rewrite_tac(@list.List([@calc_int.real_mul_lzero(), @calc_int.real_add_rid()]))
  let t628 = @simp.asm_simp_tac(@list.List([@iterate.sum_clauses_right(), @arith.le_0(), @arith.le_1()]))
  let t624 = @term_syntax.parse_term("(a : (Num) -> Real)")
  let t627 = @tactics.disch_then(fn(x626 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x621 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s622 = @tactics.mp_tac(x621)
      fn(x623 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s622(x623)
      }
    })(((x625 : @kernel.Thm) => @bool.spec(t624, x625))(x626))
  })
  let t617 = @term_syntax.parse_term("(n : Num) - 1")
  let t620 = @tactics.first_x_assum(fn(x619 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x614 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s615 = @tactics.mp_tac(x614)
      fn(x616 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s615(x616)
      }
    })(((x618 : @kernel.Thm) => @bool.spec(t617, x618))(x619))
  })
  let t613 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t612 = @simp.asm_rewrite_tac(@list.List([@iterate.numseg_sing(), @sets.in_sing(), @theorems.unwind_thm2()]))
  let t640 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0")), t612), t613), @tactics.disch_tac), t620), @tactics.ants_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t627), t628), t629), t630), t634), t635), @tactics.strip_tac), t636), t637), t638), t639), @tactics.all_tac])
  let t611 = @class.asm_cases_tac(@term_syntax.parse_term("(a : (Num) -> Real)((n : Num)) == real_of_num(0)"))
  let t610 = @tactics.x_gen_tac(@term_syntax.parse_term("(a : (Num) -> Real)"))
  let t609 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t608 = @tactics.match_mp_tac(@arith.num_wf())
  let t607 = @tactics.conv_tac(@equal.once_depth_conv(@class.select_conv))
  let t697 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([multiplicity()])), t607), @tactics.gen_tac), t608), t609), @tactics.disch_tac), t610), t611), t640), t642), t643), t696)
  multiplicity_works_c.set(@tactics.prove(@term_syntax.parse_term("∀ r : Real, ∀ n : Num, ∀ a : (Num) -> Real, (∃ i : Num, IN(i, op_dot_dot(0, n)) && !(a(i) == real_of_num(0))) → (∃ b : (Num) -> Real, ∃ m : Num, !(sum(op_dot_dot(0, m), (i : Num) => b(i) * pow(r, i)) == real_of_num(0)) && (∀ x : Real, sum(op_dot_dot(0, n), (i : Num) => a(i) * pow(x, i)) == pow(x - r, multiplicity((x : Real) => sum(op_dot_dot(0, n), (i : Num) => a(i) * pow(x, i)), r)) * sum(op_dot_dot(0, m), (i : Num) => b(i) * pow(x, i))))"), t697))
}

///|
let multiplicity_works_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MULTIPLICITY_WORKS")

///|
/// `MULTIPLICITY_WORKS`
pub fn multiplicity_works() -> @kernel.Thm {
  multiplicity_works_c.get()
}

///|
/// MULTIPLICITY_OTHER_ROOT
fn step_20() -> Unit raise {
  let t773 = @simp.rewrite_tac(@list.List([@real.real_mul_ac()]))
  let t772 = @tactics.match_mp_tac(@iterate.sum_eq_numseg())
  let t769 = @simp.simp_tac(@list.List([@calc_int.real_mul_lzero(), @calc_int.real_add_rid(), @equal.gsym(@iterate.sum_lmul())]))
  let t768 = @simp.rewrite_tac(@list.List([@arith.add_sub(), @int.arith_rule(@term_syntax.parse_term("!((n : Num) + 1 <= n)"))]))
  let t770 = @tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@iterate.sum_clauses_right(), @arith.le_0(), @int.arith_rule(@term_syntax.parse_term("0 < (n : Num) + 1"))])), t768), t769)
  let t767 = @simp.rewrite_tac(@list.List([@equal.gsym(@iterate.sum_lmul()), @arith.add_sub(), @real.real_pow_add(), @real.real_pow_1()]))
  let t766 = @simp.rewrite_tac(@list.List([@calc_int.real_mul_lzero(), @realax.real_add_lid(), @int.arith_rule(@term_syntax.parse_term("0 < (i : Num) + 1"))]))
  let t765 = @simp.rewrite_tac(@list.List([@iterate.sum_offset(), @arith.lt_refl()]))
  let t764 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t762 = @simp.simp_tac(@list.List([@iterate.sum_clauses_left()]))
  let t771 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@int.arith_rule(@term_syntax.parse_term("0 <= (n : Num) + 1"))), t762), t764), t765), t766), t767), t770])
  let t761 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t760 = @simp.rewrite_tac(@list.List([@real.real_sub_rdistrib(), @iterate.sum_sub_numseg()]))
  let t759 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) + 1"))
  let t758 = @tactics.exists_tac(@term_syntax.parse_term("(i : Num) => (if 0 < i { (a : (Num) -> Real)(i - 1) } else { real_of_num(0) }) - (if i <= (n : Num) { (r : Real) * a(i) } else { real_of_num(0) })"))
  let t757 = @simp.asm_rewrite_tac(@list.List([@realax.real_pow(), @equal.gsym(@realax.real_mul_assoc())]))
  let t756 = @tactics.disch_then(fn(x755 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x752 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s753 = @tactics.assume_tac(x752)
      fn(x754 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s753(x754)
      }
    })(@equal.gsym(x755))
  })
  let t750 = @term_syntax.parse_term("(n : Num)")
  let t751 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(a : (Num) -> Real)"), t750]))
  let t749 = @simp.rewrite_tac(@list.List([@theorems.left_imp_exists_thm()]))
  let t744 = @term_syntax.parse_term("(c : (Num) -> Real)")
  let t745 = @list.List([@term_syntax.parse_term("(p : Num)"), t744])
  let t748 = @tactics.first_x_assum(fn(x747 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x741 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s742 = @tactics.mp_tac(x741)
      fn(x743 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s742(x743)
      }
    })(((x746 : @kernel.Thm) => @bool.specl(t745, x746))(x747))
  })
  let t739 = @simp.asm_rewrite_tac(@list.List([@realax.real_pow(), @realax.real_mul_lid()]))
  let t738 = @term_syntax.parse_term("(p : Num)")
  let t740 = @list.List([@tactics.then_tac(@tactics.map_every(fn(x735 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s736 = @tactics.exists_tac(x735)
    fn(x737 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s736(x737)
    }
  }, @list.List([@term_syntax.parse_term("(c : (Num) -> Real)"), t738])), t739), @tactics.all_tac])
  let t734 = @tactics.repeat_tac(@tactics.gen_tac)
  let t733 = @tactics.pop_assum_list(fn(_ : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t729 = @term_syntax.parse_term("(m : Num)")
  let t730 = @term_syntax.parse_term("(p : Num)")
  let t731 = @tactics.map_every(fn(x727 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let t = x727
    @tactics.spec_tac(t, t)
  }, @list.List([@term_syntax.parse_term("(c : (Num) -> Real)"), t730, t729]))
  let t725 = @simp.asm_rewrite_tac(@list.List([@realarith.real_entire(), @real.real_pow_eq_0(), @realarith.real_sub_0()]))
  let t724 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_ring(@term_syntax.parse_term("((r : Real) * (x : Real) == (s : Real) * (r * (y : Real))) == (r == real_of_num(0) || s * y == x)"))]))
  let t726 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.mono_exists()), @tactics.gen_tac)), @tactics.strip_tac), t724), t725)])
  let t723 = @tactics.subgoal_then(@term_syntax.parse_term("∃ b : (Num) -> Real, ∃ q : Num, ∀ x : Real, sum(op_dot_dot(0, q), (j : Num) => b(j) * pow(x, j)) == pow(x - (r : Real), (m : Num)) * sum(op_dot_dot(0, (p : Num)), (i : Num) => (c : (Num) -> Real)(i) * pow(x, i))"), fn(x720 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s721 = @tactics.mp_tac(x720)
    fn(x722 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s721(x722)
    }
  })
  let t719 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x712 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s713 = @tactics.assume_tac(x712)
    fn(x714 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s713(x714)
    }
  }, fn(x718 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x715 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s716 = @tactics.assume_tac(x715)
      fn(x717 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s716(x717)
      }
    })(@equal.gsym(x718))
  }))
  let t710 = @term_syntax.parse_term("(p : Num)")
  let t711 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(c : (Num) -> Real)"), t710]))
  let t709 = @simp.rewrite_tac(@list.List([@theorems.left_imp_exists_thm()]))
  let t708 = @simp.asm_rewrite_tac(@list.List([]))
  let t705 = @term_syntax.parse_term("(a : (Num) -> Real)")
  let t706 = @term_syntax.parse_term("(n : Num)")
  let t707 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(s : Real)"), t706, t705]), multiplicity_works()))
  let t704 = @simp.rewrite_tac(@list.List([]))
  let t703 = @tactics.match_mp_tac(multiplicity_unique())
  let t702 = @tactics.conv_tac(@equal.sym_conv)
  let t701 = @tactics.disch_then(@tactics.conjuncts_then(fn(x698 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s699 = @tactics.assume_tac(x698)
    fn(x700 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s699(x700)
    }
  }))
  let t774 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t701), t702), t703), t704), t707), t708), t709), t711), t719), t723), t726), t731), t733), @nums.induct_tac), t734), t740), t748), t749), t751), t756), t757), t758), t759), t760), t761), @tactics.binop_tac), t771), t772), t773)
  multiplicity_other_root_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : (Num) -> Real, ∀ n : Num, ∀ r : Real, ∀ s : Real, !(r == s) && (∃ i : Num, IN(i, op_dot_dot(0, n)) && !(a(i) == real_of_num(0))) → multiplicity((x : Real) => pow(x - r, (m : Num)) * sum(op_dot_dot(0, n), (i : Num) => a(i) * pow(x, i)), s) == multiplicity((x : Real) => sum(op_dot_dot(0, n), (i : Num) => a(i) * pow(x, i)), s)"), t774))
}

///|
let multiplicity_other_root_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MULTIPLICITY_OTHER_ROOT")

///|
/// `MULTIPLICITY_OTHER_ROOT`
pub fn multiplicity_other_root() -> @kernel.Thm {
  multiplicity_other_root_c.get()
}

///|
/// VARIATION_POSITIVE_ROOT_FACTOR
fn step_21() -> Unit raise {
  let t857 = @simp.asm_simp_tac(@list.List([@real.real_lt_imp_nz()]))
  let t856 = @simp.asm_simp_tac(@list.List([@calc_int.real_mul_rneg(), @realarith.real_entire(), @real.real_neg_eq_0(), @real.real_pow_eq_0()]))
  let t855 = @simp.asm_simp_tac(@list.List([@real.real_lt_mul_eq(), @real.real_pow_lt()]))
  let t854 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) * (y : Real) < real_of_num(0)) == (real_of_num(0) < x * -y)"))]))
  let t851 = @calc_rat.real_arith(@term_syntax.parse_term("-(x : Real) * -(y : Real) == x * y"))
  let t852 = @equal.gsym(@real.real_pow_add())
  let t853 = @simp.simp_tac(@list.List([@class.not_imp(), @equal.gsym(@theorems.conj_assoc()), t852, t851]))
  let t850 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * (x : Real) * ((b : Real) * (x' : Real)) == x * x' * (a * b)"))]))
  let t849 = @simp.rewrite_tac(@list.List([variation()]))
  let t845 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @calc_rat.real_arith_tac)])
  let t844 = @tactics.subgoal_then(@term_syntax.parse_term("(i : Num) == (n : Num)"), fn(x841 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s842 = @tactics.subst_all_tac(x841)
    fn(x843 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s842(x843)
    }
  })
  let t840 = @list.List([@int.arith_tac, @tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), @tactics.strip_tac)])
  let t839 = @simp.rewrite_tac(@list.List([@iterate.subset_numseg(), @sets.in_diff(), @iterate.in_numseg()]))
  let t846 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(variation_subset()), t839), @tactics.conj_tac), t840), t844), t845), @tactics.all_tac])
  let t838 = @tactics.exists_tac(@term_syntax.parse_term("variation(op_dot_dot(0, (n : Num) - 1), (i : Num) => -(b : (Num) -> Real)(i) * pow((r : Real), i + 1))"))
  let t837 = @tactics.match_mp_tac(@theorems.eq_trans())
  let t835 = @simp.simp_tac(@list.List([@iterate.in_numseg()]))
  let t836 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(variation_eq()), t835), @tactics.all_tac])
  let t834 = @tactics.exists_tac(@term_syntax.parse_term("variation(op_dot_dot(0, (n : Num)), (i : Num) => -(b : (Num) -> Real)(i) * pow((r : Real), i + 1))"))
  let t847 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.eq_trans()), t834), @tactics.conj_tac), t836), t837), t838), @tactics.conj_tac), t846)
  let t832 = @simp.simp_tac(@list.List([@iterate.in_numseg()]))
  let t833 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(variation_eq()), t832), @tactics.all_tac])
  let t831 = @tactics.exists_tac(@term_syntax.parse_term("variation(op_dot_dot(0, (n : Num)), (i : Num) => (a : (Num) -> Real)(i) * pow((r : Real), i))"))
  let t848 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.eq_trans()), t831), @tactics.conj_tac), t833), t847])
  let t830 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(x' : Num) == (x : Num) && (y' : Num) == (y : Num) → x' == y' + (d : Num) → x == y + d")))
  let t829 = @simp.rewrite_tac(@list.List([]))
  let t828 = @tactics.match_mp_tac(@theorems.mono_and())
  let t827 = @tactics.x_gen_tac(@term_syntax.parse_term("(d : Num)"))
  let t858 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.mono_exists()), t827), t828), t829), t830), @tactics.conj_tac), t848), t849), t850), t853), t854), t855), t856), t857)
  let t824 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@iterate.numseg())]))
  let t823 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((j : Num) <= (n : Num)) → ((0 <= (i : Num) && i <= j) && i <= n) == (0 <= i && i <= n)"))]))
  let t825 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@iterate.sum_restrict_set()), @iterate.in_numseg()])), t823), t824)
  let t822 = @simp.asm_simp_tac(@list.List([@iterate.sum_combine_r(), @arith.le_0()]))
  let t821 = @simp.simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(j : Num) + 1 <= (k : Num) → k - j - 1 + (j + 1) == k"))]))
  let t818 = @equal.gsym(@realax.real_mul_assoc())
  let t819 = @equal.gsym(@real.real_pow_add())
  let t820 = @simp.rewrite_tac(@list.List([@equal.gsym(@iterate.sum_rmul()), t819, t818]))
  let t817 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) == -(b : Real) * (c : Real)) == (a + b * c == real_of_num(0))"))]))
  let t815 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t816 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@simp.simp_tac(@list.List([])), t815)])
  let t826 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∀ i : Num, i <= (j : Num) → i <= (n : Num)"), fn(x811 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s812 = @tactics.mp_tac(x811)
    fn(x813 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s812(x813)
    }
  }), t816), t817), t820), t821), t822), t825])
  let t810 = @simp.asm_rewrite_tac(@list.List([]))
  let t809 = @class.asm_cases_tac(@term_syntax.parse_term("(j : Num) <= (n : Num)"))
  let t808 = @simp.rewrite_tac(@list.List([]))
  let t807 = @simp.expand_tac("b")
  let t859 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(j : Num)")), t807), t808), t809), t810), t826), t858])
  let t806 = @simp.asm_simp_tac(@list.List([@realarith.real_entire(), @real.real_pow_eq_0(), @real.real_lt_imp_nz(), @calc_int.real_neg_0(), @arith.le_refl()]))
  let t803 = @term_syntax.parse_term("(i : Num) => if i <= (n : Num) { -(b : (Num) -> Real)(i) * pow((r : Real), i + 1) } else { real_of_num(0) }")
  let t804 = @term_syntax.parse_term("(i : Num) => if i <= (n : Num) { (a : (Num) -> Real)(i) * pow((r : Real), i) } else { real_of_num(0) }")
  let t805 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(n : Num)"), t804, t803]), arthan_lemma()))
  let t801 = @tactics.match_mp_tac(@iterate.sum_eq_0_numseg())
  let t800 = @simp.rewrite_tac(@list.List([]))
  let t802 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("b"), t800), t801), @int.arith_tac), @tactics.all_tac])
  let t799 = @tactics.subgoal_then(@term_syntax.parse_term("(b : (Num) -> Real)((n : Num)) == real_of_num(0)"), fn(x796 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s797 = @tactics.assume_tac(x796)
    fn(x798 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s797(x798)
    }
  })
  let t793 = @simp.rewrite_tac(@list.List([]))
  let t792 = @simp.expand_tac("b")
  let t791 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t789 = @simp.asm_simp_tac(@list.List([@arith.le_1(), @real.real_sub_rzero()]))
  let t785 = @term_syntax.parse_term("(n : Num)")
  let t786 = @term_syntax.parse_term("(r : Real)")
  let t787 = @term_syntax.parse_term("(x : Real)")
  let t788 = @bool.specl(@list.List([@term_syntax.parse_term("(a : (Num) -> Real)"), t787, t786, t785]), @iterate.real_sub_polyfun())
  let t794 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.gen(@term_syntax.parse_term("(x : Real)"), t788)), t789), t791), t792), t793)
  let t784 = @simp.asm_rewrite_tac(@list.List([@realax.real_pow(), @realarith.real_mul_rid()]))
  let t783 = @simp.asm_simp_tac(@list.List([@iterate.sum_sing_numseg(), @int.arith_rule(@term_syntax.parse_term("(n : Num) - (n - 1) - 1 == 0"))]))
  let t782 = @simp.asm_simp_tac(@list.List([@arith.sub_add(), @arith.le_1()]))
  let t781 = @simp.rewrite_tac(@list.List([]))
  let t795 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("b"), t781), t782), t783), t784), t794, @tactics.all_tac])
  let t780 = @tactics.repeat_tac(@tactics.conj_tac)
  let t779 = @tactics.exists_tac(@term_syntax.parse_term("(b : (Num) -> Real)"))
  let t778 = @simp.abbrev_tac(@term_syntax.parse_term("(b : (Num) -> Real) == ((j : Num) => sum(op_dot_dot(j + 1, (n : Num)), (i : Num) => (a : (Num) -> Real)(i) * pow((r : Real), i - j - 1)))"))
  let t776 = @meson.meson_tac(@list.List([]))
  let t777 = @list.List([@tactics.then_tac(@simp.asm_simp_tac(@list.List([@iterate.sum_clauses_numseg(), @realax.real_pow(), @realarith.real_mul_rid()])), t776), @tactics.strip_tac])
  let t775 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t860 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t775), t777), t778), t779), t780), t795), t799), t802), t805), t806), @tactics.ants_tac), t859)
  variation_positive_root_factor_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : (Num) -> Real, ∀ n : Num, ∀ r : Real, !(a(n) == real_of_num(0)) && real_of_num(0) < r && sum(op_dot_dot(0, n), (i : Num) => a(i) * pow(r, i)) == real_of_num(0) → (∃ b : (Num) -> Real, !(b(n - 1) == real_of_num(0)) && (∀ x : Real, sum(op_dot_dot(0, n), (i : Num) => a(i) * pow(x, i)) == (x - r) * sum(op_dot_dot(0, n - 1), (i : Num) => b(i) * pow(x, i))) && (∃ d : Num, ODD(d) && variation(op_dot_dot(0, n), a) == variation(op_dot_dot(0, n - 1), b) + d))"), t860))
}

///|
let variation_positive_root_factor_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("VARIATION_POSITIVE_ROOT_FACTOR")

///|
/// `VARIATION_POSITIVE_ROOT_FACTOR`
pub fn variation_positive_root_factor() -> @kernel.Thm {
  variation_positive_root_factor_c.get()
}

///|
/// VARIATION_POSITIVE_ROOT_MULTIPLE_FACTOR
fn step_22() -> Unit raise {
  let t938 = @simp.asm_rewrite_tac(@list.List([@arith.suc_sub1(), @arith.even_add(), @arith.even_mult(), @calc_num.arith()]))
  let t937 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(p : Num)"))(fn(x934 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s935 = @tactics.subst1_tac(x934)
    fn(x936 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s935(x936)
    }
  }))
  let t933 = @simp.gen_rewrite_tac(fn(x930 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s931 = @equal.land_conv(x930)
    fn(x932 : @kernel.Term) -> @kernel.Thm raise {
      s931(x932)
    }
  }, @list.List([@arith.odd_exists()]))
  let t929 = @tactics.undisch_tac(@term_syntax.parse_term("ODD((d : Num))"))
  let t926 = @tactics.exists_tac(@term_syntax.parse_term("(d : Num) - 1"))
  let t925 = @tactics.repeat_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@int.asm_arith_tac, @tactics.all_tac])))
  let t924 = @simp.asm_rewrite_tac(@list.List([@real.real_pow_1()]))
  let t922 = @term_syntax.parse_term("(n : Num) - 1")
  let t923 = @term_syntax.parse_term("1")
  let t927 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(fn(x919 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s920 = @tactics.exists_tac(x919)
    fn(x921 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s920(x921)
    }
  }, @list.List([@term_syntax.parse_term("(c : (Num) -> Real)"), t923, t922])), t924), t925), t926)
  let t918 = @tactics.exists_tac(@term_syntax.parse_term("(d : Num) - 1 + (e : Num)"))
  let t917 = @simp.rewrite_tac(@list.List([@arith.add1(), @arith.add_assoc()]))
  let t916 = @tactics.repeat_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@int.asm_arith_tac, @tactics.all_tac])))
  let t915 = @simp.asm_rewrite_tac(@list.List([@realax.real_pow(), @realax.real_mul_assoc()]))
  let t914 = @tactics.exists_tac(@term_syntax.parse_term("SUC((k : Num))"))
  let t913 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(e : Num)"))(@tactics.strip_assume_tac))
  let t912 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(fn(x906 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s907 = @tactics.assume_tac(x906)
    fn(x908 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s907(x908)
    }
  }, fn(x909 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s910 = @tactics.mp_tac(x909)
    fn(x911 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s910(x911)
    }
  })))
  let t905 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(k : Num)"))(fn(x902 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s903 = @tactics.mp_tac(x902)
    fn(x904 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s903(x904)
    }
  }))
  let t901 = @tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)"))
  let t900 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t899 = @simp.once_rewrite_tac(@list.List([@theorems.swap_exists_thm()]))
  let t898 = @tactics.x_gen_tac(@term_syntax.parse_term("(b : (Num) -> Real)"))
  let t897 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t896 = @simp.asm_rewrite_tac(@list.List([]))
  let t892 = @term_syntax.parse_term("(c : (Num) -> Real)")
  let t895 = @list.List([@int.asm_arith_tac, @tactics.disch_then(fn(x894 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x889 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s890 = @tactics.mp_tac(x889)
      fn(x891 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s890(x891)
      }
    })(((x893 : @kernel.Thm) => @bool.spec(t892, x893))(x894))
  })])
  let t886 = @term_syntax.parse_term("(n : Num) - 1")
  let t928 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.first_x_assum(fn(x888 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x883 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s884 = @tactics.mp_tac(x883)
      fn(x885 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s884(x885)
      }
    })(((x887 : @kernel.Thm) => @bool.spec(t886, x887))(x888))
  }), @tactics.ants_tac), t895), t896), t897), t898), t899), t900), t901), t905), t912), t913), t914), t915), t916), t917), t918), t927])
  let t882 = @class.asm_cases_tac(@term_syntax.parse_term("sum(op_dot_dot(0, (n : Num) - 1), (i : Num) => (c : (Num) -> Real)(i) * pow((r : Real), i)) == real_of_num(0)"))
  let t881 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d : Num)"))(@tactics.strip_assume_tac))
  let t880 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(fn(x874 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s875 = @tactics.assume_tac(x874)
    fn(x876 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s875(x876)
    }
  }, fn(x877 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s878 = @tactics.mp_tac(x877)
    fn(x879 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s878(x879)
    }
  })))
  let t873 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(c : (Num) -> Real)"))(fn(x870 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s871 = @tactics.mp_tac(x870)
    fn(x872 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s871(x872)
    }
  }))
  let t869 = @simp.asm_rewrite_tac(@list.List([]))
  let t866 = @term_syntax.parse_term("(r : Real)")
  let t867 = @term_syntax.parse_term("(n : Num)")
  let t868 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(a : (Num) -> Real)"), t867, t866]), variation_positive_root_factor()))
  let t864 = @meson.meson_tac(@list.List([]))
  let t865 = @list.List([@tactics.then_tac(@simp.asm_simp_tac(@list.List([@iterate.sum_clauses_numseg(), @realax.real_pow(), @realarith.real_mul_rid()])), t864), @tactics.strip_tac])
  let t863 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t862 = @tactics.x_gen_tac(@term_syntax.parse_term("(a : (Num) -> Real)"))
  let t861 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t939 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@arith.num_wf())), t861), @tactics.disch_tac), t862), t863), t865), t868), t869), t873), t880), t881), t882), t928), t929), t933), t937), t938), @int.arith_tac)
  variation_positive_root_multiple_factor_c.set(@tactics.prove(@term_syntax.parse_term("∀ r : Real, ∀ n : Num, ∀ a : (Num) -> Real, !(a(n) == real_of_num(0)) && real_of_num(0) < r && sum(op_dot_dot(0, n), (i : Num) => a(i) * pow(r, i)) == real_of_num(0) → (∃ b : (Num) -> Real, ∃ k : Num, ∃ m : Num, 0 < k && m < n && !(b(m) == real_of_num(0)) && (∀ x : Real, sum(op_dot_dot(0, n), (i : Num) => a(i) * pow(x, i)) == pow(x - r, k) * sum(op_dot_dot(0, m), (i : Num) => b(i) * pow(x, i))) && !(sum(op_dot_dot(0, m), (j : Num) => b(j) * pow(r, j)) == real_of_num(0)) && (∃ d : Num, EVEN(d) && variation(op_dot_dot(0, n), a) == variation(op_dot_dot(0, m), b) + (k + d)))"), t939))
}

///|
let variation_positive_root_multiple_factor_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("VARIATION_POSITIVE_ROOT_MULTIPLE_FACTOR")

///|
/// `VARIATION_POSITIVE_ROOT_MULTIPLE_FACTOR`
pub fn variation_positive_root_multiple_factor() -> @kernel.Thm {
  variation_positive_root_multiple_factor_c.get()
}

///|
/// VARIATION_POSITIVE_ROOT_MULTIPLICITY_FACTOR
fn step_23() -> Unit raise {
  let t964 = @simp.asm_rewrite_tac(@list.List([]))
  let t962 = @term_syntax.parse_term("(m : Num)")
  let t963 = @tactics.map_every(fn(x959 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s960 = @tactics.exists_tac(x959)
    fn(x961 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s960(x961)
    }
  }, @list.List([@term_syntax.parse_term("(b : (Num) -> Real)"), t962]))
  let t958 = @tactics.match_mp_tac(multiplicity_unique())
  let t957 = @tactics.conv_tac(@equal.sym_conv)
  let t956 = @tactics.subgoal_then(@term_syntax.parse_term("multiplicity((x : Real) => sum(op_dot_dot(0, (n : Num)), (i : Num) => (a : (Num) -> Real)(i) * pow(x, i)), (r : Real)) == (k : Num)"), fn(x954 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x954
    @simp.asm_rewrite_tac(@list.List([th]))
  })
  let t953 = @tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)"))
  let t952 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t951 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(k : Num)"))(fn(x948 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s949 = @tactics.mp_tac(x948)
    fn(x950 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s949(x950)
    }
  }))
  let t947 = @tactics.x_gen_tac(@term_syntax.parse_term("(b : (Num) -> Real)"))
  let t946 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t943 = @drule.match_mp(variation_positive_root_multiple_factor())
  let t945 = @tactics.disch_then(fn(x944 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x940 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s941 = @tactics.mp_tac(x940)
      fn(x942 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s941(x942)
      }
    })(t943(x944))
  })
  let t965 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t945), t946), t947), t951), t952), t953), @tactics.disch_tac), t956), t957), t958), t963), t964)
  variation_positive_root_multiplicity_factor_c.set(@tactics.prove(@term_syntax.parse_term("∀ r : Real, ∀ n : Num, ∀ a : (Num) -> Real, !(a(n) == real_of_num(0)) && real_of_num(0) < r && sum(op_dot_dot(0, n), (i : Num) => a(i) * pow(r, i)) == real_of_num(0) → (∃ b : (Num) -> Real, ∃ m : Num, m < n && !(b(m) == real_of_num(0)) && (∀ x : Real, sum(op_dot_dot(0, n), (i : Num) => a(i) * pow(x, i)) == pow(x - r, multiplicity((x : Real) => sum(op_dot_dot(0, n), (i : Num) => a(i) * pow(x, i)), r)) * sum(op_dot_dot(0, m), (i : Num) => b(i) * pow(x, i))) && !(sum(op_dot_dot(0, m), (j : Num) => b(j) * pow(r, j)) == real_of_num(0)) && (∃ d : Num, EVEN(d) && variation(op_dot_dot(0, n), a) == variation(op_dot_dot(0, m), b) + (multiplicity((x : Real) => sum(op_dot_dot(0, n), (i : Num) => a(i) * pow(x, i)), r) + d)))"), t965))
}

///|
let variation_positive_root_multiplicity_factor_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("VARIATION_POSITIVE_ROOT_MULTIPLICITY_FACTOR")

///|
/// `VARIATION_POSITIVE_ROOT_MULTIPLICITY_FACTOR`
pub fn variation_positive_root_multiplicity_factor() -> @kernel.Thm {
  variation_positive_root_multiplicity_factor_c.get()
}

///|
/// DESCARTES_RULE_OF_SIGNS
fn step_24() -> Unit raise {
  let t1135 = @simp.rewrite_tac(@list.List([@calc_int.real_mul_lzero(), @iterate.sum_0()]))
  let t1134 = @simp.asm_simp_tac(@list.List([]))
  let t1133 = @tactics.undisch_tac(@term_syntax.parse_term("!(sum(op_dot_dot(0, (m : Num)), (j : Num) => (b : (Num) -> Real)(j) * pow((r : Real), j)) == real_of_num(0))"))
  let t1132 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1131 = @simp.rewrite_tac(@list.List([@meson.meson(@list.List([]), @term_syntax.parse_term("(∃ i : _, (P : (_) -> Bool)(i) && (Q : (_) -> Bool)(i)) == !(∀ i : _, P(i) → !Q(i))"))]))
  let t1130 = @tactics.match_mp_tac(multiplicity_other_root())
  let t1129 = @tactics.conv_tac(@equal.sym_conv)
  let t1128 = @tactics.first_x_assum(fn(x1119 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let t_1 = x1119
    @simp.gen_rewrite_tac(fn(x1127 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x1121 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s1122 = @equal.rand_conv(x1121)
        fn(x1123 : @kernel.Term) -> @kernel.Thm raise {
          s1122(x1123)
        }
      })((fn(x1124 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s1125 = @equal.land_conv(x1124)
        fn(x1126 : @kernel.Term) -> @kernel.Thm raise {
          s1125(x1126)
        }
      })(x1127))
    }, @list.List([t_1]))
  })
  let t1118 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t1117 = @tactics.x_gen_tac(@term_syntax.parse_term("(s : Real)"))
  let t1116 = @tactics.match_mp_tac(@iterate.nsum_eq())
  let t1115 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(s1 : Num) == (s2 : Num) → s1 + (m : Num) == m + s2")))
  let t1114 = @simp.asm_rewrite_tac(@list.List([]))
  let t1111 = @simp.gen_rewrite_rule(fn(x1110 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x1110
  }, @list.List([@equal.gsym(@class.fun_eq_thm())]))
  let t1113 = @tactics.first_x_assum(fn(x1112 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1107 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1108 = @tactics.assume_tac(x1107)
      fn(x1109 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1108(x1109)
      }
    })(t1111(x1112))
  })
  let t1105 = @tactics.then_tac(@simp.simp_tac(@list.List([@iterate.nsum_clauses(), @sets.in_elim_thm()])), @tactics.disch_tac)
  let t1104 = @simp.asm_rewrite_tac(@list.List([@iterate.in_numseg(), @arith.le_0(), @arith.le_refl()]))
  let t1103 = @tactics.exists_tac(@term_syntax.parse_term("(m : Num)"))
  let t1102 = @simp.simp_tac(@list.List([@sets.subset(), @sets.in_elim_thm(), @iterate.real_polyfun_finite_roots()]))
  let t1101 = @tactics.exists_tac(@term_syntax.parse_term("{(r : Real) | sum(op_dot_dot(0, (m : Num)), (i : Num) => (b : (Num) -> Real)(i) * pow(r, i)) == real_of_num(0)}"))
  let t1106 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.finite_subset()), t1101), t1102), t1103), t1104), t1105])
  let t1100 = @tactics.subgoal_then(@term_syntax.parse_term("FINITE({(r : Real) | real_of_num(0) < r && sum(op_dot_dot(0, (m : Num)), (i : Num) => (b : (Num) -> Real)(i) * pow(r, i)) == real_of_num(0)})"), fn(x1097 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1098 = @tactics.mp_tac(x1097)
    fn(x1099 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1098(x1099)
    }
  })
  let t1093 = @simp.asm_rewrite_tac(@list.List([]))
  let t1092 = @class.asm_cases_tac(@term_syntax.parse_term("(s : Real) == (r : Real)"))
  let t1091 = @tactics.first_x_assum(fn(x1090 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(_ : (@kernel.Term, @kernel.Thm)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      @tactics.all_tac
    })(@bool.spec_var(x1090))
  })
  let t1088 = @tactics.x_gen_tac(@term_syntax.parse_term("(s : Real)"))
  let t1087 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_elim_thm(), @sets.in_delete()]))
  let t1086 = @simp.rewrite_tac(@list.List([@realarith.real_entire(), @real.real_pow_eq_0(), @realarith.real_sub_0()]))
  let t1094 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_asm_rewrite_tac(@list.List([])), t1086), t1087), t1088), t1091), t1092), t1093)
  let t1085 = @meson.asm_meson_tac(@list.List([]))
  let t1095 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_elim_thm()])), t1085), t1094])
  let t1096 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("IN((x : _), (s : (_) -> Bool)) && DELETE(s, x) == (t : (_) -> Bool) → s == INSERT(x, t)"))), @tactics.conj_tac), t1095), @tactics.all_tac])
  let t1084 = @tactics.subgoal_then(@term_syntax.parse_term("{(r : Real) | real_of_num(0) < r && sum(op_dot_dot(0, (n : Num)), (i : Num) => (a : (Num) -> Real)(i) * pow(r, i)) == real_of_num(0)} == INSERT((r : Real), {(r : Real) | real_of_num(0) < r && sum(op_dot_dot(0, (m : Num)), (i : Num) => (b : (Num) -> Real)(i) * pow(r, i)) == real_of_num(0)})"), fn(x1081 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1082 = @tactics.subst1_tac(x1081)
    fn(x1083 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1082(x1083)
    }
  })
  let t1080 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(x : Num) + (y : Num) == (z : Num) → x + (d1 : Num) + (y + (d2 : Num)) == z + (d1 + d2)")))
  let t1079 = @list.List([@simp.asm_rewrite_tac(@list.List([@arith.even_add()])), @tactics.all_tac])
  let t1078 = @tactics.exists_tac(@term_syntax.parse_term("(d1 : Num) + (d2 : Num)"))
  let t1076 = @tactics.conjuncts_then2(fn(x1070 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1071 = @tactics.assume_tac(x1070)
    fn(x1072 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1071(x1072)
    }
  }, fn(x1073 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1074 = @tactics.subst_all_tac(x1073)
    fn(x1075 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1074(x1075)
    }
  })
  let t1077 = @tactics.first_x_assum(@tactics.x_choose_then(@term_syntax.parse_term("(d2 : Num)"))(t1076))
  let t1068 = @tactics.conjuncts_then2(fn(x1062 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1063 = @tactics.assume_tac(x1062)
    fn(x1064 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1063(x1064)
    }
  }, fn(x1065 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1066 = @tactics.subst_all_tac(x1065)
    fn(x1067 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1066(x1067)
    }
  })
  let t1069 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d1 : Num)"))(t1068))
  let t1060 = @simp.asm_rewrite_tac(@list.List([@iterate.in_numseg(), @arith.le_refl(), @arith.le_0()]))
  let t1061 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(m : Num)")), t1060), @tactics.all_tac])
  let t1056 = @term_syntax.parse_term("(b : (Num) -> Real)")
  let t1059 = @tactics.disch_then(fn(x1058 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1053 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1054 = @tactics.mp_tac(x1053)
      fn(x1055 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1054(x1055)
      }
    })(((x1057 : @kernel.Thm) => @bool.spec(t1056, x1057))(x1058))
  })
  let t1052 = @list.List([@simp.asm_rewrite_tac(@list.List([])), @tactics.all_tac])
  let t1048 = @term_syntax.parse_term("(m : Num)")
  let t1051 = @tactics.first_x_assum(fn(x1050 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1045 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1046 = @tactics.mp_tac(x1045)
      fn(x1047 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1046(x1047)
      }
    })(((x1049 : @kernel.Thm) => @bool.spec(t1048, x1049))(x1050))
  })
  let t1044 = @tactics.disch_then(@tactics.repeat_tcl(@tactics.conjuncts_then)(fn(x1041 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1042 = @tactics.assume_tac(x1041)
    fn(x1043 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1042(x1043)
    }
  }))
  let t1039 = @term_syntax.parse_term("(m : Num)")
  let t1040 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(b : (Num) -> Real)"), t1039]))
  let t1038 = @simp.asm_rewrite_tac(@list.List([@theorems.left_imp_exists_thm()]))
  let t1035 = @term_syntax.parse_term("(a : (Num) -> Real)")
  let t1036 = @term_syntax.parse_term("(n : Num)")
  let t1037 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(r : Real)"), t1036, t1035]), variation_positive_root_multiplicity_factor()))
  let t1034 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Real)"))
  let t1033 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm(), @theorems.left_imp_exists_thm()]))
  let t1030 = @simp.gen_rewrite_rule(fn(x1029 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x1029
  }, @list.List([@equal.gsym(@sets.member_not_empty())]))
  let t1032 = @tactics.first_x_assum(fn(x1031 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1026 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1027 = @tactics.mp_tac(x1026)
      fn(x1028 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1027(x1028)
      }
    })(t1030(x1031))
  })
  let t1024 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t1021 = @drule.match_mp(odd_variation_positive_root())
  let t1023 = @tactics.disch_then(fn(x1022 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1018 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1019 = @tactics.mp_tac(x1018)
      fn(x1020 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1019(x1020)
      }
    })(t1021(x1022))
  })
  let t1017 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@arith.not_odd())]))
  let t1016 = @simp.rewrite_tac(@list.List([@theorems.unwind_thm1()]))
  let t1015 = @simp.once_rewrite_tac(@list.List([@theorems.conj_sym()]))
  let t1025 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@iterate.nsum_clauses(), @arith.add_clauses()])), t1015), t1016), t1017), t1023), t1024), @tactics.all_tac])
  let t1014 = @class.asm_cases_tac(@term_syntax.parse_term("{(r : Real) | real_of_num(0) < r && sum(op_dot_dot(0, (n : Num)), (i : Num) => (a : (Num) -> Real)(i) * pow(r, i)) == real_of_num(0)} == {}"))
  let t1012 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t1008 = @tactics.subgoal_then(@term_syntax.parse_term("(i : Num) == (n : Num)"), fn(x1006 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x1006
    @simp.asm_rewrite_tac(@list.List([th_1]))
  })
  let t1005 = @list.List([@int.asm_arith_tac, @tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), @tactics.strip_tac)])
  let t1004 = @simp.rewrite_tac(@list.List([@iterate.subset_numseg(), @sets.in_diff(), @iterate.in_numseg()]))
  let t1003 = @tactics.match_mp_tac(variation_subset())
  let t1002 = @tactics.disch_then(fn(x1001 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1000 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x997 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s998 = @tactics.subst1_tac(x997)
        fn(x999 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s998(x999)
        }
      })(@equal.sym(x1000))
    })(@bool.conjunct2(x1001))
  })
  let t996 = @simp.rewrite_tac(@list.List([@calc_int.real_mul_lzero(), @calc_int.real_add_rid()]))
  let t995 = @simp.asm_simp_tac(@list.List([@arith.le_0(), @arith.le_1(), @iterate.sum_clauses_right()]))
  let t994 = @tactics.x_gen_tac(@term_syntax.parse_term("(d : Num)"))
  let t1009 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.mono_exists()), t994), t995), t996), t1002), t1003), t1004), @tactics.conj_tac), t1005), t1008), @int.asm_arith_tac)
  let t1010 = @list.List([@meson.asm_meson_tac(@list.List([@iterate.in_numseg(), @int.arith_rule(@term_syntax.parse_term("(i : Num) <= (n : Num) → i <= n - 1 || i == n"))])), t1009])
  let t990 = @term_syntax.parse_term("(a : (Num) -> Real)")
  let t993 = @list.List([@int.asm_arith_tac, @tactics.disch_then(fn(x992 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x987 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s988 = @tactics.mp_tac(x987)
      fn(x989 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s988(x989)
      }
    })(((x991 : @kernel.Thm) => @bool.spec(t990, x991))(x992))
  })])
  let t983 = @term_syntax.parse_term("(n : Num) - 1")
  let t986 = @tactics.first_x_assum(fn(x985 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x980 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s981 = @tactics.mp_tac(x980)
      fn(x982 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s981(x982)
      }
    })(((x984 : @kernel.Thm) => @bool.spec(t983, x984))(x985))
  })
  let t979 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.disch_tac])
  let t978 = @simp.asm_rewrite_tac(@list.List([@iterate.numseg_sing(), @sets.in_sing(), @theorems.unwind_thm2()]))
  let t1013 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0")), t978), t979), t986), @tactics.ants_tac), t993), @tactics.ants_tac), t1010), t1012])
  let t977 = @class.asm_cases_tac(@term_syntax.parse_term("(a : (Num) -> Real)((n : Num)) == real_of_num(0)"))
  let t976 = @tactics.x_gen_tac(@term_syntax.parse_term("(a : (Num) -> Real)"))
  let t975 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t974 = @tactics.match_mp_tac(@arith.num_wf())
  let t972 = @term_syntax.parse_term("(n : Num)")
  let t973 = @tactics.map_every(fn(x970 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let t = x970
    @tactics.spec_tac(t, t)
  }, @list.List([@term_syntax.parse_term("(a : (Num) -> Real)"), t972]))
  let t969 = @tactics.disch_then(fn(x967 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x967
    @simp.rewrite_tac(@list.List([th]))
  })
  let t966 = @simp.rewrite_tac(@list.List([@theorems.imp_conj()]))
  let t1136 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t966), t969), t973), t974), t975), @tactics.disch_tac), t976), t977), t1013), t1014), t1025), t1032), t1033), t1034), @tactics.strip_tac), t1037), t1038), t1040), t1044), t1051), @tactics.ants_tac), t1052), t1059), @tactics.ants_tac), t1061), t1069), t1077), t1078), @tactics.conj_tac), t1079), t1080), t1084), t1096), t1100), t1106), t1113), t1114), t1115), t1116), t1117), t1118), @tactics.strip_tac), t1128), t1129), t1130), t1131), t1132), t1133), t1134), t1135)
  descartes_rule_of_signs_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ a : (Num) -> Real, ∀ n : Num, f == ((x : Real) => sum(op_dot_dot(0, n), (i : Num) => a(i) * pow(x, i))) && (∃ i : Num, IN(i, op_dot_dot(0, n)) && !(a(i) == real_of_num(0))) → (∃ d : Num, EVEN(d) && variation(op_dot_dot(0, n), a) == nsum({(r : Real) | real_of_num(0) < r && f(r) == real_of_num(0)}, (r : Real) => multiplicity(f, r)) + d)"), t1136))
}

///|
let descartes_rule_of_signs_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DESCARTES_RULE_OF_SIGNS")

///|
/// `DESCARTES_RULE_OF_SIGNS`
pub fn descartes_rule_of_signs() -> @kernel.Thm {
  descartes_rule_of_signs_c.get()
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
}
