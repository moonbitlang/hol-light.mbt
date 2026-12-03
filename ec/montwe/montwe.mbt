// Translated from upstream EC/montwe.ml; edit this file directly.

///|
/// wcurve_of_mcurve
fn step_1() -> Unit raise {
  wcurve_of_mcurve_c.set(@define.define_(@term_syntax.parse_term("(wcurve_of_mcurve : ((Ring[A], A, A)) -> (Ring[A], A, A))(((f : Ring[A]), (a : A), (b : A))) == (f, ring_div(f, ring_sub(f, ring_of_num(f, 1), ring_div(f, ring_pow(f, a, 2), ring_of_num(f, 3))), ring_pow(f, b, 2)), ring_div(f, ring_mul(f, a, ring_sub(f, ring_mul(f, ring_of_num(f, 2), ring_pow(f, a, 2)), ring_of_num(f, 9))), ring_mul(f, ring_of_num(f, 27), ring_pow(f, b, 3))))")))
}

///|
let wcurve_of_mcurve_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("wcurve_of_mcurve")

///|
/// `wcurve_of_mcurve`
pub fn wcurve_of_mcurve() -> @kernel.Thm {
  wcurve_of_mcurve_c.get()
}

///|
/// WCURVE_OF_MCURVE_NONSINGULAR_EQ
fn step_2() -> Unit raise {
  let t1 = @simp.rewrite_tac(@list.List([@montgomery.montgomery_nonsingular(), @weierstrass.weierstrass_nonsingular(), wcurve_of_mcurve()]))
  let t2 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.field_char_not23()])), t1), @ringtheory.field_tac), @misc.not_ring_char_divides_tac)
  wcurve_of_mcurve_nonsingular_eq_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, field(f) && !(ring_char(f) == 2) && !(ring_char(f) == 3) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && !(b == ring_0(f)) → weierstrass_nonsingular(wcurve_of_mcurve((f, a, b))) == !(ring_pow(f, a, 2) == ring_of_num(f, 4))"), t2))
}

///|
let wcurve_of_mcurve_nonsingular_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WCURVE_OF_MCURVE_NONSINGULAR_EQ")

///|
/// `WCURVE_OF_MCURVE_NONSINGULAR_EQ`
pub fn wcurve_of_mcurve_nonsingular_eq() -> @kernel.Thm {
  wcurve_of_mcurve_nonsingular_eq_c.get()
}

///|
/// WCURVE_OF_MCURVE_NONSINGULAR
fn step_3() -> Unit raise {
  let t3 = @simp.simp_tac(@list.List([@montgomery.montgomery_nonsingular(), @class.de_morgan_thm(), wcurve_of_mcurve_nonsingular_eq()]))
  wcurve_of_mcurve_nonsingular_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, field(f) && !(ring_char(f) == 2) && !(ring_char(f) == 3) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && montgomery_nonsingular((f, a, b)) → weierstrass_nonsingular(wcurve_of_mcurve((f, a, b)))"), t3))
}

///|
let wcurve_of_mcurve_nonsingular_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WCURVE_OF_MCURVE_NONSINGULAR")

///|
/// `WCURVE_OF_MCURVE_NONSINGULAR`
pub fn wcurve_of_mcurve_nonsingular() -> @kernel.Thm {
  wcurve_of_mcurve_nonsingular_c.get()
}

///|
/// weierstrass_of_montgomery
fn step_4() -> Unit raise {
  weierstrass_of_montgomery_c.set(@define.define_(@term_syntax.parse_term("(weierstrass_of_montgomery : ((Ring[A], A, A), Option[(A, A)]) -> Option[(A, A)])(((f : Ring[A]), (a : A), (b : A)), NONE) == NONE && weierstrass_of_montgomery((f, a, b), SOME(((x : A), (y : A)))) == SOME((ring_div(f, ring_add(f, x, ring_div(f, a, ring_of_num(f, 3))), b), ring_div(f, y, b)))")))
}

///|
let weierstrass_of_montgomery_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("weierstrass_of_montgomery")

///|
/// `weierstrass_of_montgomery`
pub fn weierstrass_of_montgomery() -> @kernel.Thm {
  weierstrass_of_montgomery_c.get()
}

///|
/// montgomery_of_weierstrass
fn step_5() -> Unit raise {
  montgomery_of_weierstrass_c.set(@define.define_(@term_syntax.parse_term("(montgomery_of_weierstrass : ((Ring[A], A, A), Option[(A, A)]) -> Option[(A, A)])(((f : Ring[A]), (a : A), (b : A)), NONE) == NONE && montgomery_of_weierstrass((f, a, b), SOME(((x : A), (y : A)))) == SOME((ring_sub(f, ring_mul(f, b, x), ring_div(f, a, ring_of_num(f, 3))), ring_mul(f, b, y)))")))
}

///|
let montgomery_of_weierstrass_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("montgomery_of_weierstrass")

///|
/// `montgomery_of_weierstrass`
pub fn montgomery_of_weierstrass() -> @kernel.Thm {
  montgomery_of_weierstrass_c.get()
}

///|
/// MONTGOMERY_OF_WEIERSTRASS_OF_MONTGOMERY
fn step_6() -> Unit raise {
  let t7 = @tactics.repeat_tac(@tactics.strip_tac)
  let t6 = @simp.rewrite_tac(@list.List([@montgomery.montgomery_point(), @ind_types.option_inj(), @pair.pair_eq()]))
  let t5 = @simp.rewrite_tac(@list.List([montgomery_of_weierstrass(), weierstrass_of_montgomery()]))
  let t4 = @simp.rewrite_tac(@list.List([@ind_types.forall_option_thm(), @pair.forall_pair_thm()]))
  let t8 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.field_char_not3()])), t4), t5), t6), t7), @ringtheory.field_tac)
  montgomery_of_weierstrass_of_montgomery_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : Option[(A, A)], field(f) && !(ring_char(f) == 3) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && !(b == ring_0(f)) && montgomery_point(f, p) → montgomery_of_weierstrass((f, a, b), weierstrass_of_montgomery((f, a, b), p)) == p"), t8))
}

///|
let montgomery_of_weierstrass_of_montgomery_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MONTGOMERY_OF_WEIERSTRASS_OF_MONTGOMERY")

///|
/// `MONTGOMERY_OF_WEIERSTRASS_OF_MONTGOMERY`
pub fn montgomery_of_weierstrass_of_montgomery() -> @kernel.Thm {
  montgomery_of_weierstrass_of_montgomery_c.get()
}

///|
/// WEIERSTRASS_OF_MONTGOMERY_OF_WEIERSTRASS
fn step_7() -> Unit raise {
  let t12 = @tactics.repeat_tac(@tactics.strip_tac)
  let t11 = @simp.rewrite_tac(@list.List([@weierstrass.weierstrass_point(), @ind_types.option_inj(), @pair.pair_eq()]))
  let t10 = @simp.rewrite_tac(@list.List([montgomery_of_weierstrass(), weierstrass_of_montgomery()]))
  let t9 = @simp.rewrite_tac(@list.List([@ind_types.forall_option_thm(), @pair.forall_pair_thm()]))
  let t13 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@misc.field_char_not3()])), t9), t10), t11), t12), @ringtheory.field_tac)
  weierstrass_of_montgomery_of_weierstrass_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : Option[(A, A)], field(f) && !(ring_char(f) == 3) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && !(b == ring_0(f)) && weierstrass_point(f, p) → weierstrass_of_montgomery((f, a, b), montgomery_of_weierstrass((f, a, b), p)) == p"), t13))
}

///|
let weierstrass_of_montgomery_of_weierstrass_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WEIERSTRASS_OF_MONTGOMERY_OF_WEIERSTRASS")

///|
/// `WEIERSTRASS_OF_MONTGOMERY_OF_WEIERSTRASS`
pub fn weierstrass_of_montgomery_of_weierstrass() -> @kernel.Thm {
  weierstrass_of_montgomery_of_weierstrass_c.get()
}

///|
/// WEIERSTRASS_OF_MONTGOMERY
fn step_8() -> Unit raise {
  let t18 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t17 = @tactics.repeat_tac(@tactics.strip_tac)
  let t16 = @simp.rewrite_tac(@list.List([@misc.field_char_not3()]))
  let t15 = @tactics.repeat_tac(@tactics.gen_tac)
  let t14 = @simp.rewrite_tac(@list.List([@montgomery.montgomery_curve(), @weierstrass.weierstrass_curve(), weierstrass_of_montgomery(), wcurve_of_mcurve()]))
  let t19 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@ind_types.forall_option_thm(), @pair.forall_pair_thm()])), t14), t15), t16), t17), t18), @ringtheory.field_tac), @misc.not_ring_char_divides_tac)
  weierstrass_of_montgomery_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : Option[(A, A)], field(f) && !(ring_char(f) == 3) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && montgomery_curve((f, a, b), p) → weierstrass_curve(wcurve_of_mcurve((f, a, b)), weierstrass_of_montgomery((f, a, b), p))"), t19))
}

///|
let weierstrass_of_montgomery_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WEIERSTRASS_OF_MONTGOMERY")

///|
/// `WEIERSTRASS_OF_MONTGOMERY`
pub fn weierstrass_of_montgomery_v1() -> @kernel.Thm {
  weierstrass_of_montgomery_v1_c.get()
}

///|
/// MONTGOMERY_OF_WEIERSTRASS
fn step_9() -> Unit raise {
  let t24 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t23 = @tactics.repeat_tac(@tactics.strip_tac)
  let t22 = @simp.rewrite_tac(@list.List([@misc.field_char_not23()]))
  let t21 = @tactics.repeat_tac(@tactics.gen_tac)
  let t20 = @simp.rewrite_tac(@list.List([@montgomery.montgomery_curve(), @weierstrass.weierstrass_curve(), montgomery_of_weierstrass(), wcurve_of_mcurve()]))
  let t25 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@ind_types.forall_option_thm(), @pair.forall_pair_thm()])), t20), t21), t22), t23), t24), @ringtheory.field_tac), @misc.not_ring_char_divides_tac)
  montgomery_of_weierstrass_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : Option[(A, A)], field(f) && !(ring_char(f) == 2) && !(ring_char(f) == 3) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && !(b == ring_0(f)) && weierstrass_curve(wcurve_of_mcurve((f, a, b)), p) → montgomery_curve((f, a, b), montgomery_of_weierstrass((f, a, b), p))"), t25))
}

///|
let montgomery_of_weierstrass_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MONTGOMERY_OF_WEIERSTRASS")

///|
/// `MONTGOMERY_OF_WEIERSTRASS`
pub fn montgomery_of_weierstrass_v1() -> @kernel.Thm {
  montgomery_of_weierstrass_v1_c.get()
}

///|
/// WEIERSTRASS_OF_MONTGOMERY_NEG
fn step_10() -> Unit raise {
  let t30 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t29 = @tactics.repeat_tac(@tactics.strip_tac)
  let t28 = @simp.rewrite_tac(@list.List([@ind_types.option_inj(), @pair.pair_eq(), @misc.field_char_not3()]))
  let t27 = @tactics.repeat_tac(@tactics.gen_tac)
  let t26 = @simp.rewrite_tac(@list.List([@montgomery.montgomery_curve(), weierstrass_of_montgomery(), montgomery_of_weierstrass(), wcurve_of_mcurve(), @montgomery.montgomery_neg(), @weierstrass.weierstrass_neg()]))
  let t31 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@ind_types.forall_option_thm(), @pair.forall_pair_thm()])), t26), t27), t28), t29), t30), @ringtheory.field_tac), @misc.not_ring_char_divides_tac)
  weierstrass_of_montgomery_neg_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : Option[(A, A)], field(f) && !(ring_char(f) == 3) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && !(b == ring_0(f)) && montgomery_curve((f, a, b), p) → weierstrass_of_montgomery((f, a, b), montgomery_neg((f, a, b), p)) == weierstrass_neg(wcurve_of_mcurve((f, a, b)), weierstrass_of_montgomery((f, a, b), p))"), t31))
}

///|
let weierstrass_of_montgomery_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WEIERSTRASS_OF_MONTGOMERY_NEG")

///|
/// `WEIERSTRASS_OF_MONTGOMERY_NEG`
pub fn weierstrass_of_montgomery_neg() -> @kernel.Thm {
  weierstrass_of_montgomery_neg_c.get()
}

///|
/// WEIERSTRASS_OF_MONTGOMERY_ADD
fn step_11() -> Unit raise {
  let t42 = @tactics.try_tac(@ringtheory.ring_carrier_tac)
  let t41 = @tactics.repeat_tac(@tactics.strip_tac)
  let t40 = @simp.rewrite_tac(@list.List([@ind_types.option_inj(), @ind_types.option_distinct(), @pair.pair_eq()]))
  let t39 = @simp.asm_rewrite_tac(@list.List([montgomery_of_weierstrass(), weierstrass_of_montgomery()]))
  let t38 = @tactics.repeat_tac(@pair.let_tac)
  let t37 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([weierstrass_of_montgomery()]))))
  let t36 = @tactics.repeat_tac(@tactics.orelse_tac(@tactics.gen_tac, @tactics.conj_tac))
  let t35 = @simp.rewrite_tac(@list.List([@misc.field_char_not23()]))
  let t34 = @simp.rewrite_tac(@list.List([@ind_types.option_inj(), @pair.pair_eq()]))
  let t33 = @tactics.repeat_tac(@tactics.gen_tac)
  let t32 = @simp.rewrite_tac(@list.List([@montgomery.montgomery_curve(), weierstrass_of_montgomery(), montgomery_of_weierstrass(), wcurve_of_mcurve(), @montgomery.montgomery_add(), @weierstrass.weierstrass_add()]))
  let t43 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@ind_types.forall_option_thm(), @pair.forall_pair_thm()])), t32), t33), t34), t35), t36), t37), t38), t39), t40), t41), t42), @ringtheory.field_tac), @misc.not_ring_char_divides_tac)
  weierstrass_of_montgomery_add_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, ∀ p : Option[(A, A)], ∀ q : Option[(A, A)], field(f) && !(ring_char(f) == 2) && !(ring_char(f) == 3) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && !(b == ring_0(f)) && montgomery_curve((f, a, b), p) && montgomery_curve((f, a, b), q) → weierstrass_of_montgomery((f, a, b), montgomery_add((f, a, b), p, q)) == weierstrass_add(wcurve_of_mcurve((f, a, b)), weierstrass_of_montgomery((f, a, b), p), weierstrass_of_montgomery((f, a, b), q))"), t43))
}

///|
let weierstrass_of_montgomery_add_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WEIERSTRASS_OF_MONTGOMERY_ADD")

///|
/// `WEIERSTRASS_OF_MONTGOMERY_ADD`
pub fn weierstrass_of_montgomery_add() -> @kernel.Thm {
  weierstrass_of_montgomery_add_c.get()
}

///|
/// GROUP_ISOMORPHISMS_MONTGOMERY_WEIERSTRASS_GROUP
fn step_12() -> Unit raise {
  let t59 = @simp.asm_simp_tac(@list.List([weierstrass_of_montgomery_v1(), weierstrass_of_montgomery_add(), montgomery_of_weierstrass_v1(), montgomery_of_weierstrass_of_montgomery(), weierstrass_of_montgomery_of_weierstrass()]))
  let t57 = @simp.simp_tac(@list.List([@weierstrass.weierstrass_curve(), @weierstrass.weierstrass_point(), wcurve_of_mcurve(), @montgomery.montgomery_curve(), @montgomery.montgomery_point()]))
  let t58 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.forall_pair_thm(), @ind_types.forall_option_thm()])), t57), @tactics.all_tac])
  let t56 = @tactics.subgoal_then(@term_syntax.parse_term("(∀ x : Option[(A, A)], weierstrass_curve(wcurve_of_mcurve(((f : Ring[A]), (a : A), (b : A))), x) → weierstrass_point(f, x)) && (∀ y : Option[(A, A)], montgomery_curve((f, a, b), y) → montgomery_point(f, y))"), @tactics.strip_assume_tac)
  let t55 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@montgomery.montgomery_nonsingular()])))
  let t54 = @simp.asm_rewrite_tac(@list.List([@sets.in_()]))
  let t53 = @simp.rewrite_tac(@list.List([@sets.subset(), @sets.forall_in_image()]))
  let t52 = @simp.asm_rewrite_tac(@list.List([@grouptheory.group_isomorphisms_v1(), @grouptheory.group_homomorphism_v1()]))
  let t51 = @simp.asm_rewrite_tac(@list.List([]))
  let t48 = @term_syntax.parse_term("(b : A)")
  let t49 = @term_syntax.parse_term("(a : A)")
  let t50 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : Ring[A])"), t49, t48]), @montgomery.montgomery_group_v1()))
  let t46 = @tactics.repeat_tac(@tactics.conj_tac)
  let t47 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([wcurve_of_mcurve_nonsingular()])), t46), @ringtheory.ring_carrier_tac), @tactics.strip_tac])
  let t45 = @simp.rewrite_tac(@list.List([@equal.gsym(wcurve_of_mcurve())]))
  let t44 = @tactics.mp_tac(@bool.ispecl(@lib.striplist(@pair.dest_pair, @kernel.rand(@kernel.concl(wcurve_of_mcurve()))), @weierstrass.weierstrass_group_v1()))
  let t60 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t44), t45), @tactics.ants_tac), t47), t50), t51), @tactics.strip_tac), t52), t53), t54), t55), t56), t58), t59)
  group_isomorphisms_montgomery_weierstrass_group_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, field(f) && !(ring_char(f) == 2) && !(ring_char(f) == 3) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && montgomery_nonsingular((f, a, b)) → group_isomorphisms((montgomery_group((f, a, b)), weierstrass_group(wcurve_of_mcurve((f, a, b)))), (weierstrass_of_montgomery((f, a, b)), montgomery_of_weierstrass((f, a, b))))"), t60))
}

///|
let group_isomorphisms_montgomery_weierstrass_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GROUP_ISOMORPHISMS_MONTGOMERY_WEIERSTRASS_GROUP")

///|
/// `GROUP_ISOMORPHISMS_MONTGOMERY_WEIERSTRASS_GROUP`
pub fn group_isomorphisms_montgomery_weierstrass_group() -> @kernel.Thm {
  group_isomorphisms_montgomery_weierstrass_group_c.get()
}

///|
/// GROUP_ISOMORPHISMS_WEIERSTRASS_MONTGOMERY_GROUP
fn step_13() -> Unit raise {
  let t61 = @tactics.accept_tac(group_isomorphisms_montgomery_weierstrass_group())
  let t62 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@grouptheory.group_isomorphisms_sym()])), t61)
  group_isomorphisms_weierstrass_montgomery_group_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, field(f) && !(ring_char(f) == 2) && !(ring_char(f) == 3) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && montgomery_nonsingular((f, a, b)) → group_isomorphisms((weierstrass_group(wcurve_of_mcurve((f, a, b))), montgomery_group((f, a, b))), (montgomery_of_weierstrass((f, a, b)), weierstrass_of_montgomery((f, a, b))))"), t62))
}

///|
let group_isomorphisms_weierstrass_montgomery_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GROUP_ISOMORPHISMS_WEIERSTRASS_MONTGOMERY_GROUP")

///|
/// `GROUP_ISOMORPHISMS_WEIERSTRASS_MONTGOMERY_GROUP`
pub fn group_isomorphisms_weierstrass_montgomery_group() -> @kernel.Thm {
  group_isomorphisms_weierstrass_montgomery_group_c.get()
}

///|
/// ISOMORPHIC_MONTGOMERY_WEIERSTRASS_GROUP
fn step_14() -> Unit raise {
  let t69 = @meson.meson_tac(@list.List([@grouptheory.group_isomorphisms_imp_isomorphism(), @grouptheory.isomorphic_group()]))
  let t66 = @drule.match_mp(group_isomorphisms_montgomery_weierstrass_group())
  let t68 = @tactics.disch_then(fn(x67 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x63 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s64 = @tactics.mp_tac(x63)
      fn(x65 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s64(x65)
      }
    })(t66(x67))
  })
  let t70 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t68), t69)
  isomorphic_montgomery_weierstrass_group_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, field(f) && !(ring_char(f) == 2) && !(ring_char(f) == 3) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && montgomery_nonsingular((f, a, b)) → isomorphic_group(montgomery_group((f, a, b)), weierstrass_group(wcurve_of_mcurve((f, a, b))))"), t70))
}

///|
let isomorphic_montgomery_weierstrass_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ISOMORPHIC_MONTGOMERY_WEIERSTRASS_GROUP")

///|
/// `ISOMORPHIC_MONTGOMERY_WEIERSTRASS_GROUP`
pub fn isomorphic_montgomery_weierstrass_group() -> @kernel.Thm {
  isomorphic_montgomery_weierstrass_group_c.get()
}

///|
/// ISOMORPHIC_WEIERSTRASS_MONTGOMERY_GROUP
fn step_15() -> Unit raise {
  let t71 = @tactics.accept_tac(isomorphic_montgomery_weierstrass_group())
  let t72 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@grouptheory.isomorphic_group_sym()])), t71)
  isomorphic_weierstrass_montgomery_group_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : Ring[A], ∀ a : A, ∀ b : A, field(f) && !(ring_char(f) == 2) && !(ring_char(f) == 3) && IN(a, ring_carrier(f)) && IN(b, ring_carrier(f)) && montgomery_nonsingular((f, a, b)) → isomorphic_group(weierstrass_group(wcurve_of_mcurve((f, a, b))), montgomery_group((f, a, b)))"), t72))
}

///|
let isomorphic_weierstrass_montgomery_group_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ISOMORPHIC_WEIERSTRASS_MONTGOMERY_GROUP")

///|
/// `ISOMORPHIC_WEIERSTRASS_MONTGOMERY_GROUP`
pub fn isomorphic_weierstrass_montgomery_group() -> @kernel.Thm {
  isomorphic_weierstrass_montgomery_group_c.get()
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
}
