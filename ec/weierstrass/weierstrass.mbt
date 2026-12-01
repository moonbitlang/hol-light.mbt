// Translated from upstream EC/weierstrass.ml; edit this file directly.

///|
/// weierstrass_point
fn step_1() -> Unit raise {
  weierstrass_point_c.set(@define.define_(@term_syntax.parse_term("(weierstrass_point : (Ring[A], Option[(A, A)]) -> Bool)((f : Ring[A]), NONE) == true && weierstrass_point(f, SOME(((x : A), (y : A)))) == (IN(x, ring_carrier(f)) && IN(y, ring_carrier(f)))")))
}

///|
let weierstrass_point_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("weierstrass_point")

///|
/// `weierstrass_point`
pub fn weierstrass_point() -> @kernel.Thm {
  weierstrass_point_c.get()
}

///|
/// weierstrass_curve
fn step_2() -> Unit raise {
  weierstrass_curve_c.set(@define.define_(@term_syntax.parse_term("(weierstrass_curve : ((Ring[A], A, A), Option[(A, A)]) -> Bool)(((f : Ring[A]), (a : A), (b : A)), NONE) == true && weierstrass_curve((f, a, b), SOME(((x : A), (y : A)))) == (IN(x, ring_carrier(f)) && IN(y, ring_carrier(f)) && ring_pow(f, y, 2) == ring_add(f, ring_pow(f, x, 3), ring_add(f, ring_mul(f, a, x), b)))")))
}

///|
let weierstrass_curve_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("weierstrass_curve")

///|
/// `weierstrass_curve`
pub fn weierstrass_curve() -> @kernel.Thm {
  weierstrass_curve_c.get()
}

///|
/// weierstrass_neg
fn step_3() -> Unit raise {
  weierstrass_neg_c.set(@define.define_(@term_syntax.parse_term("(weierstrass_neg : ((Ring[A], A, A), Option[(A, A)]) -> Option[(A, A)])(((f : Ring[A]), (a : A), (b : A)), NONE) == NONE && weierstrass_neg((f, a, b), SOME(((x : A), (y : A)))) == SOME((x, ring_neg(f, y)))")))
}

///|
let weierstrass_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("weierstrass_neg")

///|
/// `weierstrass_neg`
pub fn weierstrass_neg() -> @kernel.Thm {
  weierstrass_neg_c.get()
}

///|
/// weierstrass_add
fn step_4() -> Unit raise {
  weierstrass_add_c.set(@define.define_(@term_syntax.parse_term("(∀ y : Option[(A, A)], (weierstrass_add : ((Ring[A], A, A), Option[(A, A)], Option[(A, A)]) -> Option[(A, A)])(((f : Ring[A]), (a : A), (b : A)), NONE, y) == y) && (∀ x : Option[(A, A)], weierstrass_add((f, a, b), x, NONE) == x) && (∀ x1 : A, ∀ y1 : A, ∀ x2 : A, ∀ y2 : A, weierstrass_add((f, a, b), SOME((x1, y1)), SOME((x2, y2))) == (if x1 == x2 { if y1 == y2 && !(y1 == ring_0(f)) { LET((m : A) => LET_END(LET((x3 : A) => LET_END(LET((y3 : A) => LET_END(SOME((x3, y3))), ring_sub(f, ring_mul(f, m, ring_sub(f, x1, x3)), y1))), ring_sub(f, ring_pow(f, m, 2), ring_mul(f, ring_of_num(f, 2), x1)))), ring_div(f, ring_add(f, ring_mul(f, ring_of_num(f, 3), ring_pow(f, x1, 2)), a), ring_mul(f, ring_of_num(f, 2), y1))) } else { NONE } } else { LET((m : A) => LET_END(LET((x3 : A) => LET_END(LET((y3 : A) => LET_END(SOME((x3, y3))), ring_sub(f, ring_mul(f, m, ring_sub(f, x1, x3)), y1))), ring_sub(f, ring_pow(f, m, 2), ring_add(f, x1, x2)))), ring_div(f, ring_sub(f, y2, y1), ring_sub(f, x2, x1))) }))")))
}

///|
let weierstrass_add_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("weierstrass_add")

///|
/// `weierstrass_add`
pub fn weierstrass_add() -> @kernel.Thm {
  weierstrass_add_c.get()
}

///|
/// weierstrass_nonsingular
fn step_5() -> Unit raise {
  weierstrass_nonsingular_c.set(@define.define_(@term_syntax.parse_term("(weierstrass_nonsingular : ((Ring[A], A, A)) -> Bool)(((f : Ring[A]), (a : A), (b : A))) == !(ring_add(f, ring_mul(f, ring_of_num(f, 4), ring_pow(f, a, 3)), ring_mul(f, ring_of_num(f, 27), ring_pow(f, b, 2))) == ring_0(f))")))
}

///|
let weierstrass_nonsingular_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("weierstrass_nonsingular")

///|
/// `weierstrass_nonsingular`
pub fn weierstrass_nonsingular() -> @kernel.Thm {
  weierstrass_nonsingular_c.get()
}

///|
/// weierstrass_group
fn step_6() -> Unit raise {
  weierstrass_group_c.set(@define.define_(@term_syntax.parse_term("(weierstrass_group : ((Ring[A], A, A)) -> Group[Option[(A, A)]])(((f : Ring[A]), (a : A), (b : A))) == group((weierstrass_curve((f, a, b)), NONE, weierstrass_neg((f, a, b)), weierstrass_add((f, a, b))))")))
}

///|
let weierstrass_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("weierstrass_group")

///|
/// `weierstrass_group`
pub fn weierstrass_group() -> @kernel.Thm {
  weierstrass_group_c.get()
}

///|
let finite_weierstrass_curve_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FINITE_WEIERSTRASS_CURVE")

///|
/// `FINITE_WEIERSTRASS_CURVE`
pub fn finite_weierstrass_curve() -> @kernel.Thm {
  finite_weierstrass_curve_c.get()
}

///|
let card_bound_weierstrass_curve_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CARD_BOUND_WEIERSTRASS_CURVE")

///|
/// `CARD_BOUND_WEIERSTRASS_CURVE`
pub fn card_bound_weierstrass_curve() -> @kernel.Thm {
  card_bound_weierstrass_curve_c.get()
}

///|
/// FINITE_WEIERSTRASS_CURVE, CARD_BOUND_WEIERSTRASS_CURVE
fn step_7() -> Unit raise {
  let t15 = @simp.asm_simp_tac(@list.List([@ringtheory.field_imp_integral_domain()]))
  let t14 = @tactics.match_mp_tac(@misc.finite_quadratic_curve())
  let t13 = @tactics.match_mp_tac(@sets.finite_card_le_image())
  let t12 = @simp.rewrite_tac(@list.List([@sets.finite_sing(), @sets.card_sing(), @arith.le_refl()]))
  let t10 = @tactics.match_mp_tac(@sets.finite_card_le_union())
  let t9 = @simp.simp_tac(@list.List([@sets.in_()]))
  let t8 = @simp.rewrite_tac(@list.List([weierstrass_curve()]))
  let t7 = @simp.rewrite_tac(@list.List([@sets.in_()]))
  let t6 = @simp.rewrite_tac(@list.List([@ind_types.option_distinct(), @sets.in_cross()]))
  let t11 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([weierstrass_curve(), @sets.subset(), @ind_types.forall_option_thm(), @sets.in_union(), @sets.in_sing(), @sets.in_image(), @ind_types.option_inj(), @pair.forall_pair_thm(), @sets.in_elim_pair_thm(), @theorems.unwind_thm1()])), t6), t7), t8), t9), t10])
  let t5 = @tactics.exists_tac(@term_syntax.parse_term("UNION(IMAGE(SOME, {((x : A), (y : A)) | IN(x, ring_carrier((f : Ring[A]))) && IN(y, ring_carrier(f)) && ring_pow(f, y, 2) == ring_add(f, ring_pow(f, x, 3), ring_add(f, ring_mul(f, (a : A), x), (b : A)))}), {NONE})"))
  let t4 = @tactics.match_mp_tac(@sets.finite_card_le_subset())
  let t3 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((p : Bool) → (q : Bool)) && (p → (r : Bool))) == (p → q && r)"))]))
  let t2 = @tactics.repeat_tac(@tactics.gen_tac)
  let t16 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.and_forall_thm()])), t2), t3), @tactics.strip_tac), t4), t5), @tactics.conj_tac), t11), t12), t13), t14), t15)
  let t17 = (@term_syntax.parse_term("(∀ f : Ring[A], ∀ a : A, ∀ b : A, field(f) && FINITE(ring_carrier(f)) → FINITE(weierstrass_curve((f, a, b)))) && (∀ f : Ring[A], ∀ a : A, ∀ b : A, field(f) && FINITE(ring_carrier(f)) → CARD(weierstrass_curve((f, a, b))) <= 2 * CARD(ring_carrier(f)) + 1)"), t16)
  let (finite_weierstrass_curve, card_bound_weierstrass_curve) = @bool.conj_pair((fn(x1 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x1.0, x1.1)
  })(t17))
  finite_weierstrass_curve_c.set(finite_weierstrass_curve)
  card_bound_weierstrass_curve_c.set(card_bound_weierstrass_curve)
}

///|
/// WEIERSTRASS_CURVE_IMP_POINT
fn step_8() -> Unit raise {
  let t18 = @simp.simp_tac(@list.List([weierstrass_curve(), weierstrass_point()]))
  let t19 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@ind_types.forall_option_thm(), @pair.forall_pair_thm()])), t18)
  weierstrass_curve_imp_point_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[_], ∀ a : _, ∀ b : _, ∀ p : Option[(_, _)], weierstrass_curve((f, a, b), p) → weierstrass_point(f, p)"), t19))
}

///|
let weierstrass_curve_imp_point_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WEIERSTRASS_CURVE_IMP_POINT")

///|
/// `WEIERSTRASS_CURVE_IMP_POINT`
pub fn weierstrass_curve_imp_point() -> @kernel.Thm {
  weierstrass_curve_imp_point_c.get()
}

///|
/// WEIERSTRASS_POINT_NEG
fn step_9() -> Unit raise {
  let t20 = @simp.simp_tac(@list.List([weierstrass_neg(), weierstrass_point(), @ringtheory.ring_neg_v1()]))
  let t21 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@ind_types.forall_option_thm(), @pair.forall_pair_thm()])), t20)
  weierstrass_point_neg_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : Option[(A, A)], weierstrass_point(f, p) → weierstrass_point(f, weierstrass_neg((f, a, b), p))"), t21))
}

///|
let weierstrass_point_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WEIERSTRASS_POINT_NEG")

///|
/// `WEIERSTRASS_POINT_NEG`
pub fn weierstrass_point_neg() -> @kernel.Thm {
  weierstrass_point_neg_c.get()
}

///|
/// WEIERSTRASS_POINT_ADD
fn step_10() -> Unit raise {
  let t25 = @tactics.repeat_tac(@tactics.strip_tac)
  let t24 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([weierstrass_point()]))))
  let t23 = @tactics.repeat_tac(@tactics.strip_tac)
  let t22 = @simp.simp_tac(@list.List([weierstrass_add(), weierstrass_point(), @pair.let_def(), @pair.let_end_def()]))
  let t26 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@ind_types.forall_option_thm(), @pair.forall_pair_thm()])), t22), t23), t24), t25), @ringtheory.ring_carrier_tac)
  weierstrass_point_add_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : Option[(A, A)], ∀ q : Option[(A, A)], IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && weierstrass_point(f, p) && weierstrass_point(f, q) → weierstrass_point(f, weierstrass_add((f, a, b), p, q))"), t26))
}

///|
let weierstrass_point_add_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WEIERSTRASS_POINT_ADD")

///|
/// `WEIERSTRASS_POINT_ADD`
pub fn weierstrass_point_add() -> @kernel.Thm {
  weierstrass_point_add_c.get()
}

///|
/// WEIERSTRASS_CURVE_0
fn step_11() -> Unit raise {
  let t27 = @simp.rewrite_tac(@list.List([weierstrass_curve()]))
  weierstrass_curve_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, weierstrass_curve((f, a, b), NONE)"), t27))
}

///|
let weierstrass_curve_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WEIERSTRASS_CURVE_0")

///|
/// `WEIERSTRASS_CURVE_0`
pub fn weierstrass_curve_0() -> @kernel.Thm {
  weierstrass_curve_0_c.get()
}

///|
/// WEIERSTRASS_CURVE_NEG
fn step_12() -> Unit raise {
  let t29 = @tactics.conv_tac(@ringtheory.integral_domain_rule)
  let t28 = @tactics.repeat_tac(@tactics.gen_tac)
  let t30 = @tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@ind_types.forall_option_thm(), @pair.forall_pair_thm(), @ringtheory.ring_neg_v1(), weierstrass_curve(), weierstrass_neg()])), t28), t29)
  weierstrass_curve_neg_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : Option[(A, A)], integral_domain(f) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && weierstrass_curve((f, a, b), p) → weierstrass_curve((f, a, b), weierstrass_neg((f, a, b), p))"), t30))
}

///|
let weierstrass_curve_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WEIERSTRASS_CURVE_NEG")

///|
/// `WEIERSTRASS_CURVE_NEG`
pub fn weierstrass_curve_neg() -> @kernel.Thm {
  weierstrass_curve_neg_c.get()
}

///|
/// WEIERSTRASS_CURVE_ADD
fn step_13() -> Unit raise {
  let t64 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t63 = @tactics.repeat_tac(@tactics.strip_tac)
  let t62 = @simp.rewrite_tac(@list.List([weierstrass_curve()]))
  let t61 = @tactics.repeat_tac(@pair.let_tac)
  let t59 = @list.List([@ringtheory.field_tac, @tactics.then_tac(fn(x58 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    @ringtheory.ring_pull_div_tac(x58.0, x58.1)
  }, @ringtheory.ring_tac)])
  let t57 = @tactics.subgoal_then(@term_syntax.parse_term("!(ring_of_num((f : Ring[A]), 2) == ring_0(f))"), fn(x54 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s55 = @tactics.assume_tac(x54)
    fn(x56 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s55(x56)
    }
  })
  let t53 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t52 = @tactics.repeat_tac(@tactics.strip_tac)
  let t51 = @simp.rewrite_tac(@list.List([weierstrass_curve()]))
  let t60 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@equal.top_depth_conv(@pair.let_conv)), t51), t52), t53), t57), t59), @tactics.all_tac, @tactics.all_tac, @tactics.all_tac])
  let t50 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x47 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s48 = @tactics.subst_all_tac(x47)
    fn(x49 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s48(x49)
    }
  }))
  let t46 = @tactics.repeat_tac(@tactics.first_x_assum(@tactics.conjuncts_then(fn(x43 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s44 = @tactics.assume_tac(x43)
    fn(x45 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s44(x45)
    }
  })))
  let t42 = @tactics.repeat_tac(@tactics.first_x_assum(@tactics.disj_cases_then(fn(x39 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s40 = @tactics.assume_tac(x39)
    fn(x41 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s40(x41)
    }
  })))
  let t38 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@class.de_morgan_thm()])))
  let t37 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([]))))
  let t33 = @term_syntax.parse_term("(y2 : A)")
  let t34 = @term_syntax.parse_term("(x2 : A)")
  let t35 = @term_syntax.parse_term("(y1 : A)")
  let t36 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x1 : A)"), t35, t34, t33]))
  let t32 = @simp.simp_tac(@list.List([@ind_types.forall_option_thm(), @pair.forall_pair_thm(), @ringtheory.ring_add_v1(), weierstrass_curve(), weierstrass_add()]))
  let t31 = @tactics.replicate_tac(3, @tactics.gen_tac)
  let t65 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.field_char_not2()])), t31), t32), t36), t37), t38), t42), t46), t50), t60), t61), t62), t63), t64), @ringtheory.field_tac), @misc.not_ring_char_divides_tac)
  weierstrass_curve_add_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : Option[(A, A)], ∀ q : Option[(A, A)], field(f) && !(ring_char(f) == 2) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && weierstrass_curve((f, a, b), p) && weierstrass_curve((f, a, b), q) → weierstrass_curve((f, a, b), weierstrass_add((f, a, b), p, q))"), t65))
}

///|
let weierstrass_curve_add_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WEIERSTRASS_CURVE_ADD")

///|
/// `WEIERSTRASS_CURVE_ADD`
pub fn weierstrass_curve_add() -> @kernel.Thm {
  weierstrass_curve_add_c.get()
}

///|
/// WEIERSTRASS_ADD_LNEG
fn step_14() -> Unit raise {
  let t83 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t82 = @tactics.repeat_tac(@tactics.strip_tac)
  let t81 = @simp.rewrite_tac(@list.List([@ind_types.option_distinct()]))
  let t80 = @tactics.repeat_tac(@pair.let_tac)
  let t79 = @tactics.repeat_tac(@tactics.first_x_assum(@tactics.conjuncts_then(fn(x76 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s77 = @tactics.assume_tac(x76)
    fn(x78 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s77(x78)
    }
  })))
  let t75 = @tactics.repeat_tac(@tactics.first_x_assum(@tactics.disj_cases_then(fn(x72 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s73 = @tactics.assume_tac(x72)
    fn(x74 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s73(x74)
    }
  })))
  let t71 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@class.de_morgan_thm()])))
  let t70 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([]))))
  let t68 = @term_syntax.parse_term("(y : A)")
  let t69 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : A)"), t68]))
  let t67 = @simp.simp_tac(@list.List([@ind_types.forall_option_thm(), @pair.forall_pair_thm(), @ringtheory.ring_add_v1(), weierstrass_curve(), weierstrass_neg(), weierstrass_add()]))
  let t66 = @tactics.replicate_tac(3, @tactics.gen_tac)
  let t84 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.field_char_not2()])), t66), t67), t69), t70), t71), t75), t79), t80), t81), t82), t83), @ringtheory.field_tac)
  weierstrass_add_lneg_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : Option[(A, A)], field(f) && !(ring_char(f) == 2) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && weierstrass_curve((f, a, b), p) → weierstrass_add((f, a, b), weierstrass_neg((f, a, b), p), p) == NONE"), t84))
}

///|
let weierstrass_add_lneg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WEIERSTRASS_ADD_LNEG")

///|
/// `WEIERSTRASS_ADD_LNEG`
pub fn weierstrass_add_lneg() -> @kernel.Thm {
  weierstrass_add_lneg_c.get()
}

///|
/// WEIERSTRASS_ADD_SYM
fn step_15() -> Unit raise {
  let t107 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t106 = @tactics.repeat_tac(@tactics.strip_tac)
  let t105 = @simp.rewrite_tac(@list.List([@ind_types.option_distinct(), @ind_types.option_inj(), @pair.pair_eq()]))
  let t104 = @tactics.repeat_tac(@pair.let_tac)
  let t103 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x100 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s101 = @tactics.subst_all_tac(x100)
    fn(x102 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s101(x102)
    }
  }))
  let t99 = @tactics.repeat_tac(@tactics.first_x_assum(@tactics.conjuncts_then(fn(x96 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s97 = @tactics.assume_tac(x96)
    fn(x98 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s97(x98)
    }
  })))
  let t95 = @tactics.repeat_tac(@tactics.first_x_assum(@tactics.disj_cases_then(fn(x92 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s93 = @tactics.assume_tac(x92)
    fn(x94 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s93(x94)
    }
  })))
  let t91 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@class.de_morgan_thm()])))
  let t90 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([]))))
  let t86 = @term_syntax.parse_term("(y2 : A)")
  let t87 = @term_syntax.parse_term("(x2 : A)")
  let t88 = @term_syntax.parse_term("(y1 : A)")
  let t89 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x1 : A)"), t88, t87, t86]))
  let t85 = @simp.simp_tac(@list.List([@ind_types.forall_option_thm(), @pair.forall_pair_thm(), @ringtheory.ring_add_v1(), weierstrass_curve(), weierstrass_add()]))
  let t108 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.replicate_tac(3, @tactics.gen_tac), t85), t89), t90), t91), t95), t99), t103), t104), t105), t106), t107), @ringtheory.field_tac)
  weierstrass_add_sym_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : Option[(A, A)], ∀ q : Option[(A, A)], field(f) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && weierstrass_curve((f, a, b), p) && weierstrass_curve((f, a, b), q) → weierstrass_add((f, a, b), p, q) == weierstrass_add((f, a, b), q, p)"), t108))
}

///|
let weierstrass_add_sym_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WEIERSTRASS_ADD_SYM")

///|
/// `WEIERSTRASS_ADD_SYM`
pub fn weierstrass_add_sym() -> @kernel.Thm {
  weierstrass_add_sym_c.get()
}

///|
/// WEIERSTRASS_ADD_ASSOC
fn step_16() -> Unit raise {
  let t109 = @tactics.then_tac(@simp.rewrite_tac(@list.List([weierstrass_curve(), weierstrass_neg(), @ind_types.option_inj(), @pair.pair_eq()])), @ringtheory.field_tac)
  let assoclemma = @tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ x1 : A, ∀ y1 : A, ∀ x2 : A, ∀ y2 : A, field(f) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && weierstrass_curve((f, a, b), SOME((x1, y1))) && weierstrass_curve((f, a, b), SOME((x2, y2))) → (!(SOME((x2, y2)) == SOME((x1, y1))) && !(SOME((x2, y2)) == weierstrass_neg((f, a, b), SOME((x1, y1))))) == !(x1 == x2)"), t109)
  let t172 = @tactics.orelse_tac(@ringtheory.field_tac, @tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([weierstrass_nonsingular()]))), @ringtheory.field_tac))
  let t171 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t170 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x169 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x166 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x163 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s164 = @tactics.subst_all_tac(x163)
        fn(x165 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s164(x165)
        }
      })(@equal.sym(x166))
    })(((x168 : @kernel.Thm) => @lib.check(fn(x167 : @kernel.Thm) -> Bool raise {
      let th = x167
      (@basics.is_eq(@kernel.concl(th)) && (@kernel.is_var(@equal.lhand(@kernel.concl(th))) && @kernel.is_var(@kernel.rand(@kernel.concl(th)))))
    }, x168))(x169))
  }))
  let t162 = @tactics.repeat_tac(@tactics.first_x_assum(@tactics.conjuncts_then(fn(x159 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s160 = @tactics.assume_tac(x159)
    fn(x161 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s160(x161)
    }
  })))
  let t158 = @tactics.repeat_tac(@tactics.strip_tac)
  let t157 = @simp.rewrite_tac(@list.List([@ind_types.option_distinct(), @ind_types.option_inj(), @pair.pair_eq()]))
  let t156 = @tactics.repeat_tac(@pair.let_tac)
  let t155 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([]))))
  let t154 = @tactics.repeat_tac(@tactics.orelse_tac(@tactics.gen_tac, @tactics.conj_tac))
  let t153 = @simp.rewrite_tac(@list.List([weierstrass_curve(), weierstrass_add(), weierstrass_neg()]))
  let t152 = @tactics.repeat_tac(@tactics.strip_tac)
  let t151 = @simp.rewrite_tac(@list.List([@ind_types.option_distinct(), @ind_types.option_inj(), @pair.pair_eq()]))
  let t150 = @tactics.repeat_tac(@pair.let_tac)
  let t149 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([]))))
  let t148 = @tactics.repeat_tac(@tactics.orelse_tac(@tactics.gen_tac, @tactics.conj_tac))
  let t147 = @simp.rewrite_tac(@list.List([weierstrass_curve(), weierstrass_add(), weierstrass_neg()]))
  let t144 = @simp.asm_rewrite_tac(@list.List([weierstrass_add()]))
  let t143 = @simp.rewrite_tac(@list.List([weierstrass_curve()]))
  let t142 = @tactics.repeat_tac(@tactics.gen_tac)
  let t141 = @simp.rewrite_tac(@list.List([@ind_types.option_distinct()]))
  let t140 = @simp.asm_simp_tac(@list.List([assoclemma, @class.de_morgan_thm()]))
  let t135 = @term_syntax.parse_term("(y3 : A)")
  let t136 = @term_syntax.parse_term("(x3 : A)")
  let t137 = @term_syntax.parse_term("(y2 : A)")
  let t138 = @term_syntax.parse_term("(x2 : A)")
  let t139 = @term_syntax.parse_term("(y1 : A)")
  let t145 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x1 : A)"), t139, t138, t137, t136, t135])), t140), t141), t142), t143), @tactics.strip_tac), @tactics.strip_tac), t144)
  let t133 = @term_syntax.parse_term("(y3 : A)")
  let t134 = @tactics.try_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x3 : A)"), t133])))
  let t131 = @term_syntax.parse_term("(y2 : A)")
  let t132 = @tactics.try_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x2 : A)"), t131])))
  let t129 = @term_syntax.parse_term("(y1 : A)")
  let t130 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x1 : A)"), t129]))
  let t146 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.conj_tac), t130), t132), t134), t145])
  let t128 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.conj_assoc())]))
  let t127 = @simp.rewrite_tac(@list.List([@theorems.conj_assoc()]))
  let t124 = @lib.chop_list(2, @bool.conjuncts_rule(weierstrass_add())).0
  let t125 = t124.prepend(@bool.conjunct1(weierstrass_neg()))
  let t126 = @simp.rewrite_tac(t125.prepend(@bool.conjunct1(weierstrass_curve())))
  let t123 = @simp.rewrite_tac(@list.List([@ind_types.forall_option_thm(), @pair.forall_pair_thm()]))
  let t121 = @term_syntax.parse_term("(NONE : Option[(A, A)])")
  let t122 = @tactics.map_every(fn(x118 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s119 = @tactics.exists_tac(x118)
    fn(x120 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s119(x120)
    }
  }, @list.List([@term_syntax.parse_term("weierstrass_neg(((f : Ring[A]), (a : A), (b : A)))"), t121]))
  let t117 = @tactics.match_mp_tac(@misc.associativity_lemma())
  let t116 = @simp.rewrite_tac(@list.List([@theorems.imp_imp(), @equal.gsym(@theorems.conj_assoc()), @theorems.right_imp_forall_thm()]))
  let t115 = @tactics.repeat_tac(@tactics.disch_tac)
  let t113 = @term_syntax.parse_term("(b : A)")
  let t114 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(a : A)"), t113]))
  let t112 = @tactics.repeat_tac(@tactics.disch_tac)
  let t111 = @tactics.x_gen_tac(@term_syntax.parse_term("(f : Ring[A])"))
  let t110 = @simp.rewrite_tac(@list.List([@theorems.imp_conj(), @theorems.right_forall_imp_thm()]))
  let t173 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.field_char_not23()])), t110), t111), t112), t114), t115), t116), t117), t122), t123), t126), t127), @tactics.conj_tac), t128), t146), t147), t148), t149), t150), t151), t152), t153), t154), t155), t156), t157), t158), t162), t170), t171), t172), @misc.not_ring_char_divides_tac)
  weierstrass_add_assoc_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : Option[(A, A)], ∀ q : Option[(A, A)], ∀ r : Option[(A, A)], field(f) && !(ring_char(f) == 2) && !(ring_char(f) == 3) && weierstrass_nonsingular((f, a, b)) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && weierstrass_curve((f, a, b), p) && weierstrass_curve((f, a, b), q) && weierstrass_curve((f, a, b), r) → weierstrass_add((f, a, b), p, weierstrass_add((f, a, b), q, r)) == weierstrass_add((f, a, b), weierstrass_add((f, a, b), p, q), r)"), t173))
}

///|
let weierstrass_add_assoc_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WEIERSTRASS_ADD_ASSOC")

///|
/// `WEIERSTRASS_ADD_ASSOC`
pub fn weierstrass_add_assoc() -> @kernel.Thm {
  weierstrass_add_assoc_c.get()
}

///|
/// WEIERSTRASS_GROUP
fn step_17() -> Unit raise {
  let t181 = @simp.asm_simp_tac(@list.List([weierstrass_curve_neg(), @ringtheory.field_imp_integral_domain()]))
  let t182 = @tactics.then_tac(@tactics.match_mp_tac(weierstrass_add_sym()), t181)
  let t183 = @list.List([@simp.asm_simp_tac(@list.List([weierstrass_add_lneg()])), t182])
  let t180 = @tactics.match_mp_tac(@meson.meson(@list.List([]), @term_syntax.parse_term("(x : _) == (a : _) && x == (y : _) → x == a && y == a")))
  let t184 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_()])), @tactics.gen_tac), @tactics.strip_tac), t180), @tactics.conj_tac), t183)
  let t185 = @simp.rewrite_tac(@list.List([@ind_types.forall_option_thm(), @pair.forall_pair_thm(), weierstrass_add()]))
  let t179 = @simp.asm_simp_tac(@list.List([weierstrass_add_assoc()]))
  let t186 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_()])), t179)
  let t178 = @simp.asm_simp_tac(@list.List([weierstrass_curve_add()]))
  let t187 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_()])), t178)
  let t177 = @simp.asm_simp_tac(@list.List([weierstrass_curve_neg(), @ringtheory.field_imp_integral_domain()]))
  let t188 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_()])), t177)
  let t189 = @list.List([@simp.rewrite_tac(@list.List([@sets.in_(), weierstrass_curve()])), t188, t187, t186, t185, t184])
  let t176 = @tactics.repeat_tac(@tactics.conj_tac)
  let t175 = @simp.rewrite_tac(@list.List([weierstrass_group(), @equal.gsym(@bool.conjunct2(@grouptheory.group_tybij()))]))
  let t174 = @simp.rewrite_tac(@list.List([@grouptheory.group_carrier(), @grouptheory.group_id(), @grouptheory.group_inv(), @grouptheory.group_mul(), @equal.gsym(@pair.pair_eq())]))
  let t190 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t174), t175), t176), t189)
  weierstrass_group_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, field(f) && !(ring_char(f) == 2) && !(ring_char(f) == 3) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && weierstrass_nonsingular((f, a, b)) → group_carrier(weierstrass_group((f, a, b))) == weierstrass_curve((f, a, b)) && group_id(weierstrass_group((f, a, b))) == NONE && group_inv(weierstrass_group((f, a, b))) == weierstrass_neg((f, a, b)) && group_mul(weierstrass_group((f, a, b))) == weierstrass_add((f, a, b))"), t190))
}

///|
let weierstrass_group_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WEIERSTRASS_GROUP")

///|
/// `WEIERSTRASS_GROUP`
pub fn weierstrass_group_v1() -> @kernel.Thm {
  weierstrass_group_v1_c.get()
}

///|
/// weierstrass_triplex
fn step_18() -> Unit raise {
  weierstrass_triplex_c.set(@define.define_(@term_syntax.parse_term("(weierstrass_triplex : (Ring[A], A, Option[(A, A)]) -> Option[(A, A)])((f : Ring[A]), (c : A), NONE) == NONE && weierstrass_triplex(f, c, SOME(((x : A), (y : A)))) == SOME((ring_mul(f, c, x), y))")))
}

///|
let weierstrass_triplex_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("weierstrass_triplex")

///|
/// `weierstrass_triplex`
pub fn weierstrass_triplex() -> @kernel.Thm {
  weierstrass_triplex_c.get()
}

///|
/// GROUP_ENDOMORPHISM_TRIPLEX
fn step_19() -> Unit raise {
  let t205 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([weierstrass_nonsingular()])))
  let t204 = @simp.rewrite_tac(@list.List([@ind_types.option_distinct(), @ind_types.option_inj(), @pair.pair_eq()]))
  let t203 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t202 = @simp.rewrite_tac(@list.List([weierstrass_triplex()]))
  let t201 = @tactics.repeat_tac(@pair.let_tac)
  let t200 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([]))))
  let t199 = @tactics.repeat_tac(@tactics.strip_tac)
  let t198 = @simp.rewrite_tac(@list.List([weierstrass_curve(), weierstrass_triplex(), weierstrass_add()]))
  let t197 = @simp.rewrite_tac(@list.List([@ind_types.forall_option_thm(), @pair.forall_pair_thm(), @sets.in_()]))
  let t196 = @simp.rewrite_tac(@list.List([@misc.field_char_not23()]))
  let t195 = @tactics.pop_assum(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t193 = @simp.simp_tac(@list.List([@sets.subset(), @sets.forall_in_image(), weierstrass_group_v1(), @grouptheory.group_id_v1()]))
  let t192 = @simp.asm_simp_tac(@list.List([@grouptheory.group_endomorphism(), @grouptheory.group_homomorphism_v1()]))
  let t191 = @class.asm_cases_tac(@term_syntax.parse_term("(a : A) == ring_0((f : Ring[A]))"))
  let t206 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t191), t192), t193), t195), t196), @tactics.strip_tac), t197), t198), t199), t200), t201), t202), t203), t204), t205), @ringtheory.field_tac)
  group_endomorphism_triplex_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ c : A, field(f) && !(ring_char(f) == 2) && !(ring_char(f) == 3) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && weierstrass_nonsingular((f, a, b)) && IN(c, ring_carrier(f)) && ring_pow(f, c, 3) == ring_1(f) && a == ring_0(f) → group_endomorphism(weierstrass_group((f, a, b)), weierstrass_triplex(f, c))"), t206))
}

///|
let group_endomorphism_triplex_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GROUP_ENDOMORPHISM_TRIPLEX")

///|
/// `GROUP_ENDOMORPHISM_TRIPLEX`
pub fn group_endomorphism_triplex() -> @kernel.Thm {
  group_endomorphism_triplex_c.get()
}

///|
/// weierstrass_quady
fn step_20() -> Unit raise {
  weierstrass_quady_c.set(@define.define_(@term_syntax.parse_term("(weierstrass_quady : (Ring[A], A, Option[(A, A)]) -> Option[(A, A)])((f : Ring[A]), (c : A), NONE) == NONE && weierstrass_quady(f, c, SOME(((x : A), (y : A)))) == SOME((ring_neg(f, x), ring_mul(f, c, y)))")))
}

///|
let weierstrass_quady_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("weierstrass_quady")

///|
/// `weierstrass_quady`
pub fn weierstrass_quady() -> @kernel.Thm {
  weierstrass_quady_c.get()
}

///|
/// GROUP_ENDOMORPHISM_QUADY
fn step_21() -> Unit raise {
  let t221 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([weierstrass_nonsingular()])))
  let t220 = @simp.rewrite_tac(@list.List([@ind_types.option_distinct(), @ind_types.option_inj(), @pair.pair_eq()]))
  let t219 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t218 = @simp.rewrite_tac(@list.List([weierstrass_quady()]))
  let t217 = @tactics.repeat_tac(@pair.let_tac)
  let t216 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([]))))
  let t215 = @tactics.repeat_tac(@tactics.strip_tac)
  let t214 = @simp.rewrite_tac(@list.List([weierstrass_curve(), weierstrass_quady(), weierstrass_add()]))
  let t213 = @simp.rewrite_tac(@list.List([@ind_types.forall_option_thm(), @pair.forall_pair_thm(), @sets.in_()]))
  let t212 = @simp.rewrite_tac(@list.List([@misc.field_char_not23()]))
  let t211 = @tactics.pop_assum(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t209 = @simp.simp_tac(@list.List([@sets.subset(), @sets.forall_in_image(), weierstrass_group_v1(), @grouptheory.group_id_v1()]))
  let t208 = @simp.asm_simp_tac(@list.List([@grouptheory.group_endomorphism(), @grouptheory.group_homomorphism_v1()]))
  let t207 = @class.asm_cases_tac(@term_syntax.parse_term("(b : A) == ring_0((f : Ring[A]))"))
  let t222 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t207), t208), t209), t211), t212), @tactics.strip_tac), t213), t214), t215), t216), t217), t218), t219), t220), t221), @ringtheory.field_tac), @misc.not_ring_char_divides_tac)
  group_endomorphism_quady_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ c : A, field(f) && !(ring_char(f) == 2) && !(ring_char(f) == 3) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && weierstrass_nonsingular((f, a, b)) && IN(c, ring_carrier(f)) && b == ring_0(f) && ring_pow(f, c, 4) == ring_1(f) && !(ring_pow(f, c, 2) == ring_1(f)) → group_endomorphism(weierstrass_group((f, a, b)), weierstrass_quady(f, c))"), t222))
}

///|
let group_endomorphism_quady_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GROUP_ENDOMORPHISM_QUADY")

///|
/// `GROUP_ENDOMORPHISM_QUADY`
pub fn group_endomorphism_quady() -> @kernel.Thm {
  group_endomorphism_quady_c.get()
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
}
